using System;
using System.Collections.Generic;
using System.IO;
using Unity.Collections;
using Unity.Jobs;
using Unity.Mathematics;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.SceneManagement;

namespace SnowMap.EditorTools
{
    /// <summary>1km x 1km Terrain 20개로 4km x 5km 맵을 만듭니다.</summary>
    public static class IslandTerrainGenerator
    {
        public const string ScenePath = Root + "/Scenes/SnowMap.unity";
        public const int TilesX = 4;
        public const int TilesZ = 5;
        public const float TileSize = 1000f;
        public const float MaxHeight = 800f;
        public const int HeightmapResolution = 1025;

        const string Root = "Assets/SnowMap";
        const string TerrainFolder = Root + "/Terrain";
        const string MaterialFolder = Root + "/Materials";
        const string TerrainRootName = "Island Terrain";
        const string SeaName = "Sea";
        public const string MarkerRootName = "Base Sites";

        /// <summary>맵 씬을 열고 지형을 생성합니다. 이미 있으면 높이만 덮어씁니다.</summary>
        /// <returns>완료하면 true, 사용자가 취소하면 false</returns>
        public static bool Generate(IslandSettings settings)
        {
            if (EditorApplication.isPlayingOrWillChangePlaymode)
                throw new InvalidOperationException("Play 모드를 끈 뒤 다시 실행해 주세요.");
            if (!OpenMapScene())
                return false;

            EnsureFolder(TerrainFolder);
            EnsureFolder(MaterialFolder);

            GameObject root = FindRoot(TerrainRootName) ?? new GameObject(TerrainRootName);
            TerrainLayer snow = LoadOrCreateSnowLayer();
            IslandHeightJob job = CreateJob(settings);
            try
            {
                EditorUtility.DisplayProgressBar("섬 지형 생성", "거점 부지와 산길 계산", 0f);
                List<float3[]> roads = PlanSitesAndRoads(ref job);
                for (int z = 0; z < TilesZ; z++)
                for (int x = 0; x < TilesX; x++)
                {
                    int done = z * TilesX + x;
                    if (EditorUtility.DisplayCancelableProgressBar("섬 지형 생성",
                            $"타일 {done + 1} / {TilesX * TilesZ}", (float)done / (TilesX * TilesZ)))
                    {
                        Debug.LogWarning("지형 생성을 중간에 취소했습니다. 다시 실행하면 전체가 새로 생성됩니다.");
                        return false;
                    }
                    BuildTile(root.transform, x, z, job, roads, snow);
                }

                MapLayout layout = MapLayout.Save(job.sites.ToArray(), roads, job.craters.ToArray());
                // 표면을 칠한 적이 있으면 새 지형에 맞춰 다시 칠합니다.
                if (SurfacePainter.IsPainted())
                    SurfacePainter.Paint(layout);

                BuildSea();
                BuildMarkers(job.sites, roads);
                Terrain.SetConnectivityDirty();
                ExplorerPlayerMenu.RefreshAfterTerrainChange();
                EditorSceneManager.MarkSceneDirty(root.scene);
                AssetDatabase.SaveAssets();
                EditorSceneManager.SaveScene(root.scene);
            }
            finally
            {
                job.Dispose();
                EditorUtility.ClearProgressBar();
            }

            Debug.Log($"섬 지형 생성 완료: 타일 {TilesX * TilesZ}개, 씬 {ScenePath}");
            return true;
        }

        /// <summary>지형은 그대로 두고 거점, 산길, 구덩이의 위치만 다시 계산해 저장합니다.</summary>
        public static MapLayout RebuildLayout(IslandSettings settings)
        {
            IslandHeightJob job = CreateJob(settings);
            try
            {
                List<float3[]> roads = PlanSitesAndRoads(ref job);
                return MapLayout.Save(job.sites.ToArray(), roads, job.craters.ToArray());
            }
            finally
            {
                job.Dispose();
            }
        }

