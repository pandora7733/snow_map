using System;
using System.IO;
using UnityEngine;
using Object = UnityEngine.Object;

namespace Periapsis
{
    // The camera sees a regular URP unlit quad. Its material asset stays immutable.
    internal sealed class PeriapsisRenderer : IDisposable
    {
        static readonly float[] BlurMix = { .18f, .19f, .16f, .19f, .24f, .40f };
        readonly RenderTexture[] pyramid = new RenderTexture[7];
        readonly Texture2D paths, turns, noise;
        readonly Material material;
        readonly MeshRenderer screen;
        readonly MaterialPropertyBlock display = new();
        readonly int trace, down, up, develop;
        RenderTexture frame;

        public PeriapsisRenderer(MeshRenderer screen)
        {
            this.screen = screen;
            material = new Material(screen.sharedMaterial) { hideFlags = HideFlags.HideAndDontSave };
            trace = material.FindPass("Trace");
            down = material.FindPass("Downsample");
            up = material.FindPass("Upsample");
            develop = material.FindPass("Develop");
            (paths, turns) = PhotonPaths.Integrate();
            noise = PhotonPaths.Noise();
            material.SetTexture("_Paths", paths);
            material.SetTexture("_Turns", turns);
            material.SetTexture("_Turbulence", noise);
        }

        public bool Resize(int width, int height, float aspect)
        {
            if (frame && frame.IsCreated() && frame.width == width && frame.height == height &&
                Mathf.Approximately(display.GetFloat("_Aspect"), aspect)) return false;

            Release(frame);
            // Store display RGB bytes without a second hardware sRGB transfer. Present decodes them.
            frame = new RenderTexture(width, height, 0, RenderTextureFormat.ARGB32, RenderTextureReadWrite.Linear)
            {
                name = "Periapsis • frame", hideFlags = HideFlags.HideAndDontSave,
                filterMode = FilterMode.Bilinear, wrapMode = TextureWrapMode.Clamp
            };
            frame.Create();
            display.SetTexture("_MainTex", frame);
            display.SetFloat("_Aspect", aspect);
            screen.SetPropertyBlock(display);
            material.SetVector("_Resolution", new Vector4(width, height, 0, 0));
            return true;
        }

        static RenderTexture Temporary(int width, int height)
        {
            var rt = RenderTexture.GetTemporary(width, height, 0, RenderTextureFormat.ARGBHalf, RenderTextureReadWrite.Linear);
            rt.filterMode = FilterMode.Bilinear;
            rt.wrapMode = TextureWrapMode.Clamp;
            return rt;
        }

        public void Draw(Vector4 observer, float time, float velocity, Vector4 effects, Vector4 tone)
        {
            material.SetVector("_Observer", observer);
            material.SetVector("_Clock", new Vector4(time * 7, velocity, 0, 0));
            material.SetVector("_Effects", effects);
            material.SetVector("_Tone", tone);

            var previous = RenderTexture.active;
            bool srgb = GL.sRGBWrite;
            var light = Temporary(frame.width, frame.height);
            RenderTexture blur = null;
            try
            {
                GL.sRGBWrite = false;
                Graphics.Blit(null, light, material, trace);
                if (tone.y > 0)
                {
                    var source = light;
                    for (int i = 0; i < pyramid.Length; i++)
                    {
                        pyramid[i] = Temporary(Mathf.Max(1, source.width / 2), Mathf.Max(1, source.height / 2));
                        Graphics.Blit(source, pyramid[i], material, down);
                        source = pyramid[i];
                    }
                    blur = pyramid[^1];
                    pyramid[^1] = null;
                    for (int i = BlurMix.Length - 1; i >= 0; i--)
                    {
                        material.SetTexture("_BlurTex", blur);
                        material.SetFloat("_MixBlur", BlurMix[i]);
                        var next = Temporary(pyramid[i].width, pyramid[i].height);
                        Graphics.Blit(pyramid[i], next, material, up);
                        RenderTexture.ReleaseTemporary(blur);
                        blur = next;
                    }
                }
                material.SetTexture("_BlurTex", blur ? blur : Texture2D.blackTexture);
                Graphics.Blit(light, frame, material, develop);
            }
            finally
            {
                GL.sRGBWrite = srgb;
                RenderTexture.active = previous;
                RenderTexture.ReleaseTemporary(light);
                if (blur) RenderTexture.ReleaseTemporary(blur);
                for (int i = 0; i < pyramid.Length; i++)
                {
                    if (pyramid[i]) RenderTexture.ReleaseTemporary(pyramid[i]);
                    pyramid[i] = null;
                }
            }
        }

        public void SavePng(string path)
        {
            var previous = RenderTexture.active;
            var image = new Texture2D(frame.width, frame.height, TextureFormat.RGB24, false, true);
            try
            {
                RenderTexture.active = frame;
                image.ReadPixels(new Rect(0, 0, frame.width, frame.height), 0, 0, false);
                File.WriteAllBytes(path, image.EncodeToPNG());
            }
            finally
            {
                RenderTexture.active = previous;
                Release(image);
            }
        }

        public void Dispose()
        {
            if (screen) screen.SetPropertyBlock(null);
            Release(frame);
            Release(material);
            Release(paths);
            Release(turns);
            Release(noise);
        }

        static void Release(Object resource)
        {
            if (!resource) return;
            if (Application.isPlaying) Object.Destroy(resource);
            else Object.DestroyImmediate(resource);
        }
    }
}
