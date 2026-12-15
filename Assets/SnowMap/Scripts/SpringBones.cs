using System;
using UnityEngine;

namespace SnowMap
{
    /// <summary>머리카락과 옷자락이 움직임을 따라 흔들리게 합니다.</summary>
    [DefaultExecutionOrder(100)]
    public sealed class SpringBones : MonoBehaviour
    {
        [Serializable]
        public struct Capsule
        {
            public Transform from, to;
            public float radius;
        }

        [Tooltip("부모가 자식보다 앞에 오도록 정렬된 뼈 목록")]
        public Transform[] bones = Array.Empty<Transform>();
        [Tooltip("각 뼈가 향하는 끝점(뼈 기준 좌표)")]
        public Vector3[] tails = Array.Empty<Vector3>();
        [Tooltip("옷이 파고들지 않게 막는 다리와 몸통")]
        public Capsule[] colliders = Array.Empty<Capsule>();
        [Tooltip("원래 모양으로 돌아가려는 힘")]
        public float stiffness = 14f;
        public float gravity = 2.5f;
        [Range(0f, 1f)] public float damping = 0.12f;
        [Tooltip("캐릭터가 이동할 때 뒤로 끌리는 정도")]
        [Range(0f, 1f)] public float movementDrag = 0.12f;

        [Tooltip("각 뼈가 원래 방향에서 벗어날 수 있는 최대 각도. 옷이 뒤집히지 않게 합니다.")]
        public float[] maxAngles = Array.Empty<float>();

        const float Step = 1f / 60f;

        Vector3[] current, previous;
        Quaternion[] rest;
        Vector3 lastRoot;
        float accumulated;

        void Start()
        {
            rest = new Quaternion[bones.Length];
            current = new Vector3[bones.Length];
            previous = new Vector3[bones.Length];
            for (int i = 0; i < bones.Length; i++)
                rest[i] = bones[i].localRotation;
            ResetPose();
        }

        void ResetPose()
        {
            for (int i = 0; i < bones.Length; i++)
            {
                bones[i].localRotation = rest[i];
                current[i] = previous[i] = bones[i].TransformPoint(tails[i]);
            }
            lastRoot = transform.position;
        }

        void LateUpdate()
        {
            Vector3 moved = transform.position - lastRoot;
            if (moved.sqrMagnitude > 9f)
            {
                ResetPose(); // 순간이동했을 때
                return;
            }
            lastRoot = transform.position;

            // 빠르게 달려도 옷이 수평으로 눕지 않도록 이동의 일부만 전달합니다.
            Vector3 carried = moved * (1f - movementDrag);
            carried.y = Mathf.Lerp(carried.y, moved.y, 0.8f);
            for (int i = 0; i < bones.Length; i++)
            {
                current[i] += carried;
                previous[i] += carried;
            }

            accumulated = Mathf.Min(accumulated + Time.deltaTime, Step * 3f);
            int steps = Mathf.FloorToInt(accumulated / Step);
            accumulated -= steps * Step;
            for (int s = 0; s < steps; s++)
                for (int i = 0; i < bones.Length; i++)
                    Simulate(i);

            for (int i = 0; i < bones.Length; i++)
                Aim(i);
        }

        void Simulate(int i)
        {
            bones[i].localRotation = rest[i];
            Vector3 origin = bones[i].position;
            Vector3 target = bones[i].TransformPoint(tails[i]);
            float length = (target - origin).magnitude;

            Vector3 next = current[i] + (current[i] - previous[i]) * (1f - damping)
                           + (target - current[i]) * Mathf.Min(1f, stiffness * stiffness * Step * Step)
                           + Vector3.down * (gravity * Step * Step);
            next = origin + (next - origin).normalized * length;
            foreach (Capsule capsule in colliders)
            {
                Vector3 a = capsule.from.position, ab = capsule.to.position - a;
                float t = Mathf.Clamp01(Vector3.Dot(next - a, ab) / ab.sqrMagnitude);
                Vector3 nearest = a + ab * t;
                Vector3 away = next - nearest;
                if (away.sqrMagnitude < capsule.radius * capsule.radius)
                    next = origin
                           + (nearest + away.normalized * capsule.radius - origin).normalized * length;
            }
            next = origin + Vector3.RotateTowards(target - origin, next - origin, maxAngles[i] * Mathf.Deg2Rad, 0f);
            previous[i] = current[i];
            current[i] = next;
            Aim(i);
        }

        void Aim(int i)
        {
            bones[i].localRotation = rest[i];
            Vector3 from = bones[i].TransformPoint(tails[i]) - bones[i].position;
            bones[i].rotation = Quaternion.FromToRotation(from, current[i] - bones[i].position) * bones[i].rotation;
        }
    }
}
