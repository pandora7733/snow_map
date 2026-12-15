using System.Collections.Generic;
using Unity.Mathematics;

namespace SnowMap.EditorTools
{
    /// <summary>
    /// 손그림 스케치의 외곽선을 옮긴 배치도. 점은 스케치 이미지의 픽셀 좌표이고
    /// (왼쪽 위가 원점), ToWorld가 4km x 5km 맵의 미터 좌표로 바꿉니다.
    /// </summary>
    public static class IslandLayout
    {
        // 가장자리에 바다를 80~100m만 남기고 사각형을 꽉 채웁니다.
        static readonly float2 SketchMin = new float2(45f, 20f);
        static readonly float2 SketchMax = new float2(568f, 643f);
        static readonly float2 WorldHalfSize = new float2(1920f, 2400f);

        // 아래로 갈수록 좁아지는 삼각형 본섬
        static readonly float[] MainIsland =
        {
            100, 33, 180, 31, 260, 31, 330, 21, 402, 20, 428, 35, 480, 39, 560, 41, 568, 45, 566, 60,
            553, 85, 542, 120, 541, 165, 547, 215, 537, 255, 515, 300, 510, 350, 495, 365, 470, 378,
            430, 388, 360, 401, 316, 412, 300, 435, 275, 480, 245, 520, 231, 550, 229, 630, 205, 630,
            180, 624, 170, 590, 150, 545, 127, 508, 121, 470, 115, 400, 111, 350, 95, 310, 74, 275,
            80, 245, 90, 215, 95, 155, 85, 115, 69, 75, 70, 58, 82, 42,
        };

        // 두 번째 산이 있는 오른쪽 아래 섬
        static readonly float[] SouthEastIsland =
        {
            373, 430, 430, 426, 470, 417, 528, 420, 530, 490, 518, 530, 516, 565, 500, 595, 499, 612,
            470, 626, 405, 643, 350, 632, 305, 628, 275, 632, 266, 610, 266, 577, 295, 563, 305, 520,
            309, 482, 340, 458,
        };

        // 왼쪽 아래의 뾰족한 섬
        static readonly float[] SouthWestIsland =
        {
            69, 363, 74, 378, 80, 402, 77, 440, 90, 480, 115, 530, 143, 575, 149, 600, 143, 617,
            100, 613, 47, 612, 48, 585, 62, 550, 62, 512, 48, 465, 47, 435, 62, 400,
        };

        static readonly float[] CanyonOutline =
        {
            145, 98, 165, 95, 212, 98, 218, 130, 228, 160, 235, 187, 227, 225, 219, 260, 221, 330,
            220, 375, 210, 415, 193, 440, 146, 433, 143, 380, 133, 335, 145, 275, 160, 245, 169, 213,
            155, 175, 143, 145,
        };

        // 협곡 바닥을 지나 북쪽과 남쪽 출입구로 이어지는 길
        static readonly float[] CanyonPassLine =
        {
            200, 50, 182, 95, 190, 150, 200, 200, 188, 260, 178, 330, 182, 400, 172, 440, 180, 510,
        };

        public static readonly float2 BigMountain = ToWorld(new float2(437f, 131f));
        public static readonly float2 SmallMountain = ToWorld(new float2(397f, 541f));

        public static float2[] Canyon => Convert(CanyonOutline);
        public static float2[] CanyonPass => Convert(CanyonPassLine);

        public static readonly string[] SiteNames = { "협곡 탐사 기지", "큰 산 거점", "아래 산 군용 거점" };

        // 아래쪽 산길이 끝나는 곳: 본섬이 마주 보이는 북쪽 해안
        public static readonly float2 SouthRoadEnd = new float2(200f, -1080f);

        /// <summary>거점 부지 3곳. 순서는 SiteNames와 같고, 높이는 생성할 때 정해집니다.</summary>
        public static SiteData[] Sites(IslandSettings settings)
        {
            float2 military = (float2)settings.smallMountainBaseSize * 0.5f;
            return new[]
            {
                new SiteData
                {
                    center = new float2(-330f, 200f), axis = new float2(0f, 1f),
                    halfSize = (float2)settings.canyonBaseSize * 0.5f, blend = 100f,
                },
                // 정상 바로 아래 어깨에 놓아, 뒤로는 봉우리가 막고 앞은 트이게 합니다.
                Shoulder(settings.bigMountainPosition, new float2(-0.75f, -0.66f), 220f, military * (2f / 3f)),
                Shoulder(settings.smallMountainPosition, new float2(-0.6f, 0.8f), 250f, military),
            };
        }

        static SiteData Shoulder(float2 peak, float2 direction, float distance, float2 halfSize)
        {
            direction = math.normalize(direction);
            return new SiteData
            {
                center = peak + direction * distance, axis = new float2(direction.y, -direction.x),
                halfSize = halfSize, blend = 115f,
            };
        }

        /// <summary>모든 섬의 외곽선을 이어 붙인 점과, 섬마다의 (시작, 개수)</summary>
        public static float2[] Islands(out int2[] ranges)
        {
            var points = new List<float2>();
            var list = new List<int2>();
            foreach (float[] outline in new[] { MainIsland, SouthEastIsland, SouthWestIsland })
            {
                list.Add(new int2(points.Count, outline.Length / 2));
                points.AddRange(Convert(outline));
            }
            ranges = list.ToArray();
            return points.ToArray();
        }

        static float2[] Convert(float[] values)
        {
            var result = new float2[values.Length / 2];
            for (int i = 0; i < result.Length; i++)
                result[i] = ToWorld(new float2(values[i * 2], values[i * 2 + 1]));
            return result;
        }

        static float2 ToWorld(float2 pixel)
        {
            float2 t = (pixel - SketchMin) / (SketchMax - SketchMin);
            return new float2(t.x * 2f - 1f, 1f - t.y * 2f) * WorldHalfSize;
        }
    }
}
