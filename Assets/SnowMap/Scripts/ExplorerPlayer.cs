using System;
using UnityEngine;
using UnityEngine.InputSystem;

namespace SnowMap
{
    /// <summary>맵을 걷고 뛰고 날아다니며 확인하는 3인칭 테스트 캐릭터</summary>
    [RequireComponent(typeof(CharacterController))]
    public sealed class ExplorerPlayer : MonoBehaviour
    {
        /// <summary>숫자 키로 순간이동할 지점. position은 맵의 (X, Z) 좌표입니다.</summary>
        [Serializable]
        public struct Spot
        {
            public string name;
            public Vector2 position;
        }

        [Header("이동 속도 (초당 미터)")]
        public float walkSpeed = 2.4f;
        public float runSpeed = 6.5f;
        public float flySpeed = 40f;
        public float fastFlySpeed = 160f;

        [Header("점프와 시점")]
        public float jumpHeight = 1.1f;
        public float gravity = 20f;
        public float mouseSensitivity = 0.1f;
        [Tooltip("캐릭터와 카메라 사이의 거리. 게임 중 마우스 휠로 조절합니다.")]
        public float cameraDistance = 3.6f;
        public float cameraHeight = 1.35f;
        [Tooltip("이동 방향으로 몸을 돌리는 빠르기")]
        public float turnSpeed = 12f;
        public CharacterMotion character;

        [Header("맵")]
        public Camera view;
        public float seaLevel = 50f;
        public Spot[] spots = Array.Empty<Spot>();

        const float MaxFallSpeed = 50f;
        const float MapTop = 1500f;

        CharacterController controller;
        Vector3 groundNormal = Vector3.up;
        Vector3 lastLandPosition;
        Vector3 previousPosition;
        float verticalSpeed;
        float yaw;
        float pitch = 12f;
        float shownDistance;
        float airTime;
        float shownSpeed;
        bool flying;
        bool showHelp = true;
        GUIStyle hudStyle;

        public bool IsFlying => flying;

        /// <summary>카메라가 바라보는 방향(도)</summary>
        public void SetView(float newYaw, float newPitch)
        {
            yaw = newYaw;
            pitch = newPitch;
        }

        void Awake()
        {
            controller = GetComponent<CharacterController>();
            lastLandPosition = previousPosition = transform.position;
            yaw = transform.eulerAngles.y;
            shownDistance = cameraDistance;
        }

        void Start() => SetCursorLocked(true);

        void OnDisable() => SetCursorLocked(false);

        void Update()
        {
            Keyboard keyboard = Keyboard.current;
            if (keyboard == null)
                return;

            Look(keyboard);
            HandleShortcuts(keyboard);
            if (flying)
                Fly(keyboard);
            else
                Walk(keyboard);

            if (Time.deltaTime > 0f)
            {
                float speed = (transform.position - previousPosition).magnitude / Time.deltaTime;
                shownSpeed = Mathf.Lerp(shownSpeed, speed, 10f * Time.deltaTime);
            }
            previousPosition = transform.position;
        }

        void LateUpdate()
        {
            airTime = controller.isGrounded ? 0f : airTime + Time.deltaTime;
            if (character != null)
            {
                Vector3 velocity = controller.velocity;
                character.SetMotion(flying ? 0f : new Vector2(velocity.x, velocity.z).magnitude,
                    flying || airTime > 0.15f);
            }
            PlaceCamera();
        }

        void PlaceCamera()
        {
            Quaternion rotation = Quaternion.Euler(pitch, yaw, 0f);
            Vector3 pivot = transform.position + Vector3.up * cameraHeight;
            Vector3 back = rotation * Vector3.back;

            // 카메라가 언덕이나 벽 속으로 들어가지 않도록 앞으로 당깁니다.
            float distance = cameraDistance;
            if (Physics.SphereCast(pivot, 0.25f, back, out RaycastHit hit, cameraDistance))
                distance = hit.distance;
            shownDistance = distance < shownDistance
                ? distance
                : Mathf.Lerp(shownDistance, distance, 1f - Mathf.Exp(-6f * Time.deltaTime));
            view.transform.SetPositionAndRotation(pivot + back * shownDistance, rotation);
        }

        void Turn(Vector3 direction)
        {
            direction.y = 0f;
            if (direction.sqrMagnitude < 0.001f)
                return;
            transform.rotation = Quaternion.Slerp(transform.rotation, Quaternion.LookRotation(direction),
                1f - Mathf.Exp(-turnSpeed * Time.deltaTime));
        }

        void Look(Keyboard keyboard)
        {
            Mouse mouse = Mouse.current;
            if (keyboard.escapeKey.wasPressedThisFrame)
                SetCursorLocked(false);
            else if (mouse != null && mouse.leftButton.wasPressedThisFrame)
                SetCursorLocked(true);

            if (mouse == null || Cursor.lockState != CursorLockMode.Locked)
                return;
            Vector2 delta = mouse.delta.ReadValue() * mouseSensitivity;
            pitch = Mathf.Clamp(pitch - delta.y, -60f, 80f);
            yaw += delta.x;

            float scroll = mouse.scroll.ReadValue().y;
            if (scroll != 0f)
                cameraDistance = Mathf.Clamp(cameraDistance * (scroll > 0f ? 0.88f : 1.14f), 1.5f, 15f);
        }

        void HandleShortcuts(Keyboard keyboard)
        {
            if (keyboard.hKey.wasPressedThisFrame)
                showHelp = !showHelp;
            if (keyboard.fKey.wasPressedThisFrame)
            {
                flying = !flying;
                verticalSpeed = 0f;
            }
            for (int i = 0; i < spots.Length && i < 9; i++)
                if (keyboard[Key.Digit1 + i].wasPressedThisFrame)
                    TeleportTo(i);
        }