        /// <summary>현재 씬의 지형 타일. 없으면 null</summary>
        public static Terrain FindTile(int x, int z)
        {
            GameObject root = FindRoot(TerrainRootName);
            Transform tile = root != null ? root.transform.Find($"Terrain_{x}_{z}") : null;
            return tile != null ? tile.GetComponent<Terrain>() : null;
        }

        static void BuildTile(Transform root, int x, int z, IslandHeightJob job,
            List<float3[]> roads, TerrainLayer snow)
        {
            string name = $"Terrain_{x}_{z}";
            string dataPath = $"{TerrainFolder}/{name}.asset";
            var data = AssetDatabase.LoadAssetAtPath<TerrainData>(dataPath);
            if (data == null)
            {
                data = new TerrainData { name = name, heightmapResolution = HeightmapResolution };
                AssetDatabase.CreateAsset(data, dataPath);
            }
            // 해상도를 바꾸면 크기가 초기화되므로 크기는 항상 나중에 정합니다.
            if (data.heightmapResolution != HeightmapResolution)
                data.heightmapResolution = HeightmapResolution;
            data.size = new Vector3(TileSize, MaxHeight, TileSize);
            if (data.terrainLayers.Length == 0)
                data.terrainLayers = new[] { snow };

            job.firstSample = new int2(x, z) * (HeightmapResolution - 1);
            // 이 타일에 닿는 길만 넘겨 계산량을 줄입니다.
            float2 tileMin = job.worldMin + new float2(x, z) * TileSize;
            using (var nearby = new NativeArray<RoadSegment>(
                       SegmentsNear(roads, tileMin, tileMin + TileSize), Allocator.TempJob))
            {
                job.roads = nearby;
                job.Schedule(job.heights.Length, 1024).Complete();
            }

            var managed = new float[HeightmapResolution, HeightmapResolution];
            for (int row = 0; row < HeightmapResolution; row++)
            for (int column = 0; column < HeightmapResolution; column++)
                managed[row, column] = job.heights[row * HeightmapResolution + column];
            data.SetHeights(0, 0, managed);
            EditorUtility.SetDirty(data);

            Transform existing = root.Find(name);
            GameObject tile = existing != null ? existing.gameObject : Terrain.CreateTerrainGameObject(data);
            tile.name = name;
            tile.transform.SetParent(root, false);
            tile.transform.position = new Vector3(
                (x - TilesX * 0.5f) * TileSize, 0f, (z - TilesZ * 0.5f) * TileSize);

            var terrain = tile.GetComponent<Terrain>();
            terrain.terrainData = data;
            tile.GetComponent<TerrainCollider>().terrainData = data;
            terrain.allowAutoConnect = true;
            terrain.drawInstanced = true;
            terrain.heightmapPixelError = 5f;
            terrain.basemapDistance = 1500f;
            if (terrain.materialTemplate == null && GraphicsSettings.currentRenderPipeline != null)
                terrain.materialTemplate = GraphicsSettings.currentRenderPipeline.defaultTerrainMaterial;
        }

        static IslandHeightJob CreateJob(IslandSettings settings)
        {
            var random = Unity.Mathematics.Random.CreateFromIndex((uint)settings.seed);
            var points = new NativeArray<float2>(IslandLayout.Islands(out int2[] ranges), Allocator.Persistent);
            var islandRanges = new NativeArray<int2>(ranges, Allocator.Persistent);
            var canyon = new NativeArray<float2>(IslandLayout.Canyon, Allocator.Persistent);
            return new IslandHeightJob
            {
                settings = settings,
                resolution = HeightmapResolution,
                worldMin = new float2(TilesX, TilesZ) * TileSize * -0.5f,
                sampleSpacing = TileSize / (HeightmapResolution - 1),
                maxHeight = MaxHeight,
                seedOffset = random.NextFloat2(-500f, 500f),
                islandPoints = points,
                islandRanges = islandRanges,
                canyon = canyon,
                canyonPass = new NativeArray<float2>(IslandLayout.CanyonPass, Allocator.Persistent),
                craters = new NativeArray<float3>(
                    PlaceCraters(settings, points, islandRanges, canyon, ref random), Allocator.Persistent),
                sites = new NativeArray<SiteData>(IslandLayout.Sites(settings), Allocator.Persistent),
                roads = new NativeArray<RoadSegment>(0, Allocator.Persistent),
                heights = new NativeArray<float>(
                    HeightmapResolution * HeightmapResolution, Allocator.Persistent),
            };
        }

