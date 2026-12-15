using System.IO;
using UnityEditor;
using UnityEngine;

namespace SnowMap.EditorTools
{
    /// <summary>메뉴 Tools > Snow Map > 1. 섬 지형 생성</summary>
    public sealed class IslandTerrainWindow : EditorWindow
    {
        [SerializeField] IslandSettings baseSettings = IslandSettings.Default;

        [MenuItem("Tools/Snow Map/1. 섬 지형 생성")]
        static void Open()
        {
            var window = GetWindow<IslandTerrainWindow>("섬 지형 생성");
            window.minSize = new Vector2(420f, 620f);
        }

        void OnGUI()
        {
            EditorGUILayout.HelpBox(
                "스케치 배치대로 4km x 5km 맵을 만듭니다. 거점 부지와 산길도 함께 만들어집니다. 다시 생성하면 손으로 다듬은 높이가 사라집니다.", MessageType.Info);

            var serialized = new SerializedObject(this);
            SerializedProperty property = serialized.FindProperty(nameof(baseSettings));
            property.isExpanded = true;
            EditorGUILayout.PropertyField(property, new GUIContent("지형 설정"), true);
            serialized.ApplyModifiedProperties();

            if (GUILayout.Button("기본값으로 되돌리기"))
                baseSettings = IslandSettings.Default;

            EditorGUILayout.Space();
            if (GUILayout.Button("지형 생성", GUILayout.Height(36f)) && ConfirmOverwrite())
            {
                IslandTerrainGenerator.Generate(baseSettings);
                GUIUtility.ExitGUI();
            }
        }

        static bool ConfirmOverwrite() =>
            !File.Exists(IslandTerrainGenerator.ScenePath) || EditorUtility.DisplayDialog(
                "지형 다시 생성", "지금 지형의 높이를 모두 덮어씁니다. 되돌릴 수 없습니다.", "덮어쓰기", "취소");
    }
}
