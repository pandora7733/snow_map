using System;
using UnityEngine;

namespace SnowMap
{
    /// <summary>
    /// 애니메이션 파일 없이 걷기, 달리기, 점프 동작을 만드는 임시 애니메이션.
    /// 발이 땅에 닿아 있는 동안 미끄러지지 않도록 이동 거리에 맞춰 다리를 움직입니다.
    /// 모든 뼈는 기본 자세에서 회전이 0이고, 캐릭터는 +Z를 바라봐야 합니다.
    /// </summary>
    [DefaultExecutionOrder(50)]
    public sealed class CharacterMotion : MonoBehaviour
    {
        [Serializable]
        public struct Side
        {
            public Transform arm, elbow, wrist, leg, knee, ankle;
        }

        public Transform center, upperBody, chest, neck, head;
        public Side left, right;
        [Tooltip("팔을 옆으로 내리는 각도")]
        public float armLower = 36f;

        struct LegRest
        {
            public Vector3 hip;
            public float thighLength, shinLength, thighAngle, shinAngle, ankleHeight;
        }

        LegRest leftRest, rightRest;
        Vector3 centerRest;
        float phase, speed, targetSpeed, air, leftGround, rightGround;
        bool airborne;

        /// <param name="groundSpeed">땅 위에서의 이동 속도(초당 미터)</param>
        public void SetMotion(float groundSpeed, bool inAir)
        {
            targetSpeed = groundSpeed;
            airborne = inAir;
        }

        void Awake()
        {
            // 캐릭터 모델 파일이 없는 프로젝트에서는 움직일 뼈대가 없습니다.
            if (center == null)
            {
                enabled = false;
                return;
            }
            centerRest = center.localPosition;
            leftRest = Measure(left);
            rightRest = Measure(right);
        }

        LegRest Measure(Side side)
        {
            Vector3 hip = transform.InverseTransformPoint(side.leg.position);
            Vector3 knee = transform.InverseTransformPoint(side.knee.position);
            Vector3 ankle = transform.InverseTransformPoint(side.ankle.position);
            return new LegRest
            {
                hip = hip,
                thighLength = new Vector2(knee.y - hip.y, knee.z - hip.z).magnitude,
                shinLength = new Vector2(ankle.y - knee.y, ankle.z - knee.z).magnitude,
                thighAngle = ForwardAngle(knee - hip),
                shinAngle = ForwardAngle(ankle - knee),
                ankleHeight = ankle.y,
            };
        }

        // 아래를 향한 방향에서 앞으로 기운 각도
        static float ForwardAngle(Vector3 v) => Mathf.Atan2(v.z, -v.y) * Mathf.Rad2Deg;

        void LateUpdate()
        {
            float dt = Time.deltaTime;
            speed = Mathf.Lerp(speed, targetSpeed, 1f - Mathf.Exp(-10f * dt));
            air = Mathf.MoveTowards(air, airborne ? 1f : 0f, dt * 6f);

            float move = Mathf.Clamp01(speed / 1.2f);
            float run = Mathf.InverseLerp(3f, 6f, speed);
            float cycle = Mathf.Lerp(0.78f, 0.6f, Mathf.InverseLerp(1.5f, 6f, speed));
            float stance = Mathf.Lerp(0.58f, 0.34f, run);
            phase = Mathf.Repeat(phase + dt / cycle, 1f);

            float stride = speed * cycle * stance;
            float breath = Mathf.Sin(Time.time * 1.8f);
            float bounce = Mathf.Cos(phase * 4f * Mathf.PI) * Mathf.Lerp(0.015f, 0.035f, run) * move;

            // 비탈에서는 두 발을 각각의 땅 높이에 맞추고, 낮은 발에 맞춰 몸을 내립니다.
            float follow = 1f - Mathf.Exp(-14f * dt);
            leftGround = Mathf.Lerp(leftGround, GroundOffset(leftRest), follow);
            rightGround = Mathf.Lerp(rightGround, GroundOffset(rightRest), follow);
            float hipDrop = Mathf.Lerp(0.004f, Mathf.Lerp(0.02f, 0.05f, run), move) + bounce
                            - Mathf.Min(0f, Mathf.Min(leftGround, rightGround)) * (1f - air);
            center.localPosition = centerRest + Vector3.down * hipDrop;

            MoveLeg(left, leftRest, true, phase, stride, stance, run, move, leftGround, hipDrop);
            MoveLeg(right, rightRest, false, Mathf.Repeat(phase + 0.5f, 1f), stride, stance, run, move,
                rightGround, hipDrop);

            // 왼발이 앞에 있을 때 왼팔은 뒤로 갑니다.
            float swing = Mathf.Cos(phase * 2f * Mathf.PI) * move * (1f - air);
            float lean = Mathf.Lerp(2f, 13f, run) * move + air * 6f;
            float twist = swing * Mathf.Lerp(5f, 10f, run);
            upperBody.localRotation = Quaternion.Euler(lean * 0.6f + breath * 0.5f, -twist * 0.5f, 0f);
            chest.localRotation = Quaternion.Euler(lean * 0.4f + breath * 0.6f, -twist * 0.5f, 0f);
            neck.localRotation = Quaternion.Euler(-lean * 0.4f, twist * 0.5f, 0f);
            head.localRotation = Quaternion.Euler(-lean * 0.4f - breath * 0.5f, twist * 0.5f, 0f);

            float armSwing = swing * Mathf.Lerp(20f, 42f, run);
            float elbowBend = Mathf.Lerp(Mathf.Lerp(10f, 22f, move), 78f, run);
            MoveArm(left, 1f, armSwing, elbowBend, breath);
            MoveArm(right, -1f, -armSwing, elbowBend, breath);
        }

