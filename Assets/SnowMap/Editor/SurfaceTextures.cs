using System.IO;
using Unity.Burst;
using Unity.Collections;
using Unity.Jobs;
using Unity.Mathematics;
using UnityEditor;
using UnityEngine;

namespace SnowMap.EditorTools
{
    public enum Surface
    {
        Snow = 0,
        Mud = 1,
        Grass = 2,
        Rock = 3,
    }

    /// <summary>땅 표면 4종의 텍스처를 계산으로 만듭니다. 상하좌우로 이어 붙여도 경계가 없습니다.</summary>
    public static class SurfaceTextures
    {
        const int Size = 1024;
        const string Folder = "Assets/SnowMap/Materials/Surface";

        struct Recipe
        {
            public float tileMeters;
            public float bump;
        }

        static readonly Recipe[] Recipes =
        {
            new Recipe { tileMeters = 17f, bump = 7f },
            new Recipe { tileMeters = 11f, bump = 11f },
            new Recipe { tileMeters = 7f, bump = 5f },
            new Recipe { tileMeters = 29f, bump = 30f },
        };

        /// <summary>Surface 순서대로 TerrainLayer 4개. 이미 있으면 그대로 씁니다.</summary>
        public static TerrainLayer[] LoadOrCreateLayers()
        {
            if (!AssetDatabase.IsValidFolder(Folder))
                AssetDatabase.CreateFolder(Path.GetDirectoryName(Folder).Replace('\\', '/'), Path.GetFileName(Folder));

            var layers = new TerrainLayer[Recipes.Length];
            for (int i = 0; i < layers.Length; i++)
            {
                string path = $"{Folder}/{(Surface)i}.terrainlayer";
                layers[i] = AssetDatabase.LoadAssetAtPath<TerrainLayer>(path);
                if (layers[i] != null)
                    continue;
                layers[i] = CreateLayer((Surface)i);
                AssetDatabase.CreateAsset(layers[i], path);
            }
            return layers;
        }

        static TerrainLayer CreateLayer(Surface surface)
        {
            Recipe recipe = Recipes[(int)surface];
            using var height = new NativeArray<float>(Size * Size, Allocator.TempJob);
            using var color = new NativeArray<float4>(Size * Size, Allocator.TempJob);
            using var strokes = new NativeArray<float4>(
                surface == Surface.Grass ? DrawGrass() : new float4[Size * Size], Allocator.TempJob);
            new PatternJob { surface = surface, strokes = strokes, height = height, color = color }
                .Schedule(height.Length, 1024).Complete();

            var albedo = new Color[Size * Size];
            var normal = new Color[Size * Size];
            var mask = new Color[Size * Size];
            for (int i = 0; i < albedo.Length; i++)
            {
                int x = i % Size, y = i / Size;
                float left = height[y * Size + (x + Size - 1) % Size];
                float right = height[y * Size + (x + 1) % Size];
                float down = height[(y + Size - 1) % Size * Size + x];
                float up = height[(y + 1) % Size * Size + x];
                float3 n = math.normalize(new float3((left - right) * recipe.bump, (down - up) * recipe.bump, 1f));

                float4 c = color[i];
                albedo[i] = new Color(c.x, c.y, c.z, 1f);
                normal[i] = new Color(n.x * 0.5f + 0.5f, n.y * 0.5f + 0.5f, n.z * 0.5f + 0.5f, 1f);
                // 금속성, 주변 차폐, 높이(재질이 섞일 때 사용), 매끄러움
                float occlusion = math.lerp(0.55f, 1f, math.saturate(height[i] * 1.6f));
                mask[i] = new Color(0f, occlusion, math.saturate(height[i]), c.w);
            }

            return new TerrainLayer
            {
                diffuseTexture = Save($"{surface}_Color", albedo, TextureImporterType.Default, true),
                normalMapTexture = Save($"{surface}_Normal", normal, TextureImporterType.NormalMap, false),
                maskMapTexture = Save($"{surface}_Mask", mask, TextureImporterType.Default, false),
                tileSize = Vector2.one * recipe.tileMeters,
                normalScale = 1f,
            };
        }

        static Texture2D Save(string name, Color[] pixels, TextureImporterType type, bool sRgb)
        {
            string path = $"{Folder}/{name}.png";
            var texture = new Texture2D(Size, Size, TextureFormat.RGBA32, false);
            texture.SetPixels(pixels);
            File.WriteAllBytes(path, texture.EncodeToPNG());
            Object.DestroyImmediate(texture);

            AssetDatabase.ImportAsset(path);
            var importer = (TextureImporter)AssetImporter.GetAtPath(path);
            importer.textureType = type;
            importer.sRGBTexture = sRgb;
            importer.wrapMode = TextureWrapMode.Repeat;
            importer.anisoLevel = 8;
            importer.SaveAndReimport();
            return AssetDatabase.LoadAssetAtPath<Texture2D>(path);
        }

