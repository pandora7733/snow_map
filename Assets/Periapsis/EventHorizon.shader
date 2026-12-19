Shader "Periapsis/Event Horizon"
{
    SubShader
    {
        // Write solid depth after the opaque scene has been copied. Otherwise the lens
        // would sample its own black sphere and create a second, spurious dark ring.
        Tags { "RenderPipeline"="UniversalPipeline" "Queue"="Transparent-100" "RenderType"="Opaque" }
        Pass
        {
            Tags { "LightMode"="SRPDefaultUnlit" }
            ZWrite On
            HLSLPROGRAM
            #pragma vertex Vertex
            #pragma fragment Fragment
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            float4 Vertex(float3 position : POSITION) : SV_POSITION
            {
                return TransformObjectToHClip(position);
            }

            float4 Fragment() : SV_Target { return float4(0, 0, 0, 1); }
            ENDHLSL
        }
    }
}
