using System;
using Unity.Burst;
using Unity.Collections;
using Unity.Jobs;
using Unity.Mathematics;
using UnityEngine;

namespace SnowMap.EditorTools
{
    /// <summary>지형을 조절하는 값. 단위는 미터이고, 위치는 맵 중심이 (0, 0)입니다.</summary>
    [Serializable]
    public struct IslandSettings
    {
        [Tooltip("숫자를 바꾸면 언덕, 능선, 폭발 구덩이의 배치가 달라집니다.")]
        public int seed;

        [Header("가장 큰 산")]
        [Tooltip("X: 왼쪽(-2000) ~ 오른쪽(2000), Y: 아래(-2500) ~ 위(2500)")]
        public Vector2 bigMountainPosition;
        [Range(200f, 620f)] public float bigMountainHeight;
        [Range(400f, 1200f)] public float bigMountainRadius;

        [Header("두 번째 산")]
        [Tooltip("X: 왼쪽(-2000) ~ 오른쪽(2000), Y: 아래(-2500) ~ 위(2500)")]
        public Vector2 smallMountainPosition;
        [Range(100f, 500f)] public float smallMountainHeight;
        [Range(300f, 1000f)] public float smallMountainRadius;

        [Header("거점 부지 (가로, 세로)")]
        [Tooltip("협곡 옆 탐사 기지")]
        public Vector2 canyonBaseSize;
        [Tooltip("아래쪽 산의 군용 거점. 위쪽 산의 거점은 이 크기의 2/3가 됩니다.")]
        public Vector2 smallMountainBaseSize;

        [Header("땅")]
        [Range(30f, 130f)] public float canyonDepth;
        [Range(0f, 80f)] public float hillHeight;
        [Range(0f, 50f)] public float cliffHeight;
        [Tooltip("폭발로 파인 구덩이 수. 0이면 만들지 않습니다.")]
        [Range(0, 40)] public int craterCount;

        public static IslandSettings Default => new IslandSettings
        {
            seed = 7,
            bigMountainPosition = IslandLayout.BigMountain,
            bigMountainHeight = 560f,
            bigMountainRadius = 980f,
            smallMountainPosition = IslandLayout.SmallMountain,
            smallMountainHeight = 380f,
            smallMountainRadius = 780f,
            canyonBaseSize = new Vector2(320f, 260f),
            smallMountainBaseSize = new Vector2(360f, 260f),
            canyonDepth = 95f,
            hillHeight = 38f,
            cliffHeight = 24f,
            craterCount = 16,
        };
    }

    /// <summary>거점을 지을 평평한 땅. 좌표는 맵의 (X, Z)입니다.</summary>
    [Serializable]
    public struct SiteData
    {
        public float2 center;
        /// <summary>부지의 가로 방향(길이 1)</summary>
        public float2 axis;
        public float2 halfSize;
        public float height;
        /// <summary>주변 지형과 이어지는 비탈의 폭</summary>
        public float blend;

        /// <summary>부지 가장자리까지의 거리. 안쪽이면 0 이하입니다.</summary>
        public float Distance(float2 p)
        {
            const float corner = 30f;
            float2 local = p - center;
            local = new float2(math.dot(local, axis), math.dot(local, new float2(-axis.y, axis.x)));
            float2 q = math.abs(local) - halfSize + corner;
            return math.length(math.max(q, 0f)) + math.min(math.cmax(q), 0f) - corner;
        }
    }

    /// <summary>길의 한 토막. x, y는 맵 좌표이고 z는 높이입니다.</summary>
    public struct RoadSegment
    {
        public float3 a;
        public float3 b;
    }

    /// <summary>
    /// 타일 하나의 높이를 계산합니다. 높이는 월드 좌표만으로 정해지므로
    /// 이웃한 타일의 경계 높이가 항상 같고, 틈이 생기지 않습니다.
    /// </summary>
    [BurstCompile(CompileSynchronously = true)]
    public struct IslandHeightJob : IJobParallelFor, IDisposable
    {
        public const float RoadHalfWidth = 7f;
        /// <summary>길이 주변 지형에 영향을 주는 거리</summary>
        public const float RoadReach = 55f;
        public const float SeaLevel = 50f;
        const float SeabedLevel = 8f;
        const float CanyonFloorLevel = 64f;
        const float CanyonWallWidth = 135f;
        const float CanyonPassHalfWidth = 35f;

