using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace SnowMap.EditorTools
{
    /// <summary>MMD 모델(.pmx)을 Unity에서 쓸 수 있는 프리팹으로 바꿉니다.</summary>
    public static class CharacterBuilder
    {
        const string Folder = "Assets/SnowMap/Characters/Evernight";
        const string ModelPath = Folder + "/Source/Evernight.pmx";
        const string PrefabPath = Folder + "/Evernight.prefab";
        const string ShaderName = "SnowMap/Toon";
        const float MetersPerUnit = 0.08f;

        static readonly string[] SwayingBones =
        {
            "Ponytail", "Long Hair", "Back Hair", "Skirt_", "Back Hem", "Sleeve Ribbon", "Chest Front Ribbon",
        };

        [MenuItem("Tools/Snow Map/캐릭터 모델 다시 변환")]
        static void Rebuild() => Selection.activeObject = Build();

        /// <returns>캐릭터 프리팹. 모델 파일이 없으면 null</returns>
        public static GameObject LoadOrBuild()
        {
            var prefab = AssetDatabase.LoadAssetAtPath<GameObject>(PrefabPath);
            return prefab != null ? prefab : Build();
        }

        static GameObject Build()
        {
            if (!File.Exists(ModelPath))
            {
                Debug.LogWarning($"캐릭터 모델이 없습니다: {ModelPath}");
                return null;
            }

            PmxFile pmx = PmxFile.Load(ModelPath);
            var root = new GameObject("Evernight");
            try
            {
                Transform[] bones = BuildBones(pmx, root.transform);
                var body = new GameObject("Body");
                body.transform.SetParent(root.transform, false);
                var renderer = body.AddComponent<SkinnedMeshRenderer>();
                renderer.sharedMesh = SaveMesh(BuildMesh(pmx, bones, out List<PmxFile.Material> used));
                renderer.sharedMaterials = used.Select((m, i) => BuildMaterial(pmx, m, i)).ToArray();
                renderer.bones = bones;
                renderer.rootBone = root.transform;
                renderer.localBounds = new Bounds(new Vector3(0f, 0.9f, 0f), new Vector3(2.6f, 2.6f, 2.6f));

                AddMotion(root);
                AddSprings(root);
                GameObject prefab = PrefabUtility.SaveAsPrefabAsset(root, PrefabPath);
                AssetDatabase.SaveAssets();
                return prefab;
            }
            finally
            {
                Object.DestroyImmediate(root);
            }
        }

        // MMD 모델은 -Z를 바라보므로 반 바퀴 돌려 Unity의 앞(+Z)에 맞춥니다.
        static Vector3 ToUnity(Vector3 v) => new Vector3(-v.x, v.y, -v.z);

        static Transform[] BuildBones(PmxFile pmx, Transform root)
        {
            // 다리의 보조 뼈(D본)처럼 다른 뼈를 똑같이 따라 하는 뼈는 원본 하나로 합칩니다.
            int count = pmx.bones.Length;
            var original = new int[count];
            for (int i = 0; i < count; i++)
            {
                PmxFile.Bone bone = pmx.bones[i];
                bool copy = bone.rotationSource >= 0 && Mathf.Approximately(bone.rotationRate, 1f)
                    && (bone.position - pmx.bones[bone.rotationSource].position).sqrMagnitude < 1e-4f;
                original[i] = copy ? bone.rotationSource : i;
            }

            var bones = new Transform[count];
            for (int i = 0; i < count; i++)
                if (original[i] == i)
                    bones[i] = new GameObject(pmx.bones[i].name).transform;
            for (int i = 0; i < count; i++)
                if (original[i] != i)
                    bones[i] = bones[original[i]];
            for (int i = 0; i < count; i++)
            {
                if (original[i] != i)
                    continue;
                int parent = pmx.bones[i].parent;
                Vector3 offset = pmx.bones[i].position;
                if (parent >= 0)
                    offset -= pmx.bones[original[parent]].position;
                bones[i].SetParent(parent >= 0 ? bones[parent] : root, false);
                bones[i].localPosition = ToUnity(offset) * MetersPerUnit;
            }
            return bones;
        }

        static Mesh BuildMesh(PmxFile pmx, Transform[] bones, out List<PmxFile.Material> used)
        {
            int count = pmx.vertices.Length;
            var positions = new Vector3[count];
            var normals = new Vector3[count];
            var uvs = new Vector2[count];
            var weights = new BoneWeight[count];
            for (int i = 0; i < count; i++)
            {
                PmxFile.Vertex v = pmx.vertices[i];
                positions[i] = ToUnity(v.position) * MetersPerUnit;
                normals[i] = ToUnity(v.normal);
                uvs[i] = new Vector2(v.uv.x, 1f - v.uv.y);
                float sum = v.weight0 + v.weight1 + v.weight2 + v.weight3;
                float scale = sum > 0f ? 1f / sum : 0f;
                weights[i] = new BoneWeight
                {
                    boneIndex0 = Mathf.Max(0, v.bone0), weight0 = sum > 0f ? v.weight0 * scale : 1f,
                    boneIndex1 = Mathf.Max(0, v.bone1), weight1 = v.weight1 * scale,
                    boneIndex2 = Mathf.Max(0, v.bone2), weight2 = v.weight2 * scale,
                    boneIndex3 = Mathf.Max(0, v.bone3), weight3 = v.weight3 * scale,
                };
            }

            var mesh = new Mesh { name = "Evernight", vertices = positions, normals = normals, uv = uvs };
            mesh.boneWeights = weights;
            mesh.bindposes = bones.Select(b => b.worldToLocalMatrix).ToArray();

            // 완전히 투명한 재질(표정용 볼터치 등)은 만들지 않습니다.
            used = new List<PmxFile.Material>();
            var groups = new List<int[]>();
            int start = 0;
            foreach (PmxFile.Material material in pmx.materials)
            {
                if (material.diffuse.a > 0.01f && material.indexCount > 0)
                {
                    used.Add(material);
                    groups.Add(pmx.indices.Skip(start).Take(material.indexCount).ToArray());
                }
                start += material.indexCount;
            }
            mesh.subMeshCount = groups.Count;
            for (int i = 0; i < groups.Count; i++)
                mesh.SetTriangles(groups[i], i, false);
            mesh.RecalculateBounds();
            return mesh;
        }

        static Mesh SaveMesh(Mesh mesh)
        {
            string path = Folder + "/Evernight Mesh.asset";
            mesh.name = "Evernight Mesh";
            var existing = AssetDatabase.LoadAssetAtPath<Mesh>(path);
            if (existing == null)
            {
                AssetDatabase.CreateAsset(mesh, path);
                return mesh;
            }
            EditorUtility.CopySerialized(mesh, existing);
            return existing;
        }

        static Material BuildMaterial(PmxFile pmx, PmxFile.Material source, int order)
        {
            string folder = Folder + "/Materials";
            if (!AssetDatabase.IsValidFolder(folder))
                AssetDatabase.CreateFolder(Folder, "Materials");
            string path = $"{folder}/{order:00} {source.name.Replace('/', '_')}.mat";
            var material = AssetDatabase.LoadAssetAtPath<Material>(path);
            if (material == null)
            {
                material = new Material(Shader.Find(ShaderName));
                AssetDatabase.CreateAsset(material, path);
            }

            if (source.texture >= 0)
                material.SetTexture("_BaseMap", AssetDatabase.LoadAssetAtPath<Texture2D>(
                    $"{Folder}/Source/{pmx.textures[source.texture]}"));
            material.SetColor("_BaseColor", source.diffuse);
            material.SetFloat("_Cull", (float)(source.DoubleSided ? CullMode.Off : CullMode.Back));
            bool transparent = source.diffuse.a < 0.99f || source.name.Contains("Sheer");
            material.SetFloat("_Cutoff", transparent ? 0.01f : 0.5f);
            material.SetFloat("_SrcBlend", (float)(transparent ? BlendMode.SrcAlpha : BlendMode.One));
            material.SetFloat("_DstBlend", (float)(transparent ? BlendMode.OneMinusSrcAlpha : BlendMode.Zero));
            material.SetFloat("_ZWrite", transparent ? 0f : 1f);
            material.renderQueue = (int)(transparent ? RenderQueue.Transparent : RenderQueue.AlphaTest);
            material.SetShaderPassEnabled("ShadowCaster", !transparent);
            EditorUtility.SetDirty(material);
            return material;
        }

        static void AddMotion(GameObject root)
        {
            Dictionary<string, Transform> bones = Bones(root);
            CharacterMotion.Side Side(string side) => new CharacterMotion.Side
            {
                arm = bones["Arm." + side], elbow = bones["Elbow." + side], wrist = bones["Wrist." + side],
                leg = bones["Leg." + side], knee = bones["Knee." + side], ankle = bones["Ankle." + side],
            };
            var motion = root.AddComponent<CharacterMotion>();
            motion.center = bones["Center"];
            motion.upperBody = bones["Upper Body"];
            motion.chest = bones["Upper Body 2"];
            motion.neck = bones["Neck"];
            motion.head = bones["Head"];
            motion.left = Side("L");
            motion.right = Side("R");
        }

        static void AddSprings(GameObject root)
        {
            var chain = new List<Transform>();
            var tails = new List<Vector3>();
            // GetComponentsInChildren은 부모를 자식보다 먼저 돌려줍니다.
            foreach (Transform bone in root.GetComponentsInChildren<Transform>())
            {
                if (!SwayingBones.Any(bone.name.StartsWith))
                    continue;
                Vector3 tail = bone.childCount > 0 ? bone.GetChild(0).localPosition : bone.localPosition;
                if (tail.magnitude < 0.005f)
                    continue;
                chain.Add(bone);
                tails.Add(tail);
            }

            Dictionary<string, Transform> bones = Bones(root);
            SpringBones.Capsule Capsule(string from, string to, float radius) =>
                new SpringBones.Capsule { from = bones[from], to = bones[to], radius = radius };
            var springs = root.AddComponent<SpringBones>();
            springs.bones = chain.ToArray();
            springs.tails = tails.ToArray();
            springs.maxAngles = chain.Select(b => b.name.StartsWith("Skirt_") ? 14f : 32f).ToArray();
            springs.colliders = new[]
            {
                Capsule("Leg.L", "Knee.L", 0.085f), Capsule("Leg.R", "Knee.R", 0.085f),
                Capsule("Knee.L", "Ankle.L", 0.06f), Capsule("Knee.R", "Ankle.R", 0.06f),
                Capsule("Lower Body", "Upper Body 2", 0.09f),
            };
        }

        static Dictionary<string, Transform> Bones(GameObject root)
        {
            var result = new Dictionary<string, Transform>();
            foreach (Transform bone in root.GetComponentsInChildren<Transform>())
                result[bone.name] = bone;
            return result;
        }
    }
}
