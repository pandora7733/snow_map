using System;
using System.Linq;
using Unity.Burst;
using Unity.Collections;
using Unity.Jobs;
using Unity.Mathematics;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace SnowMap.EditorTools
{
    /// <summary>
    /// 메뉴 Tools > Snow Map > 3. 표면 칠하기.
    /// 남쪽은 젖은 흙과 잔디, 북쪽과 높은 산은 눈, 협곡은 흙과 바위 위주로 칠합니다.
    /// 지형의 높이는 바꾸지 않습니다.
    /// </summary>
    public static class SurfacePainter
    {
        const int Resolution = 512;
        const string MaterialPath = "Assets/SnowMap/Materials/Surface/Terrain Surface.mat";

        // 타일 경계에서도 경사를 정확히 재기 위해 맵 전체의 높이를 하나로 모읍니다.
        const int TileSteps = IslandTerrainGenerator.HeightmapResolution - 1;
        const int MapWidth = TileSteps * IslandTerrainGenerator.TilesX + 1;
        const int MapLength = TileSteps * IslandTerrainGenerator.TilesZ + 1;

        [MenuItem("Tools/Snow Map/3. 표면 칠하기")]
        static void PaintFromMenu()
        {
            if (EditorApplication.isPlayingOrWillChangePlaymode)
            {
                EditorUtility.DisplayDialog("표면 칠하기", "Play 모드를 끈 뒤 다시 실행해 주세요.", "확인");
                return;
            }
            if (SceneManager.GetActiveScene().path != IslandTerrainGenerator.ScenePath
                || IslandTerrainGenerator.FindTile(0, 0) == null)
            {
                EditorUtility.DisplayDialog("표면 칠하기",
                    "Assets/SnowMap/Scenes/SnowMap 씬을 열고, 지형을 먼저 생성해 주세요.", "확인");
                return;
            }
            if (IsPainted() && !EditorUtility.DisplayDialog("표면 다시 칠하기",
                    "손으로 칠한 색이 있다면 모두 덮어씁니다. 지형의 높이는 바뀌지 않습니다.", "다시 칠하기", "취소"))
                return;

            MapLayout layout = MapLayout.Load();
            if (layout == null)
                layout = IslandTerrainGenerator.RebuildLayout(IslandSettings.Default);
            Paint(layout);
            EditorSceneManager.MarkSceneDirty(SceneManager.GetActiveScene());
            AssetDatabase.SaveAssets();
            Debug.Log("표면 칠하기 완료. Ctrl+S로 씬을 저장하세요.");
        }

        public static bool IsPainted()
        {
            Terrain tile = IslandTerrainGenerator.FindTile(0, 0);
            return tile != null && tile.terrainData.terrainLayers.Length == Enum.GetValues(typeof(Surface)).Length;
        }

        public static void Paint(MapLayout layout)
        {
            EditorUtility.DisplayProgressBar("표면 칠하기", "재질 준비", 0f);
            TerrainLayer[] layers = SurfaceTextures.LoadOrCreateLayers();
            Material material = LoadOrCreateMaterial();
            var job = new PaintJob
            {
                heights = new NativeArray<float>(MapWidth * MapLength, Allocator.Persistent),
                sites = new NativeArray<SiteData>(layout.sites, Allocator.Persistent),
                craters = new NativeArray<float3>(layout.craters, Allocator.Persistent),
                canyon = new NativeArray<float2>(IslandLayout.Canyon, Allocator.Persistent),
                weights = new NativeArray<float4>(Resolution * Resolution, Allocator.Persistent),
                metersPerSample = IslandTerrainGenerator.TileSize / TileSteps,
            };
            RoadSegment[] segments = layout.RoadSegments();
            try
            {
                ForEachTile((terrain, x, z) => ReadHeights(terrain.terrainData, x, z, job.heights));
                ForEachTile((terrain, x, z) =>
                {
                    EditorUtility.DisplayProgressBar("표면 칠하기", terrain.name,
                        (z * IslandTerrainGenerator.TilesX + x) / 20f);
                    PaintTile(terrain, x, z, job, segments, layers);
                    terrain.materialTemplate = material;
                });
            }
            finally
            {
                job.heights.Dispose();
                job.sites.Dispose();
                job.craters.Dispose();
                job.canyon.Dispose();
                job.weights.Dispose();
                EditorUtility.ClearProgressBar();
            }
        }

        static void ForEachTile(Action<Terrain, int, int> action)
        {
            for (int z = 0; z < IslandTerrainGenerator.TilesZ; z++)
            for (int x = 0; x < IslandTerrainGenerator.TilesX; x++)
            {
                Terrain terrain = IslandTerrainGenerator.FindTile(x, z);
                if (terrain == null)
                    throw new InvalidOperationException($"지형 타일 Terrain_{x}_{z}이 없습니다. 지형을 다시 생성해 주세요.");
                action(terrain, x, z);
            }
        }

        static void ReadHeights(TerrainData data, int tileX, int tileZ, NativeArray<float> heights)
        {
            float[,] source = data.GetHeights(0, 0, TileSteps + 1, TileSteps + 1);
            for (int row = 0; row <= TileSteps; row++)
            for (int column = 0; column <= TileSteps; column++)
                heights[(tileZ * TileSteps + row) * MapWidth + tileX * TileSteps + column] =
                    source[row, column] * data.size.y;
        }

        static void PaintTile(Terrain terrain, int x, int z, PaintJob job, RoadSegment[] segments,
            TerrainLayer[] layers)
        {
            const float size = IslandTerrainGenerator.TileSize;
            var origin = new float2(x - IslandTerrainGenerator.TilesX * 0.5f,
                z - IslandTerrainGenerator.TilesZ * 0.5f) * size;
            RoadSegment[] near = segments.Where(s =>
                math.all(math.max(s.a.xy, s.b.xy) > origin - PaintJob.RoadReach) &&
                math.all(math.min(s.a.xy, s.b.xy) < origin + size + PaintJob.RoadReach)).ToArray();

            using (var roads = new NativeArray<RoadSegment>(near, Allocator.TempJob))
            {
                job.roads = roads;
                job.tileOrigin = origin;
                job.Schedule(job.weights.Length, 512).Complete();
            }

            var map = new float[Resolution, Resolution, layers.Length];
            for (int row = 0; row < Resolution; row++)
            for (int column = 0; column < Resolution; column++)
            for (int layer = 0; layer < layers.Length; layer++)
                map[row, column, layer] = job.weights[row * Resolution + column][layer];

            TerrainData data = terrain.terrainData;
            data.terrainLayers = layers;
            if (data.alphamapResolution != Resolution)
                data.alphamapResolution = Resolution;
            data.SetAlphamaps(0, 0, map);
            EditorUtility.SetDirty(data);
        }

        static Material LoadOrCreateMaterial()
        {
            var material = AssetDatabase.LoadAssetAtPath<Material>(MaterialPath);
            if (material != null)
                return material;
            material = new Material(Shader.Find("Universal Render Pipeline/Terrain/Lit"));
            // 재질이 섞이는 곳에서 흙의 튀어나온 부분 사이로 눈이 쌓인 것처럼 보이게 합니다.
            material.SetFloat("_EnableHeightBlend", 1f);
            material.SetFloat("_HeightTransition", 0.18f);
            material.EnableKeyword("_TERRAIN_BLEND_HEIGHT");
            material.SetFloat("_EnableInstancedPerPixelNormal", 1f);
            material.EnableKeyword("_TERRAIN_INSTANCED_PERPIXEL_NORMAL");
            AssetDatabase.CreateAsset(material, MaterialPath);
            return material;
        }

        [BurstCompile(CompileSynchronously = true)]
        struct PaintJob : IJobParallelFor
        {
            public const float RoadReach = 20f;

            [ReadOnly] public NativeArray<float> heights;
            [ReadOnly] public NativeArray<SiteData> sites;
            [ReadOnly] public NativeArray<float3> craters;
            [ReadOnly] public NativeArray<float2> canyon;
            [ReadOnly] public NativeArray<RoadSegment> roads;
            /// <summary>Surface 순서: 눈, 흙, 잔디, 바위</summary>
            [WriteOnly] public NativeArray<float4> weights;
            public float2 tileOrigin;
            public float metersPerSample;

            public void Execute(int index)
            {
                float2 p = tileOrigin + new float2(index % Resolution, index / Resolution)
                    * (IslandTerrainGenerator.TileSize / (Resolution - 1));
                float height = Height(p);
                float slope = math.degrees(math.atan(math.length(new float2(
                    Height(p + new float2(2f, 0f)) - Height(p - new float2(2f, 0f)),
                    Height(p + new float2(0f, 2f)) - Height(p - new float2(0f, 2f)))) / 4f));
                // 움푹한 곳은 양수: 눈이 고입니다. 튀어나온 곳은 음수: 바람에 눈이 날아갑니다.
                float hollow = (Height(p + new float2(14f, 0f)) + Height(p - new float2(14f, 0f))
                    + Height(p + new float2(0f, 14f)) + Height(p - new float2(0f, 14f))) * 0.25f - height;

                float large = Fbm(p, 1f / 420f, 4, 3f);
                float medium = Fbm(p, 1f / 70f, 4, 7f);
                float small = Fbm(p, 1f / 14f, 3, 11f);

                // 남쪽(0)에서 북쪽(1)으로 갈수록 눈이 늘어납니다.
                float north = math.saturate((p.y + 2400f) / 4800f);
                float mountain = math.smoothstep(125f, 230f, height + large * 25f);
                float cover = math.lerp(0.1f, 0.97f, math.smoothstep(0f, 0.92f, north));
                cover = math.lerp(cover, 1.25f, mountain);
                cover += math.clamp(hollow * 0.09f, -0.18f, 0.22f);
                cover -= math.smoothstep(24f, 44f, slope) * math.lerp(0.5f, 0.28f, mountain);
                // 눈이 없는 땅은 잔디와 젖은 흙이 얼룩덜룩하게 섞입니다.
                float grass = Patch(0.56f, medium * 0.55f + large * 0.2f - small * 0.25f, 0.14f);
                grass *= 1f - math.smoothstep(20f, 33f, slope);
                grass *= math.smoothstep(54f, 60f, height + small * 2f); // 바닷가는 젖은 흙
                float rock = math.smoothstep(math.lerp(31f, 44f, mountain), math.lerp(43f, 60f, mountain),
                    slope + medium * 7f);
                float4 ground = Ground(grass, rock);

                // 협곡: 흙과 바위가 드러나고 눈은 턱과 구석에만 조금 쌓입니다.
                float canyonDistance = IslandHeightJob.PolygonDistance(p, canyon, new int2(0, canyon.Length));
                float inCanyon = 1f - math.smoothstep(-25f, 110f, canyonDistance + medium * 45f + large * 70f);
                float canyonRock = math.saturate(math.smoothstep(13f, 27f, slope + medium * 6f)
                    + 0.75f * Patch(0.36f, small * 0.5f - medium * 0.5f, 0.12f));
                ground = math.lerp(ground, Ground(0f, canyonRock), inCanyon);
                float canyonCover = 0.3f + math.clamp(hollow * 0.05f, -0.1f, 0.16f)
                    - math.smoothstep(30f, 48f, slope) * 0.2f + north * 0.08f;
                float snow = Patch(math.lerp(cover, canyonCover, inCanyon),
                    large * 0.25f + medium * 0.5f + small * 0.25f, 0.16f);

                // 폭발 구덩이: 안쪽은 눈이 녹고 흙과 돌이 드러납니다.
                for (int i = 0; i < craters.Length; i++)
                {
                    float t = math.distance(p, craters[i].xy) / craters[i].z + medium * 0.12f;
                    float burnt = 1f - math.smoothstep(0.75f, 1.25f, t);
                    ground = math.lerp(ground, Ground(0f, 0.45f + 0.35f * small), burnt);
                    snow *= 1f - 0.85f * burnt;
                }

                // 거점 부지: 사람이 다닌 듯 군데군데 흙이 드러납니다.
                for (int i = 0; i < sites.Length; i++)
                {
                    float inside = 1f - math.smoothstep(-14f, 6f, sites[i].Distance(p) + medium * 8f);
                    ground = math.lerp(ground, Ground(0f, 0.12f), inside);
                    snow = math.lerp(snow, math.min(snow, Patch(math.lerp(0.5f, 0.68f, mountain),
                        medium * 0.6f + small * 0.4f, 0.16f)), inside);
                }

                // 길: 차가 다져 놓은 흙길. 산 위에서는 가운데에 눈이 조금 남습니다.
                float road = RoadDistance(p);
                float onRoad = 1f - math.smoothstep(4.5f, 8.5f, road + small * 1.6f);
                ground = math.lerp(ground, Ground(0f, 0.08f), onRoad);
                snow = math.lerp(snow, math.min(snow, Patch(math.lerp(0.08f, 0.3f, mountain), small, 0.2f)), onRoad);

                float4 result = math.lerp(ground, new float4(1f, 0f, 0f, 0f), math.saturate(snow));
                weights[index] = result / math.csum(result);
            }

            static float4 Ground(float grass, float rock)
            {
                rock = math.saturate(rock);
                return new float4(0f, (1f - rock) * (1f - grass), (1f - rock) * grass, rock);
            }

            // amount만큼의 넓이를 덮는 얼룩. pattern은 -1~1입니다.
            static float Patch(float amount, float pattern, float softness) =>
                math.smoothstep(-softness, softness, amount - 0.5f + pattern * 0.5f);

            float RoadDistance(float2 p)
            {
                float best = RoadReach * RoadReach;
                for (int i = 0; i < roads.Length; i++)
                {
                    float2 ab = roads[i].b.xy - roads[i].a.xy;
                    float t = math.saturate(math.dot(p - roads[i].a.xy, ab) / math.lengthsq(ab));
                    best = math.min(best, math.lengthsq(p - roads[i].a.xy - ab * t));
                }
                return math.sqrt(best);
            }

            float Height(float2 p)
            {
                float2 g = (p + new float2(IslandTerrainGenerator.TilesX, IslandTerrainGenerator.TilesZ)
                    * IslandTerrainGenerator.TileSize * 0.5f) / metersPerSample;
                g = math.clamp(g, 0f, new float2(MapWidth - 1.01f, MapLength - 1.01f));
                int2 c = (int2)g;
                float2 t = g - c;
                int i = c.y * MapWidth + c.x;
                return math.lerp(math.lerp(heights[i], heights[i + 1], t.x),
                    math.lerp(heights[i + MapWidth], heights[i + MapWidth + 1], t.x), t.y);
            }

            static float Fbm(float2 p, float frequency, int octaves, float seed)
            {
                float sum = 0f, amplitude = 1f, total = 0f;
                float2 q = p * frequency + seed * 31.7f;
                for (int i = 0; i < octaves; i++)
                {
                    sum += noise.snoise(q) * amplitude;
                    total += amplitude;
                    amplitude *= 0.5f;
                    q = q * 2.03f + 19.7f;
                }
                return math.clamp(sum / total * 1.4f, -1f, 1f);
            }
        }
    }
}
