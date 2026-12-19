Shader "Periapsis/Milky Way Sky"
{
    Properties
    {
        [NoScaleOffset] _MilkyWay ("ESO / S. Brunier (CC BY 4.0)", 2D) = "black" {}
        _Exposure ("Starlight", Range(0, 4)) = 1
        _DriftSpeed ("Sky Drift (pixels/sec)", Range(-40, 40)) = 0
    }
    SubShader
    {
        Tags { "Queue"="Background" "RenderType"="Background" "PreviewType"="Skybox" "RenderPipeline"="UniversalPipeline" }
        Cull Off ZWrite Off
        Pass
        {
            HLSLPROGRAM
            #pragma vertex Vertex
            #pragma fragment Fragment
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "MilkyWay.hlsl"

            CBUFFER_START(UnityPerMaterial)
                float4 _MilkyWay_TexelSize;
                float _Exposure;
                float _DriftSpeed;
            CBUFFER_END

            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 direction : TEXCOORD0;
            };

            Varyings Vertex(float3 position : POSITION)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(position);
                o.direction = position * float3(1,1,-1);
                return o;
            }

            float4 Fragment(Varyings input) : SV_Target
            {
                float3 d = normalize(input.direction);
                // Scroll only the repeating panorama. Keep the horizon and camera fixed.
                float drift = frac(_Time.y * _DriftSpeed * _MilkyWay_TexelSize.x);
                float3 stars = Sky(d, drift) * _Exposure;
                float3 twilight = float3(.025,.052,.11) * exp(-abs(d.y + .18) * 9);
                return float4(stars + twilight, 1);
            }
            ENDHLSL
        }
    }
}
