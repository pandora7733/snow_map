Shader "Periapsis/Black Hole Object"
{
    Properties
    {
        [HideInInspector] _Paths ("Light paths", 2D) = "black" {}
        [HideInInspector] _Turns ("Turning points", 2D) = "black" {}
        [HideInInspector] _Turbulence ("Turbulence", 2D) = "gray" {}
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "Queue"="Transparent-50"
               "RenderType"="Transparent" "DisableBatching"="True" }
        Pass
        {
            Name "LightField"
            Tags { "LightMode"="SRPDefaultUnlit" }
            // Trace one ray through the exit surface even if the camera is inside the volume.
            // Test the actual hit, not the proxy's far side, against opaque scene geometry.
            Cull Front
            ZWrite Off
            ZTest LEqual
            Blend One OneMinusSrcAlpha

            HLSLPROGRAM
            #pragma target 4.5
            #pragma vertex Vertex
            #pragma fragment Fragment
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareOpaqueTexture.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"

            CBUFFER_START(UnityPerMaterial)
                float4 _Paths_TexelSize, _Effects, _Emission, _Background;
            CBUFFER_END
            #include "BlackHole.hlsl"

            // The unit sphere encloses 30 Rs. Convert Unity's forward axis to the ray solver's.
            static const float3 LocalToRs = float3(60,60,-60);

            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 positionOS : TEXCOORD0;
            };

            Varyings Vertex(float3 positionOS : POSITION)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(positionOS);
                o.positionOS = positionOS;
                return o;
            }

            // The deflected direction intersects a virtual background plane. Limit its
            // distance so a distant object cannot warp the entire scene. Fade at the
            // viewport and volume edges, leaving the original camera color untouched.
            float4 Background(float3 closest, float3 radial, float3 outgoing, float along, float impact)
            {
                float strength = _Background.x * (1 - smoothstep(12, 25, impact));
                if (strength <= 0 || _CameraOpaqueTexture_TexelSize.z < 2) return 0;
                float offset = dot(outgoing, radial) * min(55, along);
                float3 targetOS = (closest + radial * offset) / LocalToRs;
                float4 warped = ComputeScreenPos(TransformObjectToHClip(targetOS));
                float2 uv = warped.xy / max(warped.w, 1e-5);
                float2 edge = min(uv, 1-uv);
                strength *= smoothstep(0, 0.045, min(edge.x,edge.y));
                if (warped.w <= 0 || strength <= 0) return 0;

                if (_Background.y > 0)
                {
                    float raw = SampleSceneDepth(uv);
                    float sceneZ = IsPerspectiveProjection() ? LinearEyeDepth(raw, _ZBufferParams)
                                                             : LinearDepthToEyeDepth(raw);
                    float centerZ = -TransformWorldToView(TransformObjectToWorld(float3(0,0,0))).z;
                    // Don't pull an opaque foreground silhouette into the lensed background.
                    if (sceneZ < centerZ) return 0;
                }
                return float4(SampleSceneColor(uv) * strength, strength);
            }

            float4 Fragment(Varyings input, out float hitDepth : SV_Depth) : SV_Target
            {
                clip(_Emission.x - 0.001);
                float3 position = input.positionOS * LocalToRs;
                float3 viewWS = GetWorldSpaceViewDir(TransformObjectToWorld(input.positionOS));
                float3 direction = normalize(TransformWorldToObjectDir(-viewWS, false) * LocalToRs);
                float3 closest = position - direction * dot(position, direction);
                float impact = length(closest);
                clip(29.6 - impact);
                float3 radial = closest / max(impact, 1e-6);

                float3 camera = TransformWorldToObject(GetCameraPositionWS()) * LocalToRs;
                float centerDistance = -dot(camera, direction);
                // Extend near rays to an incoming segment of the table. Parallel rays
                // approximate an observer at infinity in orthographic Scene views.
                float along = IsPerspectiveProjection() ? max(32, centerDistance) : 10000;
                float R = length(float2(along, impact));
                float3 O = (closest - along * direction) / R;
                float3 T = (along * radial + impact * direction) / R;
                float clock = 7 * (_Time.y * _Emission.z + _Emission.w);
                LightRay ray = TraceRay(R, O, T, impact / R, clock, -centerDistance);

                float depth = ray.nearest > 30 ? 0 : ray.nearest;
                float3 hit = closest + direction * depth;
                float4 hitCS = TransformObjectToHClip(hit / LocalToRs);
                clip(hitCS.w - 1e-5);
                hitDepth = hitCS.z / hitCS.w;
                #if !UNITY_REVERSED_Z
                    hitDepth = (hitDepth - UNITY_NEAR_CLIP_VALUE) / (1 - UNITY_NEAR_CLIP_VALUE);
                #endif
                clip(min(hitDepth, 1 - hitDepth));

                float4 scene = Background(closest, radial, ray.outgoing, along, impact);
                // A local glow keeps the disc luminous on cameras with post-processing off.
                float beam = saturate(0.5 - 0.5 * cross(O,T).y * _Effects.y);
                float halo = exp(-abs(impact - 3.3) * 0.84) * (0.02 + 0.21 * beam * beam);
                float3 glow = halo * lerp(float3(1,.42,.19), float3(1,.83,.86), beam);
                float3 light = ray.light + glow * (_Effects.z * _Emission.y);
                float3 color = 1 - exp(-min(light, 32) * _Emission.x);
                color += min(light, 12) * (0.12 * _Emission.x);
                return float4(color + scene.rgb * ray.transmission, 1 - (1 - scene.a) * ray.transmission);
            }
            ENDHLSL
        }
    }
}
