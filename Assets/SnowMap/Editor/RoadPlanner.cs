using System;
using System.Collections.Generic;
using Unity.Mathematics;
using UnityEngine;

namespace SnowMap.EditorTools
{
    /// <summary>
    /// 실제 지형 높이 위에서 완만한 길을 찾습니다. 가파른 곳을 지날수록 비용이 커지는
    /// 최단 경로 탐색(다익스트라)이라, 급경사에서는 저절로 산허리를 돌아 내려갑니다.
    /// 산에서는 한 방향으로만 감아 내려와, 위아래 길이 붙어 뭉개지지 않습니다.
    /// </summary>
    public sealed class RoadPlanner
    {
        public const int GridResolution = 501;
        public const float GridSpacing = 10f;
        public static readonly float2 GridMin = new float2(-2500f, -2500f);

        // 전차나 트럭이 다닐 수 있는 경사 (0.18 = 약 10도)
        const float MaxGrade = 0.18f;
        const float PointSpacing = 4f;
        // 땅을 이보다 많이 깎거나 메워야 하면 더 완만하게 돌아가는 길을 다시 찾습니다.
        const float GoodEarthwork = 15f;
        static readonly float[] ComfortGrades = { 0.1f, 0.08f, 0.065f, 0.05f, 0.04f };

        static readonly int2[] Steps = BuildSteps();

        readonly float[] ground;
        /// <summary>바위 같은 잔굴곡을 없앤 높이. 길이 구불거리지 않고 큰 산세를 따르게 합니다.</summary>
        readonly float[] broadGround;
        readonly SiteData[] sites;

        /// <param name="ground">거점까지 반영된 높이(미터) 격자</param>
        public RoadPlanner(float[] ground, SiteData[] sites)
        {
            this.ground = ground;
            this.sites = sites;
            broadGround = (float[])ground.Clone();
            for (int pass = 0; pass < 6; pass++)
            {
                var source = (float[])broadGround.Clone();
                for (int y = 1; y < GridResolution - 1; y++)
                for (int x = 1; x < GridResolution - 1; x++)
                {
                    int i = y * GridResolution + x;
                    broadGround[i] = source[i] * 0.5f + (source[i - 1] + source[i + 1]
                        + source[i - GridResolution] + source[i + GridResolution]) * 0.125f;
                }
            }
        }

        /// <returns>길의 중심선. x, y는 맵 좌표이고 z는 높이입니다.</returns>
        public float3[] Plan(float2 from, float2 to, float2 peak, float mountainRadius)
        {
            float3[] best = null;
            float bestEarthwork = float.MaxValue;
            foreach (float comfort in ComfortGrades)
            foreach (float spin in new[] { 1f, -1f })
            {
                if (bestEarthwork <= GoodEarthwork)
                    break;
                float3[] road = Build(
                    FindPath(from, to, comfort, new float3(peak, mountainRadius), spin), out float earthwork);
                if (earthwork < bestEarthwork)
                {
                    best = road;
                    bestEarthwork = earthwork;
                }
            }
            Debug.Log($"산길 길이 {(best.Length - 1) * PointSpacing:0}m, 땅을 깎거나 메운 높이 최대 {bestEarthwork:0}m");
            return best;
        }

        float3[] Build(List<float2> path, out float earthwork)
        {
            List<float2> line = Resample(path);
            // 격자의 각진 모양을 둥글게 다듬습니다.
            for (int pass = 0; pass < 50; pass++)
                Smooth(line);
            line = Resample(line);

            var heights = new float[line.Count];
            for (int i = 0; i < heights.Length; i++)
                heights[i] = Sample(line[i]);
            LimitGrade(line, heights);

            earthwork = 0f;
            var road = new float3[line.Count];
            for (int i = 0; i < road.Length; i++)
            {
                road[i] = new float3(line[i], heights[i]);
                earthwork = math.max(earthwork, math.abs(heights[i] - Sample(line[i])));
            }
            return road;
        }

        // 급경사에서 등고선을 따라갈 수 있도록 48방향으로 움직입니다.
        static int2[] BuildSteps()
        {
            const int reach = 4;
            var steps = new List<int2>();
            for (int y = -reach; y <= reach; y++)
            for (int x = -reach; x <= reach; x++)
                if (GreatestCommonDivisor(math.abs(x), math.abs(y)) == 1)
                    steps.Add(new int2(x, y));
            return steps.ToArray();
        }

        static int GreatestCommonDivisor(int a, int b) => b == 0 ? a : GreatestCommonDivisor(b, a % b);