        void Walk(Keyboard keyboard)
        {
            bool grounded = controller.isGrounded;
            float slope = Vector3.Angle(groundNormal, Vector3.up);
            bool tooSteep = grounded && slope > controller.slopeLimit;

            if (grounded && verticalSpeed < 0f)
                verticalSpeed = -3f; // 내리막에서 땅에 붙어 있게 합니다.
            if (grounded && !tooSteep && keyboard.spaceKey.wasPressedThisFrame)
                verticalSpeed = Mathf.Sqrt(2f * gravity * jumpHeight);
            verticalSpeed = Mathf.Max(verticalSpeed - gravity * Time.deltaTime, -MaxFallSpeed);

            Vector2 input = ReadMove(keyboard);
            float speed = keyboard.leftShiftKey.isPressed ? runSpeed : walkSpeed;
            Vector3 velocity = Quaternion.Euler(0f, yaw, 0f) * new Vector3(input.x, 0f, input.y) * speed;
            Turn(velocity);
            if (tooSteep)
            {
                // 걸을 수 없는 절벽에서는 아래로 미끄러집니다.
                Vector3 downhill = new Vector3(groundNormal.x, 0f, groundNormal.z).normalized;
                velocity = velocity * 0.3f + downhill * 5f;
            }
            velocity.y = verticalSpeed;

            CollisionFlags hit = controller.Move(velocity * Time.deltaTime);
            if ((hit & CollisionFlags.Above) != 0 && verticalSpeed > 0f)
                verticalSpeed = 0f;

            if (transform.position.y < seaLevel - 0.8f)
                MoveTo(lastLandPosition); // 바다에 빠지면 마지막으로 서 있던 땅으로 돌아옵니다.
            else if (controller.isGrounded && transform.position.y > seaLevel + 0.5f)
                lastLandPosition = transform.position;
        }

        void Fly(Keyboard keyboard)
        {
            Vector2 input = ReadMove(keyboard);
            Vector3 direction = Quaternion.Euler(pitch, yaw, 0f) * new Vector3(input.x, 0f, input.y);
            Turn(direction);
            if (keyboard.eKey.isPressed) direction += Vector3.up;
            if (keyboard.qKey.isPressed) direction += Vector3.down;

            float speed = keyboard.leftShiftKey.isPressed ? fastFlySpeed : flySpeed;
            Vector3 motion = Vector3.ClampMagnitude(direction, 1f) * (speed * Time.deltaTime);
            motion.y = Mathf.Max(motion.y, seaLevel + 1f - transform.position.y);
            controller.Move(motion);
        }

        static Vector2 ReadMove(Keyboard keyboard)
        {
            Vector2 input = Vector2.zero;
            if (keyboard.wKey.isPressed) input.y += 1f;
            if (keyboard.sKey.isPressed) input.y -= 1f;
            if (keyboard.dKey.isPressed) input.x += 1f;
            if (keyboard.aKey.isPressed) input.x -= 1f;
            return input.normalized;
        }

        public void TeleportTo(int index)
        {
            Vector2 target = spots[index].position;
            if (TryFindGround(target, out RaycastHit hit) && hit.point.y > seaLevel)
                MoveTo(hit.point + Vector3.up * 0.2f);
            else
                Debug.LogWarning($"'{spots[index].name}' 위치가 바다이거나 땅이 없어 이동하지 않았습니다.");
        }

        public static bool TryFindGround(Vector2 position, out RaycastHit hit) =>
            Physics.Raycast(new Vector3(position.x, MapTop, position.y), Vector3.down, out hit, MapTop * 2f);

        void MoveTo(Vector3 position)
        {
            // CharacterController가 켜져 있으면 위치를 직접 바꿀 수 없습니다.
            controller.enabled = false;
            transform.position = position;
            controller.enabled = true;
            previousPosition = position;
            groundNormal = Vector3.up;
            verticalSpeed = 0f;
        }

        void OnControllerColliderHit(ControllerColliderHit hit)
        {
            if (hit.normal.y > 0.05f)
                groundNormal = hit.normal;
        }

        static void SetCursorLocked(bool locked)
        {
            Cursor.lockState = locked ? CursorLockMode.Locked : CursorLockMode.None;
            Cursor.visible = !locked;
        }

        void OnGUI()
        {
            hudStyle ??= new GUIStyle(GUI.skin.box)
            {
                alignment = TextAnchor.UpperLeft, fontSize = 15, padding = new RectOffset(12, 12, 10, 10),
                normal = { textColor = Color.white },
            };

            Vector3 p = transform.position;
            string text = $"{(flying ? "비행" : "걷기")}   속도 {shownSpeed:0.0} m/s\n"
                + $"위치 X {p.x:0}  Z {p.z:0}   해발 {p.y - seaLevel:0} m";
            if (!flying)
                text += $"   경사 {Vector3.Angle(groundNormal, Vector3.up):0}도";
            if (showHelp)
            {
                text += "\n\nWASD 이동   Shift 달리기   Space 점프   휠 카메라 거리\nF 비행 켜기/끄기 (E 위로, Q 아래로)"
                    + "\nEsc 마우스 풀기   클릭 마우스 잠그기   H 도움말\n";
                for (int i = 0; i < spots.Length && i < 9; i++)
                    text += $"\n{i + 1}  {spots[i].name}";
            }

            var content = new GUIContent(text);
            Vector2 size = hudStyle.CalcSize(content);
            GUI.Box(new Rect(12f, 12f, size.x, size.y), content, hudStyle);
        }
    }
}
