using System;
using UnityEngine;

namespace Periapsis
{
    internal static class PhotonPaths
    {
        const int Columns = 1024, Rows = 2049;
        const double Step = 9.0 / (Columns - 1);

        public static (Texture2D paths, Texture2D turns) Integrate()
        {
            var paths = Table(Columns, "Periapsis • w and delay");
            var turns = Table(1, "Periapsis • turning points");
            var samples = paths.GetPixelData<Vector2>(0);
            var ends = turns.GetPixelData<Vector2>(0);
            double critical = 1.5 * Math.Sqrt(3);

            for (int row = 0; row < Rows; row++)
            {
                double q = 2.0 * row / (Rows - 1) - 1;
                double b = critical * Math.Exp(4 * q * Math.Abs(q));
                double a = 1.5 / b;
                double w = 0, v = 1, delay = 0;
                ends[row] = new Vector2(20, 0);
                bool done = false;
                for (int i = 0; i < Columns; i++)
                {
                    samples[row * Columns + i] = new Vector2((float)w, (float)delay);
                    if (done) continue;

                    // RK4 for w=b/r, v=dw/dφ and the finite part of light travel time.
                    double k1 = w * (a * w - 1);
                    double w2 = w + 0.5 * Step * v, v2 = v + 0.5 * Step * k1;
                    double k2 = w2 * (a * w2 - 1);
                    double w3 = w + 0.5 * Step * v2, v3 = v + 0.5 * Step * k2;
                    double k3 = w3 * (a * w3 - 1);
                    double w4 = w + Step * v3, v4 = v + Step * k3;
                    double k4 = w4 * (a * w4 - 1);
                    double nextW = w + Step / 6 * (v + 2 * v2 + 2 * v3 + v4);
                    double nextV = v + Step / 6 * (k1 + 2 * k2 + 2 * k3 + k4);
                    double nextDelay = delay + Step / 6 * (1 / (1 + v) + 2 / (1 + v2) + 2 / (1 + v3) + 1 / (1 + v4));

                    if (nextV <= 0 && b > critical)
                    {
                        double f = v / (v - nextV);
                        double r = b / (w + 0.5 * Step * f * v);
                        double time = b * (delay + f * (nextDelay - delay)) - r - Math.Log(r - 1);
                        ends[row] = new Vector2((float)((i + f) * Step), (float)time);
                        done = true;
                    }
                    if (nextW >= b) done = true; // Horizon
                    w = nextW;
                    v = nextV;
                    delay = nextDelay;
                }
            }
            paths.Apply(false, true);
            turns.Apply(false, true);
            return (paths, turns);
        }

        static Texture2D Table(int width, string name) => new(width, Rows, TextureFormat.RGFloat, false, true)
        {
            name = name, wrapMode = TextureWrapMode.Clamp, filterMode = FilterMode.Bilinear,
            hideFlags = HideFlags.HideAndDontSave
        };

        public static Texture2D Noise()
        {
            var texture = new Texture2D(256, 256, TextureFormat.RGBA32, true, true)
            {
                name = "Periapsis • turbulence", wrapMode = TextureWrapMode.Repeat,
                filterMode = FilterMode.Trilinear, hideFlags = HideFlags.HideAndDontSave
            };
            var bytes = texture.GetPixelData<byte>(0);
            uint seed = 12019;
            for (int i = 0; i < bytes.Length; i++)
            {
                seed ^= seed << 13;
                seed ^= seed >> 17;
                seed ^= seed << 5;
                bytes[i] = (byte)(seed & 255);
            }
            texture.Apply(true, true);
            return texture;
        }
    }
}