        // 가는 풀잎을 수만 개 겹쳐 그립니다. xyz는 색, w는 높이입니다.
        static float4[] DrawGrass()
        {
            var pixels = new float4[Size * Size];
            for (int i = 0; i < pixels.Length; i++)
                pixels[i] = new float4(0.035f, 0.032f, 0.022f, 0.05f);

            var random = new Unity.Mathematics.Random(41);
            const int count = 52000;
            for (int blade = 0; blade < count; blade++)
            {
                float layer = blade / (float)count;
                float2 p = random.NextFloat2(0f, Size);
                float angle = random.NextFloat(0f, math.PI * 2f);
                float bend = random.NextFloat(-0.035f, 0.035f);
                int length = random.NextInt(14, 44);

                // 대부분 소나무 잎 같은 짙은 초록이고, 일부는 말라 죽은 갈색입니다.
                float3 tint = math.lerp(new float3(0.105f, 0.16f, 0.08f), new float3(0.19f, 0.265f, 0.12f),
                    random.NextFloat());
                if (random.NextFloat() < 0.36f)
                    tint = math.lerp(new float3(0.27f, 0.225f, 0.11f), new float3(0.42f, 0.35f, 0.19f),
                        random.NextFloat());
                tint *= math.lerp(0.55f, 1.15f, layer);

                for (int s = 0; s < length; s++)
                {
                    float t = s / (float)length;
                    angle += bend;
                    p += new float2(math.cos(angle), math.sin(angle));
                    int width = t < 0.6f ? 2 : 1;
                    for (int w = 0; w < width; w++)
                    {
                        int x = ((int)p.x + w + Size * 4) % Size, y = ((int)p.y + Size * 4) % Size;
                        pixels[y * Size + x] = new float4(tint * (0.75f + 0.45f * t), math.lerp(0.15f, 0.85f, layer) + 0.12f * t);
                    }
                }
            }
            return pixels;
        }

        [BurstCompile(CompileSynchronously = true)]
        struct PatternJob : IJobParallelFor
        {
            public Surface surface;
            [ReadOnly] public NativeArray<float4> strokes;
            [WriteOnly] public NativeArray<float> height;
            /// <summary>xyz: 색(sRGB), w: 매끄러움</summary>
            [WriteOnly] public NativeArray<float4> color;

            public void Execute(int index)
            {
                float2 uv = new float2(index % Size, index / Size) / Size;
                float h;
                float4 c;
                switch (surface)
                {
                    case Surface.Snow: Snow(uv, out h, out c); break;
                    case Surface.Mud: Mud(uv, out h, out c); break;
                    case Surface.Grass: Grass(uv, strokes[index], out h, out c); break;
                    default: Rock(uv, out h, out c); break;
                }
                height[index] = h;
                color[index] = math.saturate(c);
            }

            // 바람에 쓸린 부드러운 결과 고운 알갱이
            static void Snow(float2 uv, out float h, out float4 c)
            {
                c = default;
                float2 bent = uv + 0.03f * new float2(Fbm(uv, 3, 2, 5f), Fbm(uv, 3, 2, 9f));
                float drift = Fbm(bent, new float2(3f, 9f), 3, 1f) * 0.5f + 0.5f;
                float soft = Fbm(uv, 6, 4, 3f) * 0.5f + 0.5f;
                float grain = Noise(uv, 220f, 7f) * 0.5f + 0.5f;
                h = 0.45f + 0.28f * (drift - 0.5f) + 0.3f * (soft - 0.5f) + 0.04f * grain;
                float shade = math.saturate(h * 1.1f + 0.12f);
                c.xyz = math.lerp(new float3(0.69f, 0.74f, 0.82f), new float3(0.88f, 0.9f, 0.93f), shade)
                        + (grain - 0.5f) * 0.025f;
                c.w = 0.22f + 0.12f * grain;
            }

