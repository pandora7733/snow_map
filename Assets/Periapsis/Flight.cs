using UnityEngine;

namespace Periapsis
{
    internal sealed class Flight
    {
        // Time, radius (Rs), elevation, azimuth, roll (degrees), radial velocity / c.
        static readonly float[,] Path =
        {
            {  0, 71,    .55f,   36,   21,   .025f },
            {  4, 65,   1.25f,   27,   18,   .028f },
            {  9, 59,   2.2f,    12,   15,   .031f },
            { 12, 53,   3,        3,   12,   .036f },
            { 16, 41,   1.3f,   -13,    6,   .043f },
            { 19, 34,  -2.8f,   -29,   2.4f, .048f },
            { 24, 30,  -5.2f,   -60,    1,   .05f  },
            { 30, 26.5f,-3.8f, -105,    0,   .05f  },
            { 35, 23,  -3.15f, -151,  -1.2f, .046f },
            { 39, 20.6f,-2.35f,-190,   -3,   .04f  },
            { 44, 18.6f,-1.1f, -247,   -6,   .032f },
            { 48, 17.6f, .095f,-298,   -9,   .028f },
            { 53, 16.3f, 2.3f, -366,  -14,   .026f },
            { 60, 14.5f, 7.8f, -470,  -23,   .025f }
        };

        public const float Duration = 60;
        public float Time { get; private set; }
        public float DiscTime { get; private set; }
        public bool Automatic { get; private set; } = true;
        public bool Playing = true;
        public bool Seeking;
        public Vector4 View { get; private set; }
        public float Beta { get; private set; }
        public float Fade => Automatic && Playing && !Seeking
            ? Mathf.Min(1, Mathf.Min((Duration - Time) * 1.6f, .66f + Time * 1.1f)) : 1;

        Vector4 target;
        float targetBeta, returning;

        void Sample()
        {
            int last = Path.GetLength(0) - 1;
            int i = 0;
            while (i < last - 1 && Time > Path[i + 1, 0]) i++;
            int a = Mathf.Max(0, i - 1), c = i + 1, d = Mathf.Min(last, i + 2);
            float dt = Path[c, 0] - Path[i, 0];
            float p = (Time - Path[i, 0]) / dt;

            // Cubic Hermite tangents account for the unequal keyframe spacing.
            float Interpolate(int k)
            {
                float x = Path[i, k], y = Path[c, k];
                float m = (y - Path[a, k]) * dt / (Path[c, 0] - Path[a, 0]);
                float n = (Path[d, k] - x) * dt / (Path[d, 0] - Path[i, 0]);
                return x + p * (m + p * (3 * (y - x) - 2 * m - n + p * (2 * (x - y) + m + n)));
            }
            target = new Vector4(Interpolate(1), Interpolate(2), Interpolate(3), Interpolate(4));
            targetBeta = Interpolate(5);
        }

        public void Seek(float seconds)
        {
            Time = DiscTime = Mathf.Clamp(seconds, 0, Duration);
            Automatic = true;
            returning = 0;
            Sample();
            View = target;
            Beta = targetBeta;
        }

        public void SetAutomatic(bool automatic)
        {
            if (Automatic == automatic) return;
            Automatic = automatic;
            if (automatic)
            {
                Sample();
                var view = View;
                view.z += 360 * Mathf.Round((target.z - view.z) / 360);
                View = view;
                returning = 1;
            }
            else
            {
                target = View;
                targetBeta = Beta;
                returning = 0;
            }
        }

        public void Orbit(float dx, float dy, float zoom)
        {
            SetAutomatic(false);
            target.x = Mathf.Clamp(target.x * zoom, 7, 105);
            target.y = Mathf.Clamp(target.y - dy * .12f, -89, 89);
            target.z -= dx * .19f;
        }

        public bool Tick(float dt, float speed)
        {
            bool advance = Playing && !Seeking;
            if (advance)
            {
                DiscTime += dt * speed;
                if (Automatic)
                {
                    Time += dt * speed;
                    if (Time >= Duration) Seek(Time % Duration);
                    else Sample();
                }
            }
            if (!advance && View == target && Beta == targetBeta) return false;
            returning = Mathf.Max(0, returning - dt);
            float blend = Automatic ? (returning > 0 ? Mathf.Clamp01(dt * 4 / returning) : 1)
                                    : 1 - Mathf.Exp(-dt * 16);
            View = Vector4.Lerp(View, target, blend);
            Beta = Mathf.Lerp(Beta, targetBeta, blend);
            if ((View - target).sqrMagnitude < 0.000002f && Mathf.Abs(Beta - targetBeta) < 0.00001f)
            {
                View = target;
                Beta = targetBeta;
            }
            return true;
        }
    }
}
