using System;
using UnityEngine;
using UnityEngine.InputSystem;

namespace Periapsis
{
    internal sealed class PeriapsisControls : IDisposable
    {
        static readonly Color Paper = new(1, .98f, .95f);
        static readonly Color Sand = new(1, .81f, .60f);
        static readonly Color Muted = new(.76f, .76f, .8f);
        static readonly Color Surface = new(.047f, .048f, .065f, .94f);
        static readonly Color Track = new(1, 1, 1, .24f);
        static readonly Color Highlight = new(1, .76f, .56f, .18f);
        static readonly float[] Speeds = { .25f, .5f, 1, 1.5f, 2 };
        static readonly string[] SpeedLabels = { "¼", "½", "1", "1.5", "2" };
        static readonly string[] Limits = { "자동", "720p", "1080p", "1440p", "4K" };
        static readonly PeriapsisPlayer.ResolutionLimit[] Resolutions =
            (PeriapsisPlayer.ResolutionLimit[])Enum.GetValues(typeof(PeriapsisPlayer.ResolutionLimit));

        readonly PeriapsisPlayer player;
        readonly Flight flight;
        readonly Font font;
        GUIStyle label;
        bool panel, hidden, orbiting;
        float lastInput, toastUntil;
        string toast;
        Vector2 pointer;

        float Scale => Mathf.Max(.1f, Mathf.Min(Mathf.Clamp(Screen.height / 900f, .8f, 2.5f),
                                                Mathf.Min(Screen.width / 660f, Screen.height / 510f)));
        float Width => Screen.width / Scale;
        float Height => Screen.height / Scale;
        Rect Panel => new(Width - 356, 78, 326, 332);
        bool OverControls => new Rect(0, 0, Width, Height).Contains(pointer) &&
                             (pointer.y > Height - 96 || (pointer.y < 78 && pointer.x > Width - 320)
                              || (panel && Panel.Contains(pointer)));
        bool Visible => !hidden && (panel || !flight.Playing || flight.Seeking || Time.unscaledTime - lastInput < 3.7f);

        public PeriapsisControls(PeriapsisPlayer player, Flight flight)
        {
            this.player = player;
            this.flight = flight;
            font = Font.CreateDynamicFontFromOSFont(new[] { "Malgun Gothic", "Apple SD Gothic Neo", "Noto Sans CJK KR", "Arial" }, 16);
            lastInput = Time.unscaledTime;
        }

        public void Dispose()
        {
            if (!font) return;
            if (Application.isPlaying) UnityEngine.Object.Destroy(font);
            else UnityEngine.Object.DestroyImmediate(font);
        }

        public void Notify(string message)
        {
            toast = message;
            toastUntil = Time.unscaledTime + 2;
        }

        void Restart()
        {
            flight.Seek(0);
            flight.Playing = true;
            player.Redraw();
        }

        static void Fullscreen()
        {
#if UNITY_EDITOR
            var game = UnityEditor.EditorWindow.focusedWindow;
            if (game && game.GetType().Name == "GameView") game.maximized = !game.maximized;
#else
            Screen.fullScreen = !Screen.fullScreen;
#endif
        }

        public void ReadInput(float dt)
        {
            var keys = Keyboard.current;
            if (keys != null && !keys.ctrlKey.isPressed && !keys.altKey.isPressed &&
                !keys.leftMetaKey.isPressed && !keys.rightMetaKey.isPressed)
            {
                if (keys.anyKey.wasPressedThisFrame)
                {
                    if (keys.hKey.wasPressedThisFrame) { hidden = Visible; panel = false; }
                    if (keys.escapeKey.wasPressedThisFrame) { hidden = false; panel = false; }
                    if (keys.spaceKey.wasPressedThisFrame) flight.Playing = !flight.Playing;
                    if (keys.rKey.wasPressedThisFrame) Restart();
                    if (keys.pKey.wasPressedThisFrame) player.Capture();
                    if (keys.fKey.wasPressedThisFrame) Fullscreen();
                    if (keys.aKey.wasPressedThisFrame) flight.SetAutomatic(true);
                    lastInput = Time.unscaledTime;
                    player.Redraw();
                }
                float dx = keys.rightArrowKey.ReadValue() - keys.leftArrowKey.ReadValue();
                float dy = keys.upArrowKey.ReadValue() - keys.downArrowKey.ReadValue();
                float zoom = (keys.minusKey.isPressed || keys.numpadMinusKey.isPressed ? 1 : 0)
                           - (keys.equalsKey.isPressed || keys.numpadPlusKey.isPressed ? 1 : 0);
                if (dx != 0 || dy != 0 || zoom != 0)
                    flight.Orbit(dx * dt * 240, dy * dt * 240, Mathf.Exp(zoom * dt * 1.45f));
            }

            var mouse = Mouse.current;
            if (mouse == null) return;
            Vector2 position = mouse.position.ReadValue();
            pointer = new Vector2(position.x, Screen.height - position.y) / Scale;
            var delta = mouse.delta.ReadValue();
            float wheel = mouse.scroll.ReadValue().y;
            if (delta != Vector2.zero || wheel != 0 || mouse.leftButton.wasPressedThisFrame || (Visible && OverControls))
                lastInput = Time.unscaledTime;
            if (mouse.leftButton.wasPressedThisFrame)
            {
                orbiting = !Visible || !OverControls;
                if (orbiting) panel = false;
            }
            if (!mouse.leftButton.isPressed)
            {
                orbiting = false;
                flight.Seeking = false;
            }
            if (orbiting && delta != Vector2.zero && !mouse.leftButton.wasPressedThisFrame)
                flight.Orbit(delta.x, delta.y, 1);
            if (wheel != 0 && !(Visible && OverControls))
                flight.Orbit(0, 0, Mathf.Exp(-Mathf.Clamp(wheel, -260, 260) * .0012f));
        }