            // 물기를 머금어 은은하게 윤이 나는 짙은 갈색 흙
            static void Mud(float2 uv, out float h, out float4 c)
            {
                c = default;
                float broad = Fbm(uv, 7, 5, 13f) * 0.5f + 0.5f;
                float lumps = Fbm(uv, 30, 4, 19f) * 0.5f + 0.5f;
                float fine = Fbm(uv, 110, 3, 17f) * 0.5f + 0.5f;
                float2 stone = Cells(uv + 0.004f * Fbm(uv, 40, 2, 23f), 54, 8f);
                float pebbles = math.smoothstep(0.7f, 0.82f, 1f - stone.x)
                    * math.smoothstep(0.1f, 0.4f, Noise(uv, 19f, 4f));
                h = math.saturate(broad * 0.4f + lumps * 0.38f + fine * 0.2f + pebbles * 0.12f);

                float wet = 1f - math.smoothstep(0.3f, 0.52f, h);
                float3 damp = new float3(0.135f, 0.105f, 0.077f);
                float3 drier = new float3(0.3f, 0.238f, 0.175f);
                c.xyz = math.lerp(damp, drier, math.saturate(h * 1.3f - 0.2f)) * (0.86f + 0.28f * fine);
                c.xyz = math.lerp(c.xyz, new float3(0.34f, 0.3f, 0.26f), pebbles * 0.7f);
                c.w = math.lerp(0.2f, 0.52f, wet) * (1f - 0.5f * pebbles);
            }

            static void Grass(float2 uv, float4 stroke, out float h, out float4 c)
            {
                c = default;
                float patch = Fbm(uv, 4, 3, 21f) * 0.5f + 0.5f;
                h = math.saturate(stroke.w * 0.75f + patch * 0.25f);
                c.xyz = stroke.xyz * (0.9f + 0.2f * patch);
                c.w = 0.24f;
            }

            // 층이 지고 거칠게 깨진 짙은 회갈색 바위
            static void Rock(float2 uv, out float h, out float4 c)
            {
                c = default;
                float2 bent = uv + 0.05f * new float2(Fbm(uv, 3, 4, 31f), Fbm(uv, 3, 4, 37f));
                float ridges = 1f - math.abs(Fbm(bent, new float2(4f, 9f), 5, 41f));
                float strata = 1f - math.abs(Fbm(bent, new float2(3f, 26f), 4, 43f));
                float rough = Fbm(uv, 36, 5, 47f) * 0.5f + 0.5f;
                float crevice = math.smoothstep(0.02f, 0.16f, math.abs(Fbm(bent, new float2(5f, 7f), 4, 59f)));
                h = math.saturate((ridges * 0.36f + strata * 0.3f + rough * 0.4f - 0.1f) * math.lerp(0.55f, 1f, crevice));
                float3 dark = new float3(0.15f, 0.138f, 0.128f);
                float3 light = new float3(0.46f, 0.43f, 0.395f);
                c.xyz = math.lerp(dark, light, math.smoothstep(0.2f, 0.95f, h));
                c.xyz *= math.lerp(new float3(1f), new float3(1.08f, 0.98f, 0.87f), math.saturate(Fbm(uv, 6, 3, 53f) + 0.3f));
                c.w = math.lerp(0.3f, 0.14f, h);
            }

            static float Fbm(float2 uv, float2 frequency, int octaves, float seed)
            {
                float sum = 0f, amplitude = 1f, total = 0f;
                for (int i = 0; i < octaves; i++)
                {
                    sum += amplitude * noise.pnoise(uv * frequency + seed * 1.37f, frequency);
                    total += amplitude;
                    amplitude *= 0.5f;
                    frequency *= 2f;
                }
                return math.clamp(sum / total * 1.7f, -1f, 1f);
            }

            static float Noise(float2 uv, float frequency, float seed) =>
                math.clamp(noise.pnoise(uv * frequency + seed * 1.37f, new float2(frequency)) * 1.6f, -1f, 1f);

            // 가장 가까운 점과 두 번째로 가까운 점까지의 거리
            static float2 Cells(float2 uv, int count, float seed)
            {
                float2 p = uv * count;
                int2 cell = (int2)math.floor(p);
                float2 best = new float2(9f);
                for (int y = -1; y <= 1; y++)
                for (int x = -1; x <= 1; x++)
                {
                    int2 c = cell + new int2(x, y);
                    int2 wrapped = (c % count + count) % count;
                    float2 random = Unity.Mathematics.Random.CreateFromIndex(
                        (uint)(wrapped.x + wrapped.y * count + (int)seed * 7919)).NextFloat2();
                    float d = math.distance(p, c + random);
                    if (d < best.x)
                        best = new float2(d, best.x);
                    else if (d < best.y)
                        best.y = d;
                }
                return best;
            }
        }
    }
}