        public IslandSettings settings;
        public int resolution;
        public int2 firstSample;
        public float2 worldMin;
        public float sampleSpacing;
        public float maxHeight;
        public float2 seedOffset;
        [ReadOnly] public NativeArray<float2> islandPoints;
        [ReadOnly] public NativeArray<int2> islandRanges;
        [ReadOnly] public NativeArray<float2> canyon;
        [ReadOnly] public NativeArray<float2> canyonPass;
        /// <summary>xy: 중심, z: 반지름</summary>
        [ReadOnly] public NativeArray<float3> craters;
        [ReadOnly] public NativeArray<SiteData> sites;
        [ReadOnly] public NativeArray<RoadSegment> roads;
        [WriteOnly] public NativeArray<float> heights;

        public void Dispose()
        {
            islandPoints.Dispose();
            islandRanges.Dispose();
            canyon.Dispose();
            canyonPass.Dispose();
            craters.Dispose();
            sites.Dispose();
            roads.Dispose();
            heights.Dispose();
        }

        public void Execute(int index)
        {
            int2 sample = firstSample + new int2(index % resolution, index / resolution);
            float2 position = worldMin + (float2)sample * sampleSpacing;
            heights[index] = math.saturate(Height(position) / maxHeight);
        }

        float Height(float2 p)
        {
            float inland = Inland(p);
            if (inland <= 0f)
                return math.lerp(SeaLevel, SeabedLevel, math.smoothstep(0f, 140f, -inland));

            // 낮은 해변과 높은 절벽이 번갈아 나오는 해안
            float height = SeaLevel + 10f * math.smoothstep(0f, 130f, inland);
            float cliff = math.smoothstep(-0.25f, 0.45f, Fbm(p, 1f / 750f, 2, 23f));
            height += settings.cliffHeight * cliff * math.smoothstep(2f, 38f, inland);

            float hills = Fbm(p, 1f / 560f, 5, 37f) * 0.5f + 0.5f;
            height += settings.hillHeight * hills * math.smoothstep(40f, 350f, inland);

            height = CarveCanyon(p, height, inland);

            height += Mountain(p, settings.bigMountainPosition, settings.bigMountainRadius,
                settings.bigMountainHeight, inland);
            height += Mountain(p, settings.smallMountainPosition, settings.smallMountainRadius,
                settings.smallMountainHeight, inland);

            height += CraterOffset(p);
            for (int i = 0; i < sites.Length; i++)
                height = math.lerp(sites[i].height, height,
                    math.smoothstep(0f, sites[i].blend, sites[i].Distance(p)));
            return CutRoad(p, height);
        }

        // 길 너비만큼 평평하게 깎거나 메우고, 양옆은 비탈로 잇습니다.
        float CutRoad(float2 p, float height)
        {
            float nearest = float.MaxValue, weights = 0f, sum = 0f;
            for (int i = 0; i < roads.Length; i++)
            {
                float2 a = roads[i].a.xy;
                float2 ab = roads[i].b.xy - a;
                float t = math.saturate(math.dot(p - a, ab) / math.lengthsq(ab));
                float distanceSq = math.lengthsq(p - a - ab * t);
                if (distanceSq >= RoadReach * RoadReach)
                    continue;
                // 굽잇길의 위아래 길이 가까울 때도 높이가 끊기지 않도록 가까운 길에 더 큰 비중을 둡니다.
                float weight = math.square(1f - distanceSq / (RoadReach * RoadReach))
                               / math.square(distanceSq + 4f);
                weights += weight;
                sum += weight * math.lerp(roads[i].a.z, roads[i].b.z, t);
                nearest = math.min(nearest, distanceSq);
            }
            if (weights <= 0f)
                return height;
            return math.lerp(sum / weights, height,
                math.smoothstep(RoadHalfWidth, RoadReach, math.sqrt(nearest)));
        }

        // 해안선까지의 거리. 양수는 육지, 음수는 바다입니다.
        float Inland(float2 p)
        {
            float distance = float.MaxValue;
            for (int i = 0; i < islandRanges.Length; i++)
                distance = math.min(distance, PolygonDistance(p, islandPoints, islandRanges[i]));
            return Fbm(p, 1f / 260f, 4, 11f) * 38f - distance;
        }

        float Mountain(float2 p, float2 center, float radius, float peak, float inland)
        {
            if (math.distancesq(p, center) > radius * radius * 2.25f)
                return 0f;
            float2 warp = new float2(Fbm(p, 1f / 520f, 3, 41f), Fbm(p, 1f / 520f, 3, 43f)) * radius * 0.17f;
            float slope = math.saturate(1f - math.length(p + warp - center) / radius);
            float ridge = Ridged(p, 1f / 480f, 53f);
            // 정상은 뾰족하게, 중턱은 능선과 골짜기가 드러나게 합니다.
            float shape = math.pow(slope, 1.45f) * math.lerp(math.lerp(0.5f, 1f, ridge), 1f, slope * slope);
            return peak * shape * math.smoothstep(0f, 260f, inland);
        }

