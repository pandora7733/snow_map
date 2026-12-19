Shader "Periapsis/Schwarzschild"
{
    Properties
    {
        [HideInInspector] _MainTex ("Frame", 2D) = "black" {}
        [HideInInspector] _Paths ("Light paths", 2D) = "black" {}
        [HideInInspector] _Turns ("Turning points", 2D) = "black" {}
        [HideInInspector] _BlurTex ("Blur", 2D) = "black" {}
        [NoScaleOffset] _MilkyWay ("Milky Way (ESO/S. Brunier)", 2D) = "black" {}
        [NoScaleOffset] _Credit ("Image credit", 2D) = "black" {}
        [HideInInspector] _Turbulence ("Noise", 2D) = "gray" {}
        [HideInInspector] _Aspect ("Display aspect", Float) = 1
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" }
        Cull Off ZWrite Off ZTest Always

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"

        TEXTURE2D(_MainTex); SAMPLER(sampler_MainTex);
        TEXTURE2D(_BlurTex); SAMPLER(sampler_BlurTex);
        TEXTURE2D(_Credit);  SAMPLER(sampler_Credit);
        CBUFFER_START(UnityPerMaterial)
            float4 _Paths_TexelSize, _MainTex_TexelSize, _BlurTex_TexelSize;
            float4 _Resolution, _Observer, _Clock, _Effects, _Tone;
            float _MixBlur, _Aspect;
        CBUFFER_END

        struct Varyings
        {
            float4 positionCS : SV_POSITION;
            float2 uv : TEXCOORD0;
        };

        Varyings Vertex(float4 positionOS : POSITION, float2 uv : TEXCOORD0)
        {
            Varyings o;
            o.positionCS = TransformObjectToHClip(positionOS.xyz);
            o.uv = uv;
            return o;
        }

        float3 Source(float2 uv) { return SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv).rgb; }
        float3 Blur(float2 uv) { return SAMPLE_TEXTURE2D(_BlurTex, sampler_BlurTex, uv).rgb; }
        ENDHLSL

        // The scene quad holds only the finished image. All other passes target offscreen textures.
        Pass
        {
            Name "Present"
            Tags { "LightMode"="SRPDefaultUnlit" }
            HLSLPROGRAM
            #pragma vertex PresentVertex
            #pragma fragment Present

            Varyings PresentVertex(float4 positionOS : POSITION, float2 uv : TEXCOORD0)
            {
                positionOS.x *= _Aspect;
                return Vertex(positionOS, uv);
            }

            float4 Present(Varyings input) : SV_Target
            {
                float3 c = Source(input.uv);
                #ifndef UNITY_COLORSPACE_GAMMA
                    c = SRGBToLinear(c);
                #endif
                return float4(c, 1);
            }
            ENDHLSL
        }

        Pass
        {
            Name "Trace"
            HLSLPROGRAM
            #pragma target 4.5
            #pragma vertex Vertex
            #pragma fragment Trace
            #include "BlackHole.hlsl"
            #include "MilkyWay.hlsl"

            float4 Trace(Varyings input) : SV_Target
            {
                float R = _Observer.x, el = _Observer.y, az = _Observer.z, roll = _Observer.w;
                float2 xy = (input.uv - 0.5) * _Resolution.xy * (0.767728 / min(_Resolution.y, _Resolution.x * 0.98));
                xy = float2(cos(roll)*xy.x + sin(roll)*xy.y, -sin(roll)*xy.x + cos(roll)*xy.y);
                float rho = max(length(xy), 1e-7);
                float3 O = float3(sin(az)*cos(el), sin(el), cos(az)*cos(el));
                float3 right = float3(cos(az), 0, -sin(az));
                float3 T = (xy.x * right + xy.y * cross(O, right)) / rho;
                float beta = _Clock.y * _Effects.y;
                float ca = rsqrt(1 + rho*rho);
                float sa = ca * rho * sqrt(1 - beta*beta) / (1 - beta*ca);
                LightRay ray = TraceRay(R, O, T, sa, _Clock.x, -1e6);
                return float4(min(ray.light + ray.transmission * Sky(ray.outgoing), 32), 1);
            }
            ENDHLSL
        }

        Pass
        {
            Name "Downsample"
            HLSLPROGRAM
            #pragma vertex Vertex
            #pragma fragment Downsample
            float4 Downsample(Varyings input) : SV_Target
            {
                float2 uv = input.uv;
                float2 s = 0.71 * _MainTex_TexelSize.xy;
                float2 t = float2(s.x, -s.y);
                float3 c = Source(uv) * 0.28;
                c += 0.18 * (Source(uv+s) + Source(uv-s) + Source(uv+t) + Source(uv-t));
                return float4(c,1);
            }
            ENDHLSL
        }

        Pass
        {
            Name "Upsample"
            HLSLPROGRAM
            #pragma vertex Vertex
            #pragma fragment Upsample
            float4 Upsample(Varyings input) : SV_Target
            {
                float2 uv = input.uv;
                float2 s = 0.82 * _BlurTex_TexelSize.xy;
                float2 t = float2(s.x,-s.y);
                float3 c = Blur(uv) * 4;
                c += 2 * (Blur(uv+float2(s.x,0)) + Blur(uv-float2(s.x,0))
                        + Blur(uv+float2(0,s.y)) + Blur(uv-float2(0,s.y)));
                c += Blur(uv+s) + Blur(uv-s) + Blur(uv+t) + Blur(uv-t);
                return float4(lerp(c/16, Source(uv), _MixBlur), 1);
            }
            ENDHLSL
        }

        Pass
        {
            Name "Develop"
            HLSLPROGRAM
            #pragma vertex Vertex
            #pragma fragment Develop
            float4 Develop(Varyings input) : SV_Target
            {
                float2 uv = input.uv;
                float3 c = Source(uv);
                float3 bloom = Blur(uv);
                c += _Tone.y * (bloom * float3(0.43,0.465,0.60) + 0.03 * dot(bloom,float3(0.35,0.55,0.1)));
                float2 p = uv * 2 - 1;
                float vignette = 1 - 0.28 * smoothstep(0.23, 2, dot(p,p));
                c = 1 - exp(-c * _Tone.x * vignette);
                float dither = frac(52.982 * frac(dot(uv * _Resolution.xy, float2(0.06711056,0.00583715))));
                c = pow(max(c,0), 0.465) * _Tone.z + (dither - 0.5) * 0.0038;

                float size = min(_Resolution.x / 22, max(12, round(_Resolution.y * 0.016)));
                float2 label = (uv * _Resolution.xy / size - float2(1.25,1.0)) / float2(18.5,1.5);
                float alpha = SAMPLE_TEXTURE2D(_Credit, sampler_Credit, label).a;
                return float4(lerp(c, float3(0.902,0.898,0.914), alpha), 1);
            }
            ENDHLSL
        }
    }
}