        void MoveLeg(Side side, LegRest rest, bool isLeft, float t, float stride, float stance, float run,
            float move, float ground, float hipDrop)
        {
            Vector3 foot = new Vector3(0f, rest.ankleHeight, 0f);
            float pitch;
            if (t < stance)
            {
                // 땅을 디딘 발은 몸과 같은 속도로 뒤로 갑니다.
                float s = t / stance;
                foot.z = Mathf.Lerp(0.5f, -0.5f, s) * stride;
                pitch = (Mathf.Lerp(-14f, 0f, s * 5f) + Mathf.SmoothStep(0f, 32f, (s - 0.6f) / 0.4f)) * move;
            }
            else
            {
                float s = (t - stance) / (1f - stance);
                foot.z = Mathf.Lerp(-0.5f, 0.5f, Mathf.SmoothStep(0f, 1f, s)) * stride;
                foot.y += Mathf.Sin(s * Mathf.PI) * Mathf.Lerp(0.1f, 0.34f, run) * move;
                pitch = Mathf.Lerp(32f, -14f, Mathf.SmoothStep(0f, 1f, s)) * move
                        + Mathf.Sin(s * Mathf.PI) * 25f * run;
            }
            // 뒤꿈치가 들리면 발목도 함께 올라갑니다.
            foot.y += Mathf.Sin(Mathf.Max(0f, pitch) * Mathf.Deg2Rad) * 0.12f + ground;

            // 공중에서는 한쪽 무릎을 더 접습니다.
            foot.z = Mathf.Lerp(foot.z, isLeft ? 0.16f : -0.2f, air);
            foot.y = Mathf.Lerp(foot.y, rest.ankleHeight + (isLeft ? 0.3f : 0.14f), air);
            pitch = Mathf.Lerp(pitch, 30f, air);

            // 두 뼈 IK: 엉덩이에서 발목까지의 거리로 무릎 각도를 구합니다.
            Vector3 toFoot = new Vector3(0f, foot.y - (rest.hip.y - hipDrop), foot.z - rest.hip.z);
            float a = rest.thighLength, b = rest.shinLength;
            float distance = Mathf.Clamp(toFoot.magnitude, Mathf.Abs(a - b) + 0.02f, (a + b) * 0.999f);
            float direction = ForwardAngle(toFoot);
            float thigh = direction + AngleOpposite(b, a, distance);
            float shin = direction - AngleOpposite(a, b, distance);

            float thighTurn = -(thigh - rest.thighAngle);
            float shinTurn = -(shin - rest.shinAngle);
            side.leg.localRotation = Quaternion.Euler(thighTurn, 0f, 0f);
            side.knee.localRotation = Quaternion.Euler(shinTurn - thighTurn, 0f, 0f);
            side.ankle.localRotation = Quaternion.Euler(pitch - shinTurn, 0f, 0f);
        }

        static float AngleOpposite(float opposite, float a, float b) =>
            Mathf.Acos(Mathf.Clamp((a * a + b * b - opposite * opposite) / (2f * a * b), -1f, 1f)) * Mathf.Rad2Deg;

        void MoveArm(Side side, float sign, float swing, float bend, float breath)
        {
            float lower = armLower + breath * 0.8f - air * 28f;
            side.arm.localRotation = Quaternion.Euler(swing, 0f, 0f) * Quaternion.Euler(0f, 0f, sign * lower);
            Vector3 forearm = Quaternion.Inverse(side.elbow.rotation) * (side.wrist.position - side.elbow.position);
            side.elbow.localRotation =
                Quaternion.AngleAxis(bend, Vector3.Cross(forearm, Vector3.forward).normalized);
        }

        float GroundOffset(LegRest rest)
        {
            if (airborne)
                return 0f;
            Vector3 origin = transform.TransformPoint(new Vector3(rest.hip.x, 0.7f, 0f));
            if (!Physics.Raycast(origin, Vector3.down, out RaycastHit hit, 1.3f))
                return 0f;
            return Mathf.Clamp(hit.point.y - transform.position.y, -0.3f, 0.35f);
        }
    }
}