        // 주변 땅을 고원처럼 올린 뒤 가운데를 깎아 깊은 협곡을 만듭니다.
        float CarveCanyon(float2 p, float height, float inland)
        {
            float2 warp = new float2(Fbm(p, 1f / 190f, 3, 61f), Fbm(p, 1f / 190f, 3, 67f)) * 30f;
            float2 q = p + warp;
            float outside = PolygonDistance(q, canyon, new int2(0, canyon.Length));
            if (outside > 500f)
                return height;

            float plateau = 1f - math.smoothstep(40f, 420f, outside);
            float rim = height + settings.canyonDepth * plateau * math.smoothstep(0f, 190f, inland);

            float pass = PolylineDistance(q, canyonPass) - CanyonPassHalfWidth;
            float toFloor = math.max(0f, math.min(outside + CanyonWallWidth, pass));
            float wall = math.saturate(toFloor / CanyonWallWidth);
            // 벽 중간에 층을 만들어 무너진 절벽처럼 보이게 합니다.
            wall = math.lerp(math.smoothstep(0f, 1f, wall),
                (math.floor(wall * 3f) + math.smoothstep(0.35f, 1f, math.frac(wall * 3f))) / 3f, 0.45f);

            float floorLevel = CanyonFloorLevel + 5f * Fbm(p, 1f / 120f, 3, 71f);
            float carved = math.lerp(math.min(floorLevel, rim), rim, wall);
            // 출입구 끝이 주변 땅과 단차 없이 이어지도록 서서히 줄입니다.
            float fade = 1f - math.smoothstep(250f, 490f, outside);
            return math.lerp(height, carved, fade * math.smoothstep(0f, 60f, inland));
        }

        float CraterOffset(float2 p)
        {
            float offset = 0f;
            for (int i = 0; i < craters.Length; i++)
            {
                float radius = craters[i].z;
                float t = math.distance(p, craters[i].xy) / radius;
                if (t >= 1.7f)
                    continue;
                float rim = radius * 0.07f;
                offset += t < 1f
                    ? math.lerp(-radius * 0.24f, rim, math.smoothstep(0.15f, 1f, t))
                    : rim * (1f - math.smoothstep(1f, 1.7f, t));
            }
            return offset;
        }

        /// <summary>다각형까지의 거리. 안쪽이면 음수입니다.</summary>
        public static float PolygonDistance(float2 p, NativeArray<float2> points, int2 range)
        {
            float best = float.MaxValue;
            bool inside = false;
            for (int i = 0, j = range.y - 1; i < range.y; j = i++)
            {
                float2 a = points[range.x + i];
                float2 b = points[range.x + j];
                best = math.min(best, SegmentDistanceSq(p, a, b));
                if (a.y > p.y != b.y > p.y && p.x < (b.x - a.x) * (p.y - a.y) / (b.y - a.y) + a.x)
                    inside = !inside;
            }
            return inside ? -math.sqrt(best) : math.sqrt(best);
        }

        static float PolylineDistance(float2 p, NativeArray<float2> points)
        {
            float best = float.MaxValue;
            for (int i = 1; i < points.Length; i++)
                best = math.min(best, SegmentDistanceSq(p, points[i - 1], points[i]));
            return math.sqrt(best);
        }

        static float SegmentDistanceSq(float2 p, float2 a, float2 b)
        {
            float2 ab = b - a;
            float t = math.saturate(math.dot(p - a, ab) / math.lengthsq(ab));
            return math.lengthsq(p - a - ab * t);
        }

        float Fbm(float2 p, float frequency, int octaves, float channel)
        {
            float sum = 0f, amplitude = 1f, total = 0f;
            float2 q = p * frequency + seedOffset + channel * 17.3f;
            for (int i = 0; i < octaves; i++)
            {
                sum += noise.snoise(q) * amplitude;
                total += amplitude;
                amplitude *= 0.45f;
                q = q * 2.03f + 19.7f;
            }
            return sum / total;
        }

        float Ridged(float2 p, float frequency, float channel)
        {
            float sum = 0f, amplitude = 1f, total = 0f;
            float2 q = p * frequency + seedOffset + channel * 17.3f;
            for (int i = 0; i < 5; i++)
            {
                float n = 1f - math.abs(noise.snoise(q));
                sum += n * n * amplitude;
                total += amplitude;
                amplitude *= 0.42f;
                q = q * 2.03f + 19.7f;
            }
            return sum / total;
        }
    }
}
