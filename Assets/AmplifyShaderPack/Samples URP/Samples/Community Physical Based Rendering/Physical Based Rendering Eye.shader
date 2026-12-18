// Made with Amplify Shader Editor v1.9.9.16
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "AmplifyShaderPack/Community/Physical Based Rendering Eye"
{
	Properties
	{
		[Enum(Front,2,Back,1,Both,0)] _Cull( "RenderFace", Float ) = 2
		[Toggle] _AlphaClip( "Alpha Clipping", Float ) = 0
		_Cutoff( "Threshold", Range( 0, 1 ) ) = 0.5
		_AlphaRemapMin( "Alpha Remap Min", Range( 0, 1 ) ) = 0
		_AlphaRemapMax( "Alpha Remap Max", Range( 0, 1 ) ) = 1
		[Toggle] _UseShadowThreshold( "Shadow Threshold", Float ) = 0
		_AlphaCutoffShadow( "Shadow Threshold", Range( 0.01, 1 ) ) = 0.8429984
		[Toggle] _EnableClipGlancingAngle( "Enable Clip Glancing Angle", Float ) = 0
		[Header(COLOR)][MainColor] _BaseColor( "Base Color", Color ) = ( 1, 1, 1 )
		_Saturation( "Saturation", Range( 0, 1 ) ) = 0
		_Brightness( "Brightness", Range( 0, 2 ) ) = 1
		[Header(SURFACE INPUTS)][SingleLineTexture][MainTexture] _MainTex( "BaseColor Map", 2D ) = "white" {}
		_MainTex_ST( "Main UVs", Vector ) = ( 1, 1, 0, 0 )
		_UVRotation( "Rotation", Float ) = 0
		[SingleLineTexture][Space(15)] _MainMaskMap( "Main Mask Map", 2D ) = "white" {}
		_MetallicStrength( "Metallic Strength", Range( 0, 1 ) ) = 0.15
		_SmoothnessStrength( "Smoothness Strength", Range( 0, 1 ) ) = 0.55
		_OcclusionStrengthAO( "Occlusion Strength", Range( 0, 1 ) ) = 0
		[SingleLineTexture][Space(15)] _SpecularMap( "Specular Map", 2D ) = "white" {}
		_SpecularColor( "Specular Color", Color ) = ( 0.4745098, 0.4745098, 0.4745098 )
		[Normal][SingleLineTexture][Space(10)] _BumpMap( "Normal Map", 2D ) = "bump" {}
		[Enum(Flip,0,Mirror,1,None,2)] _DoubleSidedNormalMode( "Normal Mode", Float ) = 0
		_NormalStrength( "Normal Strength", Float ) = 1
		[Space(15)][Header(GEOMETRIC SHADOWING)] _LightWrapping( "Light Wrapping", Range( 0, 1 ) ) = 0
		[ToggleUI][Space(10)][Header(GEOMETRIC SHADOWING)] _ShadowColorEnable( "Enable Shadow Color", Float ) = 0
		[HDR] _ShadowColor( "Shadow Color", Color ) = ( 0.05882353, 0.05882353, 0.05882353, 0.4901961 )
		[HDR][Header(INDIRECT LIGHTING)] _IndirectSpecColor( "Indirect Specular Color", Color ) = ( 0.4745098, 0.4745098, 0.4745098 )
		_IndirectSpecular( "Indirect Specular ", Range( 0, 1 ) ) = 0.85
		_IndirectSpecularSmoothness( "Indirect Specular Smoothness", Range( 0, 1 ) ) = 1
		_IndirectDiffuse( "Indirect Diffuse", Range( 0, 1 ) ) = 0.5
		[Toggle][Space(15)] _EnableParallax( "ENABLE PARALLAX", Float ) = 0
		[SingleLineTexture] _ParallaxMap( "Height Map", 2D ) = "white" {}
		_ParallaxAmplitude( "Amplitude", Range( 0, 1 ) ) = 0.1
		_ParallaxMinSamples( "Min Samples", Range( 1, 128 ) ) = 8
		_ParallaxMaxSamples( "Max Samples", Range( 0, 128 ) ) = 16
		_ParallaxSidewallSteps( "Sidewall Steps", Range( 1, 10 ) ) = 2
		_ParallaxReferencePlane( "Reference Plane", Range( 0, 1 ) ) = 0
		[Header(CLEARCOAT)][Toggle] _EnableClearCoat( "ENABLE CLEARCOAT", Float ) = 0
		_ClearCoat( "ClearCoat", Range( 0, 1 ) ) = 0.25
		_ClearCoatColor( "ClearCoat Color", Color ) = ( 0.4156863, 0.4156863, 0.4156863 )
		_BaseColorAffectClearCoat( "BaseColor Affect ClearCoat", Range( 0, 1 ) ) = 0.95
		_MainLightAffectClearCoat( "MainLight Affect ClearCoat", Range( 0, 1 ) ) = 1
		[SingleLineTexture] _ClearCoatMaskMap( "ClearCoat Mask Map", 2D ) = "white" {}
		_ClearCoatSmoothness( "ClearCoat Smoothness", Range( 0, 1 ) ) = 1
		_ClearCoatStrength( "ClearCoat Strength", Float ) = 0.65
		_ClearCoatFalloff( "ClearCoat Falloff", Float ) = 1
		_ClearCoatBias( "ClearCoat Bias", Float ) = 0.025
		[Normal][SingleLineTexture] _ClearCoatNormalMap( "ClearCoat Normal Map", 2D ) = "bump" {}
		_ClearCoatTilingX( "ClearCoat Tiling X", Float ) = 5
		_ClearCoatTilingY( "ClearCoat Tiling Y", Float ) = 5
		_ClearCoatNormalStrength( "ClearCoat Normal Strength", Float ) = 1
		[Header(TRANSMISSION)][ToggleUI] _TransmissionMapEnable( "ENABLE TRANSMISSION", Float ) = 0
		[SingleLineTexture] _TransmissionMap( "Transmission Map", 2D ) = "white" {}
		[HDR] _TransmissionColor( "Transmission Color", Color ) = ( 0.5, 0.5, 0.5 )
		_TransmissionStrength( "Transmission Strength", Range( 0, 1 ) ) = 0.15
		_TransmissionFeather( "Transmission Feather", Range( 0.25, 2 ) ) = 0.5
		[Header(TRANSLUCENCY)][ToggleUI] _TranslucencyMapEnable( "ENABLE TRANSLUCENCY", Float ) = 0
		[SingleLineTexture] _TranslucencyMap( "Translucency Map", 2D ) = "white" {}
		[HDR] _TranslucencyColor( "Translucency Color", Color ) = ( 0.35, 0.35, 0.35 )
		_TranslucencyStrength( "Translucency Strength", Range( 0, 50 ) ) = 0.5
		_TranslucencyFeather( "Translucency Feather", Range( 0.25, 2 ) ) = 0.5
		_TranslucencyNormalDistortion( "Translucency Normal Distortion", Range( 0, 1 ) ) = 0.5
		_TranslucencyScattering( "Translucency Scatterring", Range( 1, 50 ) ) = 1
		_TranslucencyDirect( "Translucency Direct", Range( 0, 1 ) ) = 0.45
		_TranslucencyAmbient( "Translucency Ambient", Range( 0, 1 ) ) = 1


		//_TessPhongStrength( "Tess Phong Strength", Range( 0, 1 ) ) = 0.5
		//_TessValue( "Tess Max Tessellation", Range( 1, 32 ) ) = 16
		//_TessMin( "Tess Min Distance", Float ) = 10
		//_TessMax( "Tess Max Distance", Float ) = 25
		//_TessEdgeLength ( "Tess Edge length", Range( 2, 50 ) ) = 16
		//_TessMaxDisp( "Tess Max Displacement", Float ) = 25

		[HideInInspector] _QueueOffset("_QueueOffset", Float) = 0
        [HideInInspector] _QueueControl("_QueueControl", Float) = -1

        [HideInInspector][NoScaleOffset] unity_Lightmaps("unity_Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_LightmapsInd("unity_LightmapsInd", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_ShadowMasks("unity_ShadowMasks", 2DArray) = "" {}

		[HideInInspector][ToggleUI] _ReceiveShadows("Receive Shadows", Float) = 1.0
		//[Toggle(ASE_WRITE_DEPTH)] _WriteDepth("Write Depth", Float) = 1.0
		[HideInInspector][ToggleUI] _ScreenSpaceReflectionsContributeTransparent("Screen Space Reflections Contribute Transparent", Float) = 1.0

		//[HideInInspector][ToggleUI] _AddPrecomputedVelocity("Add Precomputed Velocity", Float) = 1
		//[HideInInspector] _XRMotionVectorsPass("_XRMotionVectorsPass", Float) = 1

		//[HideInInspector] _AlphaClip("__clip", Float) = 1.0
	}

	SubShader
	{
		PackageRequirements
		{
			"com.unity.render-pipelines.universal": "[17.0,18.0]"
		}

		

		

		

		Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" "Queue"="Geometry" "UniversalMaterialType"="Unlit" "AlwaysRenderMotionVectors"="true" }

	LOD 0

		ZWrite On
		ZClip True
		Cull [_Cull]
		AlphaToMask Off
		Conservative False
		ColorMask RGBA
		Blend One Zero, One Zero
		BlendOp Add, Add

		

		HLSLINCLUDE
		#pragma target 4.5
		#pragma prefer_hlslcc gles
		// ensure rendering platforms toggle list is visible

		#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
		#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Filtering.hlsl"

		#ifndef GLOBAL_HEADER_INCLUDED
		#define GLOBAL_HEADER_INCLUDED

			#define ASE_ADJUST_CLIP_POSITION( x ) x

			#ifndef ASE_TESS_FUNCS
			#define ASE_TESS_FUNCS
			float4 FixedTess( float tessValue )
			{
				return tessValue;
			}

			float CalcDistanceTessFactor (float4 vertex, float minDist, float maxDist, float tess, float4x4 o2w, float3 cameraPos )
			{
				float3 wpos = mul(o2w,vertex).xyz;
				float dist = distance (wpos, cameraPos);
				float f = clamp(1.0 - (dist - minDist) / (maxDist - minDist), 0.01, 1.0) * tess;
				return f;
			}

			float4 CalcTriEdgeTessFactors (float3 triVertexFactors)
			{
				float4 tess;
				tess.x = 0.5 * (triVertexFactors.y + triVertexFactors.z);
				tess.y = 0.5 * (triVertexFactors.x + triVertexFactors.z);
				tess.z = 0.5 * (triVertexFactors.x + triVertexFactors.y);
				tess.w = (triVertexFactors.x + triVertexFactors.y + triVertexFactors.z) / 3.0f;
				return tess;
			}

			float CalcEdgeTessFactor (float3 wpos0, float3 wpos1, float edgeLen, float3 cameraPos, float4 scParams )
			{
				float dist = distance (0.5 * (wpos0+wpos1), cameraPos);
				float len = distance(wpos0, wpos1);
				float f = max(len * scParams.y / (edgeLen * dist), 1.0);
				return f;
			}

			float DistanceFromPlane (float3 pos, float4 plane)
			{
				float d = dot (float4(pos,1.0f), plane);
				return d;
			}

			bool WorldViewFrustumCull (float3 wpos0, float3 wpos1, float3 wpos2, float cullEps, float4 planes[6] )
			{
				float4 planeTest;
				planeTest.x = (( DistanceFromPlane(wpos0, planes[0]) > -cullEps) ? 1.0f : 0.0f ) +
								(( DistanceFromPlane(wpos1, planes[0]) > -cullEps) ? 1.0f : 0.0f ) +
								(( DistanceFromPlane(wpos2, planes[0]) > -cullEps) ? 1.0f : 0.0f );
				planeTest.y = (( DistanceFromPlane(wpos0, planes[1]) > -cullEps) ? 1.0f : 0.0f ) +
								(( DistanceFromPlane(wpos1, planes[1]) > -cullEps) ? 1.0f : 0.0f ) +
								(( DistanceFromPlane(wpos2, planes[1]) > -cullEps) ? 1.0f : 0.0f );
				planeTest.z = (( DistanceFromPlane(wpos0, planes[2]) > -cullEps) ? 1.0f : 0.0f ) +
								(( DistanceFromPlane(wpos1, planes[2]) > -cullEps) ? 1.0f : 0.0f ) +
								(( DistanceFromPlane(wpos2, planes[2]) > -cullEps) ? 1.0f : 0.0f );
				planeTest.w = (( DistanceFromPlane(wpos0, planes[3]) > -cullEps) ? 1.0f : 0.0f ) +
								(( DistanceFromPlane(wpos1, planes[3]) > -cullEps) ? 1.0f : 0.0f ) +
								(( DistanceFromPlane(wpos2, planes[3]) > -cullEps) ? 1.0f : 0.0f );
				return !all (planeTest);
			}

			float4 DistanceBasedTess( float4 v0, float4 v1, float4 v2, float tess, float minDist, float maxDist, float4x4 o2w, float3 cameraPos )
			{
				float3 f;
				f.x = CalcDistanceTessFactor (v0,minDist,maxDist,tess,o2w,cameraPos);
				f.y = CalcDistanceTessFactor (v1,minDist,maxDist,tess,o2w,cameraPos);
				f.z = CalcDistanceTessFactor (v2,minDist,maxDist,tess,o2w,cameraPos);

				return CalcTriEdgeTessFactors (f);
			}

			float4 EdgeLengthBasedTess( float4 v0, float4 v1, float4 v2, float edgeLength, float4x4 o2w, float3 cameraPos, float4 scParams )
			{
				float3 pos0 = mul(o2w,v0).xyz;
				float3 pos1 = mul(o2w,v1).xyz;
				float3 pos2 = mul(o2w,v2).xyz;
				float4 tess;
				tess.x = CalcEdgeTessFactor (pos1, pos2, edgeLength, cameraPos, scParams);
				tess.y = CalcEdgeTessFactor (pos2, pos0, edgeLength, cameraPos, scParams);
				tess.z = CalcEdgeTessFactor (pos0, pos1, edgeLength, cameraPos, scParams);
				tess.w = (tess.x + tess.y + tess.z) / 3.0f;
				return tess;
			}

			float4 EdgeLengthBasedTessCull( float4 v0, float4 v1, float4 v2, float edgeLength, float maxDisplacement, float4x4 o2w, float3 cameraPos, float4 scParams, float4 planes[6] )
			{
				float3 pos0 = mul(o2w,v0).xyz;
				float3 pos1 = mul(o2w,v1).xyz;
				float3 pos2 = mul(o2w,v2).xyz;
				float4 tess;

				if (WorldViewFrustumCull(pos0, pos1, pos2, maxDisplacement, planes))
				{
					tess = 0.0f;
				}
				else
				{
					tess.x = CalcEdgeTessFactor (pos1, pos2, edgeLength, cameraPos, scParams);
					tess.y = CalcEdgeTessFactor (pos2, pos0, edgeLength, cameraPos, scParams);
					tess.z = CalcEdgeTessFactor (pos0, pos1, edgeLength, cameraPos, scParams);
					tess.w = (tess.x + tess.y + tess.z) / 3.0f;
				}
				return tess;
			}
			#endif //ASE_TESS_FUNCS

		#endif //GLOBAL_HEADER_INCLUDED
		ENDHLSL

		
		Pass
		{
			
			Name "Unlit"
			Tags { "LightMode"="UniversalForwardOnly" }

			ZWrite On
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA
			Blend One Zero, One Zero
			BlendOp Add, Add

			

			HLSLPROGRAM

			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define UNLIT_DEFAULT_DECAL_BLENDING
			#pragma multi_compile_fragment _ _SCREEN_SPACE_OCCLUSION
			#define UNLIT_DEFAULT_SSAO
			#pragma multi_compile_instancing
			#pragma instancing_options renderinglayer
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _ALPHATEST_SHADOW_ON 1
			#pragma shader_feature_local_fragment _RECEIVE_SHADOWS_OFF
			#define ASE_WRITE_DEPTH
			#define ASE_DEPTH_PORT_CONNECTED
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma multi_compile_fragment _ _DBUFFER_MRT1 _DBUFFER_MRT2 _DBUFFER_MRT3

			#pragma multi_compile_fragment _ DEBUG_DISPLAY

			#if ( UNITY_VERSION >= 60070000 ) && ( defined( ASE_FOG ) || ( defined( _SURFACE_TYPE_TRANSPARENT ) && defined( _TRANSPARENT_RECEIVE_FOG ) ) )
			#pragma multi_compile_fragment _ _EXPOSURE
			#endif

			#if ( UNITY_VERSION >= 60070000 ) && defined( _SURFACE_TYPE_TRANSPARENT ) && defined( _TRANSPARENT_RECEIVE_FOG )
			#pragma multi_compile_fragment _FOG_ANALYTIC _FOG_VOLUMETRIC
			#endif

			#pragma vertex vert
			#pragma fragment frag

			// Option "Keep Lighting Variants" @david please keep this note for future changes in Unlit  lighting
			//#define UNLIT_REALTIME_LIGHTING 1
			//#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
			//#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
			//#pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
			//#pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
			//#pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
			//#pragma multi_compile_fragment _ _REFLECTION_PROBE_ATLAS
			//#pragma multi_compile _ REFLECTION_PROBE_ROTATION
			//#pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
			//#pragma multi_compile _ LIGHTMAP_SHADOW_MIXING
			//#pragma multi_compile _ SHADOWS_SHADOWMASK
			//#pragma multi_compile_fragment _ _LIGHT_LAYERS
			//#pragma multi_compile_fragment _ _LIGHT_COOKIES
			//#pragma multi_compile _ _CLUSTER_LIGHT_LOOP

			#define SHADERPASS SHADERPASS_UNLIT

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
			#if ( UNITY_VERSION >= 60010000 )
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
			#else
			#pragma multi_compile_fog
			#endif
			// @diogo: Unity 6.1 and 6.2 leave skipped fog keywords undeclared, yet URP still reads them
			#if ( UNITY_VERSION >= 60010000 ) && ( UNITY_VERSION < 60030000 ) && defined( FOG_LINEAR_KEYWORD_DECLARED ) && !defined( FOG_LINEAR ) && !defined( FOG_EXP ) && !defined( FOG_EXP2 )
			#define FOG_LINEAR 0
			#define FOG_EXP 0
			#define FOG_EXP2 0
			#endif
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Debug/Debugging3D.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/SurfaceData.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Unlit.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_VIEW_DIR
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_BITANGENT
			#define ASE_NEEDS_FRAG_SHADOWCOORDS
			#define ASE_NEEDS_FRAG_SCREEN_POSITION_NORMALIZED
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_FRAG_SCREEN_POSITION
			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
			#pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
			#pragma multi_compile _ LIGHTMAP_ON
			#pragma multi_compile _ DYNAMICLIGHTMAP_ON
			#pragma multi_compile _ DIRLIGHTMAP_COMBINED
			#if ( UNITY_VERSION < 60010000 ) || ( (UNITY_VERSION >= 202220) && (UNITY_VERSION < 60010000) )
			#pragma multi_compile _ _FORWARD_PLUS
			#endif
			#if (UNITY_VERSION >= 60010000) && (UNITY_VERSION < 60070000)
			#pragma multi_compile _ _CLUSTER_LIGHT_LOOP
			#endif
			#if (UNITY_VERSION >= 60070000)
			#pragma multi_compile_fragment _ _CLUSTER_LIGHT_LOOP
			#endif
			#if UNITY_VERSION >= 60010000
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_ATLAS
			#endif
			#pragma multi_compile_fragment _ _LIGHT_COOKIES
			#if (UNITY_VERSION >= 202220) && (UNITY_VERSION < 60070000)
			#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
			#endif
			#if (UNITY_VERSION >= 60070000)
			#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX
			#endif
			#if (UNITY_VERSION >= 60070000)
			#pragma multi_compile_fragment _ _ADDITIONAL_LIGHTS
			#endif
			#pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
			#if (UNITY_VERSION >= 202220)
			#pragma multi_compile _ _LIGHT_LAYERS
			#endif


			#if defined(DEBUG_DISPLAY) || defined(ASE_NEEDS_FRAG_WORLD_NORMAL) || defined(ASE_NEEDS_FRAG_WORLD_TANGENT) || defined(ASE_NEEDS_FRAG_WORLD_BITANGENT)
				#define ASE_NEEDS_TANGENT_TO_WORLD 1
			#endif

			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#if UNITY_REVERSED_Z
					#define ASE_SV_DEPTH SV_DepthLessEqual
				#else
					#define ASE_SV_DEPTH SV_DepthGreaterEqual
				#endif
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_color : COLOR;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float4 positionWSAndFogFactor : TEXCOORD0;
				#if defined(ASE_NEEDS_TANGENT_TO_WORLD)
					half3 normalWS : TEXCOORD1;
					half4 tangentWS : TEXCOORD2;
				#endif
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BumpMap_TexelSize;
			float4 _SpecularMap_TexelSize;
			float4 _MainTex_ST;
			float4 _ShadowColor;
			float4 _MainMaskMap_TexelSize;
			float4 _MainTex_TexelSize;
			float3 _TranslucencyColor;
			float3 _TransmissionColor;
			float3 _SpecularColor;
			float3 _IndirectSpecColor;
			float3 _ClearCoatColor;
			half3 _BaseColor;
			float _LightWrapping;
			float _Cutoff;
			float _ShadowColorEnable;
			float _TranslucencyNormalDistortion;
			float _TranslucencyScattering;
			float _TranslucencyDirect;
			float _TranslucencyAmbient;
			float _TranslucencyFeather;
			float _AlphaClip;
			float _TranslucencyStrength;
			half _TranslucencyMapEnable;
			float _TransmissionFeather;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _TransmissionStrength;
			half _TransmissionMapEnable;
			float _MainLightAffectClearCoat;
			float _BaseColorAffectClearCoat;
			float _Cull;
			float _IndirectDiffuse;
			half _IndirectSpecularSmoothness;
			float _UVRotation;
			float _ParallaxAmplitude;
			float _ParallaxMinSamples;
			float _ParallaxMaxSamples;
			float _ParallaxSidewallSteps;
			float _ParallaxReferencePlane;
			float _EnableParallax;
			float _Saturation;
			half _Brightness;
			float _MetallicStrength;
			half _NormalStrength;
			half _IndirectSpecular;
			float _DoubleSidedNormalMode;
			float _ClearCoatTilingY;
			float _ClearCoatNormalStrength;
			float _ClearCoatBias;
			half _ClearCoatStrength;
			float _ClearCoatFalloff;
			half _ClearCoat;
			float _EnableClearCoat;
			half _SmoothnessStrength;
			float _ClearCoatSmoothness;
			half _OcclusionStrengthAO;
			float _AlphaCutoffShadow;
			float _ClearCoatTilingX;
			float _UseShadowThreshold;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TESSELLATION
				#ifdef ASE_PHONG_TESSELLATION
					float _TessPhongStrength;
				#endif
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
					float _TessValue;
				#endif
				#ifdef ASE_DISTANCE_TESSELLATION
					float _TessMin;
					float _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
					float _TessEdgeLength;
				#endif
				#ifdef ASE_LENGTH_CULL_TESSELLATION
					float _TessMaxDisp;
				#endif
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

			TEXTURE2D(_MainTex);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_MainTex);
			TEXTURE2D(_MainMaskMap);
			SAMPLER(sampler_MainMaskMap);
			TEXTURE2D(_BumpMap);
			SAMPLER(sampler_BumpMap);
			TEXTURE2D(_ClearCoatNormalMap);
			TEXTURE2D(_ClearCoatMaskMap);
			TEXTURE2D(_SpecularMap);
			TEXTURE2D(_TranslucencyMap);
			TEXTURE2D(_TransmissionMap);


			struct POMSettings
			{
				int minSamples;
				int maxSamples;
				int sidewallSteps;
				float parallax;
				float refPlane;
				float2 tiling;
				float2 curvature;
				float curvatureBias;
				float stochasticContrast;
				float4 heightMask;
				bool invertHeight;
				bool useCurvature;
				bool clipEdges;
			};
			inline float3 POMViewDirWorld( float3 positionWS, float3 cameraViewWS )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				#if defined( _CASTING_PUNCTUAL_LIGHT_SHADOW )
				return normalize( _LightPosition - positionWS );
				#else
				return _LightDirection;
				#endif
				#else
				return cameraViewWS;
				#endif
			}
			
			inline float3 POMViewDirTangent( float3 cameraViewTS, float3 viewDirWS, float3x3 worldToTangent )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				return mul( worldToTangent, viewDirWS );
				#else
				return cameraViewTS;
				#endif
			}
			
			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int index, POMSettings settings )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)settings.maxSamples, (float)settings.minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = settings.parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += settings.refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
					currHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ), settings.heightMask );
					if ( settings.invertHeight ) currHeight = 1.0 - currHeight;
					if ( settings.useCurvature )
					{
						result.z = dot( settings.curvature, currTexOffset * currTexOffset );
						currHeight *= 1 - result.z;
					}
					if ( stepIndex == 0 ) prevHeight = currHeight;
					if ( currHeight > currRayZ )
					{
						stepIndex = numSteps + 1;
					}
					else
					{
						stepIndex++;
						prevTexOffset = currTexOffset;
						prevRayZ = currRayZ;
						prevHeight = currHeight;
						currTexOffset += deltaTex;
						currRayZ -= settings.useCurvature ? layerHeight * ( 1 - result.z ) * ( 1 + settings.curvatureBias ) : layerHeight;
					}
				}
				finalTexOffset = currTexOffset;
				if ( settings.sidewallSteps > 0 )
				{
					float sectionSteps = settings.sidewallSteps;
					float sectionIndex = 0;
					float newZ = 0;
					float newHeight = 0;
					while ( sectionIndex < sectionSteps )
					{
						intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
						finalTexOffset = prevTexOffset + intersection * deltaTex;
						newZ = prevRayZ - intersection * layerHeight;
						newHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ), settings.heightMask );
						if ( settings.invertHeight ) newHeight = 1.0 - newHeight;
						if ( newHeight > newZ )
						{
							currTexOffset = finalTexOffset;
							currHeight = newHeight;
							currRayZ = newZ;
							deltaTex = intersection * deltaTex;
							layerHeight = intersection * layerHeight;
						}
						else
						{
							prevTexOffset = finalTexOffset;
							prevHeight = newHeight;
							prevRayZ = newZ;
							deltaTex = ( 1 - intersection ) * deltaTex;
							layerHeight = ( 1 - intersection ) * layerHeight;
						}
						sectionIndex++;
					}
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				if ( settings.useCurvature )
				{
					clip( 1 - result.z );
				}
				if ( settings.clipEdges )
				{
					result.xy = uvs.xy + finalTexOffset;
					clip( min( result.xy, settings.tiling - result.xy ) );
				}
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			inline float4 POMClipPos( float3 positionWS, float3 normalWS, float3 lightDir )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float4 positionCS = TransformWorldToHClip( ApplyShadowBias( positionWS, normalWS, lightDir ) );
				#if UNITY_REVERSED_Z
				positionCS.z = min( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#else
				positionCS.z = max( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#endif
				return positionCS;
				#else
				return TransformWorldToHClip( positionWS );
				#endif
			}
			
			float4 ASEScreenPositionNormalizedToPixel( float4 screenPosNorm, float4 screenParams )
			{
				float4 screenPosPixel = screenPosNorm * float4( screenParams.xy, 1, 1 );
				#if UNITY_UV_STARTS_AT_TOP
					screenPosPixel.xy = float2( screenPosPixel.x, ( _ProjectionParams.x < 0 ) ? screenParams.y - screenPosPixel.y : screenPosPixel.y );
				#else
					screenPosPixel.xy = float2( screenPosPixel.x, ( _ProjectionParams.x > 0 ) ? screenParams.y - screenPosPixel.y : screenPosPixel.y );
				#endif
				return screenPosPixel;
			}
			
			float4 CalculateShadowMask8425_g73897( float2 StaticLightmapUV, float3 PositionWS, float3 NormalWS, float2 PositionSS )
			{
				InputData maskInput = (InputData)0;
				maskInput.shadowMask = half4( 1, 1, 1, 1 );
				#if UNITY_VERSION >= 60070000
				bool hasStaticLightmap = LightmapAvailable();
				#elif defined( LIGHTMAP_ON )
				bool hasStaticLightmap = true;
				#else
				bool hasStaticLightmap = false;
				#endif
				if ( hasStaticLightmap )
				{
					maskInput.shadowMask = SAMPLE_SHADOWMASK( StaticLightmapUV );
				}
				#if UNITY_VERSION >= 60000000 && defined( USE_APV_PROBE_OCCLUSION ) && ( defined( PROBE_VOLUMES_L1 ) || defined( PROBE_VOLUMES_L2 ) )
				#if UNITY_VERSION >= 60070000
				else if ( _EnableProbeVolumes && IsLightProbeSamplingEnabled() )
				#else
				else if ( _EnableProbeVolumes )
				#endif
				{
					float3 unusedBakedGI;
					float4 probeOcclusion;
					EvaluateAdaptiveProbeVolume(
					GetAbsolutePositionWS( PositionWS ), SafeNormalize( NormalWS ),
					GetWorldSpaceNormalizeViewDir( PositionWS ), PositionSS,
					GetMeshRenderingLayer(), unusedBakedGI, probeOcclusion );
					maskInput.shadowMask = probeOcclusion;
				}
				#endif
				return CalculateShadowMask( maskInput );
			}
			
			float4x4 AdditionalLightsData6000( float3 WorldPosition, float2 ScreenUV, float3 WorldNormal, float3 WorldTangent, float3 WorldBitangent, float3 ViewDirection, float4 ShadowMask, float Min_Clamp )
			{
				#if ( UNITY_VERSION < 60010000 ) && !defined( USE_CLUSTER_LIGHT_LOOP )
				#define USE_CLUSTER_LIGHT_LOOP USE_FORWARD_PLUS
				#endif
				#if ( UNITY_VERSION < 60010000 ) && !defined( CLUSTER_LIGHT_LOOP_SUBTRACTIVE_LIGHT_CHECK )
				#define CLUSTER_LIGHT_LOOP_SUBTRACTIVE_LIGHT_CHECK FORWARD_PLUS_SUBTRACTIVE_LIGHT_CHECK
				#endif
				float4x4 LightData = 0;
				#if defined(_ADDITIONAL_LIGHTS)
				float4 totalDotsA = Min_Clamp;
				float4 totalDotsB = Min_Clamp; // z & w are unused, feel free to add your own custom dots here
				float4 totalDotsC = 0; // z & w are unused, feel free to add your own custom Tangent dots here NOTE: is 'min'-ed instead of 'max'-ed
				half4 totalAttenColor = 0;
				#define SUM_DATA(Light)\
				float3 HalfDir = normalize( light.direction + ViewDirection );\
				float3 LightRef = normalize( reflect( -light.direction, WorldNormal ));\
				float2 tanDots = float2( dot( WorldTangent, HalfDir ), dot( WorldBitangent, HalfDir ));\
				float LightAtten = light.distanceAttenuation * light.shadowAttenuation;\
				float StepLightAtten = smoothstep( 0, 0.01, light.distanceAttenuation );\
				totalDotsA = max( totalDotsA, float4( dot( light.direction, WorldNormal ), dot( WorldNormal, HalfDir ), dot( light.direction, ViewDirection),  dot( light.direction, HalfDir ))* StepLightAtten);\
				totalDotsB = max( totalDotsB, float4( dot( ViewDirection, HalfDir ), dot( LightRef, ViewDirection ), 0, 0)* StepLightAtten);\
				totalDotsC = min( totalDotsC, float4( tanDots * tanDots, 0, 0)* StepLightAtten);\
				totalAttenColor = max( totalAttenColor, float4( light.color * LightAtten, LightAtten));
				InputData inputData = (InputData)0;
				inputData.normalizedScreenSpaceUV = ScreenUV;
				inputData.positionWS = WorldPosition;
				uint meshRenderingLayers = GetMeshRenderingLayer();
				uint pixelLightCount = GetAdditionalLightsCount();
				#if USE_CLUSTER_LIGHT_LOOP
				[loop] for (uint lightIndex = 0; lightIndex < min(URP_FP_DIRECTIONAL_LIGHTS_COUNT, MAX_VISIBLE_LIGHTS); lightIndex++)
				{
					CLUSTER_LIGHT_LOOP_SUBTRACTIVE_LIGHT_CHECK
					Light light = GetAdditionalLight(lightIndex, WorldPosition, ShadowMask);
					#ifdef _LIGHT_LAYERS
					if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
					#endif
					{
						SUM_DATA( light );
					}
				}
				#endif
				LIGHT_LOOP_BEGIN( pixelLightCount )
				Light light = GetAdditionalLight(lightIndex, WorldPosition, ShadowMask);
				#ifdef _LIGHT_LAYERS
				if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
				#endif
				{
					SUM_DATA( light );
				}
				LIGHT_LOOP_END
				LightData = float4x4(totalDotsA, totalDotsB, totalDotsC , totalAttenColor);
				#endif
				return LightData;
			}
			
			float3 ASEBakedGI( float3 positionWS, float3 normalWS, uint2 positionSS, float2 uvStaticLightmap, float2 uvDynamicLightmap, bool applyScaling )
			{
			#if defined( LIGHTMAP_ON ) || defined( DYNAMICLIGHTMAP_ON )
				if (applyScaling)
				{
					uvStaticLightmap = uvStaticLightmap * unity_LightmapST.xy + unity_LightmapST.zw;
					uvDynamicLightmap = uvDynamicLightmap * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
				}
			#if defined(DYNAMICLIGHTMAP_ON)
				return SampleLightmap(uvStaticLightmap, uvDynamicLightmap, normalWS);
			#else
				return SampleLightmap(uvStaticLightmap, normalWS);
			#endif
			#else
			#if (defined(PROBE_VOLUMES_L1) || defined(PROBE_VOLUMES_L2))
			#if UNITY_VERSION >= 60070000
				if ( _EnableProbeVolumes && IsLightProbeSamplingEnabled() )
			#else
				if (_EnableProbeVolumes)
			#endif
				{
					float3 bakeDiffuseLighting;
					EvaluateAdaptiveProbeVolume(positionWS, normalWS, GetWorldSpaceNormalizeViewDir(positionWS), positionSS, bakeDiffuseLighting);
					return bakeDiffuseLighting;
				}
				else
				return SampleSH(normalWS);
			#else
				return SampleSH(normalWS);
			#endif
			#endif
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				output.ase_texcoord3.xy = input.ase_texcoord.xy;
				output.ase_texcoord3.zw = input.ase_texcoord1.xy;
				output.ase_texcoord4.xy = input.ase_texcoord2.xy;
				output.ase_color = input.ase_color;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord4.zw = 0;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				#ifdef ASE_CUSTOM_MOTION_VECTOR
					// Declared so the Motion Vector output port surfaces on the master node; only consumed by the motion vector passes.
					float3 aseCustomMotionVector = float3(0, 0, 0);
				#endif

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );
				VertexNormalInputs normalInput = GetVertexNormalInputs( input.normalOS, input.tangentOS );

				float fogFactor = 0;
				#if defined(ASE_FOG) && !defined(_FOG_FRAGMENT)
					fogFactor = ComputeFogFactor(vertexInput.positionCS.z);
				#endif

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				output.positionWSAndFogFactor = float4( vertexInput.positionWS, fogFactor );
				#if defined(ASE_NEEDS_TANGENT_TO_WORLD)
					output.normalWS = normalInput.normalWS;
					output.tangentWS = half4( normalInput.tangentWS, ( input.tangentOS.w > 0.0 ? 1.0 : -1.0 ) * GetOddNegativeScale() );;
				#endif
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_color : COLOR;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_color = input.ase_color;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
				float tessValue = _TessValue;
				#endif
				#if defined( ASE_DISTANCE_TESSELLATION )
				float tessMin = _TessMin; float tessMax = _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
				float edgeLength = _TessEdgeLength;
				#endif
				#if defined( ASE_LENGTH_CULL_TESSELLATION )
				float tessMaxDisp = _TessMaxDisp;
				#endif
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_color = patch[0].ase_color * bary.x + patch[1].ase_color * bary.y + patch[2].ase_color * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag ( PackedVaryings input
						#if defined( ASE_WRITE_DEPTH )
						,out float outputDepth : ASE_SV_DEPTH
						#endif
						#ifdef _WRITE_RENDERING_LAYERS
						#if ( UNITY_VERSION >= 60020000 )
						, out uint outRenderingLayers : SV_Target1
						#else
						, out float4 outRenderingLayers : SV_Target1
						#endif
						#endif
						, uint ase_vface : SV_IsFrontFace ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);

				#if defined( _SURFACE_TYPE_TRANSPARENT )
					const bool isTransparent = true;
				#else
					const bool isTransparent = false;
				#endif

				#if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
				#endif

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS)
					#if ( UNITY_VERSION >= 60070000 )
						float4 shadowCoord = TransformWorldToShadowCoord( input.positionWSAndFogFactor.xyz, isTransparent );
					#else
						float4 shadowCoord = TransformWorldToShadowCoord( input.positionWSAndFogFactor.xyz );
					#endif
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				#if defined(ASE_NEEDS_TANGENT_TO_WORLD)
					// @diogo: mikktspace compliant
					float renormFactor = 1.0 / max( FLT_MIN, length( input.normalWS ) );
				#endif

				float3 PositionWS = input.positionWSAndFogFactor.xyz;
				float3 PositionRWS = GetCameraRelativePositionWS( PositionWS );
				half3 ViewDirWS = GetWorldSpaceNormalizeViewDir( PositionWS );
				float4 ShadowCoord = shadowCoord;
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );
				#if defined(ASE_NEEDS_TANGENT_TO_WORLD)
					float3 TangentWS = input.tangentWS.xyz * renormFactor;
					float3 BitangentWS = cross( input.normalWS, input.tangentWS.xyz ) * input.tangentWS.w * renormFactor;
					float3 NormalWS = input.normalWS * renormFactor;
				#endif

				float localStochasticTiling2_g73907 = ( 0.0 );
				float2 appendResult3427_g73897 = (float2(90.0 , 0.0));
				float2 appendResult3373_g73897 = (float2(0.5 , 0.5));
				float4 break4723_g73897 = ( (sin( radians( ( appendResult3427_g73897 + _UVRotation ) ) )).xyxy * (( input.ase_texcoord3.xy - appendResult3373_g73897 )).xyyx );
				float2 appendResult4724_g73897 = (float2(( break4723_g73897.x + break4723_g73897.y ) , ( break4723_g73897.z - break4723_g73897.w )));
				float2 _ConstantAnchor = float2(0.5,0.5);
				float3 tanToWorld0 = float3( TangentWS.x, BitangentWS.x, NormalWS.x );
				float3 tanToWorld1 = float3( TangentWS.y, BitangentWS.y, NormalWS.y );
				float3 tanToWorld2 = float3( TangentWS.z, BitangentWS.z, NormalWS.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 pomViewWorld8187_g73897 = POMViewDirWorld( PositionWS, ViewDirWS );
				float3x3 ase_worldToTangent = float3x3( TangentWS, BitangentWS, NormalWS );
				float3 pomViewTan8187_g73897 = POMViewDirTangent( ase_viewDirTS, pomViewWorld8187_g73897, ase_worldToTangent );
				POMSettings pomSettings8187_g73897 = ( POMSettings )0;
				pomSettings8187_g73897.minSamples = (int)_ParallaxMinSamples;
				pomSettings8187_g73897.maxSamples = (int)_ParallaxMaxSamples;
				pomSettings8187_g73897.sidewallSteps = (int)_ParallaxSidewallSteps;
				pomSettings8187_g73897.parallax = ( _ParallaxAmplitude * 0.1 );
				pomSettings8187_g73897.refPlane = _ParallaxReferencePlane;
				pomSettings8187_g73897.tiling = float2( 1, 1 );
				pomSettings8187_g73897.curvature = float2( 0, 0 );
				pomSettings8187_g73897.curvatureBias = 0;
				pomSettings8187_g73897.stochasticContrast = 0;
				pomSettings8187_g73897.heightMask = float4( 0, 0, 1, 0 );
				pomSettings8187_g73897.invertHeight = false;
				pomSettings8187_g73897.useCurvature = false;
				pomSettings8187_g73897.clipEdges = false;
				float3 OffsetPOM8187_g73897 = POM( _ParallaxMap, sampler_ParallaxMap, ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ), ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), NormalWS, pomViewWorld8187_g73897, pomViewTan8187_g73897, 0, pomSettings8187_g73897 );
				float pomWorldPerUV8187_g73897 = length( ddx( PositionWS ) + ddy( PositionWS ) ) / max( length( ddx( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) + ddy( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) ), 1e-5 );
				float pomWorldHeight8187_g73897 = ( OffsetPOM8187_g73897.z - _ParallaxReferencePlane ) * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897;
				float pomNdotV8187_g73897 = dot( pomViewWorld8187_g73897, NormalWS );
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float pomShadowSteps8187_g73897 = floor( lerp( (float)(int)_ParallaxMaxSamples, (float)(int)_ParallaxMinSamples, saturate( pomNdotV8187_g73897 ) ) );
				pomWorldHeight8187_g73897 += 0.5 * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897 / max( pomShadowSteps8187_g73897, 1.0 );
				#endif
				float pomRayDist8187_g73897 = ( pomNdotV8187_g73897 > 1e-6 ) ? ( pomWorldHeight8187_g73897 / pomNdotV8187_g73897 ) : 0;
				float3 pomHitPos8187_g73897 = PositionWS - pomViewWorld8187_g73897 * pomRayDist8187_g73897;
				float4 pomClipPos8187_g73897 = POMClipPos( pomHitPos8187_g73897, NormalWS, pomViewWorld8187_g73897 );
				float pomDeviceDepth8187_g73897 = pomClipPos8187_g73897.z / pomClipPos8187_g73897.w;
				#if !UNITY_REVERSED_Z
				pomDeviceDepth8187_g73897 = ( pomDeviceDepth8187_g73897 - UNITY_NEAR_CLIP_VALUE ) / ( 1.0 - UNITY_NEAR_CLIP_VALUE );
				#endif
				float2 lerpResult2855_g73897 = lerp( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) , OffsetPOM8187_g73897.xy , _EnableParallax);
				float2 UV_UV_Parallax2873_g73897 = lerpResult2855_g73897;
				float2 UV2_g73907 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73907 = _MainTex_TexelSize;
				float4 Offsets2_g73907 = float4( 0,0,0,0 );
				float2 Weights2_g73907 = float2( 0,0 );
				{
					UV2_g73907 = UV2_g73907 * TexelSize2_g73907.zw - 0.5;
					float2 f = frac( UV2_g73907 );
					UV2_g73907 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73907.x - 0.5, UV2_g73907.x + 1.5, UV2_g73907.y - 0.5, UV2_g73907.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73907 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73907.xyxy;
					Weights2_g73907 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73905 = Offsets2_g73907;
				float2 UV_DDX2874_g73897 = ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDX246_g73905 = UV_DDX2874_g73897;
				float2 UV_DDY2875_g73897 = ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDY247_g73905 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73905 = Weights2_g73907;
				float2 break306_g73905 = Input_FetchWeights200_g73905;
				float4 lerpResult290_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yw, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xw, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult301_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yz, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xz, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult291_g73905 = lerp( lerpResult290_g73905 , lerpResult301_g73905 , break306_g73905.y);
				float4 Output_Fetch2D_Level305_g73905 = lerpResult291_g73905;
				float4 alphaSplitRGBA8072_g73897 = Output_Fetch2D_Level305_g73905;
				float3 temp_output_48_0_g73897 = ( _BaseColor * lerp( dot( float3( 0.2126729 , 0.7151522 , 0.072175 ) , alphaSplitRGBA8072_g73897.xyz ).xxx , alphaSplitRGBA8072_g73897.xyz , ( 1.0 - _Saturation ) ) * _Brightness );
				float4 staticSwitch7584_g73897 = ( float4 )0;
				#ifdef UNITY_COLORSPACE_GAMMA
				{
					staticSwitch7584_g73897 = float4( 0.2209163, 0.2209163, 0.2209163, 0.7790837 );
				}
				#else
				{
					staticSwitch7584_g73897 = float4( 0.04, 0.04, 0.04, 0.96 );
				}
				#endif
				float4 alphaSplitRGBA7591_g73897 = staticSwitch7584_g73897;
				float temp_output_7591_1_g73897 = alphaSplitRGBA7591_g73897.w;
				float localStochasticTiling2_g73919 = ( 0.0 );
				float2 UV2_g73919 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73919 = _MainMaskMap_TexelSize;
				float4 Offsets2_g73919 = float4( 0,0,0,0 );
				float2 Weights2_g73919 = float2( 0,0 );
				{
					UV2_g73919 = UV2_g73919 * TexelSize2_g73919.zw - 0.5;
					float2 f = frac( UV2_g73919 );
					UV2_g73919 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73919.x - 0.5, UV2_g73919.x + 1.5, UV2_g73919.y - 0.5, UV2_g73919.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73919 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73919.xyxy;
					Weights2_g73919 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73917 = Offsets2_g73919;
				float2 Input_DDX246_g73917 = UV_DDX2874_g73897;
				float2 Input_DDY247_g73917 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73917 = Weights2_g73919;
				float2 break306_g73917 = Input_FetchWeights200_g73917;
				float4 lerpResult290_g73917 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainMaskMap, sampler_MainMaskMap, (Input_FetchOffsets197_g73917).yw, Input_DDX246_g73917, Input_DDY247_g73917 ) , SAMPLE_TEXTURE2D_GRAD( _MainMaskMap, sampler_MainMaskMap, (Input_FetchOffsets197_g73917).xw, Input_DDX246_g73917, Input_DDY247_g73917 ) , break306_g73917.x);
				float4 lerpResult301_g73917 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainMaskMap, sampler_MainMaskMap, (Input_FetchOffsets197_g73917).yz, Input_DDX246_g73917, Input_DDY247_g73917 ) , SAMPLE_TEXTURE2D_GRAD( _MainMaskMap, sampler_MainMaskMap, (Input_FetchOffsets197_g73917).xz, Input_DDX246_g73917, Input_DDY247_g73917 ) , break306_g73917.x);
				float4 lerpResult291_g73917 = lerp( lerpResult290_g73917 , lerpResult301_g73917 , break306_g73917.y);
				float4 Output_Fetch2D_Level305_g73917 = lerpResult291_g73917;
				float3 break8066_g73897 = (Output_Fetch2D_Level305_g73917).rgb;
				float temp_output_400_0_g73897 = ( _MetallicStrength * break8066_g73897.x );
				float4 appendResult7592_g73897 = (float4(alphaSplitRGBA7591_g73897.xyz , ( temp_output_7591_1_g73897 - ( temp_output_7591_1_g73897 * temp_output_400_0_g73897 ) )));
				float4 Dieletric7593_g73897 = appendResult7592_g73897;
				float Metallic403_g73897 = temp_output_400_0_g73897;
				float localStochasticTiling2_g73911 = ( 0.0 );
				float2 UV2_g73911 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73911 = _BumpMap_TexelSize;
				float4 Offsets2_g73911 = float4( 0,0,0,0 );
				float2 Weights2_g73911 = float2( 0,0 );
				{
					UV2_g73911 = UV2_g73911 * TexelSize2_g73911.zw - 0.5;
					float2 f = frac( UV2_g73911 );
					UV2_g73911 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73911.x - 0.5, UV2_g73911.x + 1.5, UV2_g73911.y - 0.5, UV2_g73911.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73911 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73911.xyxy;
					Weights2_g73911 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73909 = Offsets2_g73911;
				float2 Input_DDX246_g73909 = UV_DDX2874_g73897;
				float2 Input_DDY247_g73909 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73909 = Weights2_g73911;
				float2 break306_g73909 = Input_FetchWeights200_g73909;
				float4 lerpResult290_g73909 = lerp( SAMPLE_TEXTURE2D_GRAD( _BumpMap, sampler_BumpMap, (Input_FetchOffsets197_g73909).yw, Input_DDX246_g73909, Input_DDY247_g73909 ) , SAMPLE_TEXTURE2D_GRAD( _BumpMap, sampler_BumpMap, (Input_FetchOffsets197_g73909).xw, Input_DDX246_g73909, Input_DDY247_g73909 ) , break306_g73909.x);
				float4 lerpResult301_g73909 = lerp( SAMPLE_TEXTURE2D_GRAD( _BumpMap, sampler_BumpMap, (Input_FetchOffsets197_g73909).yz, Input_DDX246_g73909, Input_DDY247_g73909 ) , SAMPLE_TEXTURE2D_GRAD( _BumpMap, sampler_BumpMap, (Input_FetchOffsets197_g73909).xz, Input_DDX246_g73909, Input_DDY247_g73909 ) , break306_g73909.x);
				float4 lerpResult291_g73909 = lerp( lerpResult290_g73909 , lerpResult301_g73909 , break306_g73909.y);
				float4 Output_Fetch2D_Level305_g73909 = lerpResult291_g73909;
				float3 unpack12_g73897 = UnpackNormalScale( Output_Fetch2D_Level305_g73909, _NormalStrength );
				unpack12_g73897.z = lerp( 1, unpack12_g73897.z, saturate(_NormalStrength) );
				float3 _DoubleSidedConstantsNone2 = float3(1,1,1);
				float3 switchByIndex8202_g73897 = ( float3 )0;
				switch( (int)_DoubleSidedNormalMode )
				{
					case 0:
					{
						switchByIndex8202_g73897 = float3( -1, -1, -1 );
						break;
					}
					case 1:
					{
						switchByIndex8202_g73897 = float3( 1, 1, -1 );
						break;
					}
					case 2:
					switchByIndex8202_g73897 = _DoubleSidedConstantsNone2;
					break;
					default:
					switchByIndex8202_g73897 = _DoubleSidedConstantsNone2;
					break;
				}
				float3 switchResult5218_g73897 = (((ase_vface>0)?(unpack12_g73897):(( unpack12_g73897 * switchByIndex8202_g73897 ))));
				float3 BumpMap_Final4620_g73897 = switchResult5218_g73897;
				float3 tanNormal4619_g73897 = BumpMap_Final4620_g73897;
				float3 worldNormal4619_g73897 = float3( dot( tanToWorld0, tanNormal4619_g73897 ), dot( tanToWorld1, tanNormal4619_g73897 ), dot( tanToWorld2, tanNormal4619_g73897 ) );
				float3 normalizeResult7695_g73897 = normalize( worldNormal4619_g73897 );
				float3 Surface_Data_Normal_WS_BumpNormalized1160_g73897 = normalizeResult7695_g73897;
				float2 UV_Raw_UV2902_g73897 = ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) );
				float2 appendResult4458_g73897 = (float2(_ClearCoatTilingX , _ClearCoatTilingY));
				float3 unpack3123_g73897 = UnpackNormalScale( SAMPLE_TEXTURE2D( _ClearCoatNormalMap, sampler_BumpMap, ( UV_Raw_UV2902_g73897 * appendResult4458_g73897 ) ), _ClearCoatNormalStrength );
				unpack3123_g73897.z = lerp( 1, unpack3123_g73897.z, saturate(_ClearCoatNormalStrength) );
				float3 tanNormal3126_g73897 = unpack3123_g73897;
				float3 worldNormal3126_g73897 = normalize( float3( dot( tanToWorld0, tanNormal3126_g73897 ), dot( tanToWorld1, tanNormal3126_g73897 ), dot( tanToWorld2, tanNormal3126_g73897 ) ) );
				float2 appendResult3184_g73897 = (float2(ViewDirWS.xy));
				float3 appendResult3192_g73897 = (float3(appendResult3184_g73897 , ( ViewDirWS.z / 1.06 )));
				float3 Surface_Data_Tangent_WS3437_g73897 = TangentWS;
				float3 break3172_g73897 = unpack3123_g73897;
				float3 Surface_Data_Bitangent_WS3438_g73897 = BitangentWS;
				float3 Surface_Data_Normal_WS3209_g73897 = NormalWS;
				float3 normalizeResult3193_g73897 = normalize( ( ( Surface_Data_Tangent_WS3437_g73897 * break3172_g73897.x ) + ( Surface_Data_Bitangent_WS3438_g73897 * break3172_g73897.y ) + ( Surface_Data_Normal_WS3209_g73897 * break3172_g73897.z ) ) );
				float fresnelNdotV3190_g73897 = dot( normalize( normalizeResult3193_g73897 ), appendResult3192_g73897 );
				float fresnelNode3190_g73897 = ( _ClearCoatBias + _ClearCoatStrength * pow( max( 1.0 - fresnelNdotV3190_g73897 , 0.0001 ), _ClearCoatFalloff ) );
				float3 break8069_g73897 = SAMPLE_TEXTURE2D( _ClearCoatMaskMap, sampler_MainTex, UV_Raw_UV2902_g73897 ).rgb;
				float temp_output_3201_0_g73897 = saturate( ( fresnelNode3190_g73897 * _ClearCoat * break8069_g73897.x * _EnableClearCoat ) );
				float3 lerpResult3138_g73897 = lerp( Surface_Data_Normal_WS_BumpNormalized1160_g73897 , worldNormal3126_g73897 , temp_output_3201_0_g73897);
				float3 ClearCoat_Normal_WS3139_g73897 = lerpResult3138_g73897;
				float ClearCoat_Enable8439_g73897 = _EnableClearCoat;
				float3 lerpResult8447_g73897 = lerp( Surface_Data_Normal_WS_BumpNormalized1160_g73897 , ClearCoat_Normal_WS3139_g73897 , ClearCoat_Enable8439_g73897);
				float3 Surface_Data_Normal_WS_Final7693_g73897 = lerpResult8447_g73897;
				Light ase_mainLight = GetMainLight( ShadowCoord );
				float3 ase_mainLightDirection = ase_mainLight.direction;
				float3 MainLight_Dir1116_g73897 = ase_mainLightDirection;
				float dotResult5651_g73897 = dot( Surface_Data_Normal_WS_Final7693_g73897 , MainLight_Dir1116_g73897 );
				float3 Surface_Data_World_Position5438_g73897 = PositionWS;
				float3 WorldPosition8448_g73897 = Surface_Data_World_Position5438_g73897;
				float2 Surface_Data_ScreenUV5441_g73897 = (ScreenPosNorm).xy;
				float2 ScreenUV8448_g73897 = Surface_Data_ScreenUV5441_g73897;
				float3 WorldNormal8448_g73897 = Surface_Data_Normal_WS_Final7693_g73897;
				float3 normalizeResult5429_g73897 = normalize( TangentWS );
				float3 Surface_Data_Tangent_WS_Noralized2280_g73897 = normalizeResult5429_g73897;
				float3 WorldTangent8448_g73897 = Surface_Data_Tangent_WS_Noralized2280_g73897;
				float3 normalizeResult5428_g73897 = normalize( BitangentWS );
				float3 Surface_Data_Bitangent_WS_Noralized2279_g73897 = normalizeResult5428_g73897;
				float3 WorldBitangent8448_g73897 = Surface_Data_Bitangent_WS_Noralized2279_g73897;
				float3 Surface_Data_ViewDir_WS1115_g73897 = ViewDirWS;
				float3 ViewDirection8448_g73897 = Surface_Data_ViewDir_WS1115_g73897;
				float2 StaticLightmapUV8425_g73897 = (input.ase_texcoord3.zw*(unity_LightmapST).xy + (unity_LightmapST).zw);
				float3 PositionWS8425_g73897 = PositionWS;
				float3 NormalWS8425_g73897 = NormalWS;
				float4 ase_positionSS_Pixel = ASEScreenPositionNormalizedToPixel( ScreenPosNorm, _ScaledScreenParams );
				float2 appendResult8405_g73897 = (float2(ase_positionSS_Pixel.x , ase_positionSS_Pixel.y));
				float2 PositionSS8425_g73897 = appendResult8405_g73897;
				float4 localCalculateShadowMask8425_g73897 = CalculateShadowMask8425_g73897( StaticLightmapUV8425_g73897 , PositionWS8425_g73897 , NormalWS8425_g73897 , PositionSS8425_g73897 );
				float4 ShadowMask8448_g73897 = localCalculateShadowMask8425_g73897;
				float Min_Clamp8448_g73897 = -1.0;
				float4x4 localAdditionalLightsData60008448_g73897 = AdditionalLightsData6000( WorldPosition8448_g73897 , ScreenUV8448_g73897 , WorldNormal8448_g73897 , WorldTangent8448_g73897 , WorldBitangent8448_g73897 , ViewDirection8448_g73897 , ShadowMask8448_g73897 , Min_Clamp8448_g73897 );
				float4 break8407_g73897 = localAdditionalLightsData60008448_g73897[ 0 ];
				float Additional_Lights_Data_NdotL5766_g73897 = break8407_g73897.x;
				float DotProducts_NdotL_total2267_g73897 = max( max( dotResult5651_g73897, Additional_Lights_Data_NdotL5766_g73897 ), 1E-37 );
				float dotResult5568_g73897 = dot( Surface_Data_Normal_WS_Final7693_g73897 , Surface_Data_ViewDir_WS1115_g73897 );
				float DotProducts_NdotV_Zero210_g73897 = max( dotResult5568_g73897, 1E-37 );
				float2 appendResult7181_g73897 = (float2(DotProducts_NdotL_total2267_g73897 , DotProducts_NdotV_Zero210_g73897));
				float2 temp_output_7173_0_g73897 = saturate( ( 1.0 - appendResult7181_g73897 ) );
				float2 temp_output_7174_0_g73897 = ( temp_output_7173_0_g73897 * temp_output_7173_0_g73897 * temp_output_7173_0_g73897 * temp_output_7173_0_g73897 * temp_output_7173_0_g73897 );
				float3 normalizeResult5682_g73897 = normalize( ( Surface_Data_ViewDir_WS1115_g73897 + MainLight_Dir1116_g73897 ) );
				float3 Surface_Data_HalfDir7369_g73897 = normalizeResult5682_g73897;
				float dotResult5705_g73897 = dot( MainLight_Dir1116_g73897 , Surface_Data_HalfDir7369_g73897 );
				float Additional_Lights_Data_LdotH5770_g73897 = break8407_g73897.w;
				float DotProducts_LdotH_Total2265_g73897 = max( max( dotResult5705_g73897, Additional_Lights_Data_LdotH5770_g73897 ), 1E-37 );
				float ClearCoat_Smoothness3145_g73897 = ( break8069_g73897.y * _ClearCoatSmoothness );
				float ClearCoat_Fresnel3141_g73897 = temp_output_3201_0_g73897;
				float lerpResult3282_g73897 = lerp( ( break8066_g73897.y * _SmoothnessStrength ) , ClearCoat_Smoothness3145_g73897 , ClearCoat_Fresnel3141_g73897);
				float lerpResult8441_g73897 = lerp( ( break8066_g73897.y * _SmoothnessStrength ) , lerpResult3282_g73897 , ClearCoat_Enable8439_g73897);
				float temp_output_47_0_g73897 = ( 1.0 - ( lerpResult8441_g73897 * lerpResult8441_g73897 ) );
				float temp_output_1292_0_g73897 = ( temp_output_47_0_g73897 * temp_output_47_0_g73897 );
				float Roughness730_g73897 = temp_output_1292_0_g73897;
				float2 break7191_g73897 = ( ( 1.0 - temp_output_7174_0_g73897 ) + ( temp_output_7174_0_g73897 * ( ( DotProducts_LdotH_Total2265_g73897 * DotProducts_LdotH_Total2265_g73897 * Roughness730_g73897 * 2.0 ) + 0.5 ) ) );
				float4 Surface_Data_Screen_Position5442_g73897 = ScreenPosNorm;
				float3 bakedGI7040_g73897 = ASEBakedGI( Surface_Data_World_Position5438_g73897, Surface_Data_Normal_WS_Final7693_g73897, ( uint2 )( Surface_Data_Screen_Position5442_g73897.xy * _ScreenSize.xy ), (input.ase_texcoord3.zw*(unity_LightmapST).xy + (unity_LightmapST).zw), (input.ase_texcoord4.xy*(unity_DynamicLightmapST).xy + (unity_DynamicLightmapST).zw), false);
				float Occlusion435_g73897 = saturate( (min( break8066_g73897.z, input.ase_color.a )*_OcclusionStrengthAO + ( 1.0 - _OcclusionStrengthAO )) );
				float3 Indirect_Diffuse644_g73897 = ( bakedGI7040_g73897 * Occlusion435_g73897 * _IndirectDiffuse );
				float Smoothness_417_g73897 = lerpResult8441_g73897;
				half3 reflectVector647_g73897 = reflect( -ViewDirWS, Surface_Data_Normal_WS_Final7693_g73897 );
				float3 indirectSpecular647_g73897 = GlossyEnvironmentReflection( reflectVector647_g73897, PositionWS, 1.0 - (_IndirectSpecularSmoothness*( 1.0 - Smoothness_417_g73897 ) + Smoothness_417_g73897), Occlusion435_g73897, ScreenPosNorm.xy );
				float3 Additional_Lights_Data_Color5767_g73897 = (localAdditionalLightsData60008448_g73897[ 3 ]).xyz;
				float3 ase_mainLightColorLDR = ase_mainLight.color / ( max( max( ase_mainLight.color.r, ase_mainLight.color.g ), ase_mainLight.color.b ) + 1e-7 );
				float3 MainLight_Color8082_g73897 = ase_mainLightColorLDR;
				float ase_mainLightIntensity = max( max( ase_mainLight.color.r, ase_mainLight.color.g ), ase_mainLight.color.b );
				float ase_mainLightShadowAtten = ase_mainLight.shadowAttenuation;
				float3 MainLight_Scene_Lighting1527_g73897 = max( Additional_Lights_Data_Color5767_g73897, ( MainLight_Color8082_g73897 * ase_mainLightIntensity * ase_mainLightShadowAtten ) );
				float temp_output_6993_0_g73897 = (_IndirectSpecular*( 1.0 - Metallic403_g73897 ) + Metallic403_g73897);
				float3 Indirect_Specular600_g73897 = (( indirectSpecular647_g73897 * ( _IndirectSpecColor * MainLight_Scene_Lighting1527_g73897 ) )*temp_output_6993_0_g73897 + ( 1.0 - temp_output_6993_0_g73897 ));
				float localStochasticTiling2_g73915 = ( 0.0 );
				float2 UV2_g73915 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73915 = _SpecularMap_TexelSize;
				float4 Offsets2_g73915 = float4( 0,0,0,0 );
				float2 Weights2_g73915 = float2( 0,0 );
				{
					UV2_g73915 = UV2_g73915 * TexelSize2_g73915.zw - 0.5;
					float2 f = frac( UV2_g73915 );
					UV2_g73915 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73915.x - 0.5, UV2_g73915.x + 1.5, UV2_g73915.y - 0.5, UV2_g73915.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73915 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73915.xyxy;
					Weights2_g73915 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73913 = Offsets2_g73915;
				float2 Input_DDX246_g73913 = UV_DDX2874_g73897;
				float2 Input_DDY247_g73913 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73913 = Weights2_g73915;
				float2 break306_g73913 = Input_FetchWeights200_g73913;
				float4 lerpResult290_g73913 = lerp( SAMPLE_TEXTURE2D_GRAD( _SpecularMap, sampler_MainTex, (Input_FetchOffsets197_g73913).yw, Input_DDX246_g73913, Input_DDY247_g73913 ) , SAMPLE_TEXTURE2D_GRAD( _SpecularMap, sampler_MainTex, (Input_FetchOffsets197_g73913).xw, Input_DDX246_g73913, Input_DDY247_g73913 ) , break306_g73913.x);
				float4 lerpResult301_g73913 = lerp( SAMPLE_TEXTURE2D_GRAD( _SpecularMap, sampler_MainTex, (Input_FetchOffsets197_g73913).yz, Input_DDX246_g73913, Input_DDY247_g73913 ) , SAMPLE_TEXTURE2D_GRAD( _SpecularMap, sampler_MainTex, (Input_FetchOffsets197_g73913).xz, Input_DDX246_g73913, Input_DDY247_g73913 ) , break306_g73913.x);
				float4 lerpResult291_g73913 = lerp( lerpResult290_g73913 , lerpResult301_g73913 , break306_g73913.y);
				float4 Output_Fetch2D_Level305_g73913 = lerpResult291_g73913;
				float3 Specular_Map64_g73897 = ( _SpecularColor * (Output_Fetch2D_Level305_g73913).rgb );
				float3 lerpResult7213_g73897 = lerp( ( temp_output_48_0_g73897 * (Dieletric7593_g73897).a ) , ( ( 1.0 - (Dieletric7593_g73897).rgb ) * Specular_Map64_g73897 ) , ( Metallic403_g73897 * 0.5 ));
				float3 specColor7214_g73897 = lerpResult7213_g73897;
				float grazingTerm4732_g73897 = saturate( ( temp_output_400_0_g73897 + temp_output_1292_0_g73897 ) );
				float3 temp_cast_8 = (grazingTerm4732_g73897).xxx;
				float temp_output_7196_0_g73897 = saturate( ( 1.0 - DotProducts_NdotV_Zero210_g73897 ) );
				float3 lerpResult7195_g73897 = lerp( specColor7214_g73897 , temp_cast_8 , ( temp_output_7196_0_g73897 * temp_output_7196_0_g73897 * temp_output_7196_0_g73897 * temp_output_7196_0_g73897 * temp_output_7196_0_g73897 ));
				float dotResult5563_g73897 = dot( Surface_Data_Normal_WS_Final7693_g73897 , Surface_Data_HalfDir7369_g73897 );
				float Additional_Lights_Data_NdotH5772_g73897 = break8407_g73897.y;
				float2 appendResult7502_g73897 = (float2(max( dotResult5651_g73897, Additional_Lights_Data_NdotL5766_g73897 ) , max( dotResult5563_g73897, Additional_Lights_Data_NdotH5772_g73897 )));
				float2 DotProducts_GSFdots_totalRaw7498_g73897 = appendResult7502_g73897;
				float temp_output_7509_0_g73897 = ( _LightWrapping * 0.5 );
				float2 break7510_g73897 = max( (DotProducts_GSFdots_totalRaw7498_g73897*( 1.0 - temp_output_7509_0_g73897 ) + temp_output_7509_0_g73897), 1E-37 );
				float Shadow_65_g73897 = ( DotProducts_NdotV_Zero210_g73897 * break7510_g73897.x );
				#if ( SHADER_TARGET >= 50 )
				float recip6507_g73897 = rcp( PI );
				#else
				float recip6507_g73897 = 1.0 / PI;
				#endif
				float DotProducts_NdotH_Total2269_g73897 = max( max( dotResult5563_g73897, Additional_Lights_Data_NdotH5772_g73897 ), 1E-37 );
				float temp_output_6508_0_g73897 = ( DotProducts_NdotH_Total2269_g73897 * DotProducts_NdotH_Total2269_g73897 );
				float temp_output_6510_0_g73897 = max( temp_output_6508_0_g73897, 0.0001 );
				float temp_output_6513_0_g73897 = ( max( Roughness730_g73897, 0.0001 ) / ( temp_output_6510_0_g73897 * ( ( ( 1.0 - temp_output_6508_0_g73897 ) / temp_output_6510_0_g73897 ) + ( Roughness730_g73897 * Roughness730_g73897 ) ) ) );
				float Specular200_g73897 = ( recip6507_g73897 * ( temp_output_6513_0_g73897 * temp_output_6513_0_g73897 ) );
				float temp_output_7108_0_g73897 = saturate( ( 1.0 - DotProducts_LdotH_Total2265_g73897 ) );
				float3 Fresnel_Term201_g73897 = ( specColor7214_g73897 + ( ( 1.0 - specColor7214_g73897 ) * ( temp_output_7108_0_g73897 * temp_output_7108_0_g73897 * temp_output_7108_0_g73897 * temp_output_7108_0_g73897 * temp_output_7108_0_g73897 ) ) );
				float DotProducts_NdotL_LWrap7545_g73897 = break7510_g73897.x;
				float Additional_Lights_Data_Atten7911_g73897 = (localAdditionalLightsData60008448_g73897[ 3 ]).w;
				float MainLight_Atten5446_g73897 = ase_mainLightShadowAtten;
				float MainLight_FinalAtten7914_g73897 = max( Additional_Lights_Data_Atten7911_g73897, MainLight_Atten5446_g73897 );
				float temp_output_7917_0_g73897 = ( 1.0 - ( DotProducts_NdotL_LWrap7545_g73897 * MainLight_FinalAtten7914_g73897 ) );
				float3 lerpResult4741_g73897 = lerp( ( temp_output_48_0_g73897 * _ShadowColor.rgb ) , _ShadowColor.rgb , _ShadowColor.a);
				float3 Shadow_Color4747_g73897 = ( lerpResult4741_g73897 * Occlusion435_g73897 * _ShadowColorEnable );
				float dotResult1674_g73897 = dot( -( MainLight_Dir1116_g73897 + ( Surface_Data_Normal_WS_BumpNormalized1160_g73897 * _TranslucencyNormalDistortion ) ) , Surface_Data_ViewDir_WS1115_g73897 );
				float3 BaseColor_Map63_g73897 = temp_output_48_0_g73897;
				float dotResult8209_g73897 = dot( (SAMPLE_TEXTURE2D_GRAD( _TranslucencyMap, sampler_MainTex, UV_UV_Parallax2873_g73897, UV_DDX2874_g73897, UV_DDY2875_g73897 )).rgb , float3( 0.2126, 0.7152, 0.0722 ) );
				float3 Translucency1428_g73897 = ( ( ( ( pow( saturate( dotResult1674_g73897 ) , _TranslucencyScattering ) * _TranslucencyDirect ) + ( Indirect_Diffuse644_g73897 * _TranslucencyAmbient ) ) * MainLight_Color8082_g73897 * BaseColor_Map63_g73897 * ( dotResult8209_g73897 / _TranslucencyFeather ) * _TranslucencyColor * _TranslucencyStrength ) * _TranslucencyMapEnable );
				float DotProducts_NdotL_Inv1390_g73897 = max( -dotResult5651_g73897, dotResult5651_g73897 );
				float dotResult8207_g73897 = dot( (SAMPLE_TEXTURE2D_GRAD( _TransmissionMap, sampler_MainTex, UV_UV_Parallax2873_g73897, UV_DDX2874_g73897, UV_DDY2875_g73897 )).rgb , float3( 0.2126, 0.7152, 0.0722 ) );
				float3 Transmission1400_g73897 = ( ( DotProducts_NdotL_Inv1390_g73897 * MainLight_Color8082_g73897 * BaseColor_Map63_g73897 * ( ( dotResult8207_g73897 / _TransmissionFeather ) * _TransmissionColor ) * _TransmissionStrength ) * _TransmissionMapEnable );
				float3 BaseColor5340_g73897 = _BaseColor;
				float3 ClearCoat_Color3149_g73897 = saturate( ( (MainLight_Scene_Lighting1527_g73897*_MainLightAffectClearCoat + ( 1.0 - _MainLightAffectClearCoat )) * (BaseColor5340_g73897*_BaseColorAffectClearCoat + ( 1.0 - _BaseColorAffectClearCoat )) * _ClearCoatColor * temp_output_3201_0_g73897 ) );
				float3 temp_output_5397_0_g73897 = ( ( ( max( ( ( ( ( temp_output_48_0_g73897 * (Dieletric7593_g73897).a ) * ( 1.0 - Metallic403_g73897 ) * ( break7191_g73897.x * break7191_g73897.y ) ) + Indirect_Diffuse644_g73897 + ( Indirect_Specular600_g73897 * lerpResult7195_g73897 * max( Metallic403_g73897, 0.15 ) * ( 1.0 - ( Roughness730_g73897 * Roughness730_g73897 * Roughness730_g73897 ) ) ) + ( ( Shadow_65_g73897 * ( Specular200_g73897 * lerpResult7213_g73897 ) * ( Fresnel_Term201_g73897 * lerpResult7213_g73897 ) ) / ( max( DotProducts_NdotL_LWrap7545_g73897, 0.1 ) * max( 0.1, DotProducts_NdotV_Zero210_g73897 ) * 4.0 ) ) ) * MainLight_Scene_Lighting1527_g73897 * DotProducts_NdotL_LWrap7545_g73897 ), ( temp_output_7917_0_g73897 * temp_output_7917_0_g73897 * Shadow_Color4747_g73897 ) ) + Translucency1428_g73897 ) + Transmission1400_g73897 ) + ClearCoat_Color3149_g73897 );
				float3 break5386_g73897 = ( ( max( ( ( ( ( temp_output_48_0_g73897 * (Dieletric7593_g73897).a ) * ( 1.0 - Metallic403_g73897 ) * ( break7191_g73897.x * break7191_g73897.y ) ) + Indirect_Diffuse644_g73897 + ( Indirect_Specular600_g73897 * lerpResult7195_g73897 * max( Metallic403_g73897, 0.15 ) * ( 1.0 - ( Roughness730_g73897 * Roughness730_g73897 * Roughness730_g73897 ) ) ) + ( ( Shadow_65_g73897 * ( Specular200_g73897 * lerpResult7213_g73897 ) * ( Fresnel_Term201_g73897 * lerpResult7213_g73897 ) ) / ( max( DotProducts_NdotL_LWrap7545_g73897, 0.1 ) * max( 0.1, DotProducts_NdotV_Zero210_g73897 ) * 4.0 ) ) ) * MainLight_Scene_Lighting1527_g73897 * DotProducts_NdotL_LWrap7545_g73897 ), ( temp_output_7917_0_g73897 * temp_output_7917_0_g73897 * Shadow_Color4747_g73897 ) ) + Translucency1428_g73897 ) + Transmission1400_g73897 );
				float3 break5392_g73897 = temp_output_5397_0_g73897;
				float3 lerpResult8443_g73897 = lerp( ( ( max( ( ( ( ( temp_output_48_0_g73897 * (Dieletric7593_g73897).a ) * ( 1.0 - Metallic403_g73897 ) * ( break7191_g73897.x * break7191_g73897.y ) ) + Indirect_Diffuse644_g73897 + ( Indirect_Specular600_g73897 * lerpResult7195_g73897 * max( Metallic403_g73897, 0.15 ) * ( 1.0 - ( Roughness730_g73897 * Roughness730_g73897 * Roughness730_g73897 ) ) ) + ( ( Shadow_65_g73897 * ( Specular200_g73897 * lerpResult7213_g73897 ) * ( Fresnel_Term201_g73897 * lerpResult7213_g73897 ) ) / ( max( DotProducts_NdotL_LWrap7545_g73897, 0.1 ) * max( 0.1, DotProducts_NdotV_Zero210_g73897 ) * 4.0 ) ) ) * MainLight_Scene_Lighting1527_g73897 * DotProducts_NdotL_LWrap7545_g73897 ), ( temp_output_7917_0_g73897 * temp_output_7917_0_g73897 * Shadow_Color4747_g73897 ) ) + Translucency1428_g73897 ) + Transmission1400_g73897 ) , ( temp_output_5397_0_g73897 * ( ( ( max( max( break5386_g73897.x, break5386_g73897.y ), break5386_g73897.z ) / max( max( max( break5392_g73897.x, break5392_g73897.y ), break5392_g73897.z ), 1E-37 ) ) * 0.5 ) + 0.5 ) ) , ClearCoat_Enable8439_g73897);
				
				float staticSwitch8160_g73897 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch8160_g73897 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g73898 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float dotResult8167_g73897 = dot( normalizeResult79_g73898 , Surface_Data_ViewDir_WS1115_g73897 );
					float temp_output_8163_0_g73897 = ( 1.0 - abs( dotResult8167_g73897 ) );
					staticSwitch8160_g73897 = ( 1.0 - ( temp_output_8163_0_g73897 * temp_output_8163_0_g73897 ) );
				}
				#endif
				float lerpResult8125_g73897 = lerp( 1.0 , staticSwitch8160_g73897 , _EnableClipGlancingAngle);
				float lerpResult8152_g73897 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA8072_g73897.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA8072_g73897.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult8125_g73897 ) , _AlphaClip);
				
				float lerpResult8138_g73897 = lerp( max( _Cutoff, 0.001 ) , _AlphaCutoffShadow , _UseShadowThreshold);
				
				float lerpResult8484_g73897 = lerp( ( ScreenPos.z / ScreenPos.w ) , pomDeviceDepth8187_g73897 , _EnableParallax);
				
				float3 BakedAlbedo = 0;
				float3 BakedEmission = 0;
				float3 Color = lerpResult8443_g73897;
				float3 Normal = float3(0, 0, 1);

				float Alpha = lerpResult8152_g73897;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = _Cutoff;
					float AlphaClipThresholdShadow = lerpResult8138_g73897;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = lerpResult8484_g73897;
				#endif

				#if defined( _ALPHATEST_ON )
					AlphaDiscard( Alpha, AlphaClipThreshold );
				#endif

				#if defined( ASE_WRITE_DEPTH ) && defined( ASE_DEPTH_PORT_CONNECTED )
					// @diogo: rebuilds the position at the written depth, so lighting and shadows follow it;
					// the depth moves a camera pass point along its eye ray, so one scale ( or one slide ) is enough
					float2 aseDepthNDC = float2( ScreenPosNorm.z, input.positionCS.z );
					// @diogo: OpenGL-like clip space spans -1..1 in Z, while the depth itself spans 0..1
					#if !UNITY_REVERSED_Z
						aseDepthNDC = lerp( UNITY_NEAR_CLIP_VALUE, 1.0, aseDepthNDC );
					#endif
					if ( IsPerspectiveProjection() )
						PositionWS = _WorldSpaceCameraPos + ( PositionWS - _WorldSpaceCameraPos ) * ( ( aseDepthNDC.x + UNITY_MATRIX_P[ 2 ].z ) / ( aseDepthNDC.y + UNITY_MATRIX_P[ 2 ].z ) );
					else
						PositionWS += UNITY_MATRIX_V[ 2 ].xyz * ( ( aseDepthNDC.y - aseDepthNDC.x ) / UNITY_MATRIX_P[ 2 ].z );
				#endif

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS) && defined(ASE_WRITE_DEPTH) && defined(ASE_DEPTH_PORT_CONNECTED)
					#if ( UNITY_VERSION >= 60070000 )
						ShadowCoord = TransformWorldToShadowCoord( PositionWS, isTransparent );
					#else
						ShadowCoord = TransformWorldToShadowCoord( PositionWS );
					#endif
				#endif

				InputData inputData = (InputData)0;
				inputData.positionWS = PositionWS;
				inputData.positionCS = input.positionCS;
				inputData.normalizedScreenSpaceUV = ScreenPosNorm.xy;
				#if defined(ASE_NEEDS_TANGENT_TO_WORLD)
					inputData.normalWS = NormalWS;
				#else
					inputData.normalWS = half3( 0, 0, 1 );
				#endif
				inputData.viewDirectionWS = ViewDirWS;

				#if defined(_SCREEN_SPACE_OCCLUSION) && !defined(_SURFACE_TYPE_TRANSPARENT) && defined(UNLIT_DEFAULT_SSAO)
					float2 normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(input.positionCS);
					AmbientOcclusionFactor aoFactor = GetScreenSpaceAmbientOcclusion(normalizedScreenSpaceUV);
					Color.rgb *= aoFactor.directAmbientOcclusion;
				#endif

				#ifdef ASE_FOG
					inputData.fogCoord = InitializeInputDataFog(float4(inputData.positionWS, 1.0), input.positionWSAndFogFactor.w);
				#endif

				#if defined(_DBUFFER) && defined(UNLIT_DEFAULT_DECAL_BLENDING)
					ApplyDecalToBaseColor(input.positionCS, Color);
				#endif

				#if defined(DEBUG_DISPLAY)
					SETUP_DEBUG_TEXTURE_DATA_NO_UV( inputData );
					half4 debugColor = UniversalFragmentUnlit( inputData, Color, Alpha );
					Color = debugColor.rgb;
					Alpha = debugColor.a;
				#endif

				#ifdef ASE_FOG
					#ifdef TERRAIN_SPLAT_ADDPASS
						Color.rgb = MixFogColor(Color.rgb, half3(0,0,0), inputData.fogCoord);
					#elif ( UNITY_VERSION >= 60070000 )
						// @diogo: as in URP's Unlit, only the fog color is pre-exposed
						Color.rgb = ClampExposed( MixFogColor( Color.rgb, unity_FogColor.rgb * GetPreExposureMultiplier(), inputData.fogCoord ) );
					#else
						Color.rgb = MixFog(Color.rgb, inputData.fogCoord);
					#endif
				#endif

				#if ( UNITY_VERSION >= 60070000 ) && defined( _SURFACE_TYPE_TRANSPARENT ) && defined( _TRANSPARENT_RECEIVE_FOG )
					Color.rgb = MixVolumetricFog( Color.rgb, Alpha, ASE_BLEND_MODE, false, input.positionCS );
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				#ifdef _WRITE_RENDERING_LAYERS
					#if ( UNITY_VERSION >= 60020000 )
					outRenderingLayers = EncodeMeshRenderingLayer();
					#else
					uint renderingLayers = GetMeshRenderingLayer();
					outRenderingLayers = float4( EncodeMeshRenderingLayer( renderingLayers ), 0, 0, 0 );
					#endif
				#endif

				#if defined( ASE_OPAQUE_KEEP_ALPHA )
					return half4( Color, Alpha );
				#else
					return half4( Color, OutputAlpha( Alpha, isTransparent ) );
				#endif
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "ShadowCaster"
			Tags { "LightMode"="ShadowCaster" }

			ZWrite On
			ZTest LEqual
			AlphaToMask Off
			ColorMask 0

			HLSLPROGRAM

			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#pragma multi_compile_instancing
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _ALPHATEST_SHADOW_ON 1
			#define ASE_WRITE_DEPTH
			#define ASE_DEPTH_PORT_CONNECTED
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma multi_compile _ _CASTING_PUNCTUAL_LIGHT_SHADOW // @diogo: removed _vertex for POM node

			#pragma vertex vert
			#pragma fragment frag

			#define SHADERPASS SHADERPASS_SHADOWCASTER

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_VERT_POSITION
			#define ASE_NEEDS_FRAG_SCREEN_POSITION


			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#if UNITY_REVERSED_Z
					#define ASE_SV_DEPTH SV_DepthLessEqual
				#else
					#define ASE_SV_DEPTH SV_DepthGreaterEqual
				#endif
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				float4 ase_texcoord5 : TEXCOORD5;
				#endif
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BumpMap_TexelSize;
			float4 _SpecularMap_TexelSize;
			float4 _MainTex_ST;
			float4 _ShadowColor;
			float4 _MainMaskMap_TexelSize;
			float4 _MainTex_TexelSize;
			float3 _TranslucencyColor;
			float3 _TransmissionColor;
			float3 _SpecularColor;
			float3 _IndirectSpecColor;
			float3 _ClearCoatColor;
			half3 _BaseColor;
			float _LightWrapping;
			float _Cutoff;
			float _ShadowColorEnable;
			float _TranslucencyNormalDistortion;
			float _TranslucencyScattering;
			float _TranslucencyDirect;
			float _TranslucencyAmbient;
			float _TranslucencyFeather;
			float _AlphaClip;
			float _TranslucencyStrength;
			half _TranslucencyMapEnable;
			float _TransmissionFeather;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _TransmissionStrength;
			half _TransmissionMapEnable;
			float _MainLightAffectClearCoat;
			float _BaseColorAffectClearCoat;
			float _Cull;
			float _IndirectDiffuse;
			half _IndirectSpecularSmoothness;
			float _UVRotation;
			float _ParallaxAmplitude;
			float _ParallaxMinSamples;
			float _ParallaxMaxSamples;
			float _ParallaxSidewallSteps;
			float _ParallaxReferencePlane;
			float _EnableParallax;
			float _Saturation;
			half _Brightness;
			float _MetallicStrength;
			half _NormalStrength;
			half _IndirectSpecular;
			float _DoubleSidedNormalMode;
			float _ClearCoatTilingY;
			float _ClearCoatNormalStrength;
			float _ClearCoatBias;
			half _ClearCoatStrength;
			float _ClearCoatFalloff;
			half _ClearCoat;
			float _EnableClearCoat;
			half _SmoothnessStrength;
			float _ClearCoatSmoothness;
			half _OcclusionStrengthAO;
			float _AlphaCutoffShadow;
			float _ClearCoatTilingX;
			float _UseShadowThreshold;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TESSELLATION
				#ifdef ASE_PHONG_TESSELLATION
					float _TessPhongStrength;
				#endif
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
					float _TessValue;
				#endif
				#ifdef ASE_DISTANCE_TESSELLATION
					float _TessMin;
					float _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
					float _TessEdgeLength;
				#endif
				#ifdef ASE_LENGTH_CULL_TESSELLATION
					float _TessMaxDisp;
				#endif
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

			TEXTURE2D(_MainTex);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_MainTex);


			float3 _LightDirection;
			float3 _LightPosition;

			struct POMSettings
			{
				int minSamples;
				int maxSamples;
				int sidewallSteps;
				float parallax;
				float refPlane;
				float2 tiling;
				float2 curvature;
				float curvatureBias;
				float stochasticContrast;
				float4 heightMask;
				bool invertHeight;
				bool useCurvature;
				bool clipEdges;
			};
			inline float3 POMViewDirWorld( float3 positionWS, float3 cameraViewWS )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				#if defined( _CASTING_PUNCTUAL_LIGHT_SHADOW )
				return normalize( _LightPosition - positionWS );
				#else
				return _LightDirection;
				#endif
				#else
				return cameraViewWS;
				#endif
			}
			
			inline float3 POMViewDirTangent( float3 cameraViewTS, float3 viewDirWS, float3x3 worldToTangent )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				return mul( worldToTangent, viewDirWS );
				#else
				return cameraViewTS;
				#endif
			}
			
			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int index, POMSettings settings )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)settings.maxSamples, (float)settings.minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = settings.parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += settings.refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
					currHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ), settings.heightMask );
					if ( settings.invertHeight ) currHeight = 1.0 - currHeight;
					if ( settings.useCurvature )
					{
						result.z = dot( settings.curvature, currTexOffset * currTexOffset );
						currHeight *= 1 - result.z;
					}
					if ( stepIndex == 0 ) prevHeight = currHeight;
					if ( currHeight > currRayZ )
					{
						stepIndex = numSteps + 1;
					}
					else
					{
						stepIndex++;
						prevTexOffset = currTexOffset;
						prevRayZ = currRayZ;
						prevHeight = currHeight;
						currTexOffset += deltaTex;
						currRayZ -= settings.useCurvature ? layerHeight * ( 1 - result.z ) * ( 1 + settings.curvatureBias ) : layerHeight;
					}
				}
				finalTexOffset = currTexOffset;
				if ( settings.sidewallSteps > 0 )
				{
					float sectionSteps = settings.sidewallSteps;
					float sectionIndex = 0;
					float newZ = 0;
					float newHeight = 0;
					while ( sectionIndex < sectionSteps )
					{
						intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
						finalTexOffset = prevTexOffset + intersection * deltaTex;
						newZ = prevRayZ - intersection * layerHeight;
						newHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ), settings.heightMask );
						if ( settings.invertHeight ) newHeight = 1.0 - newHeight;
						if ( newHeight > newZ )
						{
							currTexOffset = finalTexOffset;
							currHeight = newHeight;
							currRayZ = newZ;
							deltaTex = intersection * deltaTex;
							layerHeight = intersection * layerHeight;
						}
						else
						{
							prevTexOffset = finalTexOffset;
							prevHeight = newHeight;
							prevRayZ = newZ;
							deltaTex = ( 1 - intersection ) * deltaTex;
							layerHeight = ( 1 - intersection ) * layerHeight;
						}
						sectionIndex++;
					}
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				if ( settings.useCurvature )
				{
					clip( 1 - result.z );
				}
				if ( settings.clipEdges )
				{
					result.xy = uvs.xy + finalTexOffset;
					clip( min( result.xy, settings.tiling - result.xy ) );
				}
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			inline float4 POMClipPos( float3 positionWS, float3 normalWS, float3 lightDir )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float4 positionCS = TransformWorldToHClip( ApplyShadowBias( positionWS, normalWS, lightDir ) );
				#if UNITY_REVERSED_Z
				positionCS.z = min( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#else
				positionCS.z = max( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#endif
				return positionCS;
				#else
				return TransformWorldToHClip( positionWS );
				#endif
			}
			

			PackedVaryings VertexFunction( Attributes input )
			{
				PackedVaryings output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO( output );

				float3 ase_positionWS = TransformObjectToWorld( ( input.positionOS ).xyz );
				output.ase_texcoord1.xyz = ase_positionWS;
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				output.ase_texcoord2.xyz = ase_tangentWS;
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				output.ase_texcoord3.xyz = ase_normalWS;
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				output.ase_texcoord4.xyz = ase_bitangentWS;
				float4 ase_positionCS = TransformObjectToHClip( ( input.positionOS ).xyz );
				float4x4 ase_matrixInvP = UNITY_MATRIX_I_P;
				float4 ase_hpositionVS = mul( ase_matrixInvP, ase_positionCS );
				float3 ase_positionRWS = mul( ( float3x3 )UNITY_MATRIX_I_V, ase_hpositionVS.xyz / ase_hpositionVS.w );
				
				output.ase_texcoord.xy = input.ase_texcoord.xy;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				output.ase_texcoord5.xyz = ase_positionRWS;
				#endif
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord.zw = 0;
				output.ase_texcoord1.w = 0;
				output.ase_texcoord2.w = 0;
				output.ase_texcoord3.w = 0;
				output.ase_texcoord4.w = 0;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				output.ase_texcoord5.w = 0;
				#endif

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;
				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				float3 positionWS = TransformObjectToWorld( input.positionOS.xyz );
				half3 normalWS = TransformObjectToWorldDir(input.normalOS);

				#if _CASTING_PUNCTUAL_LIGHT_SHADOW
					float3 lightDirectionWS = normalize(_LightPosition - positionWS);
				#else
					float3 lightDirectionWS = _LightDirection;
				#endif

				float4 positionCS = TransformWorldToHClip(ApplyShadowBias(positionWS, normalWS, lightDirectionWS));

				#if UNITY_REVERSED_Z
					positionCS.z = min(positionCS.z, UNITY_NEAR_CLIP_VALUE);
				#else
					positionCS.z = max(positionCS.z, UNITY_NEAR_CLIP_VALUE);
				#endif

				output.positionCS = ASE_ADJUST_CLIP_POSITION( positionCS );
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				float4 ase_texcoord : TEXCOORD0;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.ase_texcoord = input.ase_texcoord;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
				float tessValue = _TessValue;
				#endif
				#if defined( ASE_DISTANCE_TESSELLATION )
				float tessMin = _TessMin; float tessMax = _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
				float edgeLength = _TessEdgeLength;
				#endif
				#if defined( ASE_LENGTH_CULL_TESSELLATION )
				float tessMaxDisp = _TessMaxDisp;
				#endif
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag(PackedVaryings input
						#if defined( ASE_WRITE_DEPTH )
						,out float outputDepth : ASE_SV_DEPTH
						#endif
						 ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID( input );
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );

				float localStochasticTiling2_g73907 = ( 0.0 );
				float2 appendResult3427_g73897 = (float2(90.0 , 0.0));
				float2 appendResult3373_g73897 = (float2(0.5 , 0.5));
				float4 break4723_g73897 = ( (sin( radians( ( appendResult3427_g73897 + _UVRotation ) ) )).xyxy * (( input.ase_texcoord.xy - appendResult3373_g73897 )).xyyx );
				float2 appendResult4724_g73897 = (float2(( break4723_g73897.x + break4723_g73897.y ) , ( break4723_g73897.z - break4723_g73897.w )));
				float2 _ConstantAnchor = float2(0.5,0.5);
				float3 ase_positionWS = input.ase_texcoord1.xyz;
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirWS = normalize( ase_viewVectorWS );
				float3 ase_tangentWS = input.ase_texcoord2.xyz;
				float3 ase_normalWS = input.ase_texcoord3.xyz;
				float3 ase_bitangentWS = input.ase_texcoord4.xyz;
				float3 tanToWorld0 = float3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x );
				float3 tanToWorld1 = float3( ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y );
				float3 tanToWorld2 = float3( ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 pomViewWorld8187_g73897 = POMViewDirWorld( ase_positionWS, ase_viewDirWS );
				float3x3 ase_worldToTangent = float3x3( ase_tangentWS, ase_bitangentWS, ase_normalWS );
				float3 pomViewTan8187_g73897 = POMViewDirTangent( ase_viewDirTS, pomViewWorld8187_g73897, ase_worldToTangent );
				POMSettings pomSettings8187_g73897 = ( POMSettings )0;
				pomSettings8187_g73897.minSamples = (int)_ParallaxMinSamples;
				pomSettings8187_g73897.maxSamples = (int)_ParallaxMaxSamples;
				pomSettings8187_g73897.sidewallSteps = (int)_ParallaxSidewallSteps;
				pomSettings8187_g73897.parallax = ( _ParallaxAmplitude * 0.1 );
				pomSettings8187_g73897.refPlane = _ParallaxReferencePlane;
				pomSettings8187_g73897.tiling = float2( 1, 1 );
				pomSettings8187_g73897.curvature = float2( 0, 0 );
				pomSettings8187_g73897.curvatureBias = 0;
				pomSettings8187_g73897.stochasticContrast = 0;
				pomSettings8187_g73897.heightMask = float4( 0, 0, 1, 0 );
				pomSettings8187_g73897.invertHeight = false;
				pomSettings8187_g73897.useCurvature = false;
				pomSettings8187_g73897.clipEdges = false;
				float3 OffsetPOM8187_g73897 = POM( _ParallaxMap, sampler_ParallaxMap, ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ), ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), ase_normalWS, pomViewWorld8187_g73897, pomViewTan8187_g73897, 0, pomSettings8187_g73897 );
				float pomWorldPerUV8187_g73897 = length( ddx( ase_positionWS ) + ddy( ase_positionWS ) ) / max( length( ddx( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) + ddy( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) ), 1e-5 );
				float pomWorldHeight8187_g73897 = ( OffsetPOM8187_g73897.z - _ParallaxReferencePlane ) * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897;
				float pomNdotV8187_g73897 = dot( pomViewWorld8187_g73897, ase_normalWS );
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float pomShadowSteps8187_g73897 = floor( lerp( (float)(int)_ParallaxMaxSamples, (float)(int)_ParallaxMinSamples, saturate( pomNdotV8187_g73897 ) ) );
				pomWorldHeight8187_g73897 += 0.5 * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897 / max( pomShadowSteps8187_g73897, 1.0 );
				#endif
				float pomRayDist8187_g73897 = ( pomNdotV8187_g73897 > 1e-6 ) ? ( pomWorldHeight8187_g73897 / pomNdotV8187_g73897 ) : 0;
				float3 pomHitPos8187_g73897 = ase_positionWS - pomViewWorld8187_g73897 * pomRayDist8187_g73897;
				float4 pomClipPos8187_g73897 = POMClipPos( pomHitPos8187_g73897, ase_normalWS, pomViewWorld8187_g73897 );
				float pomDeviceDepth8187_g73897 = pomClipPos8187_g73897.z / pomClipPos8187_g73897.w;
				#if !UNITY_REVERSED_Z
				pomDeviceDepth8187_g73897 = ( pomDeviceDepth8187_g73897 - UNITY_NEAR_CLIP_VALUE ) / ( 1.0 - UNITY_NEAR_CLIP_VALUE );
				#endif
				float2 lerpResult2855_g73897 = lerp( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) , OffsetPOM8187_g73897.xy , _EnableParallax);
				float2 UV_UV_Parallax2873_g73897 = lerpResult2855_g73897;
				float2 UV2_g73907 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73907 = _MainTex_TexelSize;
				float4 Offsets2_g73907 = float4( 0,0,0,0 );
				float2 Weights2_g73907 = float2( 0,0 );
				{
					UV2_g73907 = UV2_g73907 * TexelSize2_g73907.zw - 0.5;
					float2 f = frac( UV2_g73907 );
					UV2_g73907 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73907.x - 0.5, UV2_g73907.x + 1.5, UV2_g73907.y - 0.5, UV2_g73907.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73907 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73907.xyxy;
					Weights2_g73907 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73905 = Offsets2_g73907;
				float2 UV_DDX2874_g73897 = ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDX246_g73905 = UV_DDX2874_g73897;
				float2 UV_DDY2875_g73897 = ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDY247_g73905 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73905 = Weights2_g73907;
				float2 break306_g73905 = Input_FetchWeights200_g73905;
				float4 lerpResult290_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yw, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xw, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult301_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yz, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xz, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult291_g73905 = lerp( lerpResult290_g73905 , lerpResult301_g73905 , break306_g73905.y);
				float4 Output_Fetch2D_Level305_g73905 = lerpResult291_g73905;
				float4 alphaSplitRGBA8072_g73897 = Output_Fetch2D_Level305_g73905;
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float3 Surface_Data_ViewDir_WS1115_g73897 = ase_viewDirSafeWS;
				float staticSwitch8160_g73897 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch8160_g73897 = 1.0;
				}
				#else
				{
					float3 ase_positionRWS = input.ase_texcoord5.xyz;
					float3 normalizeResult79_g73898 = normalize( ( cross( ddx( ase_positionRWS ) , ddy( ase_positionRWS ) ) * _ProjectionParams.x ) );
					float dotResult8167_g73897 = dot( normalizeResult79_g73898 , Surface_Data_ViewDir_WS1115_g73897 );
					float temp_output_8163_0_g73897 = ( 1.0 - abs( dotResult8167_g73897 ) );
					staticSwitch8160_g73897 = ( 1.0 - ( temp_output_8163_0_g73897 * temp_output_8163_0_g73897 ) );
				}
				#endif
				float lerpResult8125_g73897 = lerp( 1.0 , staticSwitch8160_g73897 , _EnableClipGlancingAngle);
				float lerpResult8152_g73897 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA8072_g73897.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA8072_g73897.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult8125_g73897 ) , _AlphaClip);
				
				float lerpResult8138_g73897 = lerp( max( _Cutoff, 0.001 ) , _AlphaCutoffShadow , _UseShadowThreshold);
				
				float lerpResult8484_g73897 = lerp( ( ScreenPos.z / ScreenPos.w ) , pomDeviceDepth8187_g73897 , _EnableParallax);
				

				float Alpha = lerpResult8152_g73897;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = _Cutoff;
					float AlphaClipThresholdShadow = lerpResult8138_g73897;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = lerpResult8484_g73897;
				#endif

				#if defined( _ALPHATEST_ON )
					#if defined( _ALPHATEST_SHADOW_ON )
						AlphaDiscard( Alpha, AlphaClipThresholdShadow );
					#else
						AlphaDiscard( Alpha, AlphaClipThreshold );
					#endif
				#endif

				#if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				return 0;
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "DepthOnly"
			Tags { "LightMode"="DepthOnly" }

			ZWrite On
			ColorMask 0
			AlphaToMask Off

			HLSLPROGRAM

			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#pragma multi_compile_instancing
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _ALPHATEST_SHADOW_ON 1
			#define ASE_WRITE_DEPTH
			#define ASE_DEPTH_PORT_CONNECTED
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex vert
			#pragma fragment frag

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_VERT_POSITION
			#define ASE_NEEDS_FRAG_SCREEN_POSITION


			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#if UNITY_REVERSED_Z
					#define ASE_SV_DEPTH SV_DepthLessEqual
				#else
					#define ASE_SV_DEPTH SV_DepthGreaterEqual
				#endif
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				float4 ase_texcoord5 : TEXCOORD5;
				#endif
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BumpMap_TexelSize;
			float4 _SpecularMap_TexelSize;
			float4 _MainTex_ST;
			float4 _ShadowColor;
			float4 _MainMaskMap_TexelSize;
			float4 _MainTex_TexelSize;
			float3 _TranslucencyColor;
			float3 _TransmissionColor;
			float3 _SpecularColor;
			float3 _IndirectSpecColor;
			float3 _ClearCoatColor;
			half3 _BaseColor;
			float _LightWrapping;
			float _Cutoff;
			float _ShadowColorEnable;
			float _TranslucencyNormalDistortion;
			float _TranslucencyScattering;
			float _TranslucencyDirect;
			float _TranslucencyAmbient;
			float _TranslucencyFeather;
			float _AlphaClip;
			float _TranslucencyStrength;
			half _TranslucencyMapEnable;
			float _TransmissionFeather;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _TransmissionStrength;
			half _TransmissionMapEnable;
			float _MainLightAffectClearCoat;
			float _BaseColorAffectClearCoat;
			float _Cull;
			float _IndirectDiffuse;
			half _IndirectSpecularSmoothness;
			float _UVRotation;
			float _ParallaxAmplitude;
			float _ParallaxMinSamples;
			float _ParallaxMaxSamples;
			float _ParallaxSidewallSteps;
			float _ParallaxReferencePlane;
			float _EnableParallax;
			float _Saturation;
			half _Brightness;
			float _MetallicStrength;
			half _NormalStrength;
			half _IndirectSpecular;
			float _DoubleSidedNormalMode;
			float _ClearCoatTilingY;
			float _ClearCoatNormalStrength;
			float _ClearCoatBias;
			half _ClearCoatStrength;
			float _ClearCoatFalloff;
			half _ClearCoat;
			float _EnableClearCoat;
			half _SmoothnessStrength;
			float _ClearCoatSmoothness;
			half _OcclusionStrengthAO;
			float _AlphaCutoffShadow;
			float _ClearCoatTilingX;
			float _UseShadowThreshold;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TESSELLATION
				#ifdef ASE_PHONG_TESSELLATION
					float _TessPhongStrength;
				#endif
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
					float _TessValue;
				#endif
				#ifdef ASE_DISTANCE_TESSELLATION
					float _TessMin;
					float _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
					float _TessEdgeLength;
				#endif
				#ifdef ASE_LENGTH_CULL_TESSELLATION
					float _TessMaxDisp;
				#endif
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

			TEXTURE2D(_MainTex);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_MainTex);


			float3 _LightDirection;
			float3 _LightPosition;

			struct POMSettings
			{
				int minSamples;
				int maxSamples;
				int sidewallSteps;
				float parallax;
				float refPlane;
				float2 tiling;
				float2 curvature;
				float curvatureBias;
				float stochasticContrast;
				float4 heightMask;
				bool invertHeight;
				bool useCurvature;
				bool clipEdges;
			};
			inline float3 POMViewDirWorld( float3 positionWS, float3 cameraViewWS )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				#if defined( _CASTING_PUNCTUAL_LIGHT_SHADOW )
				return normalize( _LightPosition - positionWS );
				#else
				return _LightDirection;
				#endif
				#else
				return cameraViewWS;
				#endif
			}
			
			inline float3 POMViewDirTangent( float3 cameraViewTS, float3 viewDirWS, float3x3 worldToTangent )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				return mul( worldToTangent, viewDirWS );
				#else
				return cameraViewTS;
				#endif
			}
			
			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int index, POMSettings settings )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)settings.maxSamples, (float)settings.minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = settings.parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += settings.refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
					currHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ), settings.heightMask );
					if ( settings.invertHeight ) currHeight = 1.0 - currHeight;
					if ( settings.useCurvature )
					{
						result.z = dot( settings.curvature, currTexOffset * currTexOffset );
						currHeight *= 1 - result.z;
					}
					if ( stepIndex == 0 ) prevHeight = currHeight;
					if ( currHeight > currRayZ )
					{
						stepIndex = numSteps + 1;
					}
					else
					{
						stepIndex++;
						prevTexOffset = currTexOffset;
						prevRayZ = currRayZ;
						prevHeight = currHeight;
						currTexOffset += deltaTex;
						currRayZ -= settings.useCurvature ? layerHeight * ( 1 - result.z ) * ( 1 + settings.curvatureBias ) : layerHeight;
					}
				}
				finalTexOffset = currTexOffset;
				if ( settings.sidewallSteps > 0 )
				{
					float sectionSteps = settings.sidewallSteps;
					float sectionIndex = 0;
					float newZ = 0;
					float newHeight = 0;
					while ( sectionIndex < sectionSteps )
					{
						intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
						finalTexOffset = prevTexOffset + intersection * deltaTex;
						newZ = prevRayZ - intersection * layerHeight;
						newHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ), settings.heightMask );
						if ( settings.invertHeight ) newHeight = 1.0 - newHeight;
						if ( newHeight > newZ )
						{
							currTexOffset = finalTexOffset;
							currHeight = newHeight;
							currRayZ = newZ;
							deltaTex = intersection * deltaTex;
							layerHeight = intersection * layerHeight;
						}
						else
						{
							prevTexOffset = finalTexOffset;
							prevHeight = newHeight;
							prevRayZ = newZ;
							deltaTex = ( 1 - intersection ) * deltaTex;
							layerHeight = ( 1 - intersection ) * layerHeight;
						}
						sectionIndex++;
					}
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				if ( settings.useCurvature )
				{
					clip( 1 - result.z );
				}
				if ( settings.clipEdges )
				{
					result.xy = uvs.xy + finalTexOffset;
					clip( min( result.xy, settings.tiling - result.xy ) );
				}
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			inline float4 POMClipPos( float3 positionWS, float3 normalWS, float3 lightDir )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float4 positionCS = TransformWorldToHClip( ApplyShadowBias( positionWS, normalWS, lightDir ) );
				#if UNITY_REVERSED_Z
				positionCS.z = min( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#else
				positionCS.z = max( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#endif
				return positionCS;
				#else
				return TransformWorldToHClip( positionWS );
				#endif
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float3 ase_positionWS = TransformObjectToWorld( ( input.positionOS ).xyz );
				output.ase_texcoord1.xyz = ase_positionWS;
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				output.ase_texcoord2.xyz = ase_tangentWS;
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				output.ase_texcoord3.xyz = ase_normalWS;
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				output.ase_texcoord4.xyz = ase_bitangentWS;
				float4 ase_positionCS = TransformObjectToHClip( ( input.positionOS ).xyz );
				float4x4 ase_matrixInvP = UNITY_MATRIX_I_P;
				float4 ase_hpositionVS = mul( ase_matrixInvP, ase_positionCS );
				float3 ase_positionRWS = mul( ( float3x3 )UNITY_MATRIX_I_V, ase_hpositionVS.xyz / ase_hpositionVS.w );
				
				output.ase_texcoord.xy = input.ase_texcoord.xy;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				output.ase_texcoord5.xyz = ase_positionRWS;
				#endif
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord.zw = 0;
				output.ase_texcoord1.w = 0;
				output.ase_texcoord2.w = 0;
				output.ase_texcoord3.w = 0;
				output.ase_texcoord4.w = 0;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				output.ase_texcoord5.w = 0;
				#endif

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				float4 ase_texcoord : TEXCOORD0;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.ase_texcoord = input.ase_texcoord;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
				float tessValue = _TessValue;
				#endif
				#if defined( ASE_DISTANCE_TESSELLATION )
				float tessMin = _TessMin; float tessMax = _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
				float edgeLength = _TessEdgeLength;
				#endif
				#if defined( ASE_LENGTH_CULL_TESSELLATION )
				float tessMaxDisp = _TessMaxDisp;
				#endif
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag(PackedVaryings input
						#if defined( ASE_WRITE_DEPTH )
						,out float outputDepth : ASE_SV_DEPTH
						#endif
						 ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );

				float localStochasticTiling2_g73907 = ( 0.0 );
				float2 appendResult3427_g73897 = (float2(90.0 , 0.0));
				float2 appendResult3373_g73897 = (float2(0.5 , 0.5));
				float4 break4723_g73897 = ( (sin( radians( ( appendResult3427_g73897 + _UVRotation ) ) )).xyxy * (( input.ase_texcoord.xy - appendResult3373_g73897 )).xyyx );
				float2 appendResult4724_g73897 = (float2(( break4723_g73897.x + break4723_g73897.y ) , ( break4723_g73897.z - break4723_g73897.w )));
				float2 _ConstantAnchor = float2(0.5,0.5);
				float3 ase_positionWS = input.ase_texcoord1.xyz;
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirWS = normalize( ase_viewVectorWS );
				float3 ase_tangentWS = input.ase_texcoord2.xyz;
				float3 ase_normalWS = input.ase_texcoord3.xyz;
				float3 ase_bitangentWS = input.ase_texcoord4.xyz;
				float3 tanToWorld0 = float3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x );
				float3 tanToWorld1 = float3( ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y );
				float3 tanToWorld2 = float3( ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 pomViewWorld8187_g73897 = POMViewDirWorld( ase_positionWS, ase_viewDirWS );
				float3x3 ase_worldToTangent = float3x3( ase_tangentWS, ase_bitangentWS, ase_normalWS );
				float3 pomViewTan8187_g73897 = POMViewDirTangent( ase_viewDirTS, pomViewWorld8187_g73897, ase_worldToTangent );
				POMSettings pomSettings8187_g73897 = ( POMSettings )0;
				pomSettings8187_g73897.minSamples = (int)_ParallaxMinSamples;
				pomSettings8187_g73897.maxSamples = (int)_ParallaxMaxSamples;
				pomSettings8187_g73897.sidewallSteps = (int)_ParallaxSidewallSteps;
				pomSettings8187_g73897.parallax = ( _ParallaxAmplitude * 0.1 );
				pomSettings8187_g73897.refPlane = _ParallaxReferencePlane;
				pomSettings8187_g73897.tiling = float2( 1, 1 );
				pomSettings8187_g73897.curvature = float2( 0, 0 );
				pomSettings8187_g73897.curvatureBias = 0;
				pomSettings8187_g73897.stochasticContrast = 0;
				pomSettings8187_g73897.heightMask = float4( 0, 0, 1, 0 );
				pomSettings8187_g73897.invertHeight = false;
				pomSettings8187_g73897.useCurvature = false;
				pomSettings8187_g73897.clipEdges = false;
				float3 OffsetPOM8187_g73897 = POM( _ParallaxMap, sampler_ParallaxMap, ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ), ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), ase_normalWS, pomViewWorld8187_g73897, pomViewTan8187_g73897, 0, pomSettings8187_g73897 );
				float pomWorldPerUV8187_g73897 = length( ddx( ase_positionWS ) + ddy( ase_positionWS ) ) / max( length( ddx( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) + ddy( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) ), 1e-5 );
				float pomWorldHeight8187_g73897 = ( OffsetPOM8187_g73897.z - _ParallaxReferencePlane ) * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897;
				float pomNdotV8187_g73897 = dot( pomViewWorld8187_g73897, ase_normalWS );
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float pomShadowSteps8187_g73897 = floor( lerp( (float)(int)_ParallaxMaxSamples, (float)(int)_ParallaxMinSamples, saturate( pomNdotV8187_g73897 ) ) );
				pomWorldHeight8187_g73897 += 0.5 * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897 / max( pomShadowSteps8187_g73897, 1.0 );
				#endif
				float pomRayDist8187_g73897 = ( pomNdotV8187_g73897 > 1e-6 ) ? ( pomWorldHeight8187_g73897 / pomNdotV8187_g73897 ) : 0;
				float3 pomHitPos8187_g73897 = ase_positionWS - pomViewWorld8187_g73897 * pomRayDist8187_g73897;
				float4 pomClipPos8187_g73897 = POMClipPos( pomHitPos8187_g73897, ase_normalWS, pomViewWorld8187_g73897 );
				float pomDeviceDepth8187_g73897 = pomClipPos8187_g73897.z / pomClipPos8187_g73897.w;
				#if !UNITY_REVERSED_Z
				pomDeviceDepth8187_g73897 = ( pomDeviceDepth8187_g73897 - UNITY_NEAR_CLIP_VALUE ) / ( 1.0 - UNITY_NEAR_CLIP_VALUE );
				#endif
				float2 lerpResult2855_g73897 = lerp( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) , OffsetPOM8187_g73897.xy , _EnableParallax);
				float2 UV_UV_Parallax2873_g73897 = lerpResult2855_g73897;
				float2 UV2_g73907 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73907 = _MainTex_TexelSize;
				float4 Offsets2_g73907 = float4( 0,0,0,0 );
				float2 Weights2_g73907 = float2( 0,0 );
				{
					UV2_g73907 = UV2_g73907 * TexelSize2_g73907.zw - 0.5;
					float2 f = frac( UV2_g73907 );
					UV2_g73907 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73907.x - 0.5, UV2_g73907.x + 1.5, UV2_g73907.y - 0.5, UV2_g73907.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73907 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73907.xyxy;
					Weights2_g73907 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73905 = Offsets2_g73907;
				float2 UV_DDX2874_g73897 = ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDX246_g73905 = UV_DDX2874_g73897;
				float2 UV_DDY2875_g73897 = ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDY247_g73905 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73905 = Weights2_g73907;
				float2 break306_g73905 = Input_FetchWeights200_g73905;
				float4 lerpResult290_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yw, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xw, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult301_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yz, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xz, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult291_g73905 = lerp( lerpResult290_g73905 , lerpResult301_g73905 , break306_g73905.y);
				float4 Output_Fetch2D_Level305_g73905 = lerpResult291_g73905;
				float4 alphaSplitRGBA8072_g73897 = Output_Fetch2D_Level305_g73905;
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float3 Surface_Data_ViewDir_WS1115_g73897 = ase_viewDirSafeWS;
				float staticSwitch8160_g73897 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch8160_g73897 = 1.0;
				}
				#else
				{
					float3 ase_positionRWS = input.ase_texcoord5.xyz;
					float3 normalizeResult79_g73898 = normalize( ( cross( ddx( ase_positionRWS ) , ddy( ase_positionRWS ) ) * _ProjectionParams.x ) );
					float dotResult8167_g73897 = dot( normalizeResult79_g73898 , Surface_Data_ViewDir_WS1115_g73897 );
					float temp_output_8163_0_g73897 = ( 1.0 - abs( dotResult8167_g73897 ) );
					staticSwitch8160_g73897 = ( 1.0 - ( temp_output_8163_0_g73897 * temp_output_8163_0_g73897 ) );
				}
				#endif
				float lerpResult8125_g73897 = lerp( 1.0 , staticSwitch8160_g73897 , _EnableClipGlancingAngle);
				float lerpResult8152_g73897 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA8072_g73897.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA8072_g73897.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult8125_g73897 ) , _AlphaClip);
				
				float lerpResult8484_g73897 = lerp( ( ScreenPos.z / ScreenPos.w ) , pomDeviceDepth8187_g73897 , _EnableParallax);
				

				float Alpha = lerpResult8152_g73897;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = _Cutoff;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = lerpResult8484_g73897;
				#endif

				#if defined( _ALPHATEST_ON )
					AlphaDiscard( Alpha, AlphaClipThreshold );
				#endif

				#if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				return 0;
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "SceneSelectionPass"
			Tags { "LightMode"="SceneSelectionPass" }

			Cull Off
			AlphaToMask Off

			HLSLPROGRAM

			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#pragma multi_compile_instancing
			#define ASE_FOG 1
			#define _ALPHATEST_SHADOW_ON 1
			#define ASE_WRITE_DEPTH
			#define ASE_DEPTH_PORT_CONNECTED
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex vert
			#pragma fragment frag

			#define ATTRIBUTES_NEED_NORMAL
			#define ATTRIBUTES_NEED_TANGENT
			#define SHADERPASS SHADERPASS_DEPTHONLY

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_VERT_POSITION


			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				float4 ase_texcoord5 : TEXCOORD5;
				#endif
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BumpMap_TexelSize;
			float4 _SpecularMap_TexelSize;
			float4 _MainTex_ST;
			float4 _ShadowColor;
			float4 _MainMaskMap_TexelSize;
			float4 _MainTex_TexelSize;
			float3 _TranslucencyColor;
			float3 _TransmissionColor;
			float3 _SpecularColor;
			float3 _IndirectSpecColor;
			float3 _ClearCoatColor;
			half3 _BaseColor;
			float _LightWrapping;
			float _Cutoff;
			float _ShadowColorEnable;
			float _TranslucencyNormalDistortion;
			float _TranslucencyScattering;
			float _TranslucencyDirect;
			float _TranslucencyAmbient;
			float _TranslucencyFeather;
			float _AlphaClip;
			float _TranslucencyStrength;
			half _TranslucencyMapEnable;
			float _TransmissionFeather;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _TransmissionStrength;
			half _TransmissionMapEnable;
			float _MainLightAffectClearCoat;
			float _BaseColorAffectClearCoat;
			float _Cull;
			float _IndirectDiffuse;
			half _IndirectSpecularSmoothness;
			float _UVRotation;
			float _ParallaxAmplitude;
			float _ParallaxMinSamples;
			float _ParallaxMaxSamples;
			float _ParallaxSidewallSteps;
			float _ParallaxReferencePlane;
			float _EnableParallax;
			float _Saturation;
			half _Brightness;
			float _MetallicStrength;
			half _NormalStrength;
			half _IndirectSpecular;
			float _DoubleSidedNormalMode;
			float _ClearCoatTilingY;
			float _ClearCoatNormalStrength;
			float _ClearCoatBias;
			half _ClearCoatStrength;
			float _ClearCoatFalloff;
			half _ClearCoat;
			float _EnableClearCoat;
			half _SmoothnessStrength;
			float _ClearCoatSmoothness;
			half _OcclusionStrengthAO;
			float _AlphaCutoffShadow;
			float _ClearCoatTilingX;
			float _UseShadowThreshold;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TESSELLATION
				#ifdef ASE_PHONG_TESSELLATION
					float _TessPhongStrength;
				#endif
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
					float _TessValue;
				#endif
				#ifdef ASE_DISTANCE_TESSELLATION
					float _TessMin;
					float _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
					float _TessEdgeLength;
				#endif
				#ifdef ASE_LENGTH_CULL_TESSELLATION
					float _TessMaxDisp;
				#endif
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

			TEXTURE2D(_MainTex);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_MainTex);


			struct POMSettings
			{
				int minSamples;
				int maxSamples;
				int sidewallSteps;
				float parallax;
				float refPlane;
				float2 tiling;
				float2 curvature;
				float curvatureBias;
				float stochasticContrast;
				float4 heightMask;
				bool invertHeight;
				bool useCurvature;
				bool clipEdges;
			};
			inline float3 POMViewDirWorld( float3 positionWS, float3 cameraViewWS )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				#if defined( _CASTING_PUNCTUAL_LIGHT_SHADOW )
				return normalize( _LightPosition - positionWS );
				#else
				return _LightDirection;
				#endif
				#else
				return cameraViewWS;
				#endif
			}
			
			inline float3 POMViewDirTangent( float3 cameraViewTS, float3 viewDirWS, float3x3 worldToTangent )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				return mul( worldToTangent, viewDirWS );
				#else
				return cameraViewTS;
				#endif
			}
			
			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int index, POMSettings settings )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)settings.maxSamples, (float)settings.minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = settings.parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += settings.refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
					currHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ), settings.heightMask );
					if ( settings.invertHeight ) currHeight = 1.0 - currHeight;
					if ( settings.useCurvature )
					{
						result.z = dot( settings.curvature, currTexOffset * currTexOffset );
						currHeight *= 1 - result.z;
					}
					if ( stepIndex == 0 ) prevHeight = currHeight;
					if ( currHeight > currRayZ )
					{
						stepIndex = numSteps + 1;
					}
					else
					{
						stepIndex++;
						prevTexOffset = currTexOffset;
						prevRayZ = currRayZ;
						prevHeight = currHeight;
						currTexOffset += deltaTex;
						currRayZ -= settings.useCurvature ? layerHeight * ( 1 - result.z ) * ( 1 + settings.curvatureBias ) : layerHeight;
					}
				}
				finalTexOffset = currTexOffset;
				if ( settings.sidewallSteps > 0 )
				{
					float sectionSteps = settings.sidewallSteps;
					float sectionIndex = 0;
					float newZ = 0;
					float newHeight = 0;
					while ( sectionIndex < sectionSteps )
					{
						intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
						finalTexOffset = prevTexOffset + intersection * deltaTex;
						newZ = prevRayZ - intersection * layerHeight;
						newHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ), settings.heightMask );
						if ( settings.invertHeight ) newHeight = 1.0 - newHeight;
						if ( newHeight > newZ )
						{
							currTexOffset = finalTexOffset;
							currHeight = newHeight;
							currRayZ = newZ;
							deltaTex = intersection * deltaTex;
							layerHeight = intersection * layerHeight;
						}
						else
						{
							prevTexOffset = finalTexOffset;
							prevHeight = newHeight;
							prevRayZ = newZ;
							deltaTex = ( 1 - intersection ) * deltaTex;
							layerHeight = ( 1 - intersection ) * layerHeight;
						}
						sectionIndex++;
					}
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				if ( settings.useCurvature )
				{
					clip( 1 - result.z );
				}
				if ( settings.clipEdges )
				{
					result.xy = uvs.xy + finalTexOffset;
					clip( min( result.xy, settings.tiling - result.xy ) );
				}
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			inline float4 POMClipPos( float3 positionWS, float3 normalWS, float3 lightDir )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float4 positionCS = TransformWorldToHClip( ApplyShadowBias( positionWS, normalWS, lightDir ) );
				#if UNITY_REVERSED_Z
				positionCS.z = min( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#else
				positionCS.z = max( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#endif
				return positionCS;
				#else
				return TransformWorldToHClip( positionWS );
				#endif
			}
			

			int _ObjectId;
			int _PassValue;

			struct SurfaceDescription
			{
				float Alpha;
				float AlphaClipThreshold;
			};

			PackedVaryings VertexFunction(Attributes input  )
			{
				PackedVaryings output;
				ZERO_INITIALIZE(PackedVaryings, output);

				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float3 ase_positionWS = TransformObjectToWorld( ( input.positionOS ).xyz );
				output.ase_texcoord1.xyz = ase_positionWS;
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				output.ase_texcoord2.xyz = ase_tangentWS;
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				output.ase_texcoord3.xyz = ase_normalWS;
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				output.ase_texcoord4.xyz = ase_bitangentWS;
				float4 ase_positionCS = TransformObjectToHClip( ( input.positionOS ).xyz );
				float4x4 ase_matrixInvP = UNITY_MATRIX_I_P;
				float4 ase_hpositionVS = mul( ase_matrixInvP, ase_positionCS );
				float3 ase_positionRWS = mul( ( float3x3 )UNITY_MATRIX_I_V, ase_hpositionVS.xyz / ase_hpositionVS.w );
				
				output.ase_texcoord.xy = input.ase_texcoord.xy;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				output.ase_texcoord5.xyz = ase_positionRWS;
				#endif
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord.zw = 0;
				output.ase_texcoord1.w = 0;
				output.ase_texcoord2.w = 0;
				output.ase_texcoord3.w = 0;
				output.ase_texcoord4.w = 0;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				output.ase_texcoord5.w = 0;
				#endif

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				float4 ase_texcoord : TEXCOORD0;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.ase_texcoord = input.ase_texcoord;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
				float tessValue = _TessValue;
				#endif
				#if defined( ASE_DISTANCE_TESSELLATION )
				float tessMin = _TessMin; float tessMax = _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
				float edgeLength = _TessEdgeLength;
				#endif
				#if defined( ASE_LENGTH_CULL_TESSELLATION )
				float tessMaxDisp = _TessMaxDisp;
				#endif
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag(PackedVaryings input ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float localStochasticTiling2_g73907 = ( 0.0 );
				float2 appendResult3427_g73897 = (float2(90.0 , 0.0));
				float2 appendResult3373_g73897 = (float2(0.5 , 0.5));
				float4 break4723_g73897 = ( (sin( radians( ( appendResult3427_g73897 + _UVRotation ) ) )).xyxy * (( input.ase_texcoord.xy - appendResult3373_g73897 )).xyyx );
				float2 appendResult4724_g73897 = (float2(( break4723_g73897.x + break4723_g73897.y ) , ( break4723_g73897.z - break4723_g73897.w )));
				float2 _ConstantAnchor = float2(0.5,0.5);
				float3 ase_positionWS = input.ase_texcoord1.xyz;
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirWS = normalize( ase_viewVectorWS );
				float3 ase_tangentWS = input.ase_texcoord2.xyz;
				float3 ase_normalWS = input.ase_texcoord3.xyz;
				float3 ase_bitangentWS = input.ase_texcoord4.xyz;
				float3 tanToWorld0 = float3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x );
				float3 tanToWorld1 = float3( ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y );
				float3 tanToWorld2 = float3( ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 pomViewWorld8187_g73897 = POMViewDirWorld( ase_positionWS, ase_viewDirWS );
				float3x3 ase_worldToTangent = float3x3( ase_tangentWS, ase_bitangentWS, ase_normalWS );
				float3 pomViewTan8187_g73897 = POMViewDirTangent( ase_viewDirTS, pomViewWorld8187_g73897, ase_worldToTangent );
				POMSettings pomSettings8187_g73897 = ( POMSettings )0;
				pomSettings8187_g73897.minSamples = (int)_ParallaxMinSamples;
				pomSettings8187_g73897.maxSamples = (int)_ParallaxMaxSamples;
				pomSettings8187_g73897.sidewallSteps = (int)_ParallaxSidewallSteps;
				pomSettings8187_g73897.parallax = ( _ParallaxAmplitude * 0.1 );
				pomSettings8187_g73897.refPlane = _ParallaxReferencePlane;
				pomSettings8187_g73897.tiling = float2( 1, 1 );
				pomSettings8187_g73897.curvature = float2( 0, 0 );
				pomSettings8187_g73897.curvatureBias = 0;
				pomSettings8187_g73897.stochasticContrast = 0;
				pomSettings8187_g73897.heightMask = float4( 0, 0, 1, 0 );
				pomSettings8187_g73897.invertHeight = false;
				pomSettings8187_g73897.useCurvature = false;
				pomSettings8187_g73897.clipEdges = false;
				float3 OffsetPOM8187_g73897 = POM( _ParallaxMap, sampler_ParallaxMap, ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ), ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), ase_normalWS, pomViewWorld8187_g73897, pomViewTan8187_g73897, 0, pomSettings8187_g73897 );
				float pomWorldPerUV8187_g73897 = length( ddx( ase_positionWS ) + ddy( ase_positionWS ) ) / max( length( ddx( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) + ddy( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) ), 1e-5 );
				float pomWorldHeight8187_g73897 = ( OffsetPOM8187_g73897.z - _ParallaxReferencePlane ) * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897;
				float pomNdotV8187_g73897 = dot( pomViewWorld8187_g73897, ase_normalWS );
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float pomShadowSteps8187_g73897 = floor( lerp( (float)(int)_ParallaxMaxSamples, (float)(int)_ParallaxMinSamples, saturate( pomNdotV8187_g73897 ) ) );
				pomWorldHeight8187_g73897 += 0.5 * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897 / max( pomShadowSteps8187_g73897, 1.0 );
				#endif
				float pomRayDist8187_g73897 = ( pomNdotV8187_g73897 > 1e-6 ) ? ( pomWorldHeight8187_g73897 / pomNdotV8187_g73897 ) : 0;
				float3 pomHitPos8187_g73897 = ase_positionWS - pomViewWorld8187_g73897 * pomRayDist8187_g73897;
				float4 pomClipPos8187_g73897 = POMClipPos( pomHitPos8187_g73897, ase_normalWS, pomViewWorld8187_g73897 );
				float pomDeviceDepth8187_g73897 = pomClipPos8187_g73897.z / pomClipPos8187_g73897.w;
				#if !UNITY_REVERSED_Z
				pomDeviceDepth8187_g73897 = ( pomDeviceDepth8187_g73897 - UNITY_NEAR_CLIP_VALUE ) / ( 1.0 - UNITY_NEAR_CLIP_VALUE );
				#endif
				float2 lerpResult2855_g73897 = lerp( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) , OffsetPOM8187_g73897.xy , _EnableParallax);
				float2 UV_UV_Parallax2873_g73897 = lerpResult2855_g73897;
				float2 UV2_g73907 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73907 = _MainTex_TexelSize;
				float4 Offsets2_g73907 = float4( 0,0,0,0 );
				float2 Weights2_g73907 = float2( 0,0 );
				{
					UV2_g73907 = UV2_g73907 * TexelSize2_g73907.zw - 0.5;
					float2 f = frac( UV2_g73907 );
					UV2_g73907 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73907.x - 0.5, UV2_g73907.x + 1.5, UV2_g73907.y - 0.5, UV2_g73907.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73907 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73907.xyxy;
					Weights2_g73907 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73905 = Offsets2_g73907;
				float2 UV_DDX2874_g73897 = ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDX246_g73905 = UV_DDX2874_g73897;
				float2 UV_DDY2875_g73897 = ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDY247_g73905 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73905 = Weights2_g73907;
				float2 break306_g73905 = Input_FetchWeights200_g73905;
				float4 lerpResult290_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yw, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xw, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult301_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yz, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xz, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult291_g73905 = lerp( lerpResult290_g73905 , lerpResult301_g73905 , break306_g73905.y);
				float4 Output_Fetch2D_Level305_g73905 = lerpResult291_g73905;
				float4 alphaSplitRGBA8072_g73897 = Output_Fetch2D_Level305_g73905;
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float3 Surface_Data_ViewDir_WS1115_g73897 = ase_viewDirSafeWS;
				float staticSwitch8160_g73897 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch8160_g73897 = 1.0;
				}
				#else
				{
					float3 ase_positionRWS = input.ase_texcoord5.xyz;
					float3 normalizeResult79_g73898 = normalize( ( cross( ddx( ase_positionRWS ) , ddy( ase_positionRWS ) ) * _ProjectionParams.x ) );
					float dotResult8167_g73897 = dot( normalizeResult79_g73898 , Surface_Data_ViewDir_WS1115_g73897 );
					float temp_output_8163_0_g73897 = ( 1.0 - abs( dotResult8167_g73897 ) );
					staticSwitch8160_g73897 = ( 1.0 - ( temp_output_8163_0_g73897 * temp_output_8163_0_g73897 ) );
				}
				#endif
				float lerpResult8125_g73897 = lerp( 1.0 , staticSwitch8160_g73897 , _EnableClipGlancingAngle);
				float lerpResult8152_g73897 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA8072_g73897.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA8072_g73897.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult8125_g73897 ) , _AlphaClip);
				

				surfaceDescription.Alpha = lerpResult8152_g73897;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					surfaceDescription.AlphaClipThreshold = _Cutoff;
				#endif

				#ifdef _ALPHATEST_ON
					clip(surfaceDescription.Alpha - surfaceDescription.AlphaClipThreshold);
				#endif

				half4 outColor = half4(_ObjectId, _PassValue, 1.0, 1.0);
				return outColor;
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "ScenePickingPass"
			Tags { "LightMode"="Picking" }

			AlphaToMask Off

			HLSLPROGRAM

			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#pragma multi_compile_instancing
			#define ASE_FOG 1
			#define _ALPHATEST_SHADOW_ON 1
			#define ASE_WRITE_DEPTH
			#define ASE_DEPTH_PORT_CONNECTED
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex vert
			#pragma fragment frag

			#define ATTRIBUTES_NEED_NORMAL
			#define ATTRIBUTES_NEED_TANGENT

			#define SHADERPASS SHADERPASS_DEPTHONLY

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_VERT_POSITION


			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				float4 ase_texcoord5 : TEXCOORD5;
				#endif
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BumpMap_TexelSize;
			float4 _SpecularMap_TexelSize;
			float4 _MainTex_ST;
			float4 _ShadowColor;
			float4 _MainMaskMap_TexelSize;
			float4 _MainTex_TexelSize;
			float3 _TranslucencyColor;
			float3 _TransmissionColor;
			float3 _SpecularColor;
			float3 _IndirectSpecColor;
			float3 _ClearCoatColor;
			half3 _BaseColor;
			float _LightWrapping;
			float _Cutoff;
			float _ShadowColorEnable;
			float _TranslucencyNormalDistortion;
			float _TranslucencyScattering;
			float _TranslucencyDirect;
			float _TranslucencyAmbient;
			float _TranslucencyFeather;
			float _AlphaClip;
			float _TranslucencyStrength;
			half _TranslucencyMapEnable;
			float _TransmissionFeather;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _TransmissionStrength;
			half _TransmissionMapEnable;
			float _MainLightAffectClearCoat;
			float _BaseColorAffectClearCoat;
			float _Cull;
			float _IndirectDiffuse;
			half _IndirectSpecularSmoothness;
			float _UVRotation;
			float _ParallaxAmplitude;
			float _ParallaxMinSamples;
			float _ParallaxMaxSamples;
			float _ParallaxSidewallSteps;
			float _ParallaxReferencePlane;
			float _EnableParallax;
			float _Saturation;
			half _Brightness;
			float _MetallicStrength;
			half _NormalStrength;
			half _IndirectSpecular;
			float _DoubleSidedNormalMode;
			float _ClearCoatTilingY;
			float _ClearCoatNormalStrength;
			float _ClearCoatBias;
			half _ClearCoatStrength;
			float _ClearCoatFalloff;
			half _ClearCoat;
			float _EnableClearCoat;
			half _SmoothnessStrength;
			float _ClearCoatSmoothness;
			half _OcclusionStrengthAO;
			float _AlphaCutoffShadow;
			float _ClearCoatTilingX;
			float _UseShadowThreshold;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TESSELLATION
				#ifdef ASE_PHONG_TESSELLATION
					float _TessPhongStrength;
				#endif
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
					float _TessValue;
				#endif
				#ifdef ASE_DISTANCE_TESSELLATION
					float _TessMin;
					float _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
					float _TessEdgeLength;
				#endif
				#ifdef ASE_LENGTH_CULL_TESSELLATION
					float _TessMaxDisp;
				#endif
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

			TEXTURE2D(_MainTex);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_MainTex);


			struct POMSettings
			{
				int minSamples;
				int maxSamples;
				int sidewallSteps;
				float parallax;
				float refPlane;
				float2 tiling;
				float2 curvature;
				float curvatureBias;
				float stochasticContrast;
				float4 heightMask;
				bool invertHeight;
				bool useCurvature;
				bool clipEdges;
			};
			inline float3 POMViewDirWorld( float3 positionWS, float3 cameraViewWS )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				#if defined( _CASTING_PUNCTUAL_LIGHT_SHADOW )
				return normalize( _LightPosition - positionWS );
				#else
				return _LightDirection;
				#endif
				#else
				return cameraViewWS;
				#endif
			}
			
			inline float3 POMViewDirTangent( float3 cameraViewTS, float3 viewDirWS, float3x3 worldToTangent )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				return mul( worldToTangent, viewDirWS );
				#else
				return cameraViewTS;
				#endif
			}
			
			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int index, POMSettings settings )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)settings.maxSamples, (float)settings.minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = settings.parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += settings.refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
					currHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ), settings.heightMask );
					if ( settings.invertHeight ) currHeight = 1.0 - currHeight;
					if ( settings.useCurvature )
					{
						result.z = dot( settings.curvature, currTexOffset * currTexOffset );
						currHeight *= 1 - result.z;
					}
					if ( stepIndex == 0 ) prevHeight = currHeight;
					if ( currHeight > currRayZ )
					{
						stepIndex = numSteps + 1;
					}
					else
					{
						stepIndex++;
						prevTexOffset = currTexOffset;
						prevRayZ = currRayZ;
						prevHeight = currHeight;
						currTexOffset += deltaTex;
						currRayZ -= settings.useCurvature ? layerHeight * ( 1 - result.z ) * ( 1 + settings.curvatureBias ) : layerHeight;
					}
				}
				finalTexOffset = currTexOffset;
				if ( settings.sidewallSteps > 0 )
				{
					float sectionSteps = settings.sidewallSteps;
					float sectionIndex = 0;
					float newZ = 0;
					float newHeight = 0;
					while ( sectionIndex < sectionSteps )
					{
						intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
						finalTexOffset = prevTexOffset + intersection * deltaTex;
						newZ = prevRayZ - intersection * layerHeight;
						newHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ), settings.heightMask );
						if ( settings.invertHeight ) newHeight = 1.0 - newHeight;
						if ( newHeight > newZ )
						{
							currTexOffset = finalTexOffset;
							currHeight = newHeight;
							currRayZ = newZ;
							deltaTex = intersection * deltaTex;
							layerHeight = intersection * layerHeight;
						}
						else
						{
							prevTexOffset = finalTexOffset;
							prevHeight = newHeight;
							prevRayZ = newZ;
							deltaTex = ( 1 - intersection ) * deltaTex;
							layerHeight = ( 1 - intersection ) * layerHeight;
						}
						sectionIndex++;
					}
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				if ( settings.useCurvature )
				{
					clip( 1 - result.z );
				}
				if ( settings.clipEdges )
				{
					result.xy = uvs.xy + finalTexOffset;
					clip( min( result.xy, settings.tiling - result.xy ) );
				}
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			inline float4 POMClipPos( float3 positionWS, float3 normalWS, float3 lightDir )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float4 positionCS = TransformWorldToHClip( ApplyShadowBias( positionWS, normalWS, lightDir ) );
				#if UNITY_REVERSED_Z
				positionCS.z = min( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#else
				positionCS.z = max( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#endif
				return positionCS;
				#else
				return TransformWorldToHClip( positionWS );
				#endif
			}
			

			float4 _SelectionID;

			struct SurfaceDescription
			{
				float Alpha;
				float AlphaClipThreshold;
			};

			PackedVaryings VertexFunction(Attributes input  )
			{
				PackedVaryings output;
				ZERO_INITIALIZE(PackedVaryings, output);

				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float3 ase_positionWS = TransformObjectToWorld( ( input.positionOS ).xyz );
				output.ase_texcoord1.xyz = ase_positionWS;
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				output.ase_texcoord2.xyz = ase_tangentWS;
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				output.ase_texcoord3.xyz = ase_normalWS;
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				output.ase_texcoord4.xyz = ase_bitangentWS;
				float4 ase_positionCS = TransformObjectToHClip( ( input.positionOS ).xyz );
				float4x4 ase_matrixInvP = UNITY_MATRIX_I_P;
				float4 ase_hpositionVS = mul( ase_matrixInvP, ase_positionCS );
				float3 ase_positionRWS = mul( ( float3x3 )UNITY_MATRIX_I_V, ase_hpositionVS.xyz / ase_hpositionVS.w );
				
				output.ase_texcoord.xy = input.ase_texcoord.xy;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				output.ase_texcoord5.xyz = ase_positionRWS;
				#endif
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord.zw = 0;
				output.ase_texcoord1.w = 0;
				output.ase_texcoord2.w = 0;
				output.ase_texcoord3.w = 0;
				output.ase_texcoord4.w = 0;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				output.ase_texcoord5.w = 0;
				#endif

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				float4 ase_texcoord : TEXCOORD0;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.ase_texcoord = input.ase_texcoord;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
				float tessValue = _TessValue;
				#endif
				#if defined( ASE_DISTANCE_TESSELLATION )
				float tessMin = _TessMin; float tessMax = _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
				float edgeLength = _TessEdgeLength;
				#endif
				#if defined( ASE_LENGTH_CULL_TESSELLATION )
				float tessMaxDisp = _TessMaxDisp;
				#endif
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag(PackedVaryings input ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float localStochasticTiling2_g73907 = ( 0.0 );
				float2 appendResult3427_g73897 = (float2(90.0 , 0.0));
				float2 appendResult3373_g73897 = (float2(0.5 , 0.5));
				float4 break4723_g73897 = ( (sin( radians( ( appendResult3427_g73897 + _UVRotation ) ) )).xyxy * (( input.ase_texcoord.xy - appendResult3373_g73897 )).xyyx );
				float2 appendResult4724_g73897 = (float2(( break4723_g73897.x + break4723_g73897.y ) , ( break4723_g73897.z - break4723_g73897.w )));
				float2 _ConstantAnchor = float2(0.5,0.5);
				float3 ase_positionWS = input.ase_texcoord1.xyz;
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirWS = normalize( ase_viewVectorWS );
				float3 ase_tangentWS = input.ase_texcoord2.xyz;
				float3 ase_normalWS = input.ase_texcoord3.xyz;
				float3 ase_bitangentWS = input.ase_texcoord4.xyz;
				float3 tanToWorld0 = float3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x );
				float3 tanToWorld1 = float3( ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y );
				float3 tanToWorld2 = float3( ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 pomViewWorld8187_g73897 = POMViewDirWorld( ase_positionWS, ase_viewDirWS );
				float3x3 ase_worldToTangent = float3x3( ase_tangentWS, ase_bitangentWS, ase_normalWS );
				float3 pomViewTan8187_g73897 = POMViewDirTangent( ase_viewDirTS, pomViewWorld8187_g73897, ase_worldToTangent );
				POMSettings pomSettings8187_g73897 = ( POMSettings )0;
				pomSettings8187_g73897.minSamples = (int)_ParallaxMinSamples;
				pomSettings8187_g73897.maxSamples = (int)_ParallaxMaxSamples;
				pomSettings8187_g73897.sidewallSteps = (int)_ParallaxSidewallSteps;
				pomSettings8187_g73897.parallax = ( _ParallaxAmplitude * 0.1 );
				pomSettings8187_g73897.refPlane = _ParallaxReferencePlane;
				pomSettings8187_g73897.tiling = float2( 1, 1 );
				pomSettings8187_g73897.curvature = float2( 0, 0 );
				pomSettings8187_g73897.curvatureBias = 0;
				pomSettings8187_g73897.stochasticContrast = 0;
				pomSettings8187_g73897.heightMask = float4( 0, 0, 1, 0 );
				pomSettings8187_g73897.invertHeight = false;
				pomSettings8187_g73897.useCurvature = false;
				pomSettings8187_g73897.clipEdges = false;
				float3 OffsetPOM8187_g73897 = POM( _ParallaxMap, sampler_ParallaxMap, ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ), ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), ase_normalWS, pomViewWorld8187_g73897, pomViewTan8187_g73897, 0, pomSettings8187_g73897 );
				float pomWorldPerUV8187_g73897 = length( ddx( ase_positionWS ) + ddy( ase_positionWS ) ) / max( length( ddx( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) + ddy( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) ), 1e-5 );
				float pomWorldHeight8187_g73897 = ( OffsetPOM8187_g73897.z - _ParallaxReferencePlane ) * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897;
				float pomNdotV8187_g73897 = dot( pomViewWorld8187_g73897, ase_normalWS );
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float pomShadowSteps8187_g73897 = floor( lerp( (float)(int)_ParallaxMaxSamples, (float)(int)_ParallaxMinSamples, saturate( pomNdotV8187_g73897 ) ) );
				pomWorldHeight8187_g73897 += 0.5 * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897 / max( pomShadowSteps8187_g73897, 1.0 );
				#endif
				float pomRayDist8187_g73897 = ( pomNdotV8187_g73897 > 1e-6 ) ? ( pomWorldHeight8187_g73897 / pomNdotV8187_g73897 ) : 0;
				float3 pomHitPos8187_g73897 = ase_positionWS - pomViewWorld8187_g73897 * pomRayDist8187_g73897;
				float4 pomClipPos8187_g73897 = POMClipPos( pomHitPos8187_g73897, ase_normalWS, pomViewWorld8187_g73897 );
				float pomDeviceDepth8187_g73897 = pomClipPos8187_g73897.z / pomClipPos8187_g73897.w;
				#if !UNITY_REVERSED_Z
				pomDeviceDepth8187_g73897 = ( pomDeviceDepth8187_g73897 - UNITY_NEAR_CLIP_VALUE ) / ( 1.0 - UNITY_NEAR_CLIP_VALUE );
				#endif
				float2 lerpResult2855_g73897 = lerp( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) , OffsetPOM8187_g73897.xy , _EnableParallax);
				float2 UV_UV_Parallax2873_g73897 = lerpResult2855_g73897;
				float2 UV2_g73907 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73907 = _MainTex_TexelSize;
				float4 Offsets2_g73907 = float4( 0,0,0,0 );
				float2 Weights2_g73907 = float2( 0,0 );
				{
					UV2_g73907 = UV2_g73907 * TexelSize2_g73907.zw - 0.5;
					float2 f = frac( UV2_g73907 );
					UV2_g73907 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73907.x - 0.5, UV2_g73907.x + 1.5, UV2_g73907.y - 0.5, UV2_g73907.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73907 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73907.xyxy;
					Weights2_g73907 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73905 = Offsets2_g73907;
				float2 UV_DDX2874_g73897 = ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDX246_g73905 = UV_DDX2874_g73897;
				float2 UV_DDY2875_g73897 = ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDY247_g73905 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73905 = Weights2_g73907;
				float2 break306_g73905 = Input_FetchWeights200_g73905;
				float4 lerpResult290_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yw, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xw, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult301_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yz, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xz, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult291_g73905 = lerp( lerpResult290_g73905 , lerpResult301_g73905 , break306_g73905.y);
				float4 Output_Fetch2D_Level305_g73905 = lerpResult291_g73905;
				float4 alphaSplitRGBA8072_g73897 = Output_Fetch2D_Level305_g73905;
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float3 Surface_Data_ViewDir_WS1115_g73897 = ase_viewDirSafeWS;
				float staticSwitch8160_g73897 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch8160_g73897 = 1.0;
				}
				#else
				{
					float3 ase_positionRWS = input.ase_texcoord5.xyz;
					float3 normalizeResult79_g73898 = normalize( ( cross( ddx( ase_positionRWS ) , ddy( ase_positionRWS ) ) * _ProjectionParams.x ) );
					float dotResult8167_g73897 = dot( normalizeResult79_g73898 , Surface_Data_ViewDir_WS1115_g73897 );
					float temp_output_8163_0_g73897 = ( 1.0 - abs( dotResult8167_g73897 ) );
					staticSwitch8160_g73897 = ( 1.0 - ( temp_output_8163_0_g73897 * temp_output_8163_0_g73897 ) );
				}
				#endif
				float lerpResult8125_g73897 = lerp( 1.0 , staticSwitch8160_g73897 , _EnableClipGlancingAngle);
				float lerpResult8152_g73897 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA8072_g73897.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA8072_g73897.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult8125_g73897 ) , _AlphaClip);
				

				surfaceDescription.Alpha = lerpResult8152_g73897;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					surfaceDescription.AlphaClipThreshold = _Cutoff;
				#endif

				#ifdef _ALPHATEST_ON
					clip(surfaceDescription.Alpha - surfaceDescription.AlphaClipThreshold);
				#endif

				half4 outColor = 0;
				outColor = unity_SelectionID;

				return outColor;
			}

			ENDHLSL
		}

		
		Pass
		{
			
			Name "DepthNormals"
			Tags { "LightMode"="DepthNormalsOnly" }

			ZTest LEqual
			ZWrite On

			HLSLPROGRAM

        	#define _ALPHATEST_ON
        	#define _NORMAL_DROPOFF_TS 1
        	#pragma multi_compile_instancing
        	#pragma multi_compile _ LOD_FADE_CROSSFADE
        	#define ASE_FOG 1
        	#define _ALPHATEST_SHADOW_ON 1
        	#define ASE_WRITE_DEPTH
        	#define ASE_DEPTH_PORT_CONNECTED
        	#define ASE_VERSION 19916
        	#define ASE_SRP_VERSION 170700
        	#define ASE_USING_SAMPLING_MACROS 1


        	#pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT

			#pragma vertex vert
			#pragma fragment frag

			#define ATTRIBUTES_NEED_NORMAL
			#define ATTRIBUTES_NEED_TANGENT
			#define VARYINGS_NEED_NORMAL_WS
			#define VARYINGS_NEED_TANGENT_WS

			#define SHADERPASS SHADERPASS_DEPTHNORMALSONLY

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if ( UNITY_VERSION >= 60070000 )
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/PackNormalsTexture.hlsl"
			#endif

            #if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_WORLD_TANGENT
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_BITANGENT
			#define ASE_NEEDS_VERT_POSITION
			#define ASE_NEEDS_FRAG_SCREEN_POSITION


			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#if UNITY_REVERSED_Z
					#define ASE_SV_DEPTH SV_DepthLessEqual
				#else
					#define ASE_SV_DEPTH SV_DepthGreaterEqual
				#endif
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				half3 normalWS : TEXCOORD0;
				float4 tangentWS : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				float4 ase_texcoord4 : TEXCOORD4;
				#endif
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
				#if defined( SHADER_STAGE_FRAGMENT ) && defined( ASE_NEED_CULLFACE )
					uint cullFace : SV_IsFrontFace;
				#endif
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BumpMap_TexelSize;
			float4 _SpecularMap_TexelSize;
			float4 _MainTex_ST;
			float4 _ShadowColor;
			float4 _MainMaskMap_TexelSize;
			float4 _MainTex_TexelSize;
			float3 _TranslucencyColor;
			float3 _TransmissionColor;
			float3 _SpecularColor;
			float3 _IndirectSpecColor;
			float3 _ClearCoatColor;
			half3 _BaseColor;
			float _LightWrapping;
			float _Cutoff;
			float _ShadowColorEnable;
			float _TranslucencyNormalDistortion;
			float _TranslucencyScattering;
			float _TranslucencyDirect;
			float _TranslucencyAmbient;
			float _TranslucencyFeather;
			float _AlphaClip;
			float _TranslucencyStrength;
			half _TranslucencyMapEnable;
			float _TransmissionFeather;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _TransmissionStrength;
			half _TransmissionMapEnable;
			float _MainLightAffectClearCoat;
			float _BaseColorAffectClearCoat;
			float _Cull;
			float _IndirectDiffuse;
			half _IndirectSpecularSmoothness;
			float _UVRotation;
			float _ParallaxAmplitude;
			float _ParallaxMinSamples;
			float _ParallaxMaxSamples;
			float _ParallaxSidewallSteps;
			float _ParallaxReferencePlane;
			float _EnableParallax;
			float _Saturation;
			half _Brightness;
			float _MetallicStrength;
			half _NormalStrength;
			half _IndirectSpecular;
			float _DoubleSidedNormalMode;
			float _ClearCoatTilingY;
			float _ClearCoatNormalStrength;
			float _ClearCoatBias;
			half _ClearCoatStrength;
			float _ClearCoatFalloff;
			half _ClearCoat;
			float _EnableClearCoat;
			half _SmoothnessStrength;
			float _ClearCoatSmoothness;
			half _OcclusionStrengthAO;
			float _AlphaCutoffShadow;
			float _ClearCoatTilingX;
			float _UseShadowThreshold;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TESSELLATION
				#ifdef ASE_PHONG_TESSELLATION
					float _TessPhongStrength;
				#endif
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
					float _TessValue;
				#endif
				#ifdef ASE_DISTANCE_TESSELLATION
					float _TessMin;
					float _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
					float _TessEdgeLength;
				#endif
				#ifdef ASE_LENGTH_CULL_TESSELLATION
					float _TessMaxDisp;
				#endif
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

			TEXTURE2D(_MainTex);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_MainTex);


			struct POMSettings
			{
				int minSamples;
				int maxSamples;
				int sidewallSteps;
				float parallax;
				float refPlane;
				float2 tiling;
				float2 curvature;
				float curvatureBias;
				float stochasticContrast;
				float4 heightMask;
				bool invertHeight;
				bool useCurvature;
				bool clipEdges;
			};
			inline float3 POMViewDirWorld( float3 positionWS, float3 cameraViewWS )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				#if defined( _CASTING_PUNCTUAL_LIGHT_SHADOW )
				return normalize( _LightPosition - positionWS );
				#else
				return _LightDirection;
				#endif
				#else
				return cameraViewWS;
				#endif
			}
			
			inline float3 POMViewDirTangent( float3 cameraViewTS, float3 viewDirWS, float3x3 worldToTangent )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				return mul( worldToTangent, viewDirWS );
				#else
				return cameraViewTS;
				#endif
			}
			
			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int index, POMSettings settings )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)settings.maxSamples, (float)settings.minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = settings.parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += settings.refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
					currHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ), settings.heightMask );
					if ( settings.invertHeight ) currHeight = 1.0 - currHeight;
					if ( settings.useCurvature )
					{
						result.z = dot( settings.curvature, currTexOffset * currTexOffset );
						currHeight *= 1 - result.z;
					}
					if ( stepIndex == 0 ) prevHeight = currHeight;
					if ( currHeight > currRayZ )
					{
						stepIndex = numSteps + 1;
					}
					else
					{
						stepIndex++;
						prevTexOffset = currTexOffset;
						prevRayZ = currRayZ;
						prevHeight = currHeight;
						currTexOffset += deltaTex;
						currRayZ -= settings.useCurvature ? layerHeight * ( 1 - result.z ) * ( 1 + settings.curvatureBias ) : layerHeight;
					}
				}
				finalTexOffset = currTexOffset;
				if ( settings.sidewallSteps > 0 )
				{
					float sectionSteps = settings.sidewallSteps;
					float sectionIndex = 0;
					float newZ = 0;
					float newHeight = 0;
					while ( sectionIndex < sectionSteps )
					{
						intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
						finalTexOffset = prevTexOffset + intersection * deltaTex;
						newZ = prevRayZ - intersection * layerHeight;
						newHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ), settings.heightMask );
						if ( settings.invertHeight ) newHeight = 1.0 - newHeight;
						if ( newHeight > newZ )
						{
							currTexOffset = finalTexOffset;
							currHeight = newHeight;
							currRayZ = newZ;
							deltaTex = intersection * deltaTex;
							layerHeight = intersection * layerHeight;
						}
						else
						{
							prevTexOffset = finalTexOffset;
							prevHeight = newHeight;
							prevRayZ = newZ;
							deltaTex = ( 1 - intersection ) * deltaTex;
							layerHeight = ( 1 - intersection ) * layerHeight;
						}
						sectionIndex++;
					}
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				if ( settings.useCurvature )
				{
					clip( 1 - result.z );
				}
				if ( settings.clipEdges )
				{
					result.xy = uvs.xy + finalTexOffset;
					clip( min( result.xy, settings.tiling - result.xy ) );
				}
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			inline float4 POMClipPos( float3 positionWS, float3 normalWS, float3 lightDir )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float4 positionCS = TransformWorldToHClip( ApplyShadowBias( positionWS, normalWS, lightDir ) );
				#if UNITY_REVERSED_Z
				positionCS.z = min( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#else
				positionCS.z = max( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#endif
				return positionCS;
				#else
				return TransformWorldToHClip( positionWS );
				#endif
			}
			

			struct SurfaceDescription
			{
				float Alpha;
				float AlphaClipThreshold;
			};

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output;
				ZERO_INITIALIZE(PackedVaryings, output);

				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float3 ase_positionWS = TransformObjectToWorld( ( input.positionOS ).xyz );
				output.ase_texcoord3.xyz = ase_positionWS;
				float4 ase_positionCS = TransformObjectToHClip( ( input.positionOS ).xyz );
				float4x4 ase_matrixInvP = UNITY_MATRIX_I_P;
				float4 ase_hpositionVS = mul( ase_matrixInvP, ase_positionCS );
				float3 ase_positionRWS = mul( ( float3x3 )UNITY_MATRIX_I_V, ase_hpositionVS.xyz / ase_hpositionVS.w );
				
				output.ase_texcoord2.xy = input.ase_texcoord.xy;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				output.ase_texcoord4.xyz = ase_positionRWS;
				#endif
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord2.zw = 0;
				output.ase_texcoord3.w = 0;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				output.ase_texcoord4.w = 0;
				#endif
				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );
				VertexNormalInputs normalInput = GetVertexNormalInputs( input.normalOS, input.tangentOS );

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				output.normalWS = normalInput.normalWS;
				output.tangentWS = float4( normalInput.tangentWS, ( input.tangentOS.w > 0.0 ? 1.0 : -1.0 ) * GetOddNegativeScale() );
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.ase_texcoord = input.ase_texcoord;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
				float tessValue = _TessValue;
				#endif
				#if defined( ASE_DISTANCE_TESSELLATION )
				float tessMin = _TessMin; float tessMax = _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
				float edgeLength = _TessEdgeLength;
				#endif
				#if defined( ASE_LENGTH_CULL_TESSELLATION )
				float tessMaxDisp = _TessMaxDisp;
				#endif
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			void frag(PackedVaryings input
						, out half4 outNormalWS : SV_Target0
						#if defined( ASE_WRITE_DEPTH )
						,out float outputDepth : ASE_SV_DEPTH
						#endif
						#ifdef _WRITE_RENDERING_LAYERS
						#if ( UNITY_VERSION >= 60020000 )
						, out uint outRenderingLayers : SV_Target1
						#else
						, out float4 outRenderingLayers : SV_Target1
						#endif
						#endif
						 )
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				// @diogo: mikktspace compliant
				float renormFactor = 1.0 / max( FLT_MIN, length( input.normalWS ) );

				float3 NormalWS = input.normalWS * renormFactor;
				float3 TangentWS = input.tangentWS.xyz * renormFactor;
				float3 BitangentWS = cross( input.normalWS, input.tangentWS.xyz ) * input.tangentWS.w * renormFactor;
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );

				#if defined( SHADER_STAGE_FRAGMENT ) && defined( ASE_NEED_CULLFACE )
					float IsFrontFace = input.cullFace;
				#else
					float IsFrontFace = 1;
				#endif

				float localStochasticTiling2_g73907 = ( 0.0 );
				float2 appendResult3427_g73897 = (float2(90.0 , 0.0));
				float2 appendResult3373_g73897 = (float2(0.5 , 0.5));
				float4 break4723_g73897 = ( (sin( radians( ( appendResult3427_g73897 + _UVRotation ) ) )).xyxy * (( input.ase_texcoord2.xy - appendResult3373_g73897 )).xyyx );
				float2 appendResult4724_g73897 = (float2(( break4723_g73897.x + break4723_g73897.y ) , ( break4723_g73897.z - break4723_g73897.w )));
				float2 _ConstantAnchor = float2(0.5,0.5);
				float3 ase_positionWS = input.ase_texcoord3.xyz;
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirWS = normalize( ase_viewVectorWS );
				float3 tanToWorld0 = float3( TangentWS.x, BitangentWS.x, NormalWS.x );
				float3 tanToWorld1 = float3( TangentWS.y, BitangentWS.y, NormalWS.y );
				float3 tanToWorld2 = float3( TangentWS.z, BitangentWS.z, NormalWS.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 pomViewWorld8187_g73897 = POMViewDirWorld( ase_positionWS, ase_viewDirWS );
				float3x3 ase_worldToTangent = float3x3( TangentWS, BitangentWS, NormalWS );
				float3 pomViewTan8187_g73897 = POMViewDirTangent( ase_viewDirTS, pomViewWorld8187_g73897, ase_worldToTangent );
				POMSettings pomSettings8187_g73897 = ( POMSettings )0;
				pomSettings8187_g73897.minSamples = (int)_ParallaxMinSamples;
				pomSettings8187_g73897.maxSamples = (int)_ParallaxMaxSamples;
				pomSettings8187_g73897.sidewallSteps = (int)_ParallaxSidewallSteps;
				pomSettings8187_g73897.parallax = ( _ParallaxAmplitude * 0.1 );
				pomSettings8187_g73897.refPlane = _ParallaxReferencePlane;
				pomSettings8187_g73897.tiling = float2( 1, 1 );
				pomSettings8187_g73897.curvature = float2( 0, 0 );
				pomSettings8187_g73897.curvatureBias = 0;
				pomSettings8187_g73897.stochasticContrast = 0;
				pomSettings8187_g73897.heightMask = float4( 0, 0, 1, 0 );
				pomSettings8187_g73897.invertHeight = false;
				pomSettings8187_g73897.useCurvature = false;
				pomSettings8187_g73897.clipEdges = false;
				float3 OffsetPOM8187_g73897 = POM( _ParallaxMap, sampler_ParallaxMap, ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ), ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), NormalWS, pomViewWorld8187_g73897, pomViewTan8187_g73897, 0, pomSettings8187_g73897 );
				float pomWorldPerUV8187_g73897 = length( ddx( ase_positionWS ) + ddy( ase_positionWS ) ) / max( length( ddx( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) + ddy( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) ), 1e-5 );
				float pomWorldHeight8187_g73897 = ( OffsetPOM8187_g73897.z - _ParallaxReferencePlane ) * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897;
				float pomNdotV8187_g73897 = dot( pomViewWorld8187_g73897, NormalWS );
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float pomShadowSteps8187_g73897 = floor( lerp( (float)(int)_ParallaxMaxSamples, (float)(int)_ParallaxMinSamples, saturate( pomNdotV8187_g73897 ) ) );
				pomWorldHeight8187_g73897 += 0.5 * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897 / max( pomShadowSteps8187_g73897, 1.0 );
				#endif
				float pomRayDist8187_g73897 = ( pomNdotV8187_g73897 > 1e-6 ) ? ( pomWorldHeight8187_g73897 / pomNdotV8187_g73897 ) : 0;
				float3 pomHitPos8187_g73897 = ase_positionWS - pomViewWorld8187_g73897 * pomRayDist8187_g73897;
				float4 pomClipPos8187_g73897 = POMClipPos( pomHitPos8187_g73897, NormalWS, pomViewWorld8187_g73897 );
				float pomDeviceDepth8187_g73897 = pomClipPos8187_g73897.z / pomClipPos8187_g73897.w;
				#if !UNITY_REVERSED_Z
				pomDeviceDepth8187_g73897 = ( pomDeviceDepth8187_g73897 - UNITY_NEAR_CLIP_VALUE ) / ( 1.0 - UNITY_NEAR_CLIP_VALUE );
				#endif
				float2 lerpResult2855_g73897 = lerp( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) , OffsetPOM8187_g73897.xy , _EnableParallax);
				float2 UV_UV_Parallax2873_g73897 = lerpResult2855_g73897;
				float2 UV2_g73907 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73907 = _MainTex_TexelSize;
				float4 Offsets2_g73907 = float4( 0,0,0,0 );
				float2 Weights2_g73907 = float2( 0,0 );
				{
					UV2_g73907 = UV2_g73907 * TexelSize2_g73907.zw - 0.5;
					float2 f = frac( UV2_g73907 );
					UV2_g73907 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73907.x - 0.5, UV2_g73907.x + 1.5, UV2_g73907.y - 0.5, UV2_g73907.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73907 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73907.xyxy;
					Weights2_g73907 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73905 = Offsets2_g73907;
				float2 UV_DDX2874_g73897 = ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDX246_g73905 = UV_DDX2874_g73897;
				float2 UV_DDY2875_g73897 = ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDY247_g73905 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73905 = Weights2_g73907;
				float2 break306_g73905 = Input_FetchWeights200_g73905;
				float4 lerpResult290_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yw, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xw, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult301_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yz, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xz, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult291_g73905 = lerp( lerpResult290_g73905 , lerpResult301_g73905 , break306_g73905.y);
				float4 Output_Fetch2D_Level305_g73905 = lerpResult291_g73905;
				float4 alphaSplitRGBA8072_g73897 = Output_Fetch2D_Level305_g73905;
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float3 Surface_Data_ViewDir_WS1115_g73897 = ase_viewDirSafeWS;
				float staticSwitch8160_g73897 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch8160_g73897 = 1.0;
				}
				#else
				{
					float3 ase_positionRWS = input.ase_texcoord4.xyz;
					float3 normalizeResult79_g73898 = normalize( ( cross( ddx( ase_positionRWS ) , ddy( ase_positionRWS ) ) * _ProjectionParams.x ) );
					float dotResult8167_g73897 = dot( normalizeResult79_g73898 , Surface_Data_ViewDir_WS1115_g73897 );
					float temp_output_8163_0_g73897 = ( 1.0 - abs( dotResult8167_g73897 ) );
					staticSwitch8160_g73897 = ( 1.0 - ( temp_output_8163_0_g73897 * temp_output_8163_0_g73897 ) );
				}
				#endif
				float lerpResult8125_g73897 = lerp( 1.0 , staticSwitch8160_g73897 , _EnableClipGlancingAngle);
				float lerpResult8152_g73897 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA8072_g73897.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA8072_g73897.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult8125_g73897 ) , _AlphaClip);
				
				float lerpResult8484_g73897 = lerp( ( ScreenPos.z / ScreenPos.w ) , pomDeviceDepth8187_g73897 , _EnableParallax);
				

				float3 Normal = float3(0, 0, 1);

				float Alpha = lerpResult8152_g73897;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = _Cutoff;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = lerpResult8484_g73897;
				#endif

				#ifdef _ALPHATEST_ON
					clip(Alpha - AlphaClipThreshold);
				#endif

				#if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				#if defined( ASE_DOUBLE_SIDED_FLIP ) || defined( ASE_DOUBLE_SIDED_MIRROR )
					NormalWS = IsFrontFace ? NormalWS : -NormalWS;
					#if defined( ASE_DOUBLE_SIDED_FLIP ) && _NORMAL_DROPOFF_TS
						Normal.xy = IsFrontFace ? Normal.xy : -Normal.xy;
					#endif
				#endif

				#if defined(_NORMALMAP)
					#if _NORMAL_DROPOFF_TS
						float3 normalWS = TransformTangentToWorld(Normal, half3x3(TangentWS, BitangentWS, NormalWS));
					#elif _NORMAL_DROPOFF_OS
						float3 normalWS = TransformObjectToWorldNormal(Normal);
					#elif _NORMAL_DROPOFF_WS
						float3 normalWS = Normal;
					#endif
					#if !_NORMAL_DROPOFF_TS && ( defined( ASE_DOUBLE_SIDED_FLIP ) || defined( ASE_DOUBLE_SIDED_MIRROR ) )
						// @diogo: same back-face correction as HDRP's GetNormalWS_SrcWS
						if ( !IsFrontFace )
						{
							normalWS += 2 * NormalWS * max( 0, -dot( NormalWS, normalWS ) );
							#if defined( ASE_DOUBLE_SIDED_FLIP )
								normalWS = reflect( -normalWS, NormalWS );
							#endif
						}
					#endif
				#else
					float3 normalWS = NormalWS;
				#endif

				#if ( UNITY_VERSION >= 60070000 )
					outNormalWS = half4( PackNormalWSToTexture( NormalizeNormalPerPixel( normalWS ) ), 0.0 );
				#elif defined(_GBUFFER_NORMALS_OCT)
					float2 octNormalWS = PackNormalOctQuadEncode(NormalizeNormalPerPixel(normalWS));
					float2 remappedOctNormalWS = saturate(octNormalWS * 0.5 + 0.5);
					half3 packedNormalWS = PackFloat2To888(remappedOctNormalWS);
					outNormalWS = half4(packedNormalWS, 0.0);
				#else
					outNormalWS = half4(NormalizeNormalPerPixel(normalWS), 0.0);
				#endif

				#ifdef _WRITE_RENDERING_LAYERS
					#if ( UNITY_VERSION >= 60020000 )
					outRenderingLayers = EncodeMeshRenderingLayer();
					#else
					uint renderingLayers = GetMeshRenderingLayer();
					outRenderingLayers = float4( EncodeMeshRenderingLayer( renderingLayers ), 0, 0, 0 );
					#endif
				#endif
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "MotionVectors"
			Tags { "LightMode"="MotionVectors" }

			ColorMask RG

			HLSLPROGRAM

			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_TIME_BASED_MOTION_VECTORS
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _ALPHATEST_SHADOW_ON 1
			#define ASE_WRITE_DEPTH
			#define ASE_DEPTH_PORT_CONNECTED
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex vert
			#pragma fragment frag

            #define SHADERPASS SHADERPASS_MOTION_VECTORS

            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
		    #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
		    #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
		    #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
		    #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
		    #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
		    #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
		    #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
		    #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
				#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
			#endif

			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/MotionVectorsCommon.hlsl"

			#if ( UNITY_VERSION < 60010000 )
				#define APPLICATION_SPACE_WARP_MOTION APLICATION_SPACE_WARP_MOTION
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_FRAG_SCREEN_POSITION


			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#if UNITY_REVERSED_Z
					#define ASE_SV_DEPTH SV_DepthLessEqual
				#else
					#define ASE_SV_DEPTH SV_DepthGreaterEqual
				#endif
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				float3 positionOld : TEXCOORD4;
				#if _ADD_PRECOMPUTED_VELOCITY
					float3 alembicMotionVector : TEXCOORD5;
				#endif
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float4 positionCSNoJitter : TEXCOORD0;
				float4 previousPositionCSNoJitter : TEXCOORD1;
				float3 positionWS : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_texcoord5 : TEXCOORD5;
				float4 ase_texcoord6 : TEXCOORD6;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BumpMap_TexelSize;
			float4 _SpecularMap_TexelSize;
			float4 _MainTex_ST;
			float4 _ShadowColor;
			float4 _MainMaskMap_TexelSize;
			float4 _MainTex_TexelSize;
			float3 _TranslucencyColor;
			float3 _TransmissionColor;
			float3 _SpecularColor;
			float3 _IndirectSpecColor;
			float3 _ClearCoatColor;
			half3 _BaseColor;
			float _LightWrapping;
			float _Cutoff;
			float _ShadowColorEnable;
			float _TranslucencyNormalDistortion;
			float _TranslucencyScattering;
			float _TranslucencyDirect;
			float _TranslucencyAmbient;
			float _TranslucencyFeather;
			float _AlphaClip;
			float _TranslucencyStrength;
			half _TranslucencyMapEnable;
			float _TransmissionFeather;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _TransmissionStrength;
			half _TransmissionMapEnable;
			float _MainLightAffectClearCoat;
			float _BaseColorAffectClearCoat;
			float _Cull;
			float _IndirectDiffuse;
			half _IndirectSpecularSmoothness;
			float _UVRotation;
			float _ParallaxAmplitude;
			float _ParallaxMinSamples;
			float _ParallaxMaxSamples;
			float _ParallaxSidewallSteps;
			float _ParallaxReferencePlane;
			float _EnableParallax;
			float _Saturation;
			half _Brightness;
			float _MetallicStrength;
			half _NormalStrength;
			half _IndirectSpecular;
			float _DoubleSidedNormalMode;
			float _ClearCoatTilingY;
			float _ClearCoatNormalStrength;
			float _ClearCoatBias;
			half _ClearCoatStrength;
			float _ClearCoatFalloff;
			half _ClearCoat;
			float _EnableClearCoat;
			half _SmoothnessStrength;
			float _ClearCoatSmoothness;
			half _OcclusionStrengthAO;
			float _AlphaCutoffShadow;
			float _ClearCoatTilingX;
			float _UseShadowThreshold;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TESSELLATION
				#ifdef ASE_PHONG_TESSELLATION
					float _TessPhongStrength;
				#endif
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
					float _TessValue;
				#endif
				#ifdef ASE_DISTANCE_TESSELLATION
					float _TessMin;
					float _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
					float _TessEdgeLength;
				#endif
				#ifdef ASE_LENGTH_CULL_TESSELLATION
					float _TessMaxDisp;
				#endif
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			TEXTURE2D(_MainTex);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_MainTex);


			struct POMSettings
			{
				int minSamples;
				int maxSamples;
				int sidewallSteps;
				float parallax;
				float refPlane;
				float2 tiling;
				float2 curvature;
				float curvatureBias;
				float stochasticContrast;
				float4 heightMask;
				bool invertHeight;
				bool useCurvature;
				bool clipEdges;
			};
			inline float3 POMViewDirWorld( float3 positionWS, float3 cameraViewWS )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				#if defined( _CASTING_PUNCTUAL_LIGHT_SHADOW )
				return normalize( _LightPosition - positionWS );
				#else
				return _LightDirection;
				#endif
				#else
				return cameraViewWS;
				#endif
			}
			
			inline float3 POMViewDirTangent( float3 cameraViewTS, float3 viewDirWS, float3x3 worldToTangent )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				return mul( worldToTangent, viewDirWS );
				#else
				return cameraViewTS;
				#endif
			}
			
			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int index, POMSettings settings )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)settings.maxSamples, (float)settings.minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = settings.parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += settings.refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
					currHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ), settings.heightMask );
					if ( settings.invertHeight ) currHeight = 1.0 - currHeight;
					if ( settings.useCurvature )
					{
						result.z = dot( settings.curvature, currTexOffset * currTexOffset );
						currHeight *= 1 - result.z;
					}
					if ( stepIndex == 0 ) prevHeight = currHeight;
					if ( currHeight > currRayZ )
					{
						stepIndex = numSteps + 1;
					}
					else
					{
						stepIndex++;
						prevTexOffset = currTexOffset;
						prevRayZ = currRayZ;
						prevHeight = currHeight;
						currTexOffset += deltaTex;
						currRayZ -= settings.useCurvature ? layerHeight * ( 1 - result.z ) * ( 1 + settings.curvatureBias ) : layerHeight;
					}
				}
				finalTexOffset = currTexOffset;
				if ( settings.sidewallSteps > 0 )
				{
					float sectionSteps = settings.sidewallSteps;
					float sectionIndex = 0;
					float newZ = 0;
					float newHeight = 0;
					while ( sectionIndex < sectionSteps )
					{
						intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
						finalTexOffset = prevTexOffset + intersection * deltaTex;
						newZ = prevRayZ - intersection * layerHeight;
						newHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ), settings.heightMask );
						if ( settings.invertHeight ) newHeight = 1.0 - newHeight;
						if ( newHeight > newZ )
						{
							currTexOffset = finalTexOffset;
							currHeight = newHeight;
							currRayZ = newZ;
							deltaTex = intersection * deltaTex;
							layerHeight = intersection * layerHeight;
						}
						else
						{
							prevTexOffset = finalTexOffset;
							prevHeight = newHeight;
							prevRayZ = newZ;
							deltaTex = ( 1 - intersection ) * deltaTex;
							layerHeight = ( 1 - intersection ) * layerHeight;
						}
						sectionIndex++;
					}
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				if ( settings.useCurvature )
				{
					clip( 1 - result.z );
				}
				if ( settings.clipEdges )
				{
					result.xy = uvs.xy + finalTexOffset;
					clip( min( result.xy, settings.tiling - result.xy ) );
				}
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			inline float4 POMClipPos( float3 positionWS, float3 normalWS, float3 lightDir )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float4 positionCS = TransformWorldToHClip( ApplyShadowBias( positionWS, normalWS, lightDir ) );
				#if UNITY_REVERSED_Z
				positionCS.z = min( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#else
				positionCS.z = max( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#endif
				return positionCS;
				#else
				return TransformWorldToHClip( positionWS );
				#endif
			}
			

			// Applies the graph's vertex stage at a given time so the motion vector pass can
			// evaluate the current frame and re-evaluate the previous frame (procedural / time-based animation).
			Attributes ASEApplyVertexModification( Attributes input, float3 timeParameters, inout PackedVaryings output, out float3 customMotionVector  )
			{
				// @diogo: local copy shadows the global; DXC rejects writes to globals
				float4 _TimeParameters = float4( timeParameters, 0 );

				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				output.ase_texcoord4.xyz = ase_tangentWS;
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				output.ase_texcoord5.xyz = ase_normalWS;
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				output.ase_texcoord6.xyz = ase_bitangentWS;
				
				output.ase_texcoord3.xy = input.ase_texcoord.xy;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord3.zw = 0;
				output.ase_texcoord4.w = 0;
				output.ase_texcoord5.w = 0;
				output.ase_texcoord6.w = 0;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				customMotionVector = float3(0, 0, 0);

				return input;
			}

			PackedVaryings VertexFunction( Attributes input )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				Attributes defaultInput = input;
				float3 currentMotionVector;
				input = ASEApplyVertexModification( input, _TimeParameters.xyz, output, currentMotionVector );

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				#if defined(APPLICATION_SPACE_WARP_MOTION)
					float4 positionCSNoJitter = mul(_NonJitteredViewProjMatrix, mul(UNITY_MATRIX_M, input.positionOS));
					float4 positionCS = positionCSNoJitter;
				#else
					float4 positionCS = vertexInput.positionCS;
					float4 positionCSNoJitter = mul(_NonJitteredViewProjMatrix, mul(UNITY_MATRIX_M, input.positionOS));
				#endif

				// Custom output and automatic time-based motion are mutually exclusive.
				// @diogo: like SG, only re-run the vertex graph when skinned or time-based, else reuse the deformed position
				float3 prevPositionOS = input.positionOS.xyz;
				#ifdef ASE_TIME_BASED_MOTION_VECTORS
					const bool applyDeformation = true;
				#else
					const bool applyDeformation = ( unity_MotionVectorsParams.x == 1 );
				#endif
				if ( applyDeformation )
				{
					Attributes prevInput = defaultInput;
					prevInput.positionOS.xyz = ( unity_MotionVectorsParams.x == 1 ) ? input.positionOld : defaultInput.positionOS.xyz;
					PackedVaryings prevOutput = (PackedVaryings)0;
					float3 prevMotionVector;
					#ifdef ASE_TIME_BASED_MOTION_VECTORS
						prevInput = ASEApplyVertexModification( prevInput, _LastTimeParameters.xyz, prevOutput, prevMotionVector );
					#else
						prevInput = ASEApplyVertexModification( prevInput, _TimeParameters.xyz, prevOutput, prevMotionVector );
					#endif
					prevPositionOS = prevInput.positionOS.xyz;
				}
				#if defined(ASE_CUSTOM_MOTION_VECTOR)
					prevPositionOS -= currentMotionVector;
				#endif
				#if _ADD_PRECOMPUTED_VELOCITY
					prevPositionOS -= input.alembicMotionVector;
				#endif
				float4 previousPositionCSNoJitter = mul( _PrevViewProjMatrix, mul( UNITY_PREV_MATRIX_M, float4( prevPositionOS, 1 ) ) );

				output.positionCS = ASE_ADJUST_CLIP_POSITION( positionCS );
				output.positionCSNoJitter = ASE_ADJUST_CLIP_POSITION( positionCSNoJitter );
				output.previousPositionCSNoJitter = ASE_ADJUST_CLIP_POSITION( previousPositionCSNoJitter );
				output.positionWS = vertexInput.positionWS;
				return output;
			}

			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}

			half4 frag(	PackedVaryings input
				#if defined( ASE_WRITE_DEPTH )
				,out float outputDepth : ASE_SV_DEPTH
				#endif
				 ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( PositionWS );
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );

				float localStochasticTiling2_g73907 = ( 0.0 );
				float2 appendResult3427_g73897 = (float2(90.0 , 0.0));
				float2 appendResult3373_g73897 = (float2(0.5 , 0.5));
				float4 break4723_g73897 = ( (sin( radians( ( appendResult3427_g73897 + _UVRotation ) ) )).xyxy * (( input.ase_texcoord3.xy - appendResult3373_g73897 )).xyyx );
				float2 appendResult4724_g73897 = (float2(( break4723_g73897.x + break4723_g73897.y ) , ( break4723_g73897.z - break4723_g73897.w )));
				float2 _ConstantAnchor = float2(0.5,0.5);
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirWS = normalize( ase_viewVectorWS );
				float3 ase_tangentWS = input.ase_texcoord4.xyz;
				float3 ase_normalWS = input.ase_texcoord5.xyz;
				float3 ase_bitangentWS = input.ase_texcoord6.xyz;
				float3 tanToWorld0 = float3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x );
				float3 tanToWorld1 = float3( ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y );
				float3 tanToWorld2 = float3( ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 pomViewWorld8187_g73897 = POMViewDirWorld( PositionWS, ase_viewDirWS );
				float3x3 ase_worldToTangent = float3x3( ase_tangentWS, ase_bitangentWS, ase_normalWS );
				float3 pomViewTan8187_g73897 = POMViewDirTangent( ase_viewDirTS, pomViewWorld8187_g73897, ase_worldToTangent );
				POMSettings pomSettings8187_g73897 = ( POMSettings )0;
				pomSettings8187_g73897.minSamples = (int)_ParallaxMinSamples;
				pomSettings8187_g73897.maxSamples = (int)_ParallaxMaxSamples;
				pomSettings8187_g73897.sidewallSteps = (int)_ParallaxSidewallSteps;
				pomSettings8187_g73897.parallax = ( _ParallaxAmplitude * 0.1 );
				pomSettings8187_g73897.refPlane = _ParallaxReferencePlane;
				pomSettings8187_g73897.tiling = float2( 1, 1 );
				pomSettings8187_g73897.curvature = float2( 0, 0 );
				pomSettings8187_g73897.curvatureBias = 0;
				pomSettings8187_g73897.stochasticContrast = 0;
				pomSettings8187_g73897.heightMask = float4( 0, 0, 1, 0 );
				pomSettings8187_g73897.invertHeight = false;
				pomSettings8187_g73897.useCurvature = false;
				pomSettings8187_g73897.clipEdges = false;
				float3 OffsetPOM8187_g73897 = POM( _ParallaxMap, sampler_ParallaxMap, ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ), ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), ase_normalWS, pomViewWorld8187_g73897, pomViewTan8187_g73897, 0, pomSettings8187_g73897 );
				float pomWorldPerUV8187_g73897 = length( ddx( PositionWS ) + ddy( PositionWS ) ) / max( length( ddx( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) + ddy( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) ), 1e-5 );
				float pomWorldHeight8187_g73897 = ( OffsetPOM8187_g73897.z - _ParallaxReferencePlane ) * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897;
				float pomNdotV8187_g73897 = dot( pomViewWorld8187_g73897, ase_normalWS );
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float pomShadowSteps8187_g73897 = floor( lerp( (float)(int)_ParallaxMaxSamples, (float)(int)_ParallaxMinSamples, saturate( pomNdotV8187_g73897 ) ) );
				pomWorldHeight8187_g73897 += 0.5 * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897 / max( pomShadowSteps8187_g73897, 1.0 );
				#endif
				float pomRayDist8187_g73897 = ( pomNdotV8187_g73897 > 1e-6 ) ? ( pomWorldHeight8187_g73897 / pomNdotV8187_g73897 ) : 0;
				float3 pomHitPos8187_g73897 = PositionWS - pomViewWorld8187_g73897 * pomRayDist8187_g73897;
				float4 pomClipPos8187_g73897 = POMClipPos( pomHitPos8187_g73897, ase_normalWS, pomViewWorld8187_g73897 );
				float pomDeviceDepth8187_g73897 = pomClipPos8187_g73897.z / pomClipPos8187_g73897.w;
				#if !UNITY_REVERSED_Z
				pomDeviceDepth8187_g73897 = ( pomDeviceDepth8187_g73897 - UNITY_NEAR_CLIP_VALUE ) / ( 1.0 - UNITY_NEAR_CLIP_VALUE );
				#endif
				float2 lerpResult2855_g73897 = lerp( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) , OffsetPOM8187_g73897.xy , _EnableParallax);
				float2 UV_UV_Parallax2873_g73897 = lerpResult2855_g73897;
				float2 UV2_g73907 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73907 = _MainTex_TexelSize;
				float4 Offsets2_g73907 = float4( 0,0,0,0 );
				float2 Weights2_g73907 = float2( 0,0 );
				{
					UV2_g73907 = UV2_g73907 * TexelSize2_g73907.zw - 0.5;
					float2 f = frac( UV2_g73907 );
					UV2_g73907 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73907.x - 0.5, UV2_g73907.x + 1.5, UV2_g73907.y - 0.5, UV2_g73907.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73907 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73907.xyxy;
					Weights2_g73907 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73905 = Offsets2_g73907;
				float2 UV_DDX2874_g73897 = ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDX246_g73905 = UV_DDX2874_g73897;
				float2 UV_DDY2875_g73897 = ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDY247_g73905 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73905 = Weights2_g73907;
				float2 break306_g73905 = Input_FetchWeights200_g73905;
				float4 lerpResult290_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yw, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xw, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult301_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yz, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xz, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult291_g73905 = lerp( lerpResult290_g73905 , lerpResult301_g73905 , break306_g73905.y);
				float4 Output_Fetch2D_Level305_g73905 = lerpResult291_g73905;
				float4 alphaSplitRGBA8072_g73897 = Output_Fetch2D_Level305_g73905;
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float3 Surface_Data_ViewDir_WS1115_g73897 = ase_viewDirSafeWS;
				float staticSwitch8160_g73897 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch8160_g73897 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g73898 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float dotResult8167_g73897 = dot( normalizeResult79_g73898 , Surface_Data_ViewDir_WS1115_g73897 );
					float temp_output_8163_0_g73897 = ( 1.0 - abs( dotResult8167_g73897 ) );
					staticSwitch8160_g73897 = ( 1.0 - ( temp_output_8163_0_g73897 * temp_output_8163_0_g73897 ) );
				}
				#endif
				float lerpResult8125_g73897 = lerp( 1.0 , staticSwitch8160_g73897 , _EnableClipGlancingAngle);
				float lerpResult8152_g73897 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA8072_g73897.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA8072_g73897.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult8125_g73897 ) , _AlphaClip);
				
				float lerpResult8484_g73897 = lerp( ( ScreenPos.z / ScreenPos.w ) , pomDeviceDepth8187_g73897 , _EnableParallax);
				

				float Alpha = lerpResult8152_g73897;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = _Cutoff;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = lerpResult8484_g73897;
				#endif

				#ifdef _ALPHATEST_ON
					clip(Alpha - AlphaClipThreshold);
				#endif

				#if defined( ASE_WRITE_DEPTH ) && defined( ASE_DEPTH_PORT_CONNECTED )
					// @diogo: rebuilds the position at the written depth, so lighting and shadows follow it;
					// the depth moves a camera pass point along its eye ray, so one scale ( or one slide ) is enough
					float2 aseDepthNDC = float2( ScreenPosNorm.z, input.positionCS.z );
					// @diogo: OpenGL-like clip space spans -1..1 in Z, while the depth itself spans 0..1
					#if !UNITY_REVERSED_Z
						aseDepthNDC = lerp( UNITY_NEAR_CLIP_VALUE, 1.0, aseDepthNDC );
					#endif
					if ( IsPerspectiveProjection() )
						PositionWS = _WorldSpaceCameraPos + ( PositionWS - _WorldSpaceCameraPos ) * ( ( aseDepthNDC.x + UNITY_MATRIX_P[ 2 ].z ) / ( aseDepthNDC.y + UNITY_MATRIX_P[ 2 ].z ) );
					else
						PositionWS += UNITY_MATRIX_V[ 2 ].xyz * ( ( aseDepthNDC.y - aseDepthNDC.x ) / UNITY_MATRIX_P[ 2 ].z );
					float3 positionOS = mul( GetWorldToObjectMatrix(),  float4( PositionWS, 1.0 ) ).xyz;
					float3 previousPositionWS = mul( GetPrevObjectToWorldMatrix(),  float4( positionOS, 1.0 ) ).xyz;
					input.positionCSNoJitter = mul( _NonJitteredViewProjMatrix, float4( PositionWS, 1.0 ) );
					input.previousPositionCSNoJitter = mul( _PrevViewProjMatrix, float4( previousPositionWS, 1.0 ) );
				#endif

				#if defined( LOD_FADE_CROSSFADE )
					LODFadeCrossFade( input.positionCS );
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				#if defined(APPLICATION_SPACE_WARP_MOTION)
					return float4( CalcAswNdcMotionVectorFromCsPositions( input.positionCSNoJitter, input.previousPositionCSNoJitter ), 1 );
				#else
					return float4( CalcNdcMotionVectorFromCsPositions( input.positionCSNoJitter, input.previousPositionCSNoJitter ), 0, 0 );
				#endif
			}
			ENDHLSL
		}

		
		Pass
		{			
			
			Name "GBuffer"
			Tags { "LightMode"="UniversalGBuffer" }

			ZWrite On
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA

			

			HLSLPROGRAM

			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define UNLIT_DEFAULT_DECAL_BLENDING
			#pragma multi_compile_fragment _ _SCREEN_SPACE_OCCLUSION
			#pragma multi_compile_instancing
			#define ASE_FOG 1
			#define _ALPHATEST_SHADOW_ON 1
			#pragma shader_feature_local_fragment _RECEIVE_SHADOWS_OFF
			#define ASE_WRITE_DEPTH
			#define ASE_DEPTH_PORT_CONNECTED
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#if !defined(ASE_NEED_CULLFACE)
			#define ASE_NEED_CULLFACE 1
			#endif //ASE_NEED_CULLFACE
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#define ASE_USING_SAMPLING_MACROS 1


			// Deferred Rendering Path does not support the OpenGL-based graphics API:
			// Desktop OpenGL, OpenGL ES 3.0, WebGL 2.0.
			#pragma exclude_renderers glcore gles3 switch2 webgpu 

			#pragma multi_compile_fragment _ _DBUFFER_MRT1 _DBUFFER_MRT2 _DBUFFER_MRT3
			#pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
			#pragma multi_compile_fragment _ _RENDER_PASS_ENABLED

			#pragma vertex vert
			#pragma fragment frag

			#define SHADERPASS SHADERPASS_GBUFFER

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Shadows.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if ( UNITY_VERSION >= 60030017 && UNITY_VERSION < 60040000 ) || ( UNITY_VERSION >= 60040010 )
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/GBufferOutputFormat.hlsl"
			#endif

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if defined(UNITY_INSTANCING_ENABLED) && defined(_TERRAIN_INSTANCED_PERPIXEL_NORMAL)
				#define ENABLE_TERRAIN_PERPIXEL_NORMAL
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_VIEW_DIR
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_BITANGENT
			#define ASE_NEEDS_FRAG_VFACE
			#define ASE_NEEDS_FRAG_SCREEN_POSITION_NORMALIZED
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_VERT_POSITION
			#define ASE_NEEDS_FRAG_SCREEN_POSITION
			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
			#pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
			#pragma multi_compile _ LIGHTMAP_ON
			#pragma multi_compile _ DYNAMICLIGHTMAP_ON
			#pragma multi_compile _ DIRLIGHTMAP_COMBINED
			#if UNITY_VERSION < 60010000
			#pragma multi_compile _ _FORWARD_PLUS
			#endif
			#if (UNITY_VERSION >= 60010000) && (UNITY_VERSION < 60070000)
			#pragma multi_compile _ _CLUSTER_LIGHT_LOOP
			#endif
			#if (UNITY_VERSION >= 60070000)
			#pragma multi_compile_fragment _ _CLUSTER_LIGHT_LOOP
			#endif
			#if UNITY_VERSION >= 60010000
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_ATLAS
			#endif


			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#if UNITY_REVERSED_Z
					#define ASE_SV_DEPTH SV_DepthLessEqual
				#else
					#define ASE_SV_DEPTH SV_DepthGreaterEqual
				#endif
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_color : COLOR;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				half3 normalWS : TEXCOORD1;
				half4 tangentWS : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_texcoord5 : TEXCOORD5;
				float4 ase_color : COLOR;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				float4 ase_texcoord6 : TEXCOORD6;
				#endif
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
				#if defined( SHADER_STAGE_FRAGMENT ) && defined( ASE_NEED_CULLFACE )
					uint cullFace : SV_IsFrontFace;
				#endif
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BumpMap_TexelSize;
			float4 _SpecularMap_TexelSize;
			float4 _MainTex_ST;
			float4 _ShadowColor;
			float4 _MainMaskMap_TexelSize;
			float4 _MainTex_TexelSize;
			float3 _TranslucencyColor;
			float3 _TransmissionColor;
			float3 _SpecularColor;
			float3 _IndirectSpecColor;
			float3 _ClearCoatColor;
			half3 _BaseColor;
			float _LightWrapping;
			float _Cutoff;
			float _ShadowColorEnable;
			float _TranslucencyNormalDistortion;
			float _TranslucencyScattering;
			float _TranslucencyDirect;
			float _TranslucencyAmbient;
			float _TranslucencyFeather;
			float _AlphaClip;
			float _TranslucencyStrength;
			half _TranslucencyMapEnable;
			float _TransmissionFeather;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _TransmissionStrength;
			half _TransmissionMapEnable;
			float _MainLightAffectClearCoat;
			float _BaseColorAffectClearCoat;
			float _Cull;
			float _IndirectDiffuse;
			half _IndirectSpecularSmoothness;
			float _UVRotation;
			float _ParallaxAmplitude;
			float _ParallaxMinSamples;
			float _ParallaxMaxSamples;
			float _ParallaxSidewallSteps;
			float _ParallaxReferencePlane;
			float _EnableParallax;
			float _Saturation;
			half _Brightness;
			float _MetallicStrength;
			half _NormalStrength;
			half _IndirectSpecular;
			float _DoubleSidedNormalMode;
			float _ClearCoatTilingY;
			float _ClearCoatNormalStrength;
			float _ClearCoatBias;
			half _ClearCoatStrength;
			float _ClearCoatFalloff;
			half _ClearCoat;
			float _EnableClearCoat;
			half _SmoothnessStrength;
			float _ClearCoatSmoothness;
			half _OcclusionStrengthAO;
			float _AlphaCutoffShadow;
			float _ClearCoatTilingX;
			float _UseShadowThreshold;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TESSELLATION
				#ifdef ASE_PHONG_TESSELLATION
					float _TessPhongStrength;
				#endif
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
					float _TessValue;
				#endif
				#ifdef ASE_DISTANCE_TESSELLATION
					float _TessMin;
					float _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
					float _TessEdgeLength;
				#endif
				#ifdef ASE_LENGTH_CULL_TESSELLATION
					float _TessMaxDisp;
				#endif
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			TEXTURE2D(_MainTex);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_MainTex);
			TEXTURE2D(_MainMaskMap);
			SAMPLER(sampler_MainMaskMap);
			TEXTURE2D(_BumpMap);
			SAMPLER(sampler_BumpMap);
			TEXTURE2D(_ClearCoatNormalMap);
			TEXTURE2D(_ClearCoatMaskMap);
			TEXTURE2D(_SpecularMap);
			TEXTURE2D(_TranslucencyMap);
			TEXTURE2D(_TransmissionMap);


			#if ( UNITY_VERSION >= 60010000 )
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/GBufferOutput.hlsl"
			#else
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/UnityGBuffer.hlsl"
			#endif

			struct POMSettings
			{
				int minSamples;
				int maxSamples;
				int sidewallSteps;
				float parallax;
				float refPlane;
				float2 tiling;
				float2 curvature;
				float curvatureBias;
				float stochasticContrast;
				float4 heightMask;
				bool invertHeight;
				bool useCurvature;
				bool clipEdges;
			};
			inline float3 POMViewDirWorld( float3 positionWS, float3 cameraViewWS )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				#if defined( _CASTING_PUNCTUAL_LIGHT_SHADOW )
				return normalize( _LightPosition - positionWS );
				#else
				return _LightDirection;
				#endif
				#else
				return cameraViewWS;
				#endif
			}
			
			inline float3 POMViewDirTangent( float3 cameraViewTS, float3 viewDirWS, float3x3 worldToTangent )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				return mul( worldToTangent, viewDirWS );
				#else
				return cameraViewTS;
				#endif
			}
			
			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int index, POMSettings settings )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)settings.maxSamples, (float)settings.minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = settings.parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += settings.refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
					currHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ), settings.heightMask );
					if ( settings.invertHeight ) currHeight = 1.0 - currHeight;
					if ( settings.useCurvature )
					{
						result.z = dot( settings.curvature, currTexOffset * currTexOffset );
						currHeight *= 1 - result.z;
					}
					if ( stepIndex == 0 ) prevHeight = currHeight;
					if ( currHeight > currRayZ )
					{
						stepIndex = numSteps + 1;
					}
					else
					{
						stepIndex++;
						prevTexOffset = currTexOffset;
						prevRayZ = currRayZ;
						prevHeight = currHeight;
						currTexOffset += deltaTex;
						currRayZ -= settings.useCurvature ? layerHeight * ( 1 - result.z ) * ( 1 + settings.curvatureBias ) : layerHeight;
					}
				}
				finalTexOffset = currTexOffset;
				if ( settings.sidewallSteps > 0 )
				{
					float sectionSteps = settings.sidewallSteps;
					float sectionIndex = 0;
					float newZ = 0;
					float newHeight = 0;
					while ( sectionIndex < sectionSteps )
					{
						intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
						finalTexOffset = prevTexOffset + intersection * deltaTex;
						newZ = prevRayZ - intersection * layerHeight;
						newHeight = dot( SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ), settings.heightMask );
						if ( settings.invertHeight ) newHeight = 1.0 - newHeight;
						if ( newHeight > newZ )
						{
							currTexOffset = finalTexOffset;
							currHeight = newHeight;
							currRayZ = newZ;
							deltaTex = intersection * deltaTex;
							layerHeight = intersection * layerHeight;
						}
						else
						{
							prevTexOffset = finalTexOffset;
							prevHeight = newHeight;
							prevRayZ = newZ;
							deltaTex = ( 1 - intersection ) * deltaTex;
							layerHeight = ( 1 - intersection ) * layerHeight;
						}
						sectionIndex++;
					}
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				if ( settings.useCurvature )
				{
					clip( 1 - result.z );
				}
				if ( settings.clipEdges )
				{
					result.xy = uvs.xy + finalTexOffset;
					clip( min( result.xy, settings.tiling - result.xy ) );
				}
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			inline float4 POMClipPos( float3 positionWS, float3 normalWS, float3 lightDir )
			{
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float4 positionCS = TransformWorldToHClip( ApplyShadowBias( positionWS, normalWS, lightDir ) );
				#if UNITY_REVERSED_Z
				positionCS.z = min( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#else
				positionCS.z = max( positionCS.z, UNITY_NEAR_CLIP_VALUE );
				#endif
				return positionCS;
				#else
				return TransformWorldToHClip( positionWS );
				#endif
			}
			
			float4 ASEGetMainLightShadowCoord( float3 positionWS )
			{
			#if UNITY_VERSION >= 60070000
				#if defined(_SURFACE_TYPE_TRANSPARENT)
					return TransformWorldToShadowCoord( positionWS, true );
				#else
					return TransformWorldToShadowCoord( positionWS, false );
				#endif
			#else
				return TransformWorldToShadowCoord( positionWS );
			#endif
			}
			
			float4 ASEScreenPositionNormalizedToPixel( float4 screenPosNorm, float4 screenParams )
			{
				float4 screenPosPixel = screenPosNorm * float4( screenParams.xy, 1, 1 );
				#if UNITY_UV_STARTS_AT_TOP
					screenPosPixel.xy = float2( screenPosPixel.x, ( _ProjectionParams.x < 0 ) ? screenParams.y - screenPosPixel.y : screenPosPixel.y );
				#else
					screenPosPixel.xy = float2( screenPosPixel.x, ( _ProjectionParams.x > 0 ) ? screenParams.y - screenPosPixel.y : screenPosPixel.y );
				#endif
				return screenPosPixel;
			}
			
			float4 CalculateShadowMask8425_g73897( float2 StaticLightmapUV, float3 PositionWS, float3 NormalWS, float2 PositionSS )
			{
				InputData maskInput = (InputData)0;
				maskInput.shadowMask = half4( 1, 1, 1, 1 );
				#if UNITY_VERSION >= 60070000
				bool hasStaticLightmap = LightmapAvailable();
				#elif defined( LIGHTMAP_ON )
				bool hasStaticLightmap = true;
				#else
				bool hasStaticLightmap = false;
				#endif
				if ( hasStaticLightmap )
				{
					maskInput.shadowMask = SAMPLE_SHADOWMASK( StaticLightmapUV );
				}
				#if UNITY_VERSION >= 60000000 && defined( USE_APV_PROBE_OCCLUSION ) && ( defined( PROBE_VOLUMES_L1 ) || defined( PROBE_VOLUMES_L2 ) )
				#if UNITY_VERSION >= 60070000
				else if ( _EnableProbeVolumes && IsLightProbeSamplingEnabled() )
				#else
				else if ( _EnableProbeVolumes )
				#endif
				{
					float3 unusedBakedGI;
					float4 probeOcclusion;
					EvaluateAdaptiveProbeVolume(
					GetAbsolutePositionWS( PositionWS ), SafeNormalize( NormalWS ),
					GetWorldSpaceNormalizeViewDir( PositionWS ), PositionSS,
					GetMeshRenderingLayer(), unusedBakedGI, probeOcclusion );
					maskInput.shadowMask = probeOcclusion;
				}
				#endif
				return CalculateShadowMask( maskInput );
			}
			
			float4x4 AdditionalLightsData6000( float3 WorldPosition, float2 ScreenUV, float3 WorldNormal, float3 WorldTangent, float3 WorldBitangent, float3 ViewDirection, float4 ShadowMask, float Min_Clamp )
			{
				#if ( UNITY_VERSION < 60010000 ) && !defined( USE_CLUSTER_LIGHT_LOOP )
				#define USE_CLUSTER_LIGHT_LOOP USE_FORWARD_PLUS
				#endif
				#if ( UNITY_VERSION < 60010000 ) && !defined( CLUSTER_LIGHT_LOOP_SUBTRACTIVE_LIGHT_CHECK )
				#define CLUSTER_LIGHT_LOOP_SUBTRACTIVE_LIGHT_CHECK FORWARD_PLUS_SUBTRACTIVE_LIGHT_CHECK
				#endif
				float4x4 LightData = 0;
				#if defined(_ADDITIONAL_LIGHTS)
				float4 totalDotsA = Min_Clamp;
				float4 totalDotsB = Min_Clamp; // z & w are unused, feel free to add your own custom dots here
				float4 totalDotsC = 0; // z & w are unused, feel free to add your own custom Tangent dots here NOTE: is 'min'-ed instead of 'max'-ed
				half4 totalAttenColor = 0;
				#define SUM_DATA(Light)\
				float3 HalfDir = normalize( light.direction + ViewDirection );\
				float3 LightRef = normalize( reflect( -light.direction, WorldNormal ));\
				float2 tanDots = float2( dot( WorldTangent, HalfDir ), dot( WorldBitangent, HalfDir ));\
				float LightAtten = light.distanceAttenuation * light.shadowAttenuation;\
				float StepLightAtten = smoothstep( 0, 0.01, light.distanceAttenuation );\
				totalDotsA = max( totalDotsA, float4( dot( light.direction, WorldNormal ), dot( WorldNormal, HalfDir ), dot( light.direction, ViewDirection),  dot( light.direction, HalfDir ))* StepLightAtten);\
				totalDotsB = max( totalDotsB, float4( dot( ViewDirection, HalfDir ), dot( LightRef, ViewDirection ), 0, 0)* StepLightAtten);\
				totalDotsC = min( totalDotsC, float4( tanDots * tanDots, 0, 0)* StepLightAtten);\
				totalAttenColor = max( totalAttenColor, float4( light.color * LightAtten, LightAtten));
				InputData inputData = (InputData)0;
				inputData.normalizedScreenSpaceUV = ScreenUV;
				inputData.positionWS = WorldPosition;
				uint meshRenderingLayers = GetMeshRenderingLayer();
				uint pixelLightCount = GetAdditionalLightsCount();
				#if USE_CLUSTER_LIGHT_LOOP
				[loop] for (uint lightIndex = 0; lightIndex < min(URP_FP_DIRECTIONAL_LIGHTS_COUNT, MAX_VISIBLE_LIGHTS); lightIndex++)
				{
					CLUSTER_LIGHT_LOOP_SUBTRACTIVE_LIGHT_CHECK
					Light light = GetAdditionalLight(lightIndex, WorldPosition, ShadowMask);
					#ifdef _LIGHT_LAYERS
					if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
					#endif
					{
						SUM_DATA( light );
					}
				}
				#endif
				LIGHT_LOOP_BEGIN( pixelLightCount )
				Light light = GetAdditionalLight(lightIndex, WorldPosition, ShadowMask);
				#ifdef _LIGHT_LAYERS
				if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
				#endif
				{
					SUM_DATA( light );
				}
				LIGHT_LOOP_END
				LightData = float4x4(totalDotsA, totalDotsB, totalDotsC , totalAttenColor);
				#endif
				return LightData;
			}
			
			float3 ASEBakedGI( float3 positionWS, float3 normalWS, uint2 positionSS, float2 uvStaticLightmap, float2 uvDynamicLightmap, bool applyScaling )
			{
			#if defined( LIGHTMAP_ON ) || defined( DYNAMICLIGHTMAP_ON )
				if (applyScaling)
				{
					uvStaticLightmap = uvStaticLightmap * unity_LightmapST.xy + unity_LightmapST.zw;
					uvDynamicLightmap = uvDynamicLightmap * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
				}
			#if defined(DYNAMICLIGHTMAP_ON)
				return SampleLightmap(uvStaticLightmap, uvDynamicLightmap, normalWS);
			#else
				return SampleLightmap(uvStaticLightmap, normalWS);
			#endif
			#else
			#if (defined(PROBE_VOLUMES_L1) || defined(PROBE_VOLUMES_L2))
			#if UNITY_VERSION >= 60070000
				if ( _EnableProbeVolumes && IsLightProbeSamplingEnabled() )
			#else
				if (_EnableProbeVolumes)
			#endif
				{
					float3 bakeDiffuseLighting;
					EvaluateAdaptiveProbeVolume(positionWS, normalWS, GetWorldSpaceNormalizeViewDir(positionWS), positionSS, bakeDiffuseLighting);
					return bakeDiffuseLighting;
				}
				else
				return SampleSH(normalWS);
			#else
				return SampleSH(normalWS);
			#endif
			#endif
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float3 ase_positionWS = TransformObjectToWorld( ( input.positionOS ).xyz );
				float4 ase_shadowCoords = ASEGetMainLightShadowCoord( ase_positionWS );
				output.ase_texcoord4 = ase_shadowCoords;
				
				float4 ase_positionCS = TransformObjectToHClip( ( input.positionOS ).xyz );
				float4x4 ase_matrixInvP = UNITY_MATRIX_I_P;
				float4 ase_hpositionVS = mul( ase_matrixInvP, ase_positionCS );
				float3 ase_positionRWS = mul( ( float3x3 )UNITY_MATRIX_I_V, ase_hpositionVS.xyz / ase_hpositionVS.w );
				
				output.ase_texcoord3.xy = input.ase_texcoord.xy;
				output.ase_texcoord3.zw = input.ase_texcoord1.xy;
				output.ase_texcoord5.xy = input.ase_texcoord2.xy;
				output.ase_color = input.ase_color;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				output.ase_texcoord6.xyz = ase_positionRWS;
				#endif
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord5.zw = 0;
				#if !defined( UNITY_PASS_SHADOWCASTER )
				output.ase_texcoord6.w = 0;
				#endif

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );
				VertexNormalInputs normalInput = GetVertexNormalInputs( input.normalOS, input.tangentOS );

				output.positionCS = ASE_ADJUST_CLIP_POSITION(vertexInput.positionCS );
				output.positionWS = vertexInput.positionWS;
				output.normalWS = normalInput.normalWS;
				output.tangentWS = half4( normalInput.tangentWS, ( input.tangentOS.w > 0.0 ? 1.0 : -1.0 ) * GetOddNegativeScale() );;
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_color : COLOR;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_color = input.ase_color;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				#if defined( ASE_FIXED_TESSELLATION ) || defined( ASE_DISTANCE_TESSELLATION )
				float tessValue = _TessValue;
				#endif
				#if defined( ASE_DISTANCE_TESSELLATION )
				float tessMin = _TessMin; float tessMax = _TessMax;
				#endif
				#if defined( ASE_LENGTH_TESSELLATION ) || defined( ASE_LENGTH_CULL_TESSELLATION )
				float edgeLength = _TessEdgeLength;
				#endif
				#if defined( ASE_LENGTH_CULL_TESSELLATION )
				float tessMaxDisp = _TessMaxDisp;
				#endif
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_color = patch[0].ase_color * bary.x + patch[1].ase_color * bary.y + patch[2].ase_color * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

		#if ( UNITY_VERSION >= 60010000 )
			GBufferFragOutput frag ( PackedVaryings input
		#else
			FragmentOutput frag ( PackedVaryings input
		#endif
								#if defined( ASE_WRITE_DEPTH )
								,out float outputDepth : ASE_SV_DEPTH
								#endif
								 )
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);

				#if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
				#endif

				// @diogo: mikktspace compliant
				float renormFactor = 1.0 / max( FLT_MIN, length( input.normalWS ) );

				float3 PositionWS = input.positionWS;
				float3 ViewDirWS = GetWorldSpaceNormalizeViewDir( PositionWS );
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );
				float3 TangentWS = input.tangentWS.xyz * renormFactor;
				float3 BitangentWS = cross( input.normalWS, input.tangentWS.xyz ) * input.tangentWS.w * renormFactor;
				float3 NormalWS = input.normalWS * renormFactor;

				#if defined( SHADER_STAGE_FRAGMENT ) && defined( ASE_NEED_CULLFACE )
					float IsFrontFace = input.cullFace;
				#else
					float IsFrontFace = 1;
				#endif

				float localStochasticTiling2_g73907 = ( 0.0 );
				float2 appendResult3427_g73897 = (float2(90.0 , 0.0));
				float2 appendResult3373_g73897 = (float2(0.5 , 0.5));
				float4 break4723_g73897 = ( (sin( radians( ( appendResult3427_g73897 + _UVRotation ) ) )).xyxy * (( input.ase_texcoord3.xy - appendResult3373_g73897 )).xyyx );
				float2 appendResult4724_g73897 = (float2(( break4723_g73897.x + break4723_g73897.y ) , ( break4723_g73897.z - break4723_g73897.w )));
				float2 _ConstantAnchor = float2(0.5,0.5);
				float3 tanToWorld0 = float3( TangentWS.x, BitangentWS.x, NormalWS.x );
				float3 tanToWorld1 = float3( TangentWS.y, BitangentWS.y, NormalWS.y );
				float3 tanToWorld2 = float3( TangentWS.z, BitangentWS.z, NormalWS.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 pomViewWorld8187_g73897 = POMViewDirWorld( PositionWS, ViewDirWS );
				float3x3 ase_worldToTangent = float3x3( TangentWS, BitangentWS, NormalWS );
				float3 pomViewTan8187_g73897 = POMViewDirTangent( ase_viewDirTS, pomViewWorld8187_g73897, ase_worldToTangent );
				POMSettings pomSettings8187_g73897 = ( POMSettings )0;
				pomSettings8187_g73897.minSamples = (int)_ParallaxMinSamples;
				pomSettings8187_g73897.maxSamples = (int)_ParallaxMaxSamples;
				pomSettings8187_g73897.sidewallSteps = (int)_ParallaxSidewallSteps;
				pomSettings8187_g73897.parallax = ( _ParallaxAmplitude * 0.1 );
				pomSettings8187_g73897.refPlane = _ParallaxReferencePlane;
				pomSettings8187_g73897.tiling = float2( 1, 1 );
				pomSettings8187_g73897.curvature = float2( 0, 0 );
				pomSettings8187_g73897.curvatureBias = 0;
				pomSettings8187_g73897.stochasticContrast = 0;
				pomSettings8187_g73897.heightMask = float4( 0, 0, 1, 0 );
				pomSettings8187_g73897.invertHeight = false;
				pomSettings8187_g73897.useCurvature = false;
				pomSettings8187_g73897.clipEdges = false;
				float3 OffsetPOM8187_g73897 = POM( _ParallaxMap, sampler_ParallaxMap, ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ), ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ), NormalWS, pomViewWorld8187_g73897, pomViewTan8187_g73897, 0, pomSettings8187_g73897 );
				float pomWorldPerUV8187_g73897 = length( ddx( PositionWS ) + ddy( PositionWS ) ) / max( length( ddx( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) + ddy( ( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) ).xy ) ), 1e-5 );
				float pomWorldHeight8187_g73897 = ( OffsetPOM8187_g73897.z - _ParallaxReferencePlane ) * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897;
				float pomNdotV8187_g73897 = dot( pomViewWorld8187_g73897, NormalWS );
				#if ( SHADERPASS == SHADERPASS_SHADOWCASTER )
				float pomShadowSteps8187_g73897 = floor( lerp( (float)(int)_ParallaxMaxSamples, (float)(int)_ParallaxMinSamples, saturate( pomNdotV8187_g73897 ) ) );
				pomWorldHeight8187_g73897 += 0.5 * ( _ParallaxAmplitude * 0.1 ) * pomWorldPerUV8187_g73897 / max( pomShadowSteps8187_g73897, 1.0 );
				#endif
				float pomRayDist8187_g73897 = ( pomNdotV8187_g73897 > 1e-6 ) ? ( pomWorldHeight8187_g73897 / pomNdotV8187_g73897 ) : 0;
				float3 pomHitPos8187_g73897 = PositionWS - pomViewWorld8187_g73897 * pomRayDist8187_g73897;
				float4 pomClipPos8187_g73897 = POMClipPos( pomHitPos8187_g73897, NormalWS, pomViewWorld8187_g73897 );
				float pomDeviceDepth8187_g73897 = pomClipPos8187_g73897.z / pomClipPos8187_g73897.w;
				#if !UNITY_REVERSED_Z
				pomDeviceDepth8187_g73897 = ( pomDeviceDepth8187_g73897 - UNITY_NEAR_CLIP_VALUE ) / ( 1.0 - UNITY_NEAR_CLIP_VALUE );
				#endif
				float2 lerpResult2855_g73897 = lerp( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) , OffsetPOM8187_g73897.xy , _EnableParallax);
				float2 UV_UV_Parallax2873_g73897 = lerpResult2855_g73897;
				float2 UV2_g73907 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73907 = _MainTex_TexelSize;
				float4 Offsets2_g73907 = float4( 0,0,0,0 );
				float2 Weights2_g73907 = float2( 0,0 );
				{
					UV2_g73907 = UV2_g73907 * TexelSize2_g73907.zw - 0.5;
					float2 f = frac( UV2_g73907 );
					UV2_g73907 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73907.x - 0.5, UV2_g73907.x + 1.5, UV2_g73907.y - 0.5, UV2_g73907.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73907 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73907.xyxy;
					Weights2_g73907 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73905 = Offsets2_g73907;
				float2 UV_DDX2874_g73897 = ddx( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDX246_g73905 = UV_DDX2874_g73897;
				float2 UV_DDY2875_g73897 = ddy( ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) ) );
				float2 Input_DDY247_g73905 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73905 = Weights2_g73907;
				float2 break306_g73905 = Input_FetchWeights200_g73905;
				float4 lerpResult290_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yw, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xw, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult301_g73905 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).yz, Input_DDX246_g73905, Input_DDY247_g73905 ) , SAMPLE_TEXTURE2D_GRAD( _MainTex, sampler_MainTex, (Input_FetchOffsets197_g73905).xz, Input_DDX246_g73905, Input_DDY247_g73905 ) , break306_g73905.x);
				float4 lerpResult291_g73905 = lerp( lerpResult290_g73905 , lerpResult301_g73905 , break306_g73905.y);
				float4 Output_Fetch2D_Level305_g73905 = lerpResult291_g73905;
				float4 alphaSplitRGBA8072_g73897 = Output_Fetch2D_Level305_g73905;
				float3 temp_output_48_0_g73897 = ( _BaseColor * lerp( dot( float3( 0.2126729 , 0.7151522 , 0.072175 ) , alphaSplitRGBA8072_g73897.xyz ).xxx , alphaSplitRGBA8072_g73897.xyz , ( 1.0 - _Saturation ) ) * _Brightness );
				float4 staticSwitch7584_g73897 = ( float4 )0;
				#ifdef UNITY_COLORSPACE_GAMMA
				{
					staticSwitch7584_g73897 = float4( 0.2209163, 0.2209163, 0.2209163, 0.7790837 );
				}
				#else
				{
					staticSwitch7584_g73897 = float4( 0.04, 0.04, 0.04, 0.96 );
				}
				#endif
				float4 alphaSplitRGBA7591_g73897 = staticSwitch7584_g73897;
				float temp_output_7591_1_g73897 = alphaSplitRGBA7591_g73897.w;
				float localStochasticTiling2_g73919 = ( 0.0 );
				float2 UV2_g73919 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73919 = _MainMaskMap_TexelSize;
				float4 Offsets2_g73919 = float4( 0,0,0,0 );
				float2 Weights2_g73919 = float2( 0,0 );
				{
					UV2_g73919 = UV2_g73919 * TexelSize2_g73919.zw - 0.5;
					float2 f = frac( UV2_g73919 );
					UV2_g73919 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73919.x - 0.5, UV2_g73919.x + 1.5, UV2_g73919.y - 0.5, UV2_g73919.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73919 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73919.xyxy;
					Weights2_g73919 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73917 = Offsets2_g73919;
				float2 Input_DDX246_g73917 = UV_DDX2874_g73897;
				float2 Input_DDY247_g73917 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73917 = Weights2_g73919;
				float2 break306_g73917 = Input_FetchWeights200_g73917;
				float4 lerpResult290_g73917 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainMaskMap, sampler_MainMaskMap, (Input_FetchOffsets197_g73917).yw, Input_DDX246_g73917, Input_DDY247_g73917 ) , SAMPLE_TEXTURE2D_GRAD( _MainMaskMap, sampler_MainMaskMap, (Input_FetchOffsets197_g73917).xw, Input_DDX246_g73917, Input_DDY247_g73917 ) , break306_g73917.x);
				float4 lerpResult301_g73917 = lerp( SAMPLE_TEXTURE2D_GRAD( _MainMaskMap, sampler_MainMaskMap, (Input_FetchOffsets197_g73917).yz, Input_DDX246_g73917, Input_DDY247_g73917 ) , SAMPLE_TEXTURE2D_GRAD( _MainMaskMap, sampler_MainMaskMap, (Input_FetchOffsets197_g73917).xz, Input_DDX246_g73917, Input_DDY247_g73917 ) , break306_g73917.x);
				float4 lerpResult291_g73917 = lerp( lerpResult290_g73917 , lerpResult301_g73917 , break306_g73917.y);
				float4 Output_Fetch2D_Level305_g73917 = lerpResult291_g73917;
				float3 break8066_g73897 = (Output_Fetch2D_Level305_g73917).rgb;
				float temp_output_400_0_g73897 = ( _MetallicStrength * break8066_g73897.x );
				float4 appendResult7592_g73897 = (float4(alphaSplitRGBA7591_g73897.xyz , ( temp_output_7591_1_g73897 - ( temp_output_7591_1_g73897 * temp_output_400_0_g73897 ) )));
				float4 Dieletric7593_g73897 = appendResult7592_g73897;
				float Metallic403_g73897 = temp_output_400_0_g73897;
				float localStochasticTiling2_g73911 = ( 0.0 );
				float2 UV2_g73911 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73911 = _BumpMap_TexelSize;
				float4 Offsets2_g73911 = float4( 0,0,0,0 );
				float2 Weights2_g73911 = float2( 0,0 );
				{
					UV2_g73911 = UV2_g73911 * TexelSize2_g73911.zw - 0.5;
					float2 f = frac( UV2_g73911 );
					UV2_g73911 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73911.x - 0.5, UV2_g73911.x + 1.5, UV2_g73911.y - 0.5, UV2_g73911.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73911 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73911.xyxy;
					Weights2_g73911 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73909 = Offsets2_g73911;
				float2 Input_DDX246_g73909 = UV_DDX2874_g73897;
				float2 Input_DDY247_g73909 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73909 = Weights2_g73911;
				float2 break306_g73909 = Input_FetchWeights200_g73909;
				float4 lerpResult290_g73909 = lerp( SAMPLE_TEXTURE2D_GRAD( _BumpMap, sampler_BumpMap, (Input_FetchOffsets197_g73909).yw, Input_DDX246_g73909, Input_DDY247_g73909 ) , SAMPLE_TEXTURE2D_GRAD( _BumpMap, sampler_BumpMap, (Input_FetchOffsets197_g73909).xw, Input_DDX246_g73909, Input_DDY247_g73909 ) , break306_g73909.x);
				float4 lerpResult301_g73909 = lerp( SAMPLE_TEXTURE2D_GRAD( _BumpMap, sampler_BumpMap, (Input_FetchOffsets197_g73909).yz, Input_DDX246_g73909, Input_DDY247_g73909 ) , SAMPLE_TEXTURE2D_GRAD( _BumpMap, sampler_BumpMap, (Input_FetchOffsets197_g73909).xz, Input_DDX246_g73909, Input_DDY247_g73909 ) , break306_g73909.x);
				float4 lerpResult291_g73909 = lerp( lerpResult290_g73909 , lerpResult301_g73909 , break306_g73909.y);
				float4 Output_Fetch2D_Level305_g73909 = lerpResult291_g73909;
				float3 unpack12_g73897 = UnpackNormalScale( Output_Fetch2D_Level305_g73909, _NormalStrength );
				unpack12_g73897.z = lerp( 1, unpack12_g73897.z, saturate(_NormalStrength) );
				float3 _DoubleSidedConstantsNone2 = float3(1,1,1);
				float3 switchByIndex8202_g73897 = ( float3 )0;
				switch( (int)_DoubleSidedNormalMode )
				{
					case 0:
					{
						switchByIndex8202_g73897 = float3( -1, -1, -1 );
						break;
					}
					case 1:
					{
						switchByIndex8202_g73897 = float3( 1, 1, -1 );
						break;
					}
					case 2:
					switchByIndex8202_g73897 = _DoubleSidedConstantsNone2;
					break;
					default:
					switchByIndex8202_g73897 = _DoubleSidedConstantsNone2;
					break;
				}
				float3 switchResult5218_g73897 = (((IsFrontFace>0)?(unpack12_g73897):(( unpack12_g73897 * switchByIndex8202_g73897 ))));
				float3 BumpMap_Final4620_g73897 = switchResult5218_g73897;
				float3 tanNormal4619_g73897 = BumpMap_Final4620_g73897;
				float3 worldNormal4619_g73897 = float3( dot( tanToWorld0, tanNormal4619_g73897 ), dot( tanToWorld1, tanNormal4619_g73897 ), dot( tanToWorld2, tanNormal4619_g73897 ) );
				float3 normalizeResult7695_g73897 = normalize( worldNormal4619_g73897 );
				float3 Surface_Data_Normal_WS_BumpNormalized1160_g73897 = normalizeResult7695_g73897;
				float2 UV_Raw_UV2902_g73897 = ( ( ( (_MainTex_ST).xy / 1.0 ) * ( ( ( appendResult4724_g73897 * ( (_MainTex_ST).xy / 1.0 ) ) + appendResult3373_g73897 ) + (_MainTex_ST).zw ) ) - ( ( ( (_MainTex_ST).xy / 1.0 ) * _ConstantAnchor ) - _ConstantAnchor ) );
				float2 appendResult4458_g73897 = (float2(_ClearCoatTilingX , _ClearCoatTilingY));
				float3 unpack3123_g73897 = UnpackNormalScale( SAMPLE_TEXTURE2D( _ClearCoatNormalMap, sampler_BumpMap, ( UV_Raw_UV2902_g73897 * appendResult4458_g73897 ) ), _ClearCoatNormalStrength );
				unpack3123_g73897.z = lerp( 1, unpack3123_g73897.z, saturate(_ClearCoatNormalStrength) );
				float3 tanNormal3126_g73897 = unpack3123_g73897;
				float3 worldNormal3126_g73897 = normalize( float3( dot( tanToWorld0, tanNormal3126_g73897 ), dot( tanToWorld1, tanNormal3126_g73897 ), dot( tanToWorld2, tanNormal3126_g73897 ) ) );
				float2 appendResult3184_g73897 = (float2(ViewDirWS.xy));
				float3 appendResult3192_g73897 = (float3(appendResult3184_g73897 , ( ViewDirWS.z / 1.06 )));
				float3 Surface_Data_Tangent_WS3437_g73897 = TangentWS;
				float3 break3172_g73897 = unpack3123_g73897;
				float3 Surface_Data_Bitangent_WS3438_g73897 = BitangentWS;
				float3 Surface_Data_Normal_WS3209_g73897 = NormalWS;
				float3 normalizeResult3193_g73897 = normalize( ( ( Surface_Data_Tangent_WS3437_g73897 * break3172_g73897.x ) + ( Surface_Data_Bitangent_WS3438_g73897 * break3172_g73897.y ) + ( Surface_Data_Normal_WS3209_g73897 * break3172_g73897.z ) ) );
				float fresnelNdotV3190_g73897 = dot( normalize( normalizeResult3193_g73897 ), appendResult3192_g73897 );
				float fresnelNode3190_g73897 = ( _ClearCoatBias + _ClearCoatStrength * pow( max( 1.0 - fresnelNdotV3190_g73897 , 0.0001 ), _ClearCoatFalloff ) );
				float3 break8069_g73897 = SAMPLE_TEXTURE2D( _ClearCoatMaskMap, sampler_MainTex, UV_Raw_UV2902_g73897 ).rgb;
				float temp_output_3201_0_g73897 = saturate( ( fresnelNode3190_g73897 * _ClearCoat * break8069_g73897.x * _EnableClearCoat ) );
				float3 lerpResult3138_g73897 = lerp( Surface_Data_Normal_WS_BumpNormalized1160_g73897 , worldNormal3126_g73897 , temp_output_3201_0_g73897);
				float3 ClearCoat_Normal_WS3139_g73897 = lerpResult3138_g73897;
				float ClearCoat_Enable8439_g73897 = _EnableClearCoat;
				float3 lerpResult8447_g73897 = lerp( Surface_Data_Normal_WS_BumpNormalized1160_g73897 , ClearCoat_Normal_WS3139_g73897 , ClearCoat_Enable8439_g73897);
				float3 Surface_Data_Normal_WS_Final7693_g73897 = lerpResult8447_g73897;
				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR) //la
				float4 ase_shadowCoords = input.ase_texcoord4;
				#elif defined(MAIN_LIGHT_CALCULATE_SHADOWS) //la
				float4 ase_shadowCoords = ASEGetMainLightShadowCoord( PositionWS );
				#else //la
				float4 ase_shadowCoords = 0;
				#endif //la
				Light ase_mainLight = GetMainLight( ase_shadowCoords );
				float3 ase_mainLightDirection = ase_mainLight.direction;
				float3 MainLight_Dir1116_g73897 = ase_mainLightDirection;
				float dotResult5651_g73897 = dot( Surface_Data_Normal_WS_Final7693_g73897 , MainLight_Dir1116_g73897 );
				float3 Surface_Data_World_Position5438_g73897 = PositionWS;
				float3 WorldPosition8448_g73897 = Surface_Data_World_Position5438_g73897;
				float2 Surface_Data_ScreenUV5441_g73897 = (ScreenPosNorm).xy;
				float2 ScreenUV8448_g73897 = Surface_Data_ScreenUV5441_g73897;
				float3 WorldNormal8448_g73897 = Surface_Data_Normal_WS_Final7693_g73897;
				float3 normalizeResult5429_g73897 = normalize( TangentWS );
				float3 Surface_Data_Tangent_WS_Noralized2280_g73897 = normalizeResult5429_g73897;
				float3 WorldTangent8448_g73897 = Surface_Data_Tangent_WS_Noralized2280_g73897;
				float3 normalizeResult5428_g73897 = normalize( BitangentWS );
				float3 Surface_Data_Bitangent_WS_Noralized2279_g73897 = normalizeResult5428_g73897;
				float3 WorldBitangent8448_g73897 = Surface_Data_Bitangent_WS_Noralized2279_g73897;
				float3 Surface_Data_ViewDir_WS1115_g73897 = ViewDirWS;
				float3 ViewDirection8448_g73897 = Surface_Data_ViewDir_WS1115_g73897;
				float2 StaticLightmapUV8425_g73897 = (input.ase_texcoord3.zw*(unity_LightmapST).xy + (unity_LightmapST).zw);
				float3 PositionWS8425_g73897 = PositionWS;
				float3 NormalWS8425_g73897 = NormalWS;
				float4 ase_positionSS_Pixel = ASEScreenPositionNormalizedToPixel( ScreenPosNorm, _ScaledScreenParams );
				float2 appendResult8405_g73897 = (float2(ase_positionSS_Pixel.x , ase_positionSS_Pixel.y));
				float2 PositionSS8425_g73897 = appendResult8405_g73897;
				float4 localCalculateShadowMask8425_g73897 = CalculateShadowMask8425_g73897( StaticLightmapUV8425_g73897 , PositionWS8425_g73897 , NormalWS8425_g73897 , PositionSS8425_g73897 );
				float4 ShadowMask8448_g73897 = localCalculateShadowMask8425_g73897;
				float Min_Clamp8448_g73897 = -1.0;
				float4x4 localAdditionalLightsData60008448_g73897 = AdditionalLightsData6000( WorldPosition8448_g73897 , ScreenUV8448_g73897 , WorldNormal8448_g73897 , WorldTangent8448_g73897 , WorldBitangent8448_g73897 , ViewDirection8448_g73897 , ShadowMask8448_g73897 , Min_Clamp8448_g73897 );
				float4 break8407_g73897 = localAdditionalLightsData60008448_g73897[ 0 ];
				float Additional_Lights_Data_NdotL5766_g73897 = break8407_g73897.x;
				float DotProducts_NdotL_total2267_g73897 = max( max( dotResult5651_g73897, Additional_Lights_Data_NdotL5766_g73897 ), 1E-37 );
				float dotResult5568_g73897 = dot( Surface_Data_Normal_WS_Final7693_g73897 , Surface_Data_ViewDir_WS1115_g73897 );
				float DotProducts_NdotV_Zero210_g73897 = max( dotResult5568_g73897, 1E-37 );
				float2 appendResult7181_g73897 = (float2(DotProducts_NdotL_total2267_g73897 , DotProducts_NdotV_Zero210_g73897));
				float2 temp_output_7173_0_g73897 = saturate( ( 1.0 - appendResult7181_g73897 ) );
				float2 temp_output_7174_0_g73897 = ( temp_output_7173_0_g73897 * temp_output_7173_0_g73897 * temp_output_7173_0_g73897 * temp_output_7173_0_g73897 * temp_output_7173_0_g73897 );
				float3 normalizeResult5682_g73897 = normalize( ( Surface_Data_ViewDir_WS1115_g73897 + MainLight_Dir1116_g73897 ) );
				float3 Surface_Data_HalfDir7369_g73897 = normalizeResult5682_g73897;
				float dotResult5705_g73897 = dot( MainLight_Dir1116_g73897 , Surface_Data_HalfDir7369_g73897 );
				float Additional_Lights_Data_LdotH5770_g73897 = break8407_g73897.w;
				float DotProducts_LdotH_Total2265_g73897 = max( max( dotResult5705_g73897, Additional_Lights_Data_LdotH5770_g73897 ), 1E-37 );
				float ClearCoat_Smoothness3145_g73897 = ( break8069_g73897.y * _ClearCoatSmoothness );
				float ClearCoat_Fresnel3141_g73897 = temp_output_3201_0_g73897;
				float lerpResult3282_g73897 = lerp( ( break8066_g73897.y * _SmoothnessStrength ) , ClearCoat_Smoothness3145_g73897 , ClearCoat_Fresnel3141_g73897);
				float lerpResult8441_g73897 = lerp( ( break8066_g73897.y * _SmoothnessStrength ) , lerpResult3282_g73897 , ClearCoat_Enable8439_g73897);
				float temp_output_47_0_g73897 = ( 1.0 - ( lerpResult8441_g73897 * lerpResult8441_g73897 ) );
				float temp_output_1292_0_g73897 = ( temp_output_47_0_g73897 * temp_output_47_0_g73897 );
				float Roughness730_g73897 = temp_output_1292_0_g73897;
				float2 break7191_g73897 = ( ( 1.0 - temp_output_7174_0_g73897 ) + ( temp_output_7174_0_g73897 * ( ( DotProducts_LdotH_Total2265_g73897 * DotProducts_LdotH_Total2265_g73897 * Roughness730_g73897 * 2.0 ) + 0.5 ) ) );
				float4 Surface_Data_Screen_Position5442_g73897 = ScreenPosNorm;
				float3 bakedGI7040_g73897 = ASEBakedGI( Surface_Data_World_Position5438_g73897, Surface_Data_Normal_WS_Final7693_g73897, ( uint2 )( Surface_Data_Screen_Position5442_g73897.xy * _ScreenSize.xy ), (input.ase_texcoord3.zw*(unity_LightmapST).xy + (unity_LightmapST).zw), (input.ase_texcoord5.xy*(unity_DynamicLightmapST).xy + (unity_DynamicLightmapST).zw), false);
				float Occlusion435_g73897 = saturate( (min( break8066_g73897.z, input.ase_color.a )*_OcclusionStrengthAO + ( 1.0 - _OcclusionStrengthAO )) );
				float3 Indirect_Diffuse644_g73897 = ( bakedGI7040_g73897 * Occlusion435_g73897 * _IndirectDiffuse );
				float Smoothness_417_g73897 = lerpResult8441_g73897;
				half3 reflectVector647_g73897 = reflect( -ViewDirWS, Surface_Data_Normal_WS_Final7693_g73897 );
				float3 indirectSpecular647_g73897 = GlossyEnvironmentReflection( reflectVector647_g73897, PositionWS, 1.0 - (_IndirectSpecularSmoothness*( 1.0 - Smoothness_417_g73897 ) + Smoothness_417_g73897), Occlusion435_g73897, ScreenPosNorm.xy );
				float3 Additional_Lights_Data_Color5767_g73897 = (localAdditionalLightsData60008448_g73897[ 3 ]).xyz;
				float3 ase_mainLightColorLDR = ase_mainLight.color / ( max( max( ase_mainLight.color.r, ase_mainLight.color.g ), ase_mainLight.color.b ) + 1e-7 );
				float3 MainLight_Color8082_g73897 = ase_mainLightColorLDR;
				float ase_mainLightIntensity = max( max( ase_mainLight.color.r, ase_mainLight.color.g ), ase_mainLight.color.b );
				float ase_mainLightShadowAtten = ase_mainLight.shadowAttenuation;
				float3 MainLight_Scene_Lighting1527_g73897 = max( Additional_Lights_Data_Color5767_g73897, ( MainLight_Color8082_g73897 * ase_mainLightIntensity * ase_mainLightShadowAtten ) );
				float temp_output_6993_0_g73897 = (_IndirectSpecular*( 1.0 - Metallic403_g73897 ) + Metallic403_g73897);
				float3 Indirect_Specular600_g73897 = (( indirectSpecular647_g73897 * ( _IndirectSpecColor * MainLight_Scene_Lighting1527_g73897 ) )*temp_output_6993_0_g73897 + ( 1.0 - temp_output_6993_0_g73897 ));
				float localStochasticTiling2_g73915 = ( 0.0 );
				float2 UV2_g73915 = UV_UV_Parallax2873_g73897;
				float4 TexelSize2_g73915 = _SpecularMap_TexelSize;
				float4 Offsets2_g73915 = float4( 0,0,0,0 );
				float2 Weights2_g73915 = float2( 0,0 );
				{
					UV2_g73915 = UV2_g73915 * TexelSize2_g73915.zw - 0.5;
					float2 f = frac( UV2_g73915 );
					UV2_g73915 -= f;
					float4 xn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.xxxx;
					float4 yn = float4( 1.0, 2.0, 3.0, 4.0 ) - f.yyyy;
					float4 xs = xn * xn * xn;
					float4 ys = yn * yn * yn;
					float3 xv = float3( xs.x, xs.y - 4.0 * xs.x, xs.z - 4.0 * xs.y + 6.0 * xs.x );
					float3 yv = float3( ys.x, ys.y - 4.0 * ys.x, ys.z - 4.0 * ys.y + 6.0 * ys.x );
					float4 xc = float4( xv.xyz, 6.0 - xv.x - xv.y - xv.z );
					float4 yc = float4( yv.xyz, 6.0 - yv.x - yv.y - yv.z );
					float4 c = float4( UV2_g73915.x - 0.5, UV2_g73915.x + 1.5, UV2_g73915.y - 0.5, UV2_g73915.y + 1.5 );
					float4 s = float4( xc.x + xc.y, xc.z + xc.w, yc.x + yc.y, yc.z + yc.w );
					float w0 = s.x / ( s.x + s.y );
					float w1 = s.z / ( s.z + s.w );
					Offsets2_g73915 = ( c + float4( xc.y, xc.w, yc.y, yc.w ) / s ) * TexelSize2_g73915.xyxy;
					Weights2_g73915 = float2( w0, w1 );
				}
				float4 Input_FetchOffsets197_g73913 = Offsets2_g73915;
				float2 Input_DDX246_g73913 = UV_DDX2874_g73897;
				float2 Input_DDY247_g73913 = UV_DDY2875_g73897;
				float2 Input_FetchWeights200_g73913 = Weights2_g73915;
				float2 break306_g73913 = Input_FetchWeights200_g73913;
				float4 lerpResult290_g73913 = lerp( SAMPLE_TEXTURE2D_GRAD( _SpecularMap, sampler_MainTex, (Input_FetchOffsets197_g73913).yw, Input_DDX246_g73913, Input_DDY247_g73913 ) , SAMPLE_TEXTURE2D_GRAD( _SpecularMap, sampler_MainTex, (Input_FetchOffsets197_g73913).xw, Input_DDX246_g73913, Input_DDY247_g73913 ) , break306_g73913.x);
				float4 lerpResult301_g73913 = lerp( SAMPLE_TEXTURE2D_GRAD( _SpecularMap, sampler_MainTex, (Input_FetchOffsets197_g73913).yz, Input_DDX246_g73913, Input_DDY247_g73913 ) , SAMPLE_TEXTURE2D_GRAD( _SpecularMap, sampler_MainTex, (Input_FetchOffsets197_g73913).xz, Input_DDX246_g73913, Input_DDY247_g73913 ) , break306_g73913.x);
				float4 lerpResult291_g73913 = lerp( lerpResult290_g73913 , lerpResult301_g73913 , break306_g73913.y);
				float4 Output_Fetch2D_Level305_g73913 = lerpResult291_g73913;
				float3 Specular_Map64_g73897 = ( _SpecularColor * (Output_Fetch2D_Level305_g73913).rgb );
				float3 lerpResult7213_g73897 = lerp( ( temp_output_48_0_g73897 * (Dieletric7593_g73897).a ) , ( ( 1.0 - (Dieletric7593_g73897).rgb ) * Specular_Map64_g73897 ) , ( Metallic403_g73897 * 0.5 ));
				float3 specColor7214_g73897 = lerpResult7213_g73897;
				float grazingTerm4732_g73897 = saturate( ( temp_output_400_0_g73897 + temp_output_1292_0_g73897 ) );
				float3 temp_cast_8 = (grazingTerm4732_g73897).xxx;
				float temp_output_7196_0_g73897 = saturate( ( 1.0 - DotProducts_NdotV_Zero210_g73897 ) );
				float3 lerpResult7195_g73897 = lerp( specColor7214_g73897 , temp_cast_8 , ( temp_output_7196_0_g73897 * temp_output_7196_0_g73897 * temp_output_7196_0_g73897 * temp_output_7196_0_g73897 * temp_output_7196_0_g73897 ));
				float dotResult5563_g73897 = dot( Surface_Data_Normal_WS_Final7693_g73897 , Surface_Data_HalfDir7369_g73897 );
				float Additional_Lights_Data_NdotH5772_g73897 = break8407_g73897.y;
				float2 appendResult7502_g73897 = (float2(max( dotResult5651_g73897, Additional_Lights_Data_NdotL5766_g73897 ) , max( dotResult5563_g73897, Additional_Lights_Data_NdotH5772_g73897 )));
				float2 DotProducts_GSFdots_totalRaw7498_g73897 = appendResult7502_g73897;
				float temp_output_7509_0_g73897 = ( _LightWrapping * 0.5 );
				float2 break7510_g73897 = max( (DotProducts_GSFdots_totalRaw7498_g73897*( 1.0 - temp_output_7509_0_g73897 ) + temp_output_7509_0_g73897), 1E-37 );
				float Shadow_65_g73897 = ( DotProducts_NdotV_Zero210_g73897 * break7510_g73897.x );
				#if ( SHADER_TARGET >= 50 )
				float recip6507_g73897 = rcp( PI );
				#else
				float recip6507_g73897 = 1.0 / PI;
				#endif
				float DotProducts_NdotH_Total2269_g73897 = max( max( dotResult5563_g73897, Additional_Lights_Data_NdotH5772_g73897 ), 1E-37 );
				float temp_output_6508_0_g73897 = ( DotProducts_NdotH_Total2269_g73897 * DotProducts_NdotH_Total2269_g73897 );
				float temp_output_6510_0_g73897 = max( temp_output_6508_0_g73897, 0.0001 );
				float temp_output_6513_0_g73897 = ( max( Roughness730_g73897, 0.0001 ) / ( temp_output_6510_0_g73897 * ( ( ( 1.0 - temp_output_6508_0_g73897 ) / temp_output_6510_0_g73897 ) + ( Roughness730_g73897 * Roughness730_g73897 ) ) ) );
				float Specular200_g73897 = ( recip6507_g73897 * ( temp_output_6513_0_g73897 * temp_output_6513_0_g73897 ) );
				float temp_output_7108_0_g73897 = saturate( ( 1.0 - DotProducts_LdotH_Total2265_g73897 ) );
				float3 Fresnel_Term201_g73897 = ( specColor7214_g73897 + ( ( 1.0 - specColor7214_g73897 ) * ( temp_output_7108_0_g73897 * temp_output_7108_0_g73897 * temp_output_7108_0_g73897 * temp_output_7108_0_g73897 * temp_output_7108_0_g73897 ) ) );
				float DotProducts_NdotL_LWrap7545_g73897 = break7510_g73897.x;
				float Additional_Lights_Data_Atten7911_g73897 = (localAdditionalLightsData60008448_g73897[ 3 ]).w;
				float MainLight_Atten5446_g73897 = ase_mainLightShadowAtten;
				float MainLight_FinalAtten7914_g73897 = max( Additional_Lights_Data_Atten7911_g73897, MainLight_Atten5446_g73897 );
				float temp_output_7917_0_g73897 = ( 1.0 - ( DotProducts_NdotL_LWrap7545_g73897 * MainLight_FinalAtten7914_g73897 ) );
				float3 lerpResult4741_g73897 = lerp( ( temp_output_48_0_g73897 * _ShadowColor.rgb ) , _ShadowColor.rgb , _ShadowColor.a);
				float3 Shadow_Color4747_g73897 = ( lerpResult4741_g73897 * Occlusion435_g73897 * _ShadowColorEnable );
				float dotResult1674_g73897 = dot( -( MainLight_Dir1116_g73897 + ( Surface_Data_Normal_WS_BumpNormalized1160_g73897 * _TranslucencyNormalDistortion ) ) , Surface_Data_ViewDir_WS1115_g73897 );
				float3 BaseColor_Map63_g73897 = temp_output_48_0_g73897;
				float dotResult8209_g73897 = dot( (SAMPLE_TEXTURE2D_GRAD( _TranslucencyMap, sampler_MainTex, UV_UV_Parallax2873_g73897, UV_DDX2874_g73897, UV_DDY2875_g73897 )).rgb , float3( 0.2126, 0.7152, 0.0722 ) );
				float3 Translucency1428_g73897 = ( ( ( ( pow( saturate( dotResult1674_g73897 ) , _TranslucencyScattering ) * _TranslucencyDirect ) + ( Indirect_Diffuse644_g73897 * _TranslucencyAmbient ) ) * MainLight_Color8082_g73897 * BaseColor_Map63_g73897 * ( dotResult8209_g73897 / _TranslucencyFeather ) * _TranslucencyColor * _TranslucencyStrength ) * _TranslucencyMapEnable );
				float DotProducts_NdotL_Inv1390_g73897 = max( -dotResult5651_g73897, dotResult5651_g73897 );
				float dotResult8207_g73897 = dot( (SAMPLE_TEXTURE2D_GRAD( _TransmissionMap, sampler_MainTex, UV_UV_Parallax2873_g73897, UV_DDX2874_g73897, UV_DDY2875_g73897 )).rgb , float3( 0.2126, 0.7152, 0.0722 ) );
				float3 Transmission1400_g73897 = ( ( DotProducts_NdotL_Inv1390_g73897 * MainLight_Color8082_g73897 * BaseColor_Map63_g73897 * ( ( dotResult8207_g73897 / _TransmissionFeather ) * _TransmissionColor ) * _TransmissionStrength ) * _TransmissionMapEnable );
				float3 BaseColor5340_g73897 = _BaseColor;
				float3 ClearCoat_Color3149_g73897 = saturate( ( (MainLight_Scene_Lighting1527_g73897*_MainLightAffectClearCoat + ( 1.0 - _MainLightAffectClearCoat )) * (BaseColor5340_g73897*_BaseColorAffectClearCoat + ( 1.0 - _BaseColorAffectClearCoat )) * _ClearCoatColor * temp_output_3201_0_g73897 ) );
				float3 temp_output_5397_0_g73897 = ( ( ( max( ( ( ( ( temp_output_48_0_g73897 * (Dieletric7593_g73897).a ) * ( 1.0 - Metallic403_g73897 ) * ( break7191_g73897.x * break7191_g73897.y ) ) + Indirect_Diffuse644_g73897 + ( Indirect_Specular600_g73897 * lerpResult7195_g73897 * max( Metallic403_g73897, 0.15 ) * ( 1.0 - ( Roughness730_g73897 * Roughness730_g73897 * Roughness730_g73897 ) ) ) + ( ( Shadow_65_g73897 * ( Specular200_g73897 * lerpResult7213_g73897 ) * ( Fresnel_Term201_g73897 * lerpResult7213_g73897 ) ) / ( max( DotProducts_NdotL_LWrap7545_g73897, 0.1 ) * max( 0.1, DotProducts_NdotV_Zero210_g73897 ) * 4.0 ) ) ) * MainLight_Scene_Lighting1527_g73897 * DotProducts_NdotL_LWrap7545_g73897 ), ( temp_output_7917_0_g73897 * temp_output_7917_0_g73897 * Shadow_Color4747_g73897 ) ) + Translucency1428_g73897 ) + Transmission1400_g73897 ) + ClearCoat_Color3149_g73897 );
				float3 break5386_g73897 = ( ( max( ( ( ( ( temp_output_48_0_g73897 * (Dieletric7593_g73897).a ) * ( 1.0 - Metallic403_g73897 ) * ( break7191_g73897.x * break7191_g73897.y ) ) + Indirect_Diffuse644_g73897 + ( Indirect_Specular600_g73897 * lerpResult7195_g73897 * max( Metallic403_g73897, 0.15 ) * ( 1.0 - ( Roughness730_g73897 * Roughness730_g73897 * Roughness730_g73897 ) ) ) + ( ( Shadow_65_g73897 * ( Specular200_g73897 * lerpResult7213_g73897 ) * ( Fresnel_Term201_g73897 * lerpResult7213_g73897 ) ) / ( max( DotProducts_NdotL_LWrap7545_g73897, 0.1 ) * max( 0.1, DotProducts_NdotV_Zero210_g73897 ) * 4.0 ) ) ) * MainLight_Scene_Lighting1527_g73897 * DotProducts_NdotL_LWrap7545_g73897 ), ( temp_output_7917_0_g73897 * temp_output_7917_0_g73897 * Shadow_Color4747_g73897 ) ) + Translucency1428_g73897 ) + Transmission1400_g73897 );
				float3 break5392_g73897 = temp_output_5397_0_g73897;
				float3 lerpResult8443_g73897 = lerp( ( ( max( ( ( ( ( temp_output_48_0_g73897 * (Dieletric7593_g73897).a ) * ( 1.0 - Metallic403_g73897 ) * ( break7191_g73897.x * break7191_g73897.y ) ) + Indirect_Diffuse644_g73897 + ( Indirect_Specular600_g73897 * lerpResult7195_g73897 * max( Metallic403_g73897, 0.15 ) * ( 1.0 - ( Roughness730_g73897 * Roughness730_g73897 * Roughness730_g73897 ) ) ) + ( ( Shadow_65_g73897 * ( Specular200_g73897 * lerpResult7213_g73897 ) * ( Fresnel_Term201_g73897 * lerpResult7213_g73897 ) ) / ( max( DotProducts_NdotL_LWrap7545_g73897, 0.1 ) * max( 0.1, DotProducts_NdotV_Zero210_g73897 ) * 4.0 ) ) ) * MainLight_Scene_Lighting1527_g73897 * DotProducts_NdotL_LWrap7545_g73897 ), ( temp_output_7917_0_g73897 * temp_output_7917_0_g73897 * Shadow_Color4747_g73897 ) ) + Translucency1428_g73897 ) + Transmission1400_g73897 ) , ( temp_output_5397_0_g73897 * ( ( ( max( max( break5386_g73897.x, break5386_g73897.y ), break5386_g73897.z ) / max( max( max( break5392_g73897.x, break5392_g73897.y ), break5392_g73897.z ), 1E-37 ) ) * 0.5 ) + 0.5 ) ) , ClearCoat_Enable8439_g73897);
				
				float staticSwitch8160_g73897 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch8160_g73897 = 1.0;
				}
				#else
				{
					float3 ase_positionRWS = input.ase_texcoord6.xyz;
					float3 normalizeResult79_g73898 = normalize( ( cross( ddx( ase_positionRWS ) , ddy( ase_positionRWS ) ) * _ProjectionParams.x ) );
					float dotResult8167_g73897 = dot( normalizeResult79_g73898 , Surface_Data_ViewDir_WS1115_g73897 );
					float temp_output_8163_0_g73897 = ( 1.0 - abs( dotResult8167_g73897 ) );
					staticSwitch8160_g73897 = ( 1.0 - ( temp_output_8163_0_g73897 * temp_output_8163_0_g73897 ) );
				}
				#endif
				float lerpResult8125_g73897 = lerp( 1.0 , staticSwitch8160_g73897 , _EnableClipGlancingAngle);
				float lerpResult8152_g73897 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA8072_g73897.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA8072_g73897.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult8125_g73897 ) , _AlphaClip);
				
				float lerpResult8138_g73897 = lerp( max( _Cutoff, 0.001 ) , _AlphaCutoffShadow , _UseShadowThreshold);
				
				float lerpResult8484_g73897 = lerp( ( ScreenPos.z / ScreenPos.w ) , pomDeviceDepth8187_g73897 , _EnableParallax);
				

				float3 Color = lerpResult8443_g73897;
				float3 Normal = float3(0, 0, 1);

				float Alpha = lerpResult8152_g73897;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = _Cutoff;
					float AlphaClipThresholdShadow = lerpResult8138_g73897;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = lerpResult8484_g73897;
				#endif

				#ifdef _ALPHATEST_ON
					clip(Alpha - AlphaClipThreshold);
				#endif

				InputData inputData = (InputData)0;
				inputData.positionWS = PositionWS;
				inputData.positionCS = input.positionCS;
				inputData.normalizedScreenSpaceUV = ScreenPosNorm.xy;

				#if defined( ASE_DOUBLE_SIDED_FLIP ) || defined( ASE_DOUBLE_SIDED_MIRROR )
					NormalWS = IsFrontFace ? NormalWS : -NormalWS;
					#if defined( ASE_DOUBLE_SIDED_FLIP ) && _NORMAL_DROPOFF_TS
						Normal.xy = IsFrontFace ? Normal.xy : -Normal.xy;
					#endif
				#endif

				#ifdef _NORMALMAP
					#if _NORMAL_DROPOFF_TS
						inputData.normalWS = TransformTangentToWorld(Normal, half3x3( TangentWS, BitangentWS, NormalWS ));
					#elif _NORMAL_DROPOFF_OS
						inputData.normalWS = TransformObjectToWorldNormal(Normal);
					#elif _NORMAL_DROPOFF_WS
						inputData.normalWS = Normal;
					#endif
					#if !_NORMAL_DROPOFF_TS && ( defined( ASE_DOUBLE_SIDED_FLIP ) || defined( ASE_DOUBLE_SIDED_MIRROR ) )
						// @diogo: same back-face correction as HDRP's GetNormalWS_SrcWS
						if ( !IsFrontFace )
						{
							inputData.normalWS += 2 * NormalWS * max( 0, -dot( NormalWS, inputData.normalWS ) );
							#if defined( ASE_DOUBLE_SIDED_FLIP )
								inputData.normalWS = reflect( -inputData.normalWS, NormalWS );
							#endif
						}
					#endif
					inputData.normalWS = NormalizeNormalPerPixel(inputData.normalWS);
				#else
					inputData.normalWS = NormalWS;
				#endif

				inputData.viewDirectionWS = ViewDirWS;

				#if defined(_DBUFFER) && defined(UNLIT_DEFAULT_DECAL_BLENDING)
					ApplyDecalToBaseColor(input.positionCS, Color);
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				SurfaceData surfaceData = (SurfaceData)0;
				surfaceData.albedo = Color;
				surfaceData.alpha = Alpha;

				#if defined(_SCREEN_SPACE_OCCLUSION) && !defined(_SURFACE_TYPE_TRANSPARENT)
					float2 normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV( input.positionCS );
					AmbientOcclusionFactor aoFactor = GetScreenSpaceAmbientOcclusion( normalizedScreenSpaceUV );
					surfaceData.albedo.rgb *= aoFactor.directAmbientOcclusion;
				#else
					surfaceData.occlusion = 1;
				#endif

			#if ( UNITY_VERSION >= 60010000 )
				return PackGBuffersSurfaceData( surfaceData, inputData, Color );
			#else
				return SurfaceDataToGbuffer( surfaceData, inputData, Color, kLightingInvalid );
			#endif
			}

			ENDHLSL
		}
		
	}
	

	

	CustomEditor "UnityEditor.ShaderGraphUnlitGUI"
	FallBack "Hidden/Shader Graph/FallbackError"
	
	Fallback Off
}
/*ASEBEGIN
Version=19916
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":794,"pos":[896,-928],"params":["Inherit","False","261.3333","130.6666","Physical Based Rendering Eye","","0,0,0,1","Physical Based Rendering Eye\n-- GSF Implicit\n-- NDF GGX\n-- Schlick Approx Fresnel","0","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":831,"pos":[1280,-896],"params":["Inherit","False","Property","_Cull","RenderFace","0","1","[Enum]","Create","False","0","1","Option1","0","1","Front,2,Back,1,Both,0","True","0","False","Object","-1","","2","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":832,"pos":[896,-768],"params":["Inherit","False","PBR Core URP","1","","73897","5f5e78cee1737444490ce1c524d9f3f3","81,213,5,7304,5,7501,1,7550,1,7367,1,7548,1,6310,1,240,4,7285,4,6530,0,6571,0,4772,3,215,3,7120,1,7616,1,7607,1,7596,1,5802,1,7913,1,5744,1,5632,1,7839,1,5737,1,5638,1,5643,1,5667,1,8199,1,4195,1,4230,1,4196,1,4106,1,4229,1,4107,1,4154,1,4153,1,3650,1,8128,1,8124,1,545,1,7651,1,2985,1,2970,1,2944,1,3324,0,7694,1,3273,1,3281,1,4503,0,4501,0,4504,0,4502,0,4505,1,3022,1,3560,1,4193,1,3561,1,4232,1,4114,1,4494,1,4159,1,4152,1,4194,1,3400,1,4231,1,3399,1,3398,1,4514,0,4495,0,1588,0,4271,0,5158,0,5157,0,5089,0,5034,0,1887,1,4094,0,8228,0,4031,0,4095,0,1886,1,1463,0","0","5","FLOAT3","0","FLOAT","156","FLOAT","159","FLOAT","158","FLOAT","8188"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":768,"pos":[1280,-768],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphUnlitGUI","0","1","New Amplify Shader","2992e84f91cbeb14eab234972e07ea9d","True","ExtraPrePass","0","0","ExtraPrePass","7","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","False","False","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Unlit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","0","True","_Cull","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","0","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":770,"pos":[1280,-768],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphUnlitGUI","0","1","New Amplify Shader","2992e84f91cbeb14eab234972e07ea9d","True","ShadowCaster","0","2","ShadowCaster","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","False","False","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Unlit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","True","False","False","False","False","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","False","False","True","1","LightMode=ShadowCaster","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":771,"pos":[1280,-768],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphUnlitGUI","0","1","New Amplify Shader","2992e84f91cbeb14eab234972e07ea9d","True","DepthOnly","0","3","DepthOnly","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","False","False","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Unlit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","True","False","False","False","False","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","False","False","False","True","1","LightMode=DepthOnly","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":772,"pos":[1280,-768],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphUnlitGUI","0","1","New Amplify Shader","2992e84f91cbeb14eab234972e07ea9d","True","Meta","0","4","Meta","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","False","False","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Unlit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=Meta","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":769,"pos":[1280,-768],"params":["Float","False","True","-1","2","UnityEditor.ShaderGraphUnlitGUI","0","24","AmplifyShaderPack/Community/Physical Based Rendering Eye","2992e84f91cbeb14eab234972e07ea9d","True","Unlit","0","1","Unlit","12","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","True","0","False","","True","True","0","True","_Cull","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","False","False","True","1","False","","True","5","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Unlit","AlwaysRenderMotionVectors=true","True","5","True","14","all","0","True","0","False","","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=UniversalForwardOnly","False","False","0","False","","0","0","Standard","38","Surface","0","0","  Keep Alpha","0","0","  Blend","0","0","Double-Sided","0","0","Alpha Clipping","1","0","  Use Shadow Threshold","1","638531561065389605","Fragment Normal Space","0","0","Forward Only","0","0","Cast Shadows","1","0","Receive Shadows","2","638990091985513662","Default Decal Blending","1","0","Motion Vectors","1","0","  Additional Motion Vectors","1","0","  Alembic Motion Vectors","0","0","  XR Motion Vectors","0","0","Meta Pass","0","638814971607934855","Extra Pre Pass","0","0","Tessellation","0","0","  Phong","0","0","  Strength","0.5,False,","0","  Type","0","0","  Tess","16,False,","0","  Min","10,False,","0","  Max","25,False,","0","  Edge Length","16,False,","0","  Max Displacement","25,False,","0","Write Depth","1","639191710433842737","  Conservative","0","0","Vertex Position","1","0","Rendering Layers","1","0","Decals","1","639295822144467319","Receive SSAO","1","0","Debug Display","1","0","GPU Instancing","1","0","DOTS Instancing","1","0","LOD CrossFade","1","0","Built-in Fog","1","0","  Receive Fog","0","0","0","13","ExtraPrePass","False","Unlit","True","ShadowCaster","True","DepthOnly","True","Meta","False","Universal2D","False","SceneSelectionPass","True","ScenePickingPass","True","DepthNormals","True","DepthNormalsOnly","False","MotionVectors","True","XRMotionVectors","False","GBuffer","True","False","","True","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":789,"pos":[1280,-718],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphUnlitGUI","0","1","New Amplify Shader","2992e84f91cbeb14eab234972e07ea9d","True","Universal2D","0","5","Universal2D","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","False","False","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Unlit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=Universal2D","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":790,"pos":[1280,-718],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphUnlitGUI","0","1","New Amplify Shader","2992e84f91cbeb14eab234972e07ea9d","True","SceneSelectionPass","0","6","SceneSelectionPass","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","False","False","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Unlit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","2","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=SceneSelectionPass","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":791,"pos":[1280,-718],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphUnlitGUI","0","1","New Amplify Shader","2992e84f91cbeb14eab234972e07ea9d","True","ScenePickingPass","0","7","ScenePickingPass","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","False","False","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Unlit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=Picking","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":792,"pos":[1280,-718],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphUnlitGUI","0","1","New Amplify Shader","2992e84f91cbeb14eab234972e07ea9d","True","DepthNormals","0","8","DepthNormals","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","False","False","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Unlit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","False","False","True","1","LightMode=DepthNormalsOnly","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":793,"pos":[1280,-718],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphUnlitGUI","0","1","New Amplify Shader","2992e84f91cbeb14eab234972e07ea9d","True","DepthNormalsOnly","0","9","DepthNormalsOnly","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","False","False","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Unlit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","False","False","True","1","LightMode=DepthNormalsOnly","False","True","9","d3d11","metal","vulkan","xboxone","xboxseries","playstation","ps4","ps5","switch","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":804,"pos":[1280,-668],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphUnlitGUI","0","1","New Amplify Shader","2992e84f91cbeb14eab234972e07ea9d","True","MotionVectors","0","10","MotionVectors","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","False","False","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Unlit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","False","False","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=MotionVectors","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":805,"pos":[1280,-668],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphUnlitGUI","0","1","New Amplify Shader","2992e84f91cbeb14eab234972e07ea9d","True","XRMotionVectors","0","11","XRMotionVectors","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","False","False","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Unlit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","True","1","False","","255","False","","1","False","","7","False","","3","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","False","False","False","False","True","1","LightMode=XRMotionVectors","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":806,"pos":[1280,-668],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphUnlitGUI","0","1","New Amplify Shader","2992e84f91cbeb14eab234972e07ea9d","True","GBuffer","0","12","GBuffer","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","True","1","False","","1","False","","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","False","False","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Unlit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=UniversalGBuffer","False","True","10","d3d11","gles","metal","vulkan","xboxone","xboxseries","playstation","ps4","ps5","switch","0","False","","0","0","Standard","0","False","0"]}
{"wire":[769,2,832,0]}
{"wire":[769,3,832,156]}
{"wire":[769,4,832,159]}
{"wire":[769,7,832,158]}
{"wire":[769,17,832,8188]}
ASEEND*/
//CHKSM=0DE3EB60C9C698C98509B6BEF84C598834FBDE31