        // 해안, 협곡, 산, 다른 구덩이와 겹치지 않는 평지에만 구덩이를 놓습니다.
        static float3[] PlaceCraters(IslandSettings settings, NativeArray<float2> points,
            NativeArray<int2> ranges, NativeArray<float2> canyon, ref Unity.Mathematics.Random random)
        {
            var craters = new List<float3>();
            float2 half = new float2(TilesX, TilesZ) * TileSize * 0.5f;
            for (int attempt = 0; attempt < 4000 && craters.Count < settings.craterCount; attempt++)
            {
                float2 p = random.NextFloat2(-half, half);
                float radius = math.lerp(28f, 95f, math.pow(random.NextFloat(), 2f));

                float coast = float.MaxValue;
                foreach (int2 range in ranges)
                    coast = math.min(coast, IslandHeightJob.PolygonDistance(p, points, range));
                bool blocked = -coast < radius * 1.7f + 60f
                    || IslandHeightJob.PolygonDistance(p, canyon, new int2(0, canyon.Length)) < radius * 1.7f + 40f
                    || math.distance(p, settings.bigMountainPosition) < settings.bigMountainRadius * 0.8f
                    || math.distance(p, settings.smallMountainPosition) < settings.smallMountainRadius * 0.8f;
                foreach (SiteData site in IslandLayout.Sites(settings))
                    blocked |= site.Distance(p) < site.blend + radius * 1.7f;
                foreach (float3 other in craters)
                    blocked |= math.distance(p, other.xy) < (radius + other.z) * 1.7f;
                if (!blocked)
                    craters.Add(new float3(p, radius));
            }
            return craters.ToArray();
        }

        // 부지 높이를 원래 땅의 평균으로 정하고, 그 지형 위에서 산길을 찾습니다.
        static List<float3[]> PlanSitesAndRoads(ref IslandHeightJob job)
        {
            SiteData[] sites = job.sites.ToArray();
            job.sites.Dispose();
            job.sites = new NativeArray<SiteData>(0, Allocator.Persistent);
            float[] ground = SampleGrid(job);
            for (int s = 0; s < sites.Length; s++)
            {
                float sum = 0f;
                int count = 0;
                for (int i = 0; i < ground.Length; i++)
                {
                    float2 p = RoadPlanner.GridMin + RoadPlanner.GridSpacing
                        * new float2(i % RoadPlanner.GridResolution, i / RoadPlanner.GridResolution);
                    if (sites[s].Distance(p) > 0f)
                        continue;
                    sum += ground[i];
                    count++;
                }
                if (count == 0 || sum / count < IslandHeightJob.SeaLevel + 5f)
                    throw new InvalidOperationException(
                        $"'{IslandLayout.SiteNames[s]}' 자리가 바다입니다. 산의 위치를 육지로 옮겨 주세요.");
                sites[s].height = sum / count;
            }
            job.sites.Dispose();
            job.sites = new NativeArray<SiteData>(sites, Allocator.Persistent);

            var planner = new RoadPlanner(SampleGrid(job), sites);
            return new List<float3[]>
            {
                planner.Plan(sites[1].center, sites[0].center,
                    job.settings.bigMountainPosition, job.settings.bigMountainRadius),
                planner.Plan(sites[2].center, IslandLayout.SouthRoadEnd,
                    job.settings.smallMountainPosition, job.settings.smallMountainRadius),
            };
        }

