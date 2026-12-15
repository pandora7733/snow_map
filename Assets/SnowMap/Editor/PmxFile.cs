using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using UnityEngine;

namespace SnowMap.EditorTools
{
    /// <summary>
    /// MMD 모델(.pmx 2.x)에서 메시, 재질, 뼈대를 읽습니다. 표정과 물리 정보는 읽지 않습니다.
    /// 좌표는 파일에 적힌 MMD 단위와 방향 그대로입니다.
    /// </summary>
    public sealed class PmxFile
    {
        public struct Vertex
        {
            public Vector3 position;
            public Vector3 normal;
            public Vector2 uv;
            public int bone0, bone1, bone2, bone3;
            public float weight0, weight1, weight2, weight3;
        }

        public sealed class Material
        {
            public string name;
            public Color diffuse;
            public byte flags;
            public int texture;
            public int indexCount;
            public bool DoubleSided => (flags & 0x01) != 0;
        }

        public sealed class Bone
        {
            public string name;
            public Vector3 position;
            public int parent;
            /// <summary>회전을 따라가는 다른 뼈. 없으면 -1</summary>
            public int rotationSource = -1;
            public float rotationRate;
        }

        public string name;
        public Vertex[] vertices;
        public int[] indices;
        public string[] textures;
        public Material[] materials;
        public Bone[] bones;

        BinaryReader reader;
        Encoding encoding;

        public static PmxFile Load(string path)
        {
            using var stream = new BinaryReader(new MemoryStream(File.ReadAllBytes(path)));
            var file = new PmxFile { reader = stream };
            file.Read();
            file.reader = null;
            return file;
        }

        void Read()
        {
            if (Encoding.ASCII.GetString(reader.ReadBytes(4)) != "PMX ")
                throw new InvalidDataException("PMX 파일이 아닙니다.");
            reader.ReadSingle(); // 버전
            byte[] header = reader.ReadBytes(reader.ReadByte());
            encoding = header[0] == 0 ? Encoding.Unicode : Encoding.UTF8;
            int extraUvs = header[1];
            int vertexSize = header[2], textureSize = header[3], boneSize = header[5];

            name = Text();
            Text(); Text(); Text(); // 영문 이름, 설명, 영문 설명

            vertices = new Vertex[reader.ReadInt32()];
            for (int i = 0; i < vertices.Length; i++)
                vertices[i] = ReadVertex(extraUvs, boneSize);

            indices = new int[reader.ReadInt32()];
            for (int i = 0; i < indices.Length; i++)
                indices[i] = vertexSize == 1 ? reader.ReadByte()
                    : vertexSize == 2 ? reader.ReadUInt16() : reader.ReadInt32();

            textures = new string[reader.ReadInt32()];
            for (int i = 0; i < textures.Length; i++)
                textures[i] = Text().Replace('\\', '/');

            materials = new Material[reader.ReadInt32()];
            for (int i = 0; i < materials.Length; i++)
                materials[i] = ReadMaterial(textureSize);

            bones = new Bone[reader.ReadInt32()];
            for (int i = 0; i < bones.Length; i++)
                bones[i] = ReadBone(boneSize);
        }

        Vertex ReadVertex(int extraUvs, int boneSize)
        {
            var v = new Vertex { position = Vec3(), normal = Vec3(), uv = new Vector2(Float(), Float()) };
            reader.ReadBytes(16 * extraUvs);
            byte type = reader.ReadByte();
            switch (type)
            {
                case 0: // BDEF1
                    v.bone0 = Index(boneSize);
                    v.weight0 = 1f;
                    break;
                case 1: // BDEF2
                case 3: // SDEF는 일반 2본 가중치로 근사합니다.
                    v.bone0 = Index(boneSize);
                    v.bone1 = Index(boneSize);
                    v.weight0 = Float();
                    v.weight1 = 1f - v.weight0;
                    if (type == 3)
                        reader.ReadBytes(36);
                    break;
                case 2: // BDEF4
                case 4: // QDEF
                    v.bone0 = Index(boneSize);
                    v.bone1 = Index(boneSize);
                    v.bone2 = Index(boneSize);
                    v.bone3 = Index(boneSize);
                    v.weight0 = Float();
                    v.weight1 = Float();
                    v.weight2 = Float();
                    v.weight3 = Float();
                    break;
                default:
                    throw new InvalidDataException($"알 수 없는 가중치 형식: {type}");
            }
            reader.ReadSingle(); // 외곽선 두께
            return v;
        }

        Material ReadMaterial(int textureSize)
        {
            var m = new Material { name = Text() };
            Text();
            m.diffuse = new Color(Float(), Float(), Float(), Float());
            reader.ReadBytes(28); // 반사색, 광택, 주변색
            m.flags = reader.ReadByte();
            reader.ReadBytes(20); // 외곽선 색과 두께
            m.texture = Index(textureSize);
            Index(textureSize);
            reader.ReadByte();
            if (reader.ReadByte() == 0)
                Index(textureSize);
            else
                reader.ReadByte();
            Text();
            m.indexCount = reader.ReadInt32();
            return m;
        }

        Bone ReadBone(int boneSize)
        {
            var b = new Bone { name = Text() };
            Text();
            b.position = Vec3();
            b.parent = Index(boneSize);
            reader.ReadInt32();
            ushort flags = reader.ReadUInt16();
            if ((flags & 0x0001) != 0) Index(boneSize); else Vec3();
            if ((flags & 0x0300) != 0)
            {
                int source = Index(boneSize);
                float rate = Float();
                if ((flags & 0x0100) != 0)
                {
                    b.rotationSource = source;
                    b.rotationRate = rate;
                }
            }
            if ((flags & 0x0400) != 0) Vec3();
            if ((flags & 0x0800) != 0) { Vec3(); Vec3(); }
            if ((flags & 0x2000) != 0) reader.ReadInt32();
            if ((flags & 0x0020) != 0)
            {
                Index(boneSize);
                reader.ReadInt32();
                reader.ReadSingle();
                int links = reader.ReadInt32();
                for (int i = 0; i < links; i++)
                {
                    Index(boneSize);
                    if (reader.ReadByte() != 0) { Vec3(); Vec3(); }
                }
            }
            return b;
        }

        string Text() => encoding.GetString(reader.ReadBytes(reader.ReadInt32()));
        float Float() => reader.ReadSingle();
        Vector3 Vec3() => new Vector3(Float(), Float(), Float());
        int Index(int size) => size == 1 ? reader.ReadSByte() : size == 2 ? reader.ReadInt16() : reader.ReadInt32();
    }
}