        static void Box(Rect r, Color color, float radius = 0)
        {
            GUI.DrawTexture(r, Texture2D.whiteTexture, ScaleMode.StretchToFill, true, 0, color, 0, radius);
        }

        void Text(Rect r, string text, int size, Color color, TextAnchor alignment = TextAnchor.MiddleLeft, bool bold = false)
        {
            label.fontSize = size;
            label.alignment = alignment;
            label.fontStyle = bold ? FontStyle.Bold : FontStyle.Normal;
            label.normal.textColor = color;
            GUI.Label(r, text, label);
        }

        bool Button(Rect r, string title, bool selected = false)
        {
            if (selected || r.Contains(Event.current.mousePosition))
                Box(r, selected ? Highlight : new Color(1,1,1,.10f), r.height / 2);
            Text(r, title, 14, selected ? Sand : Paper, TextAnchor.MiddleCenter, selected);
            return GUI.Button(r, GUIContent.none, GUIStyle.none);
        }

        float Slider(Rect r, float value, float min, float max, bool timeline = false)
        {
            int id = GUIUtility.GetControlID(FocusType.Passive, r);
            var e = Event.current;
            var type = e.GetTypeForControl(id);
            if (type == EventType.MouseDown && e.button == 0 && r.Contains(e.mousePosition))
            {
                GUIUtility.hotControl = id;
                if (timeline) flight.Seeking = true;
            }
            if (GUIUtility.hotControl == id && type is EventType.MouseDown or EventType.MouseDrag or EventType.MouseUp)
            {
                value = Mathf.Lerp(min, max, (e.mousePosition.x - r.x) / r.width);
                if (timeline) flight.Seek(value);
                if (type == EventType.MouseUp)
                {
                    GUIUtility.hotControl = 0;
                    if (timeline) flight.Seeking = false;
                }
                player.Redraw();
                e.Use();
            }
            float fill = r.width * Mathf.InverseLerp(min, max, value);
            float y = r.center.y;
            Box(new Rect(r.x, y-1.5f, r.width, 3), Track, 1.5f);
            Box(new Rect(r.x, y-1.5f, fill, 3), Sand, 1.5f);
            Box(new Rect(r.x+fill-5, y-5, 10, 10), Sand, 5);
            return value;
        }

        public void Draw()
        {
            if (!Visible && Time.unscaledTime >= toastUntil) return;
            label ??= new GUIStyle { font = font, clipping = TextClipping.Clip };
            Matrix4x4 old = GUI.matrix;
            GUI.matrix = Matrix4x4.Scale(new Vector3(Scale, Scale, 1));
            if (Visible)
            {
                Header();
                Playback();
                if (panel) Settings();
            }
            if (Time.unscaledTime < toastUntil)
            {
                var r = new Rect((Width-310)/2, Height-144, 310, 34);
                Box(r, Surface, 17);
                Text(r, toast, 14, Paper, TextAnchor.MiddleCenter);
            }
            GUI.matrix = old;
        }

