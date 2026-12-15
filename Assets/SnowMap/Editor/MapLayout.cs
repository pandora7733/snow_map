using System;
using System.Collections.Generic;
using System.Linq;
using Unity.Mathematics;
using UnityEditor;
using UnityEngine;

namespace SnowMap.EditorTools
{
    /// <summary>생성된 지형의 거점, 산길, 구덩이 위치. 표면 칠하기와 건물 배치에 씁니다.</summary>
    public sealed class MapLayout : ScriptableObject
    {
        [Serializable]
        public sealed class Road
        {
            /// <summary>x, y는 맵 좌표이고 z는 높이입니다.</summary>
            public float3[] points;
        }

        const string AssetPath = "Assets/SnowMap/Terrain/MapLayout.asset";

        public SiteData[] sites;
        public Road[] roads;
        /// <summary>xy: 중심, z: 반지름</summary>
        public float3[] craters;

        public static MapLayout Load() => AssetDatabase.LoadAssetAtPath<MapLayout>(AssetPath);

        public static MapLayout Save(SiteData[] sites, List<float3[]> roads, float3[] craters)
        {
            MapLayout layout = Load();
            if (layout == null)
            {
                layout = CreateInstance<MapLayout>();
                AssetDatabase.CreateAsset(layout, AssetPath);
            }
            layout.sites = sites;
            layout.roads = roads.Select(points => new Road { points = points }).ToArray();
            layout.craters = craters;
            EditorUtility.SetDirty(layout);
            return layout;
        }

        public RoadSegment[] RoadSegments()
        {
            var result = new List<RoadSegment>();
            foreach (Road road in roads)
                for (int i = 1; i < road.points.Length; i++)
                    result.Add(new RoadSegment { a = road.points[i - 1], b = road.points[i] });
            return result.ToArray();
        }
    }
}
