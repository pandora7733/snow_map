using System;
using System.IO;
using UnityEngine;

namespace Periapsis
{
    [ExecuteAlways, RequireComponent(typeof(Camera)), DisallowMultipleComponent]
    public sealed class PeriapsisPlayer : MonoBehaviour
    {
        public enum ResolutionLimit { Auto, P720 = 720, P1080 = 1080, P1440 = 1440, UHD = 2160 }

        [SerializeField] MeshRenderer display;
        [Tooltip("Editor preview in seconds. Play always starts at zero.")]
        [SerializeField, Range(0, Flight.Duration)] float previewTime = 12;
        [Range(.25f, 2)] public float speed = 1;
        public ResolutionLimit resolution;
        [Range(-3, 2)] public float exposure;
        [Range(0, 2)] public float glow = 1;
        [Tooltip("Fine filament detail in mip levels. Lower this to reduce shimmer during motion.")]
        [Range(0, 5)] public float discDetail = 5;
        public bool lens = true;
        public bool doppler = true;
        public bool disc = true;

        Camera observer;
        PeriapsisRenderer rendererState;
        PeriapsisControls controls;
        Flight flight;
        int autoLimit, frames;
        float sampleDuration;
        bool dirty, capture;

        internal Vector2Int Size { get; private set; }

        void OnEnable()
        {
            observer = GetComponent<Camera>();
            flight = new Flight { Playing = Application.IsPlaying(gameObject) };
            flight.Seek(flight.Playing ? 0 : previewTime);
            autoLimit = 1080;
            frames = 0;
            sampleDuration = 0;
            dirty = true;
            if (flight.Playing) controls = new PeriapsisControls(this, flight);
        }

        void OnDisable()
        {
            controls?.Dispose();
            controls = null;
            rendererState?.Dispose();
            rendererState = null;
        }

        void OnValidate() => dirty = true;
        void OnGUI() => controls?.Draw();

        void Update()
        {
            if (!display || !display.sharedMaterial) return;
            if (Application.IsPlaying(gameObject))
            {
                float dt = UnityEngine.Time.unscaledDeltaTime;
                controls?.ReadInput(dt);
                dirty |= flight.Tick(dt, speed);
                if (resolution == ResolutionLimit.Auto && flight.Playing && !flight.Seeking && Application.isFocused)
                    AdaptResolution(dt);
            }
            else if (dirty)
            {
                flight.Seek(previewTime);
            }

            int cap = resolution != ResolutionLimit.Auto ? (int)resolution : flight.Playing ? autoLimit : 2160;
            int w = Mathf.Max(2, observer.pixelWidth), h = Mathf.Max(2, observer.pixelHeight);
            float scale = Mathf.Min(1, Mathf.Min((float)cap / h, cap * (16f / 9) / w));
            Size = new Vector2Int(Mathf.Max(2, Mathf.RoundToInt(w * scale)), Mathf.Max(2, Mathf.RoundToInt(h * scale)));

            rendererState ??= new PeriapsisRenderer(display);
            dirty |= rendererState.Resize(Size.x, Size.y, observer.aspect);
            if (!dirty && !capture) return;
            var view = flight.View;
            var pose = new Vector4(view.x, view.y * Mathf.Deg2Rad, view.z * Mathf.Deg2Rad, view.w * Mathf.Deg2Rad);
            var effects = new Vector4(lens ? 1 : 0, doppler ? 1 : 0, disc ? 1 : 0, discDetail);
            var tone = new Vector4(Mathf.Pow(2, exposure), glow, capture ? 1 : flight.Fade, 0);
            rendererState.Draw(pose, flight.DiscTime, flight.Beta, effects, tone);
            dirty = capture;
            if (capture)
            {
                capture = false;
                SaveFrame();
            }
        }

        void AdaptResolution(float dt)
        {
            sampleDuration += dt;
            if (++frames < 48 && sampleDuration < 1.5f) return;
            float ms = sampleDuration * 1000 / frames;
            if (ms > 33) autoLimit = Mathf.Max(720, autoLimit - 180);
            if (ms < 19) autoLimit = Mathf.Min(1440, autoLimit + 120);
            frames = 0;
            sampleDuration = 0;
        }

        internal void Redraw() => dirty = true;
        internal void Capture() => capture = true;

        void SaveFrame()
        {
            try
            {
                var dir = Path.Combine(Application.persistentDataPath, "Periapsis");
                Directory.CreateDirectory(dir);
                var path = Path.Combine(dir, $"Periapsis-{DateTime.Now:yyyyMMdd-HHmmss-fff}.png");
                rendererState.SavePng(path);
                Debug.Log($"Periapsis PNG  {path}", this);
                controls?.Notify($"PNG 저장 완료  ·  {Size.x} × {Size.y}");
            }
            catch (Exception e) when (e is IOException or UnauthorizedAccessException)
            {
                controls?.Notify("PNG 저장 실패  ·  콘솔을 확인하세요");
                Debug.LogException(e, this);
            }
        }
    }
}
