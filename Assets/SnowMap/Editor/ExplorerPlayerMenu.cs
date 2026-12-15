using System.Collections.Generic;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace SnowMap.EditorTools
{
    /// <summary>메뉴 Tools > Snow Map > 2. 테스트 캐릭터 배치</summary>
    public static class ExplorerPlayerMenu
    {
        const string PlayerName = "Explorer Player";

        [MenuItem("Tools/Snow Map/2. 테스트 캐릭터 배치")]
        static void PlaceFromMenu()
        {
            if (EditorApplication.isPlayingOrWillChangePlaymode)
            {
                EditorUtility.DisplayDialog("테스트 캐릭터", "Play 모드를 끈 뒤 다시 실행해 주세요.", "확인");
                return;
            }
            if (SceneManager.GetActiveScene().path != IslandTerrainGenerator.ScenePath)
            {
                EditorUtility.DisplayDialog("테스트 캐릭터",
                    "Assets/SnowMap/Scenes/SnowMap 씬을 먼저 열어 주세요.", "확인");
                return;
            }
            if (Place() == null)
                EditorUtility.DisplayDialog("테스트 캐릭터",
                    "캐릭터가 설 땅을 찾지 못했습니다. '1. 섬 지형 생성'을 먼저 실행해 주세요.", "확인");
        }

        /// <summary>현재 씬에 캐릭터를 놓습니다. 이미 있으면 새로 바꿉니다. 땅이 없으면 null</summary>
        public static ExplorerPlayer Place()
        {
            ExplorerPlayer.Spot[] spots = FindSpots();
            Physics.SyncTransforms();
            if (!ExplorerPlayer.TryFindGround(spots[0].position, out RaycastHit ground))
                return null;

            Undo.SetCurrentGroupName("테스트 캐릭터 배치");
            foreach (ExplorerPlayer old in Object.FindObjectsByType<ExplorerPlayer>(
                         FindObjectsInactive.Include, FindObjectsSortMode.None))
                Undo.DestroyObjectImmediate(old.gameObject);

            // 화면과 소리가 겹치지 않도록 기존 카메라는 꺼 둡니다.
            foreach (Camera camera in Object.FindObjectsByType<Camera>(FindObjectsSortMode.None))
            {
                Undo.RecordObject(camera.gameObject, "기존 카메라 끄기");
                camera.gameObject.SetActive(false);
            }

            var body = new GameObject(PlayerName);
            body.transform.position = ground.point + Vector3.up * 0.2f;
            var controller = body.AddComponent<CharacterController>();
            controller.height = 1.65f;
            controller.radius = 0.28f;
            controller.center = new Vector3(0f, 0.825f, 0f);
            controller.slopeLimit = 45f;
            controller.stepOffset = 0.35f;

            var eye = new GameObject("Player Camera") { tag = "MainCamera" };
            eye.transform.SetParent(body.transform, false);
            eye.transform.localPosition = new Vector3(0f, 2.1f, -3.5f);
            var view = eye.AddComponent<Camera>();
            view.fieldOfView = 60f;
            view.nearClipPlane = 0.1f;
            view.farClipPlane = 8000f;
            eye.AddComponent<AudioListener>();

            var player = body.AddComponent<ExplorerPlayer>();
            player.view = view;
            GameObject prefab = CharacterBuilder.LoadOrBuild();
            if (prefab != null)
            {
                var model = (GameObject)PrefabUtility.InstantiatePrefab(prefab, body.transform);
                player.character = model.GetComponent<CharacterMotion>();
            }
            // 카메라와 발밑 검사가 캐릭터 자신에게 걸리지 않게 합니다.
            body.layer = LayerMask.NameToLayer("Ignore Raycast");
            player.seaLevel = IslandHeightJob.SeaLevel;
            player.spots = spots;

            Undo.RegisterCreatedObjectUndo(body, "테스트 캐릭터 배치");
            EditorSceneManager.MarkSceneDirty(body.scene);
            Selection.activeGameObject = body;
            Debug.Log("테스트 캐릭터를 배치했습니다. Ctrl+S로 저장한 뒤 Play를 누르세요.");
            return player;
        }

        /// <summary>지형을 다시 만든 뒤, 이미 있는 캐릭터를 새 땅 위로 옮깁니다.</summary>
        public static void RefreshAfterTerrainChange()
        {
            var player = Object.FindFirstObjectByType<ExplorerPlayer>(FindObjectsInactive.Include);
            if (player == null)
                return;
            Physics.SyncTransforms();
            player.spots = FindSpots();
            if (ExplorerPlayer.TryFindGround(player.spots[0].position, out RaycastHit ground))
                player.transform.position = ground.point + Vector3.up * 0.2f;
            EditorUtility.SetDirty(player);
        }

        static ExplorerPlayer.Spot[] FindSpots()
        {
            Vector2 bigPeak = FindPeak(IslandLayout.BigMountain);
            Vector2 smallPeak = FindPeak(IslandLayout.SmallMountain);
            var spots = new List<ExplorerPlayer.Spot>();
            GameObject markers = GameObject.Find(IslandTerrainGenerator.MarkerRootName);
            foreach (string name in IslandLayout.SiteNames)
            {
                Transform site = markers != null ? markers.transform.Find(name) : null;
                if (site != null)
                    spots.Add(Spot(name, new Vector2(site.position.x, site.position.z)));
            }
            spots.Add(Spot("본섬 중앙", new Vector2(200f, 350f)));
            spots.Add(Spot("협곡 바닥", new Vector2(-900f, 500f)));
            spots.Add(Spot("큰 산 정상", bigPeak));
            spots.Add(Spot("아래 산 정상", smallPeak));
            spots.Add(Spot("아래 산길 입구", IslandLayout.SouthRoadEnd));
            spots.Add(Spot("왼쪽 아래 섬", new Vector2(-1600f, -1900f)));
            return spots.ToArray();
        }

        static ExplorerPlayer.Spot Spot(string name, Vector2 position) =>
            new ExplorerPlayer.Spot { name = name, position = position };

        // 산 중심 주변에서 실제로 가장 높은 곳을 찾습니다.
        static Vector2 FindPeak(Vector2 center)
        {
            Vector2 best = center;
            float bestHeight = float.MinValue;
            for (float x = -400f; x <= 400f; x += 10f)
            for (float z = -400f; z <= 400f; z += 10f)
            {
                Vector2 p = center + new Vector2(x, z);
                if (ExplorerPlayer.TryFindGround(p, out RaycastHit hit) && hit.point.y > bestHeight)
                {
                    bestHeight = hit.point.y;
                    best = p;
                }
            }
            return best;
        }
    }
}