        static float[] SampleGrid(IslandHeightJob job)
        {
            const int size = RoadPlanner.GridResolution;
            using var heights = new NativeArray<float>(size * size, Allocator.TempJob);
            job.resolution = size;
            job.firstSample = int2.zero;
            job.worldMin = RoadPlanner.GridMin;
            job.sampleSpacing = RoadPlanner.GridSpacing;
            job.heights = heights;
            job.Schedule(heights.Length, 256).Complete();
            float[] result = heights.ToArray();
            for (int i = 0; i < result.Length; i++)
                result[i] *= MaxHeight;
            return result;
        }

        static RoadSegment[] SegmentsNear(List<float3[]> roads, float2 min, float2 max)
        {
            var result = new List<RoadSegment>();
            foreach (float3[] road in roads)
                for (int i = 1; i < road.Length; i++)
                {
                    float2 low = math.min(road[i - 1].xy, road[i].xy) - IslandHeightJob.RoadReach;
                    float2 high = math.max(road[i - 1].xy, road[i].xy) + IslandHeightJob.RoadReach;
                    if (math.all(high >= min) && math.all(low <= max))
                        result.Add(new RoadSegment { a = road[i - 1], b = road[i] });
                }
            return result.ToArray();
        }

        // 건물을 짓기 전까지 부지와 길을 알아볼 수 있게 하는 임시 표시 기둥
        static void BuildMarkers(NativeArray<SiteData> sites, List<float3[]> roads)
        {
            GameObject old = FindRoot(MarkerRootName);
            if (old != null)
                UnityEngine.Object.DestroyImmediate(old);
            Transform root = new GameObject(MarkerRootName).transform;
            Material material = LoadOrCreateMarkerMaterial();

            for (int i = 0; i < sites.Length; i++)
            {
                SiteData site = sites[i];
                Transform group = new GameObject(IslandLayout.SiteNames[i]).transform;
                group.SetParent(root, false);
                group.position = new Vector3(site.center.x, site.height, site.center.y);
                group.rotation = Quaternion.LookRotation(new Vector3(-site.axis.y, 0f, site.axis.x));
                foreach (float x in new[] { -1f, 0f, 1f })
                foreach (float z in new[] { -1f, 0f, 1f })
                    if (x != 0f || z != 0f)
                        AddPole(group, group.TransformPoint(new Vector3(
                            x * (site.halfSize.x - 10f), 0f, z * (site.halfSize.y - 10f))),
                            group.rotation, 10f, 0.6f, material);
            }

            string[] roadNames = { "큰 산길", "아래 산길" };
            for (int r = 0; r < roads.Count; r++)
            {
                Transform group = new GameObject(roadNames[r]).transform;
                group.SetParent(root, false);
                float3[] road = roads[r];
                for (int i = 0; i + 1 < road.Length; i += 10)
                {
                    float3 direction = road[i + 1] - road[i];
                    Quaternion rotation = Quaternion.LookRotation(new Vector3(direction.x, 0f, direction.y));
                    Vector3 center = new Vector3(road[i].x, road[i].z, road[i].y);
                    AddPole(group, center + rotation * Vector3.right * IslandHeightJob.RoadHalfWidth,
                        rotation, 2.5f, 0.18f, material);
                }
            }
        }

        static void AddPole(Transform parent, Vector3 foot, Quaternion rotation, float height, float width,
            Material material)
        {
            GameObject pole = GameObject.CreatePrimitive(PrimitiveType.Cube);
            pole.name = "표시 기둥";
            UnityEngine.Object.DestroyImmediate(pole.GetComponent<Collider>());
            pole.GetComponent<MeshRenderer>().sharedMaterial = material;
            pole.transform.SetParent(parent, false);
            pole.transform.SetPositionAndRotation(foot + Vector3.up * (height * 0.5f), rotation);
            pole.transform.localScale = new Vector3(width, height, width);
        }

