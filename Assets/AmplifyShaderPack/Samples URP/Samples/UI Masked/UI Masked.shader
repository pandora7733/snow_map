// Made with Amplify Shader Editor v1.9.9.16
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "AmplifyShaderPack/UI Masked"
{
    Properties
    {
        [PerRendererData] _MainTex ("Sprite Texture", 2D) = "white" {}
        _Color ("Tint", Color) = (1,1,1,1)

        _StencilComp ("Stencil Comparison", Float) = 8
        _Stencil ("Stencil ID", Float) = 0
        _StencilOp ("Stencil Operation", Float) = 0
        _StencilWriteMask ("Stencil Write Mask", Float) = 255
        _StencilReadMask ("Stencil Read Mask", Float) = 255

        _ColorMask ("Color Mask", Float) = 15

        [Toggle(UNITY_UI_ALPHACLIP)] _UseUIAlphaClip ("Use Alpha Clip", Float) = 0

        _WaveAmplitudeA( "Wave Amplitude A", Float ) = 0
        _WaveWidthA( "Wave Width A", Float ) = 2.5
        _ColorWaveA( "Color Wave A", Color ) = ( 0.4485294, 0.313166, 0.1517085 )
        _YDisplacementA( "Y Displacement A", Float ) = 0
        _WaveAmplitudeB( "Wave Amplitude B", Float ) = 0
        _WaveWidthB( "Wave Width B", Float ) = 2.5
        _ColorWaveB( "Color Wave B", Color ) = ( 1, 0.376056, 0.05882353 )
        _YDisplacementB( "Y Displacement B", Float ) = 5
        _Mask( "Mask", 2D ) = "white" {}

    }

    SubShader
    {
		LOD 0

        Tags { "Queue"="Transparent" "IgnoreProjector"="True" "RenderType"="Transparent" "PreviewType"="Plane" "CanUseSpriteAtlas"="True" }

        Stencil
        {
        	Ref [_Stencil]
        	ReadMask [_StencilReadMask]
        	WriteMask [_StencilWriteMask]
        	CompFront [_StencilComp]
        	PassFront [_StencilOp]
        	FailFront Keep
        	ZFailFront Keep
        	CompBack Always
        	PassBack Keep
        	FailBack Keep
        	ZFailBack Keep
        }


        Cull Off
        Lighting Off
        ZWrite Off
        ZTest [unity_GUIZTestMode]
        Blend SrcAlpha OneMinusSrcAlpha
        ColorMask [_ColorMask]

        
        Pass
        {
            Name ""
        CGPROGRAM
            #define ASE_VERSION 19916

            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.5

            #include "UnityCG.cginc"
            #include "UnityUI.cginc"

            #pragma multi_compile_local _ UNITY_UI_CLIP_RECT
            #pragma multi_compile_local _ UNITY_UI_ALPHACLIP

            #include "UnityShaderVariables.cginc"
            #define ASE_NEEDS_TEXTURE_COORDINATES0
            #define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
            #define ASE_NEEDS_FRAG_COLOR


            struct appdata_t
            {
                float4 vertex   : POSITION;
                float4 color    : COLOR;
                float2 texcoord : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
                
            };

            struct v2f
            {
                float4 vertex   : SV_POSITION;
                fixed4 color    : COLOR;
                float2 texcoord  : TEXCOORD0;
                float4 worldPosition : TEXCOORD1;
                float4  mask : TEXCOORD2;
                UNITY_VERTEX_OUTPUT_STEREO
                
            };

            sampler2D _MainTex;
            fixed4 _Color;
            fixed4 _TextureSampleAdd;
            float4 _ClipRect;
            float4 _MainTex_ST;
            float _UIMaskSoftnessX;
            float _UIMaskSoftnessY;

            uniform float3 _ColorWaveA;
            uniform float _WaveAmplitudeA;
            uniform float _YDisplacementA;
            float4 _MainTex_TexelSize;
            uniform float _WaveWidthA;
            uniform float _WaveAmplitudeB;
            uniform float _YDisplacementB;
            uniform float _WaveWidthB;
            uniform float3 _ColorWaveB;
            uniform sampler2D _Mask;
            uniform float4 _Mask_ST;


            v2f vert(appdata_t v )
            {
                v2f OUT;
                UNITY_SETUP_INSTANCE_ID(v);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(OUT);

                

                v.vertex.xyz +=  float3( 0, 0, 0 ) ;

                float4 vPosition = UnityObjectToClipPos(v.vertex);
                OUT.worldPosition = v.vertex;
                OUT.vertex = vPosition;

                float2 pixelSize = vPosition.w;
                pixelSize /= float2(1, 1) * abs(mul((float2x2)UNITY_MATRIX_P, _ScreenParams.xy));

                float4 clampedRect = clamp(_ClipRect, -2e10, 2e10);
                float2 maskUV = (v.vertex.xy - clampedRect.xy) / (clampedRect.zw - clampedRect.xy);
                OUT.texcoord = v.texcoord;
                OUT.mask = float4(v.vertex.xy * 2 - clampedRect.xy - clampedRect.zw, 0.25 / (0.25 * half2(_UIMaskSoftnessX, _UIMaskSoftnessY) + abs(pixelSize.xy)));

                OUT.color = v.color * _Color;
                return OUT;
            }

            fixed4 frag(v2f IN ) : SV_Target
            {
                //Round up the alpha color coming from the interpolator (to 1.0/256.0 steps)
                //The incoming alpha could have numerical instability, which makes it very sensible to
                //HDR color transparency blend, when it blends with the world's texture.
                const half alphaPrecision = half(0xff);
                const half invAlphaPrecision = half(1.0/alphaPrecision);
                IN.color.a = round(IN.color.a * alphaPrecision)*invAlphaPrecision;

                float2 texCoord86 = IN.texcoord.xy * float2( 1,1 ) + float2( 0,0 );
                float2 newUV99 = ( 1.0 - ( texCoord86 * 2.0 ) );
                float2 temp_output_1_0_g14 = newUV99;
                float mulTime96 = _Time.y * 2.0;
                float scaledTime124 = mulTime96;
                float temp_output_6_0_g14 = scaledTime124;
                float temp_output_16_0_g14 = (temp_output_1_0_g14).y;
                float YVal31_g14 = ( ( _WaveAmplitudeA * cos( ( ( UNITY_PI * (temp_output_1_0_g14).x ) + ( UNITY_PI * temp_output_6_0_g14 ) ) ) * sin( ( ( temp_output_16_0_g14 * UNITY_PI ) + ( _YDisplacementA / 3.0 ) + ( temp_output_6_0_g14 * UNITY_PI ) ) ) ) + temp_output_16_0_g14 );
                float overallHeight125 = _MainTex_TexelSize.w;
                float2 temp_output_1_0_g13 = newUV99;
                float temp_output_6_0_g13 = scaledTime124;
                float temp_output_16_0_g13 = (temp_output_1_0_g13).y;
                float YVal31_g13 = ( ( _WaveAmplitudeB * cos( ( ( UNITY_PI * (temp_output_1_0_g13).x ) + ( UNITY_PI * temp_output_6_0_g13 ) ) ) * sin( ( ( temp_output_16_0_g13 * UNITY_PI ) + ( _YDisplacementB / 3.0 ) + ( temp_output_6_0_g13 * UNITY_PI ) ) ) ) + temp_output_16_0_g13 );
                float2 uv_Mask = IN.texcoord.xy * _Mask_ST.xy + _Mask_ST.zw;
                float2 uv_MainTex = IN.texcoord.xy * _MainTex_ST.xy + _MainTex_ST.zw;
                float4 alphaSplitRGBA151 = ( ( tex2D( _MainTex, uv_MainTex ) + _TextureSampleAdd ) * IN.color );
                

                half4 color = float4( ( ( ( ( _ColorWaveA * abs( ( 1.0 / ( ( YVal31_g14 * overallHeight125 ) / _WaveWidthA ) ) ) ) + ( abs( ( 1.0 / ( ( YVal31_g13 * overallHeight125 ) / _WaveWidthB ) ) ) * _ColorWaveB ) ) * tex2D( _Mask, uv_Mask ).r ) + alphaSplitRGBA151.xyz ) , alphaSplitRGBA151.w );

                #ifdef UNITY_UI_CLIP_RECT
                half2 m = saturate((_ClipRect.zw - _ClipRect.xy - abs(IN.mask.xy)) * IN.mask.zw);
                color.a *= m.x * m.y;
                #endif

                #ifdef UNITY_UI_ALPHACLIP
                clip (color.a - 0.001);
                #endif

                color.rgb *= color.a;

                return color;
            }
        ENDCG
        }
    }
    CustomEditor "AmplifyShaderEditor.MaterialInspector"
	
	Fallback Off
}
/*ASEBEGIN
Version=19916
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":146,"pos":[1304,-1632],"params":["Inherit","False","810.004","346.299","Offset UVs","6","99","90","93","91","104","86","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":145,"pos":[1392,-1920],"params":["Inherit","False","718.7919","270.7784","Set Overall Height","3","125","97","139","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":141,"pos":[1480,-1264],"params":["Inherit","False","638.0903","225.509","Time Scale","3","124","96","120","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.TextureCoordinatesNode, AmplifyShaderEditor","id":86,"pos":[1344,-1504],"params":["Inherit","False","0","-1","2","","3","2","SAMPLER2D","","False","0","FLOAT2","1,1","False","1","FLOAT2","0,0","False","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":93,"pos":[1408,-1384],"params":["Float","False","Constant","_Float3","Float 3","6","0","Create","True","0","0","0","False","0","False","Object","-1","","2","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":120,"pos":[1504,-1216],"params":["Float","False","Constant","_Float1","Float 1","8","0","Create","True","0","0","0","False","0","False","Object","-1","","2","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TemplateShaderPropertyNode, AmplifyShaderEditor","id":139,"pos":[1432,-1872],"params":["Inherit","False","0","0","_MainTex","Shader","False","0","5","SAMPLER2D","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":91,"pos":[1568,-1504],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":104,"pos":[1568,-1584],"params":["Float","False","Constant","_Float0","Float 0","7","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleTimeNode, AmplifyShaderEditor","id":96,"pos":[1664,-1216],"params":["Inherit","False","False","False","False","False","1","0","FLOAT","1","False","5","FLOAT","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexelSizeNode, AmplifyShaderEditor","id":97,"pos":[1656,-1872],"params":["Inherit","False","-1","Create","","1","0","SAMPLER2D","","False","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":90,"pos":[1728,-1584],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":142,"pos":[2176.3,-1904],"params":["Inherit","False","954.172","938.5634","Create Wave Effect","19","112","134","132","131","129","128","113","133","95","130","127","126","116","114","115","109","110","149","150","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":124,"pos":[1888,-1216],"params":["Float","False","scaledTime","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":125,"pos":[1848,-1776],"params":["Float","False","overallHeight","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":99,"pos":[1888,-1584],"params":["Float","False","newUV","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":126,"pos":[2240,-1856],"params":["Float","False","Property","_WaveAmplitudeA","Wave Amplitude A","0","0","Create","True","0","0","0","False","0","False","Object","-1","","0","0.2","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":127,"pos":[2272,-1784],"params":["Inherit","False","125","overallHeight","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":130,"pos":[2272,-1712],"params":["Inherit","False","124","scaledTime","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":95,"pos":[2272,-1640],"params":["Float","False","Property","_WaveWidthA","Wave Width A","1","0","Create","True","0","0","0","False","0","False","Object","-1","","2.5","8","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":133,"pos":[2272,-1568],"params":["Inherit","False","99","newUV","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":113,"pos":[2240,-1496],"params":["Float","False","Property","_YDisplacementA","Y Displacement A","3","0","Create","True","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":128,"pos":[2240,-1424],"params":["Float","False","Property","_WaveAmplitudeB","Wave Amplitude B","4","0","Create","True","0","0","0","False","0","False","Object","-1","","0","0.2","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":129,"pos":[2272,-1352],"params":["Inherit","False","125","overallHeight","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":131,"pos":[2272,-1280],"params":["Inherit","False","124","scaledTime","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":132,"pos":[2272,-1208],"params":["Float","False","Property","_WaveWidthB","Wave Width B","5","0","Create","True","0","0","0","False","0","False","Object","-1","","2.5","8","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":134,"pos":[2272,-1136],"params":["Inherit","False","99","newUV","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":112,"pos":[2240,-1064],"params":["Float","False","Property","_YDisplacementB","Y Displacement B","7","0","Create","True","0","0","0","False","0","False","Object","-1","","5","5","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":140,"pos":[2176,-928],"params":["Inherit","False","966.8621","442.5161","Default UI","6","2","8","4","7","5","6","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":150,"pos":[2496,-1472],"params":["Inherit","False","UI Masked CoolWave","-1","","13","b2ee99647053b0745a8b40f9f5921b4d","0","6","35","FLOAT","0","False","4","FLOAT","0","False","6","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":149,"pos":[2496,-1672],"params":["Inherit","False","UI Masked CoolWave","-1","","14","b2ee99647053b0745a8b40f9f5921b4d","0","6","35","FLOAT","0","False","4","FLOAT","0","False","6","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":110,"pos":[2528,-1816],"params":["Float","False","Property","_ColorWaveA","Color Wave A","2","0","Create","True","0","0","0","False","0","False","Object","-1","","0.4485294,0.313166,0.1517085,1","0.4485292,0.3131659,0.1517084,1","False","False","0","6","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":115,"pos":[2528,-1280],"params":["Float","False","Property","_ColorWaveB","Color Wave B","6","0","Create","True","0","0","0","False","0","False","Object","-1","","1,0.376056,0.05882353,1","1,0.3760559,0.05882348,1","False","False","0","6","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":143,"pos":[3152,-1904],"params":["Inherit","False","473.4036","363.4049","Apply Mask","2","122","121","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":109,"pos":[2816,-1816],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":114,"pos":[2800,-1472],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.TemplateShaderPropertyNode, AmplifyShaderEditor","id":6,"pos":[2232,-872],"params":["Inherit","False","0","0","_MainTex","Shader","False","0","5","SAMPLER2D","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":116,"pos":[2992,-1816],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":121,"pos":[3176,-1752],"params":["Inherit","True","Property","_Mask","Mask","8","0","Create","True","0","0","0","False","0","False","","-1","None","fbda8092d7b84f87be3259ec87d72dd1","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","1","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":5,"pos":[2464,-872],"params":["Inherit","True","Property","_TextureSample0","Texture Sample 0","0","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","1","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.TemplateShaderPropertyNode, AmplifyShaderEditor","id":4,"pos":[2528,-680],"params":["Inherit","False","0","0","_TextureSampleAdd","Pass","False","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":122,"pos":[3480,-1816],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":7,"pos":[2792,-872],"params":["Inherit","False","2","2","0","COLOR","0,0,0,0","False","1","FLOAT4","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.VertexColorNode, AmplifyShaderEditor","id":2,"pos":[2784,-768],"params":["Inherit","False","0","5","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":144,"pos":[3470.4,-976],"params":["Inherit","False","537.3079","217.6975","Combine Default + Waves","4","154","153","151","123","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":8,"pos":[2976,-872],"params":["Inherit","False","2","2","0","COLOR","0,0,0,0","False","1","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":152,"pos":[3632,-1752],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.AlphaSplitNode, AmplifyShaderEditor","id":151,"pos":[3488,-872],"params":["Inherit","False","1","0","FLOAT4","0,0,0,0","False","2","FLOAT3","0","FLOAT","1"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":153,"pos":[3640,-936],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":123,"pos":[3696,-928],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.AlphaMergeNode, AmplifyShaderEditor","id":154,"pos":[3824,-872],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT4","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":0,"pos":[4064,-872],"params":["Float","False","True","-1","2","AmplifyShaderEditor.MaterialInspector","0","17","AmplifyShaderPack/UI Masked","5056123faa0c79b47ab6ad7e8bf059a4","True","Default","0","0","","2","False","True","2","5","False","","10","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","False","True","True","True","True","True","0","True","_ColorMask","False","False","False","False","False","False","False","True","True","0","True","_Stencil","255","True","_StencilReadMask","255","True","_StencilWriteMask","0","True","_StencilComp","0","True","_StencilOp","1","False","","1","False","","7","False","","1","False","","1","False","","1","False","","False","True","2","False","","True","0","True","unity_GUIZTestMode","False","False","True","5","Queue=Transparent=Queue=0","IgnoreProjector=True","RenderType=Transparent=RenderType","PreviewType=Plane","CanUseSpriteAtlas=True","False","False","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","3","False","0","False","","0","0","Standard","0","0","1","Default","True","False","","False","0"]}
{"wire":[91,0,86,0]}
{"wire":[91,1,93,0]}
{"wire":[96,0,120,0]}
{"wire":[97,0,139,0]}
{"wire":[90,0,104,0]}
{"wire":[90,1,91,0]}
{"wire":[124,0,96,0]}
{"wire":[125,0,97,4]}
{"wire":[99,0,90,0]}
{"wire":[150,35,128,0]}
{"wire":[150,4,129,0]}
{"wire":[150,6,131,0]}
{"wire":[150,3,132,0]}
{"wire":[150,1,134,0]}
{"wire":[150,2,112,0]}
{"wire":[149,35,126,0]}
{"wire":[149,4,127,0]}
{"wire":[149,6,130,0]}
{"wire":[149,3,95,0]}
{"wire":[149,1,133,0]}
{"wire":[149,2,113,0]}
{"wire":[109,0,110,0]}
{"wire":[109,1,149,0]}
{"wire":[114,0,150,0]}
{"wire":[114,1,115,0]}
{"wire":[116,0,109,0]}
{"wire":[116,1,114,0]}
{"wire":[5,0,6,0]}
{"wire":[122,0,116,0]}
{"wire":[122,1,121,1]}
{"wire":[7,0,5,0]}
{"wire":[7,1,4,0]}
{"wire":[8,0,7,0]}
{"wire":[8,1,2,0]}
{"wire":[152,0,122,0]}
{"wire":[151,0,8,0]}
{"wire":[153,0,152,0]}
{"wire":[123,0,153,0]}
{"wire":[123,1,151,0]}
{"wire":[154,0,123,0]}
{"wire":[154,1,151,1]}
{"wire":[0,0,154,0]}
ASEEND*/
//CHKSM=C4A71A2ADAB1A4D739D9E4C64055817365F63202