        void Header()
        {
            Text(new Rect(32, 22, 220, 24), "P E R I A P S I S", 18, Sand, TextAnchor.MiddleLeft, true);
            Text(new Rect(32, 46, 200, 19), "슈바르츠실트 블랙홀", 12, Muted);
            Vector4 v = flight.View;
            Text(new Rect(Width-413, 25, 132, 34), $"{v.x:F1} Rs    /    {v.y:+0.0;-0.0;0.0}°", 13, Muted, TextAnchor.MiddleRight);
            if (Button(new Rect(Width-264, 25, 72, 34), "PNG 저장")) player.Capture();
            if (Button(new Rect(Width-190, 25, 86, 34), "관측 설정", panel)) panel = !panel;
            if (Button(new Rect(Width-102, 25, 74, 34), "전체 화면")) Fullscreen();
        }

        void Playback()
        {
            float y = Height - 83;
            if (Button(new Rect(24, y, 78, 36), flight.Playing ? "일시 정지" : "재생", true))
            {
                flight.Playing = !flight.Playing;
                player.Redraw();
            }
            if (Button(new Rect(106, y, 58, 36), "처음")) Restart();
            int second = (int)flight.Time;
            Text(new Rect(175, y, 114, 36), $"{second / 60:00}:{second % 60:00}  /  01:00", 14, Paper);
            Slider(new Rect(292, y, Width-520, 36), flight.Time, 0, Flight.Duration, true);
            if (Button(new Rect(Width-204, y, 88, 36), "자동 비행", flight.Automatic)) flight.SetAutomatic(true);
            if (Button(new Rect(Width-114, y, 88, 36), "자유 관측", !flight.Automatic)) flight.SetAutomatic(false);
            Text(new Rect(Width-396, Height-36, 364, 24), "드래그로 회전    ·    휠로 확대 및 축소    ·    H로 숨기기", 12, Muted, TextAnchor.MiddleRight);
        }

        void Settings()
        {
            Box(Panel, Surface, 16);
            float x = Panel.x + 20, y = Panel.y + 12;
            Text(new Rect(x, y, 150, 30), "관측 설정", 17, Paper, TextAnchor.MiddleLeft, true);
            if (Button(new Rect(x+192, y, 98, 30), "기본값 복원"))
            {
                player.exposure = 0;
                player.glow = player.speed = 1;
                player.resolution = PeriapsisPlayer.ResolutionLimit.Auto;
                player.lens = player.doppler = player.disc = true;
                player.Redraw();
            }
            y += 42;
            Text(new Rect(x, y, 80, 28), "노출", 14, Paper);
            player.exposure = Slider(new Rect(x+64, y, 140, 28), player.exposure, -3, 2);
            Text(new Rect(x+206, y, 80, 28), $"{player.exposure:F1} EV", 13, Sand, TextAnchor.MiddleRight);
            y += 36;
            Text(new Rect(x, y, 80, 28), "빛 번짐", 14, Paper);
            player.glow = Slider(new Rect(x+64, y, 140, 28), player.glow, 0, 2);
            Text(new Rect(x+206, y, 80, 28), $"{player.glow * 100:F0}%", 13, Sand, TextAnchor.MiddleRight);
            y += 45;
            Text(new Rect(x, y, 80, 28), "재생 속도", 13, Muted);
            for (int i = 0; i < Speeds.Length; i++)
                if (Button(new Rect(x+76+i*42, y, 42, 28), SpeedLabels[i]+"×", player.speed == Speeds[i]))
                    player.speed = Speeds[i];
            y += 36;
            Text(new Rect(x, y, 80, 22), "해상도 상한", 13, Muted);
            Text(new Rect(x+96, y, 190, 22), $"{player.Size.x} × {player.Size.y}", 13, Muted, TextAnchor.MiddleRight);
            for (int i = 0; i < Resolutions.Length; i++)
                if (Button(new Rect(x+i*58, y+30, 56, 28), Limits[i], player.resolution == Resolutions[i]))
                    player.resolution = Resolutions[i];
            y += 76;
            Box(new Rect(x, y, 286, 1), Track);
            y += 13;
            if (Button(new Rect(x, y, 96, 32), "중력 렌즈", player.lens)) Toggle(ref player.lens);
            if (Button(new Rect(x+98, y, 96, 32), "도플러 효과", player.doppler)) Toggle(ref player.doppler);
            if (Button(new Rect(x+196, y, 90, 32), "강착원반", player.disc)) Toggle(ref player.disc);
            Text(new Rect(x, y+39, 288, 22), "Rs는 슈바르츠실트 반지름입니다.", 12, Muted);
        }

        void Toggle(ref bool effect)
        {
            effect = !effect;
            player.Redraw();
        }
    }
}