        List<float2> FindPath(float2 from, float2 to, float comfortGrade, float3 mountain, float spin)
        {
            int start = Node(from), goal = Node(to);
            var cost = new float[ground.Length];
            var previous = new int[ground.Length];
            Array.Fill(cost, float.MaxValue);
            Array.Fill(previous, -1);
            cost[start] = 0f;

            var open = new SortedSet<(float cost, int node)> { (0f, start) };
            while (open.Count > 0)
            {
                (float cost, int node) current = open.Min;
                open.Remove(current);
                if (current.node == goal)
                    break;

                var cell = new int2(current.node % GridResolution, current.node / GridResolution);
                foreach (int2 step in Steps)
                {
                    int2 next = cell + step;
                    if (math.any(next < 1) || math.any(next >= GridResolution - 1))
                        continue;
                    int node = next.y * GridResolution + next.x;
                    if (ground[node] < IslandHeightJob.SeaLevel + 4f)
                        continue;

                    float length = math.length((float2)step) * GridSpacing;
                    float grade = math.abs(broadGround[node] - broadGround[current.node]) / length;
                    float side = SideSlope(next);
                    float total = current.cost + length
                        * (1f + math.square(grade / comfortGrade) + 1.5f * side * side
                           + 4f * Backtrack(next, math.normalize((float2)step), mountain, spin));
                    if (total >= cost[node])
                        continue;
                    open.Remove((cost[node], node));
                    cost[node] = total;
                    previous[node] = current.node;
                    open.Add((total, node));
                }
            }
            if (previous[goal] < 0)
                throw new InvalidOperationException(
                    "산길을 놓을 경로를 찾지 못했습니다. 산의 위치가 육지인지 확인해 주세요.");

            var path = new List<float2>();
            for (int node = goal; node >= 0; node = previous[node])
                path.Add(GridMin + new float2(node % GridResolution, node / GridResolution) * GridSpacing);
            path.Reverse();
            return path;
        }

        // 산을 감는 방향과 반대로 가는 정도 (0~1). 산 밖에서는 0입니다.
        static float Backtrack(int2 cell, float2 direction, float3 mountain, float spin)
        {
            float2 fromPeak = GridMin + (float2)cell * GridSpacing - mountain.xy;
            float distance = math.length(fromPeak);
            if (distance > mountain.z * 0.85f || distance < 1f)
                return 0f;
            float2 around = new float2(-fromPeak.y, fromPeak.x) / distance * spin;
            return math.saturate(-math.dot(direction, around));
        }

        float SideSlope(int2 c)
        {
            int i = c.y * GridResolution + c.x;
            return math.length(new float2(broadGround[i + 1] - broadGround[i - 1],
                broadGround[i + GridResolution] - broadGround[i - GridResolution])) / (2f * GridSpacing);
        }

        // 길의 어느 구간도 MaxGrade보다 가파르지 않게 하고, 거점 안에서는 거점 높이를 유지합니다.
        void LimitGrade(List<float2> line, float[] heights)
        {
            int count = heights.Length;
            for (int pass = 0; pass < 40; pass++)
                for (int i = 1; i < count - 1; i++)
                    heights[i] = (heights[i - 1] + heights[i] * 2f + heights[i + 1]) * 0.25f;

            var upper = new float[count];
            var lower = new float[count];
            for (int i = 0; i < count; i++)
            {
                upper[i] = float.MinValue;
                lower[i] = float.MaxValue;
                for (int j = 0; j < count; j++)
                {
                    float slack = MaxGrade * PointSpacing * math.abs(i - j);
                    upper[i] = math.max(upper[i], heights[j] - slack);
                    lower[i] = math.min(lower[i], heights[j] + slack);
                }
            }
            for (int i = 0; i < count; i++)
                heights[i] = (upper[i] + lower[i]) * 0.5f;

            for (int j = 0; j < count; j++)
            foreach (SiteData site in sites)
            {
                if (site.Distance(line[j]) > 0f)
                    continue;
                for (int i = 0; i < count; i++)
                {
                    float slack = MaxGrade * PointSpacing * math.abs(i - j);
                    heights[i] = math.clamp(heights[i], site.height - slack, site.height + slack);
                }
            }
        }

        static void Smooth(List<float2> line)
        {
            float2 before = line[0];
            for (int i = 1; i < line.Count - 1; i++)
            {
                float2 original = line[i];
                line[i] = (before + original * 2f + line[i + 1]) * 0.25f;
                before = original;
            }
        }

        static List<float2> Resample(List<float2> line)
        {
            var result = new List<float2> { line[0] };
            float travelled = 0f;
            for (int i = 1; i < line.Count; i++)
            {
                float length = math.distance(line[i - 1], line[i]);
                while (length > 0f && travelled + length >= PointSpacing * result.Count)
                    result.Add(math.lerp(line[i - 1], line[i],
                        (PointSpacing * result.Count - travelled) / length));
                travelled += length;
            }
            return result;
        }

        float Sample(float2 p)
        {
            float2 g = math.clamp((p - GridMin) / GridSpacing, 0f, GridResolution - 1.001f);
            int2 c = (int2)g;
            float2 t = g - c;
            int i = c.y * GridResolution + c.x;
            return math.lerp(math.lerp(ground[i], ground[i + 1], t.x),
                math.lerp(ground[i + GridResolution], ground[i + GridResolution + 1], t.x), t.y);
        }

        static int Node(float2 p)
        {
            int2 c = (int2)math.round((p - GridMin) / GridSpacing);
            return c.y * GridResolution + c.x;
        }
    }
}