        static Material LoadOrCreateMarkerMaterial()
        {
            string path = MaterialFolder + "/Marker.mat";
            var material = AssetDatabase.LoadAssetAtPath<Material>(path);
            if (material != null)
                return material;
            material = new Material(Shader.Find("Universal Render Pipeline/Lit")) { enableInstancing = true };
            material.SetColor("_BaseColor", new Color(1f, 0.42f, 0.05f));
            AssetDatabase.CreateAsset(material, path);
            return material;
        }

        static bool OpenMapScene()
        {
            if (SceneManager.GetActiveScene().path == ScenePath)
                return true;
            if (!EditorSceneManager.SaveCurrentModifiedScenesIfUserWantsTo())
                return false;
            if (File.Exists(ScenePath))
            {
                EditorSceneManager.OpenScene(ScenePath);
                return true;
            }

            EnsureFolder(Root + "/Scenes");
            Scene scene = EditorSceneManager.NewScene(NewSceneSetup.DefaultGameObjects);
            Camera camera = Camera.main;
            if (camera != null)
            {
                camera.farClipPlane = 8000f;
                camera.transform.position = new Vector3(1500f, 900f, -3000f);
                camera.transform.LookAt(new Vector3(0f, 50f, 0f));
            }
            return EditorSceneManager.SaveScene(scene, ScenePath);
        }

        static void BuildSea()
        {
            GameObject sea = FindRoot(SeaName);
            if (sea == null)
            {
                sea = GameObject.CreatePrimitive(PrimitiveType.Plane);
                sea.name = SeaName;
                // 물 위를 걸어 다니지 않도록 충돌 영역을 없앱니다.
                UnityEngine.Object.DestroyImmediate(sea.GetComponent<Collider>());
                sea.GetComponent<MeshRenderer>().sharedMaterial = LoadOrCreateSeaMaterial();
                sea.GetComponent<MeshRenderer>().shadowCastingMode = ShadowCastingMode.Off;
            }
            sea.transform.position = new Vector3(0f, IslandHeightJob.SeaLevel, 0f);
            sea.transform.localScale = new Vector3(1600f, 1f, 1600f);
        }

        static Material LoadOrCreateSeaMaterial()
        {
            string path = MaterialFolder + "/Sea.mat";
            var material = AssetDatabase.LoadAssetAtPath<Material>(path);
            if (material != null)
                return material;
            material = new Material(Shader.Find("Universal Render Pipeline/Lit"));
            material.SetColor("_BaseColor", new Color(0.07f, 0.16f, 0.22f));
            material.SetFloat("_Smoothness", 0.85f);
            AssetDatabase.CreateAsset(material, path);
            return material;
        }

        // 3단계에서 표면을 칠하기 전까지 쓰는 임시 눈 색
        static TerrainLayer LoadOrCreateSnowLayer()
        {
            string path = MaterialFolder + "/Snow.terrainlayer";
            var layer = AssetDatabase.LoadAssetAtPath<TerrainLayer>(path);
            if (layer != null)
                return layer;

            var texture = new Texture2D(4, 4, TextureFormat.RGBA32, true) { name = "SnowColor" };
            var pixels = new Color[16];
            // 알파는 Terrain 셰이더에서 매끄러움으로 쓰입니다.
            Array.Fill(pixels, new Color(0.86f, 0.89f, 0.93f, 0.15f));
            texture.SetPixels(pixels);
            texture.Apply();
            AssetDatabase.CreateAsset(texture, MaterialFolder + "/SnowColor.asset");

            layer = new TerrainLayer { diffuseTexture = texture, tileSize = new Vector2(10f, 10f) };
            AssetDatabase.CreateAsset(layer, path);
            return layer;
        }

        static GameObject FindRoot(string name)
        {
            foreach (GameObject item in SceneManager.GetActiveScene().GetRootGameObjects())
                if (item.name == name)
                    return item;
            return null;
        }

        static void EnsureFolder(string path)
        {
            if (AssetDatabase.IsValidFolder(path))
                return;
            string parent = Path.GetDirectoryName(path).Replace('\\', '/');
            EnsureFolder(parent);
            AssetDatabase.CreateFolder(parent, Path.GetFileName(path));
        }
    }
}
