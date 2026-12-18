// Made with Amplify Shader Editor v1.9.9.16
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "AmplifyShaderPack/Material Sample Translucent"
{
	Properties
	{
		[Enum(Front,2,Back,1,Both,0)] _Cull( "RenderFace", Float ) = 2
		[HideInInspector][Toggle][Space(10)] _AlphaClip( "Alpha Clipping", Float ) = 0
		[HideInInspector] _Cutoff( "Threshold", Range( 0, 1 ) ) = 0.5
		_AlphaRemapMin( "Alpha Remap Min", Range( 0, 1 ) ) = 0
		_AlphaRemapMax( "Alpha Remap Max", Range( 0, 1 ) ) = 1
		[Toggle] _UseShadowThreshold( "Shadow Threshold", Float ) = 0
		_AlphaCutoffShadow( "Shadow Threshold", Range( 0.01, 1 ) ) = 0.01
		[Toggle] _EnableClipGlancingAngle( "Enable Clip Glancing Angle", Float ) = 0
		[MainColor][Space(15)] _BaseColor( "Base Color", Color ) = ( 1, 1, 1 )
		_Brightness( "Brightness", Range( 0, 2 ) ) = 1
		[SingleLineTexture][MainTexture][Space(15)] _BaseMap( "Base Map", 2D ) = "white" {}
		[Enum(UV0,0,UV1,1,UV2,2,UV3,3)] _UVBase( "UV Set", Float ) = 0
		_BaseMap_ST( "Main UVs", Vector ) = ( 1, 1, 0, 0 )
		[SingleLineTexture] _MetallicGlossMap( "Metallic Map", 2D ) = "white" {}
		_Metallic( "Metallic", Range( 0, 1 ) ) = 0
		[Enum(SpecularAlpha,0,AlbedoAlpha,1)][Space(10)] _Smoothnesstexturechannel( "Smoothness texture channel", Float ) = 0
		_Glossiness( "Smoothness", Range( 0, 1 ) ) = 0.75
		[SingleLineTexture][Space(10)] _OcclusionMap( "Occlusion Map", 2D ) = "white" {}
		_OcclusionStrength( "Occlusion Strength", Range( 0, 1 ) ) = 0
		[Space(10)] _SpecColor( "Specular Color", Color ) = ( 0.2, 0.2, 0.2, 0 )
		[SingleLineTexture] _SpecGlossMap( "Specular Map", 2D ) = "white" {}
		_SpecularStrength( "Specular Strength", Range( 0, 5 ) ) = 0.5
		[Enum(Flip,0,Mirror,1,None,2)][Space(10)] _DoubleSidedNormalMode( "Normal Mode", Float ) = 0
		[Normal][SingleLineTexture] _BumpMap( "Normal Map", 2D ) = "bump" {}
		_BumpScale( "Normal Scale", Float ) = 1
		[Toggle][Space(10)] _DETAIL_MULX2( "ENABLE DETAIL", Float ) = 0
		[SingleLineTexture] _DetailAlbedoMap( "Base Map", 2D ) = "linearGrey" {}
		[SingleLineTexture] _DetailMask( "Mask", 2D ) = "white" {}
		[Enum(UV0,0,UV1,1,UV2,2,UV3,3)] _UVDetail( "UV Set", Float ) = 0
		_DetailAlbedoMap_ST( "Detail UVs", Vector ) = ( 1, 1, 0, 0 )
		_DetailAlbedoMapScale( "Detail Scale", Range( 0, 2 ) ) = 0.25
		[Normal][SingleLineTexture] _DetailNormalMap( "Normal Map", 2D ) = "bump" {}
		_DetailNormalMapScale( "Normal Scale", Range( 0, 2 ) ) = 1
		[Toggle][Space(10)] _TranslucencyMapEnable( "ENABLE TRANSLUCENCY", Float ) = 0
		[SingleLineTexture] _TranslucencyMap( "Translucency Map", 2D ) = "white" {}
		[HDR] _TranslucencyColor( "Translucency Color", Color ) = ( 0.35, 0.35, 0.35 )
		_TranslucencyStrength( "Translucency Strength", Range( 0, 2 ) ) = 0.5
		_TranslucencyFeather( "Translucency Feather", Range( 0.25, 2 ) ) = 0.75
		[Header(ASE TRANSLUCENCY)][Space(10)] _ASETranslucencyStrength( "ASE Translucency Strength", Range( 1, 50 ) ) = 1
		_ASETranslucencyNormalDistortion( "ASE Translucency Normal Distortion ", Range( 0, 1 ) ) = 0.2735869
		_ASETranslucencyScattering( "ASE Translucency Scattering ", Range( 1, 50 ) ) = 2
		_ASETranslucencyDirect( "ASE Translucency Direct ", Range( 0, 1 ) ) = 0
		_ASETranslucencyAmbient( "ASE Translucency Ambient", Range( 0, 1 ) ) = 0.8339342
		_ASETranslucencyShadow( "ASE Translucency Shadow ", Range( 0, 1 ) ) = 0.5


		//_TransmissionShadow( "Transmission Shadow", Range( 0, 1 ) ) = 0.5
		[HideInInspector] _TransStrength( "Strength", Range( 0, 50 ) ) = 1
		[HideInInspector] _TransNormal( "Normal Distortion", Range( 0, 1 ) ) = 0.5
		[HideInInspector] _TransScattering( "Scattering", Range( 1, 50 ) ) = 2
		[HideInInspector] _TransDirect( "Direct", Range( 0, 1 ) ) = 0.9
		[HideInInspector] _TransAmbient( "Ambient", Range( 0, 1 ) ) = 0.1
		[HideInInspector] _TransShadow( "Shadow", Range( 0, 1 ) ) = 0.5

		//_TessPhongStrength( "Tess Phong Strength", Range( 0, 1 ) ) = 0.5
		//_TessValue( "Tess Max Tessellation", Range( 1, 32 ) ) = 16
		//_TessMin( "Tess Min Distance", Float ) = 10
		//_TessMax( "Tess Max Distance", Float ) = 25
		//_TessEdgeLength ( "Tess Edge length", Range( 2, 50 ) ) = 16
		//_TessMaxDisp( "Tess Max Displacement", Float ) = 25

		//_InstancedTerrainNormals("Instanced Terrain Normals", Float) = 1.0

		[ToggleOff(_SPECULARHIGHLIGHTS_OFF)] _SpecularHighlights("Specular Highlights", Float) = 1.0
		[ToggleOff] _EnvironmentReflections("Environment Reflections", Float) = 1.0
		[ToggleOff] _ScreenSpaceReflections("Screen Space Reflections", Float) = 1.0
		[HideInInspector][ToggleUI] _ScreenSpaceReflectionsContributeTransparent("Screen Space Reflections Contribute Transparent", Float) = 1.0
		[HideInInspector][ToggleUI] _ReceiveShadows("Receive Shadows", Float) = 1.0
		//[Toggle(ASE_WRITE_DEPTH)] _WriteDepth("Write Depth", Float) = 1.0

		[HideInInspector] _QueueOffset("_QueueOffset", Float) = 0
        [HideInInspector] _QueueControl("_QueueControl", Float) = -1

        [HideInInspector][NoScaleOffset] unity_Lightmaps("unity_Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_LightmapsInd("unity_LightmapsInd", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_ShadowMasks("unity_ShadowMasks", 2DArray) = "" {}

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

		

		

		

		Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="TransparentCutout" "Queue"="AlphaTest" "UniversalMaterialType"="Lit" "AlwaysRenderMotionVectors"="true" }

	LOD 0

		Cull [_Cull]
		ZWrite On
		ZClip True
		ZTest LEqual
		Offset 0 , 0
		AlphaToMask Off
		Conservative False

		

		HLSLINCLUDE
		#pragma target 4.5
		#pragma prefer_hlslcc gles
		// ensure rendering platforms toggle list is visible

		#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
		#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Filtering.hlsl"

		#ifndef GLOBAL_HEADER_INCLUDED
		#define GLOBAL_HEADER_INCLUDED

			#define ASE_ADJUST_CLIP_POSITION( x ) x

			#if ( UNITY_VERSION >= 60070000 )
				#define ASE_LIGHT_ACCUM4 URP_LIGHT_ACCUM4
			#else
				#define ASE_LIGHT_ACCUM4 half4
			#endif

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
			
			Name "ForwardLit"
			Tags { "LightMode"="UniversalForwardOnly" }

			Blend One Zero, One Zero
			ZWrite On
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA

			

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define ASE_BLEND_MODE 0
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma shader_feature_local_fragment _SCREENSPACEREFLECTIONS_OFF
			#pragma multi_compile_fragment _ _SCREEN_SPACE_OCCLUSION
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile_instancing
			#pragma instancing_options renderinglayer
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _TRANSPARENT_RECEIVE_FOG 1
			#define _SPECULAR_SETUP 1
			#define _ALPHATEST_ON
			#define ASE_TRANSLUCENCY 1
			#pragma shader_feature_local_fragment _RECEIVE_SHADOWS_OFF
			#pragma shader_feature_local_fragment _SPECULARHIGHLIGHTS_OFF
			#pragma shader_feature_local_fragment _ENVIRONMENTREFLECTIONS_OFF
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#ifdef UNITY_COLORSPACE_GAMMA//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(2.0, 2.0, 2.0, 2.0)//ASE Color Space Def
			#else // Linear values//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(4.59479380, 4.59479380, 4.59479380, 2.0)//ASE Color Space Def
			#endif//ASE Color Space Def
			#if !defined(ASE_NEED_CULLFACE)
			#define ASE_NEED_CULLFACE 1
			#endif //ASE_NEED_CULLFACE
			#define ASE_USING_SAMPLING_MACROS 1


			#if ( UNITY_VERSION >= 60070000 )
			#pragma multi_compile _ _EXPOSURE
			#endif

			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN

			#if ( UNITY_VERSION >= 60070000 )
			#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX
			#pragma multi_compile_fragment _ _ADDITIONAL_LIGHTS
			#pragma multi_compile _ _LIGHT_FALLOFF_QUADRATIC
			#else
			#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
			#endif

            #pragma multi_compile _ EVALUATE_SH_MIXED EVALUATE_SH_VERTEX
			#pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION

			#if ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_ATLAS
			#endif

			#if defined(UNITY_PLATFORM_META_QUEST) && ( UNITY_VERSION >= 60050000 )
            #pragma multi_compile _ META_QUEST_LIGHTUNROLL
            #endif

			#pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH

			#if ( UNITY_VERSION >= 60030000 )
			#pragma multi_compile_fragment _ _SCREEN_SPACE_IRRADIANCE
			#endif

			#if ( UNITY_VERSION >= 60060000 ) && defined( ASE_SCREEN_SPACE_REFLECTIONS ) && !defined( ASE_SSR_CONTRIBUTE_TRANSPARENT_OFF )
			#pragma multi_compile_fragment _ _SCREEN_SPACE_REFLECTION
			#endif

			#pragma multi_compile_fragment _ _DBUFFER_MRT1 _DBUFFER_MRT2 _DBUFFER_MRT3
			#pragma multi_compile _ _LIGHT_LAYERS
			#pragma multi_compile_fragment _ _LIGHT_COOKIES

			#if ( UNITY_VERSION >= 60070000 )
			#pragma multi_compile_fragment _ _VOLUMETRIC_FOG
			#pragma multi_compile_fragment _ _CLUSTER_LIGHT_LOOP
			#elif ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile _ _CLUSTER_LIGHT_LOOP
			#else
			#pragma multi_compile _ _FORWARD_PLUS
			#endif

			#if ( UNITY_VERSION >= 60070000 ) && defined( _SURFACE_TYPE_TRANSPARENT ) && defined( _TRANSPARENT_RECEIVE_FOG )
			#pragma multi_compile_fragment _FOG_ANALYTIC _FOG_VOLUMETRIC
			#endif

            #if defined(UNITY_PLATFORM_META_QUEST) && ( UNITY_VERSION >= 60050000 )
            #pragma multi_compile _ META_QUEST_ORTHO_PROJ
            #pragma multi_compile _ META_QUEST_NO_SPOTLIGHTS_LIGHT_LOOP
            #endif

			#pragma multi_compile _ LIGHTMAP_SHADOW_MIXING
			#pragma multi_compile _ SHADOWS_SHADOWMASK
			#pragma multi_compile _ DIRLIGHTMAP_COMBINED
			#pragma multi_compile _ LIGHTMAP_ON
			#pragma multi_compile _ DYNAMICLIGHTMAP_ON

			#if ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile _ LIGHTMAP_BICUBIC_SAMPLING
			#endif

			#if ( UNITY_VERSION >= 60030000 )
			#pragma multi_compile_fragment _ REFLECTION_PROBE_ROTATION
			#endif

			#pragma multi_compile _ USE_LEGACY_LIGHTMAPS

			#if ( UNITY_VERSION < 60070000 ) && defined( DOTS_INSTANCING_ON ) && !defined( USE_LEGACY_LIGHTMAPS )
				// @diogo: URP passes its Texture2D dynamic lightmap to Texture2DArray lightmap params
				#undef DYNAMICLIGHTMAP_ON
			#endif

			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SHADERPASS SHADERPASS_FORWARD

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
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Shadows.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if defined( UNITY_INSTANCING_ENABLED ) && defined( ASE_INSTANCED_TERRAIN ) && ( defined(_TERRAIN_INSTANCED_PERPIXEL_NORMAL) || defined(_INSTANCEDTERRAINNORMALS_PIXEL) )
				#define ENABLE_TERRAIN_PERPIXEL_NORMAL
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_VFACE
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_FRAG_WORLD_VIEW_DIR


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

			#if ( UNITY_VERSION < 60010000 )
				#define USE_CLUSTER_LIGHT_LOOP USE_FORWARD_PLUS
				#define CLUSTER_LIGHT_LOOP_SUBTRACTIVE_LIGHT_CHECK FORWARD_PLUS_SUBTRACTIVE_LIGHT_CHECK
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				#if defined(LIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES1)
					float4 texcoord1 : TEXCOORD1;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES2)
					float4 texcoord2 : TEXCOORD2;
				#endif
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				half3 normalWS : TEXCOORD1;
				float4 tangentWS : TEXCOORD2; // holds terrainUV ifdef ENABLE_TERRAIN_PERPIXEL_NORMAL
				float4 lightmapUVOrVertexSH : TEXCOORD3;
				#if defined(ASE_FOG) || defined(_ADDITIONAL_LIGHTS_VERTEX)
					half4 fogFactorAndVertexLight : TEXCOORD4;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON)
					float2 dynamicLightmapUV : TEXCOORD5;
				#endif
				#if defined(USE_APV_PROBE_OCCLUSION)
					float4 probeOcclusion : TEXCOORD6;
				#endif
				float4 ase_texcoord7 : TEXCOORD7;
				float4 ase_texcoord8 : TEXCOORD8;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
				#if defined( SHADER_STAGE_FRAGMENT ) && defined( ASE_NEED_CULLFACE )
					uint cullFace : SV_IsFrontFace;
				#endif
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BaseMap_ST;
			float4 _DetailAlbedoMap_ST;
			float4 _SpecColor;
			float3 _BaseColor;
			float3 _TranslucencyColor;
			float _UseShadowThreshold;
			float _AlphaCutoffShadow;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _SpecularStrength;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _TranslucencyFeather;
			float _ASETranslucencyAmbient;
			float _DetailNormalMapScale;
			float _TranslucencyStrength;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _Cull;
			float _ASETranslucencyShadow;
			float _ASETranslucencyStrength;
			float _ASETranslucencyNormalDistortion;
			float _ASETranslucencyScattering;
			float _ASETranslucencyDirect;
			float _DoubleSidedNormalMode;
			float _TranslucencyMapEnable;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);
			TEXTURE2D(_MetallicGlossMap);
			TEXTURE2D(_DetailAlbedoMap);
			TEXTURE2D(_DetailMask);
			SAMPLER(sampler_DetailMask);
			TEXTURE2D(_BumpMap);
			SAMPLER(sampler_BumpMap);
			TEXTURE2D(_DetailNormalMap);
			SAMPLER(sampler_DetailNormalMap);
			TEXTURE2D(_SpecGlossMap);
			TEXTURE2D(_OcclusionMap);
			TEXTURE2D(_TranslucencyMap);
			SAMPLER(sampler_TranslucencyMap);


			float3 ASEDiffuseAndSpecularFromMetallic( float3 baseColor, float metallic, out float3 specularColor, out float oneMinusReflectivity )
			{
				const float dielectricF0 = 0.04;
				specularColor = lerp( dielectricF0.xxx, baseColor, metallic );
				oneMinusReflectivity = ( 1.0 - dielectricF0 ) * ( 1.0 - metallic );
				return baseColor * oneMinusReflectivity;
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				#if defined( ASE_TERRAIN )
					input.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#endif

				output.ase_texcoord7.xy = input.texcoord.xy;
				output.ase_texcoord7.zw = input.texcoord1.xy;
				output.ase_texcoord8.xy = input.texcoord2.xy;
				output.ase_texcoord8.zw = input.ase_texcoord3.xy;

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

				OUTPUT_LIGHTMAP_UV(input.texcoord1, unity_LightmapST, output.lightmapUVOrVertexSH.xy);
				#if defined(DYNAMICLIGHTMAP_ON)
					output.dynamicLightmapUV.xy = input.texcoord2.xy * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
				#endif
				OUTPUT_SH4(vertexInput.positionWS, normalInput.normalWS.xyz, GetWorldSpaceNormalizeViewDir(vertexInput.positionWS), output.lightmapUVOrVertexSH.xyz, output.probeOcclusion);

				#if defined(ASE_FOG) || defined(_ADDITIONAL_LIGHTS_VERTEX)
					output.fogFactorAndVertexLight = 0;
					#if defined(ASE_FOG) && !defined(_FOG_FRAGMENT)
						output.fogFactorAndVertexLight.x = ComputeFogFactor(vertexInput.positionCS.z);
					#endif
					#ifdef _ADDITIONAL_LIGHTS_VERTEX
						half3 vertexLight = VertexLighting( vertexInput.positionWS, normalInput.normalWS );
						output.fogFactorAndVertexLight.yzw = vertexLight;
					#endif
				#endif

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				output.positionWS = vertexInput.positionWS;
				output.normalWS = normalInput.normalWS;
				output.tangentWS = float4( normalInput.tangentWS, ( input.tangentOS.w > 0.0 ? 1.0 : -1.0 ) * GetOddNegativeScale() );

				#if defined( ENABLE_TERRAIN_PERPIXEL_NORMAL )
					output.tangentWS.zw = input.texcoord.xy;
					output.tangentWS.xy = input.texcoord.xy * unity_LightmapST.xy + unity_LightmapST.zw;
				#endif
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				#if defined(LIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES1)
					float4 texcoord1 : TEXCOORD1;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES2)
					float4 texcoord2 : TEXCOORD2;
				#endif
				float4 ase_texcoord3 : TEXCOORD3;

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
				#if defined( ASE_TERRAIN )
					output.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#else
					output.tangentOS = input.tangentOS;
				#endif
				output.texcoord = input.texcoord;
				#if defined(LIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES1)
					output.texcoord1 = input.texcoord1;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES2)
					output.texcoord2 = input.texcoord2;
				#endif
				output.texcoord = input.texcoord;
				output.ase_texcoord3 = input.ase_texcoord3;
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
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				#if defined(LIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES1)
					output.texcoord1 = patch[0].texcoord1 * bary.x + patch[1].texcoord1 * bary.y + patch[2].texcoord1 * bary.z;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES2)
					output.texcoord2 = patch[0].texcoord2 * bary.x + patch[1].texcoord2 * bary.y + patch[2].texcoord2 * bary.z;
				#endif
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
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
						 ) : SV_Target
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
						float4 shadowCoord = TransformWorldToShadowCoord( input.positionWS, isTransparent );
					#else
						float4 shadowCoord = TransformWorldToShadowCoord( input.positionWS );
					#endif
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				// @diogo: mikktspace compliant
				float renormFactor = 1.0 / max( FLT_MIN, length( input.normalWS ) );

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( PositionWS );
				float3 ViewDirWS = GetWorldSpaceNormalizeViewDir( PositionWS );
				float4 ShadowCoord = shadowCoord;
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );
				float3 TangentWS = input.tangentWS.xyz * renormFactor;
				float3 BitangentWS = cross( input.normalWS, input.tangentWS.xyz ) * input.tangentWS.w * renormFactor;
				float3 NormalWS = input.normalWS * renormFactor;

				#if defined( ENABLE_TERRAIN_PERPIXEL_NORMAL )
					float2 sampleCoords = (input.tangentWS.zw / _TerrainHeightmapRecipSize.zw + 0.5f) * _TerrainHeightmapRecipSize.xy;
					NormalWS = TransformObjectToWorldNormal(normalize(SAMPLE_TEXTURE2D(_TerrainNormalmapTexture, sampler_TerrainNormalmapTexture, sampleCoords).rgb * 2 - 1));
					TangentWS = -cross(GetObjectToWorldMatrix()._13_23_33, NormalWS);
					BitangentWS = cross(NormalWS, -TangentWS);
				#endif

				#if defined( SHADER_STAGE_FRAGMENT ) && defined( ASE_NEED_CULLFACE )
					float IsFrontFace = input.cullFace;
				#else
					float IsFrontFace = 1;
				#endif

				float2 switchByIndex595 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex595 = input.ase_texcoord7.xy;
						break;
					}
					case 1:
					{
						switchByIndex595 = input.ase_texcoord7.zw;
						break;
					}
					case 2:
					{
						switchByIndex595 = input.ase_texcoord8.xy;
						break;
					}
					case 3:
					{
						switchByIndex595 = input.ase_texcoord8.zw;
						break;
					}
					default:
					switchByIndex595 = input.ase_texcoord7.xy;
					break;
				}
				float2 appendResult141 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult144 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST151 = ( ( switchByIndex595 * appendResult141 ) + appendResult144 );
				float4 alphaSplitRGBA157 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float4 alphaSplitRGBA343 = SAMPLE_TEXTURE2D( _MetallicGlossMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float3 Output_Metallic376 = ( _Metallic * alphaSplitRGBA343.xyz );
				float3 specularColor600 = (0).xxx;
				float oneMinusReflectivity600 = 0;
				float3 diffuseColor600 = ASEDiffuseAndSpecularFromMetallic( ( alphaSplitRGBA157.xyz * _BaseColor * _Brightness ), Output_Metallic376.x, specularColor600, oneMinusReflectivity600 );
				float2 switchByIndex596 = ( float2 )0;
				switch( (int)_UVDetail )
				{
					case 0:
					{
						switchByIndex596 = input.ase_texcoord7.xy;
						break;
					}
					case 1:
					{
						switchByIndex596 = input.ase_texcoord7.zw;
						break;
					}
					case 2:
					{
						switchByIndex596 = input.ase_texcoord8.xy;
						break;
					}
					case 3:
					{
						switchByIndex596 = input.ase_texcoord8.zw;
						break;
					}
					default:
					{
						switchByIndex596 = input.ase_texcoord7.xy;
						break;
					}
				}
				float2 appendResult413 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult414 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST415 = ( ( switchByIndex596 * appendResult413 ) + appendResult414 );
				float3 DetailMap591 = (SAMPLE_TEXTURE2D( _DetailAlbedoMap, sampler_BaseMap, UV__DetailAlbedoMap_ST415 )).rgb;
				float3 lerpResult332 = lerp( DetailMap591 , ( DetailMap591 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A590 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST415 ).a;
				float3 lerpResult350 = lerp( diffuseColor600 , ( diffuseColor600 * lerp( float3( 1.0 , 1.0 , 1.0 ) , lerpResult332 , DetailMask_A590 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color379 = lerpResult350;
				
				float3 unpack340 = UnpackNormalScale( SAMPLE_TEXTURE2D( _BumpMap, sampler_BumpMap, UV__BaseMap_ST151 ), _BumpScale );
				unpack340.z = lerp( 1, unpack340.z, saturate(_BumpScale) );
				float3 unpack345 = UnpackNormalScale( SAMPLE_TEXTURE2D( _DetailNormalMap, sampler_DetailNormalMap, UV__DetailAlbedoMap_ST415 ), _DetailNormalMapScale );
				unpack345.z = lerp( 1, unpack345.z, saturate(_DetailNormalMapScale) );
				float2 weightedBlendVar357 = float2( 0.5,0.5 );
				float3 weightedBlend357 = ( weightedBlendVar357.x*unpack340 + weightedBlendVar357.y*unpack345 );
				float3 lerpResult356 = lerp( unpack340 , weightedBlend357 , DetailMask_A590);
				float ENABLE_DETAIL338 = _DETAIL_MULX2;
				float3 lerpResult363 = lerp( unpack340 , lerpResult356 , ENABLE_DETAIL338);
				float3 _DoubleSidedConstantsNone3 = float3(1,1,1);
				float3 switchByIndex594 = ( float3 )0;
				switch( (int)_DoubleSidedNormalMode )
				{
					case 0:
					{
						switchByIndex594 = float3( -1, -1, -1 );
						break;
					}
					case 1:
					{
						switchByIndex594 = float3( 1, 1, -1 );
						break;
					}
					case 2:
					switchByIndex594 = _DoubleSidedConstantsNone3;
					break;
					default:
					switchByIndex594 = _DoubleSidedConstantsNone3;
					break;
				}
				float3 switchResult367 = (((IsFrontFace>0)?(lerpResult363):(( lerpResult363 * switchByIndex594 ))));
				float3 Output_Normal377 = switchResult367;
				
				float4 alphaSplitRGBA430 = SAMPLE_TEXTURE2D( _SpecGlossMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float3 Specular_Color_from_Metallic328 = specularColor600;
				float3 Output_Specular437 = saturate( ( ( ( (_SpecColor).rgb * alphaSplitRGBA430.xyz ) * _SpecularStrength ) + Specular_Color_from_Metallic328 ) );
				
				float Alpha_SpecGlossMap432 = alphaSplitRGBA430.w;
				float temp_output_157_1 = alphaSplitRGBA157.w;
				float Alpha_BaseColor347 = temp_output_157_1;
				float lerpResult372 = lerp( Alpha_SpecGlossMap432 , Alpha_BaseColor347 , _Smoothnesstexturechannel);
				float Output_Smoothness375 = saturate( ( lerpResult372 * _Glossiness ) );
				
				float3 Output_Occlusion425 = saturate( ((SAMPLE_TEXTURE2D( _OcclusionMap, sampler_BaseMap, UV__BaseMap_ST151 )).rgb*_OcclusionStrength + ( 1.0 - _OcclusionStrength )) );
				
				float staticSwitch167 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch167 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72998 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float dotResult152 = dot( normalizeResult79_g72998 , ViewDirWS );
					float temp_output_158_0 = ( 1.0 - abs( dotResult152 ) );
					staticSwitch167 = ( 1.0 - ( temp_output_158_0 * temp_output_158_0 ) );
				}
				#endif
				float lerpResult173 = lerp( 1.0 , staticSwitch167 , _EnableClipGlancingAngle);
				float lerpResult192 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_157_1 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_157_1 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult173 ) , _AlphaClip);
				float Output_Alpha226 = lerpResult192;
				
				float Output_Alpha_Clip_Threshold227 = _Cutoff;
				
				float lerpResult352 = lerp( max( _Cutoff, 0.001 ) , _AlphaCutoffShadow , _UseShadowThreshold);
				float Output_Alpha_Clip_Threshold_Shadow378 = lerpResult352;
				
				float dotResult601 = dot( (SAMPLE_TEXTURE2D( _TranslucencyMap, sampler_TranslucencyMap, UV__BaseMap_ST151 )).rgb , float3( 0.2126, 0.7152, 0.0722 ) );
				float3 Output_Translucency484 = ( ( ( dotResult601 / _TranslucencyFeather ) * saturate( _TranslucencyColor ) * _TranslucencyStrength ) * _TranslucencyMapEnable );
				

				float3 BaseColor = Output_Base_Color379;
				float3 Normal = Output_Normal377;
				float3 Specular = Output_Specular437;
				float Metallic = 0;
				float Smoothness = Output_Smoothness375;
				float Occlusion = Output_Occlusion425.x;
				float3 Emission = 0;
				float Alpha = Output_Alpha226;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold227;
					float AlphaClipThresholdShadow = Output_Alpha_Clip_Threshold_Shadow378;
				#endif
				float3 BakedGI = 0;
				float3 RefractionColor = 1;
				float RefractionIndex = 1;
				float3 Transmission = 1;
				float3 Translucency = Output_Translucency484;

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
				#endif

				#ifdef _CLEARCOAT
					float CoatMask = 0;
					float CoatSmoothness = 0;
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
				inputData.viewDirectionWS = ViewDirWS;
				inputData.shadowCoord = ShadowCoord;

				#if defined( ASE_DOUBLE_SIDED_FLIP ) || defined( ASE_DOUBLE_SIDED_MIRROR )
					NormalWS = IsFrontFace ? NormalWS : -NormalWS;
					#if defined( ASE_DOUBLE_SIDED_FLIP ) && _NORMAL_DROPOFF_TS
						Normal.xy = IsFrontFace ? Normal.xy : -Normal.xy;
					#endif
				#endif

				#ifdef _NORMALMAP
						#if _NORMAL_DROPOFF_TS
							inputData.normalWS = TransformTangentToWorld(Normal, half3x3(TangentWS, BitangentWS, NormalWS));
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

				#ifdef ASE_FOG
					inputData.fogCoord = InitializeInputDataFog(float4(inputData.positionWS, 1.0), input.fogFactorAndVertexLight.x);
				#endif
				#ifdef _ADDITIONAL_LIGHTS_VERTEX
					inputData.vertexLighting = input.fogFactorAndVertexLight.yzw;
				#endif
				#if ( UNITY_VERSION >= 60070000 )
					inputData.preExposureMultiplier = GetPreExposureMultiplier();
				#endif

				#if defined( ENABLE_TERRAIN_PERPIXEL_NORMAL )
					float3 SH = SampleSH(inputData.normalWS.xyz);
				#else
					float3 SH = input.lightmapUVOrVertexSH.xyz;
				#endif

				#if ( UNITY_VERSION >= 60070000 )
					GIParams giParams = (GIParams)0;
					#if defined(LIGHTMAP_ON)
						giParams.staticLightmapUV = input.lightmapUVOrVertexSH.xy;
					#else
						giParams.vertexSH = SH;
					#endif
					#if defined(DYNAMICLIGHTMAP_ON)
						giParams.dynamicLightmapUV = input.dynamicLightmapUV.xy;
					#endif
					#if defined(USE_APV_PROBE_OCCLUSION)
						giParams.vertexProbeOcclusion = input.probeOcclusion;
					#endif
					giParams.positionWS = inputData.positionWS;
					giParams.normalWS = inputData.normalWS;
					giParams.viewDirWS = inputData.viewDirectionWS;
					giParams.positionSS = input.positionCS.xy;
					giParams.isSurfaceTypeTransparent = isTransparent;
					InitializeBakedGI( giParams, inputData.bakedGI, inputData.shadowMask );
				#elif defined(_SCREEN_SPACE_IRRADIANCE) && ( UNITY_VERSION >= 60030000 )
					#if ( UNITY_VERSION >= 60060000 )
						inputData.bakedGI = SAMPLE_GI(_ScreenSpaceIrradiance, input.positionCS.xy, inputData.normalWS);
					#else
						inputData.bakedGI = SAMPLE_GI(_ScreenSpaceIrradiance, input.positionCS.xy);
					#endif
				#elif defined(DYNAMICLIGHTMAP_ON)
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVOrVertexSH.xy, input.dynamicLightmapUV.xy, SH, inputData.normalWS);
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVOrVertexSH.xy);
				#elif !defined(LIGHTMAP_ON) && (defined(PROBE_VOLUMES_L1) || defined(PROBE_VOLUMES_L2))
					inputData.bakedGI = SAMPLE_GI( SH, GetAbsolutePositionWS(inputData.positionWS),
						inputData.normalWS,
						inputData.viewDirectionWS,
						input.positionCS.xy,
						input.probeOcclusion,
						inputData.shadowMask );
				#else
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVOrVertexSH.xy, SH, inputData.normalWS);
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVOrVertexSH.xy);
				#endif

				#ifdef ASE_BAKEDGI
					inputData.bakedGI = BakedGI;
				#endif

				#if defined(DEBUG_DISPLAY)
					#if defined(DYNAMICLIGHTMAP_ON)
						inputData.dynamicLightmapUV = input.dynamicLightmapUV.xy;
					#endif
					#if defined(LIGHTMAP_ON)
						inputData.staticLightmapUV = input.lightmapUVOrVertexSH.xy;
					#else
						inputData.vertexSH = SH;
					#endif
					#if defined(USE_APV_PROBE_OCCLUSION)
						inputData.probeOcclusion = input.probeOcclusion;
					#endif
					SETUP_DEBUG_TEXTURE_DATA_NO_UV( inputData );
				#endif

				SurfaceData surfaceData;
				surfaceData.albedo              = BaseColor;
				surfaceData.metallic            = saturate(Metallic);
				surfaceData.specular            = Specular;
				surfaceData.smoothness          = saturate(Smoothness),
				surfaceData.occlusion           = Occlusion,
				surfaceData.emission            = Emission,
				surfaceData.alpha               = saturate(Alpha);
				surfaceData.normalTS            = Normal;
				surfaceData.clearCoatMask       = 0;
				surfaceData.clearCoatSmoothness = 1;

				#ifdef _CLEARCOAT
					surfaceData.clearCoatMask       = saturate(CoatMask);
					surfaceData.clearCoatSmoothness = saturate(CoatSmoothness);
				#endif

				#if defined(_DBUFFER)
					ApplyDecalToSurfaceData(input.positionCS, surfaceData, inputData);
				#endif

				#ifdef ASE_LIGHTING_SIMPLE
					ASE_LIGHT_ACCUM4 color = UniversalFragmentBlinnPhong( inputData, surfaceData);
				#else
					ASE_LIGHT_ACCUM4 color = UniversalFragmentPBR( inputData, surfaceData);
				#endif

				#ifdef ASE_TRANSMISSION
				{
					float shadow = _TransmissionShadow;

					#define SUM_LIGHT_TRANSMISSION(Light)\
						float3 atten = Light.color * Light.distanceAttenuation;\
						atten = lerp( atten, atten * Light.shadowAttenuation, shadow );\
						half3 transmission = max( 0, -dot( inputData.normalWS, Light.direction ) ) * atten * Transmission;\
						color.rgb += BaseColor * transmission;

					SUM_LIGHT_TRANSMISSION( GetMainLight( inputData.shadowCoord ) );

					#if defined(_ADDITIONAL_LIGHTS)
						uint meshRenderingLayers = GetMeshRenderingLayer();
						uint pixelLightCount = GetAdditionalLightsCount();
						#if USE_CLUSTER_LIGHT_LOOP
							[loop] for (uint lightIndex = 0; lightIndex < min(URP_FP_DIRECTIONAL_LIGHTS_COUNT, MAX_VISIBLE_LIGHTS); lightIndex++)
							{
								CLUSTER_LIGHT_LOOP_SUBTRACTIVE_LIGHT_CHECK

								Light light = GetAdditionalLight(lightIndex, inputData.positionWS, inputData.shadowMask);
								#ifdef _LIGHT_LAYERS
								if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
								#endif
								{
									SUM_LIGHT_TRANSMISSION( light );
								}
							}
						#endif
						LIGHT_LOOP_BEGIN( pixelLightCount )
							Light light = GetAdditionalLight(lightIndex, inputData.positionWS, inputData.shadowMask);
							#ifdef _LIGHT_LAYERS
							if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
							#endif
							{
								SUM_LIGHT_TRANSMISSION( light );
							}
						LIGHT_LOOP_END
					#endif
				}
				#endif

				#ifdef ASE_TRANSLUCENCY
				{
					float shadow = _ASETranslucencyShadow;
					float normal = _ASETranslucencyNormalDistortion;
					float scattering = _ASETranslucencyScattering;
					float direct = _ASETranslucencyDirect;
					float ambient = _ASETranslucencyAmbient;
					float strength = _ASETranslucencyStrength;

					#define SUM_LIGHT_TRANSLUCENCY(Light)\
						float3 atten = Light.color * Light.distanceAttenuation;\
						atten = lerp( atten, atten * Light.shadowAttenuation, shadow );\
						half3 lightDir = Light.direction + inputData.normalWS * normal;\
						half VdotL = pow( saturate( dot( inputData.viewDirectionWS, -lightDir ) ), scattering );\
						half3 translucency = atten * ( VdotL * direct + inputData.bakedGI * ambient ) * Translucency;\
						color.rgb += BaseColor * translucency * strength;

					SUM_LIGHT_TRANSLUCENCY( GetMainLight( inputData.shadowCoord ) );

					#if defined(_ADDITIONAL_LIGHTS)
						uint meshRenderingLayers = GetMeshRenderingLayer();
						uint pixelLightCount = GetAdditionalLightsCount();
						#if USE_CLUSTER_LIGHT_LOOP
							[loop] for (uint lightIndex = 0; lightIndex < min(URP_FP_DIRECTIONAL_LIGHTS_COUNT, MAX_VISIBLE_LIGHTS); lightIndex++)
							{
								CLUSTER_LIGHT_LOOP_SUBTRACTIVE_LIGHT_CHECK

								Light light = GetAdditionalLight(lightIndex, inputData.positionWS, inputData.shadowMask);
								#ifdef _LIGHT_LAYERS
								if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
								#endif
								{
									SUM_LIGHT_TRANSLUCENCY( light );
								}
							}
						#endif
						LIGHT_LOOP_BEGIN( pixelLightCount )
							Light light = GetAdditionalLight(lightIndex, inputData.positionWS, inputData.shadowMask);
							#ifdef _LIGHT_LAYERS
							if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
							#endif
							{
								SUM_LIGHT_TRANSLUCENCY( light );
							}
						LIGHT_LOOP_END
					#endif
				}
				#endif

				#ifdef ASE_REFRACTION
					float4 projScreenPos = ScreenPos / ScreenPos.w;
					float3 refractionOffset = ( RefractionIndex - 1.0 ) * mul( UNITY_MATRIX_V, float4( NormalWS,0 ) ).xyz * ( 1.0 - dot( NormalWS, ViewDirWS ) );
					projScreenPos.xy += refractionOffset.xy;
					float3 refraction = SHADERGRAPH_SAMPLE_SCENE_COLOR( projScreenPos.xy ) * RefractionColor;
					#if ( UNITY_VERSION >= 60070000 )
						// @diogo: the opaque texture is already pre-exposed, and color is exposed again below
						refraction *= GetInvPreExposureMultiplier();
					#endif
					#if defined( _ALPHAPREMULTIPLY_ON )
						// @diogo: HDRP-style composite: diffuse is already alpha-weighted by the BRDF, specular stays unscaled
						color.rgb = refraction * ( 1 - color.a ) + color.rgb;
					#else
						color.rgb = lerp( refraction, color.rgb, color.a );
					#endif
					color.a = 1;
				#endif

				#ifdef ASE_FINAL_COLOR_ALPHA_MULTIPLY
					color.rgb *= color.a;
				#endif

				#ifdef ASE_FOG
					#ifdef TERRAIN_SPLAT_ADDPASS
						color.rgb = MixFogColor(color.rgb, half3(0,0,0), inputData.fogCoord);
					#else
						color.rgb = MixFog(color.rgb, inputData.fogCoord);
					#endif
				#endif
				#if ( UNITY_VERSION >= 60070000 )
					color.rgb = ClampExposed(inputData.preExposureMultiplier * color.rgb);
				#endif
				#if ( UNITY_VERSION >= 60070000 ) && defined( _SURFACE_TYPE_TRANSPARENT ) && defined( _TRANSPARENT_RECEIVE_FOG )
					#if defined( _ALPHAPREMULTIPLY_ON )
						color.rgb = MixVolumetricFog( color.rgb, color.a, ASE_BLEND_MODE, true, input.positionCS );
					#else
						color.rgb = MixVolumetricFog( color.rgb, color.a, ASE_BLEND_MODE, false, input.positionCS );
					#endif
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
					return half4( color.rgb, color.a );
				#else
					return half4( color.rgb, OutputAlpha( color.a, isTransparent ) );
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

			#define ASE_GEOMETRY
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile_instancing
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define _ALPHATEST_ON
			#define ASE_TRANSLUCENCY 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma multi_compile _ _CASTING_PUNCTUAL_LIGHT_SHADOW // @diogo: removed _vertex for POM node

			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SHADERPASS SHADERPASS_SHADOWCASTER

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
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
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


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
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BaseMap_ST;
			float4 _DetailAlbedoMap_ST;
			float4 _SpecColor;
			float3 _BaseColor;
			float3 _TranslucencyColor;
			float _UseShadowThreshold;
			float _AlphaCutoffShadow;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _SpecularStrength;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _TranslucencyFeather;
			float _ASETranslucencyAmbient;
			float _DetailNormalMapScale;
			float _TranslucencyStrength;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _Cull;
			float _ASETranslucencyShadow;
			float _ASETranslucencyStrength;
			float _ASETranslucencyNormalDistortion;
			float _ASETranslucencyScattering;
			float _ASETranslucencyDirect;
			float _DoubleSidedNormalMode;
			float _TranslucencyMapEnable;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);


			float3 _LightDirection;
			float3 _LightPosition;

			
			PackedVaryings VertexFunction( Attributes input )
			{
				PackedVaryings output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO( output );

				#if defined( ASE_TERRAIN )
					input.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#endif

				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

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
				float3 normalWS = TransformObjectToWorldDir(input.normalOS);

				#if _CASTING_PUNCTUAL_LIGHT_SHADOW
					float3 lightDirectionWS = normalize(_LightPosition - positionWS);
				#else
					float3 lightDirectionWS = _LightDirection;
				#endif

				float4 positionCS = ASE_ADJUST_CLIP_POSITION( TransformWorldToHClip(ApplyShadowBias(positionWS, normalWS, lightDirectionWS)) );

				//code for UNITY_REVERSED_Z is moved into Shadows.hlsl from 6000.0.22 and or higher
				positionCS = ApplyShadowClamping(positionCS);

				output.positionCS = positionCS;
				output.positionWS = positionWS;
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
				float4 ase_texcoord3 : TEXCOORD3;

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
				#if defined( ASE_TERRAIN )
					output.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#else
					output.tangentOS = input.tangentOS;
				#endif
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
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
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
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

			half4 frag(	PackedVaryings input
						#if defined( ASE_WRITE_DEPTH )
						,out float outputDepth : ASE_SV_DEPTH
						#endif
						 ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID( input );
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				#if defined( _SURFACE_TYPE_TRANSPARENT )
					const bool isTransparent = true;
				#else
					const bool isTransparent = false;
				#endif

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					#if ( UNITY_VERSION >= 60070000 )
						float4 shadowCoord = TransformWorldToShadowCoord( input.positionWS, isTransparent );
					#else
						float4 shadowCoord = TransformWorldToShadowCoord(input.positionWS);
					#endif
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( input.positionWS );
				float4 ShadowCoord = shadowCoord;
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );

				float2 switchByIndex595 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex595 = input.ase_texcoord1.xy;
						break;
					}
					case 1:
					{
						switchByIndex595 = input.ase_texcoord1.zw;
						break;
					}
					case 2:
					{
						switchByIndex595 = input.ase_texcoord2.xy;
						break;
					}
					case 3:
					{
						switchByIndex595 = input.ase_texcoord2.zw;
						break;
					}
					default:
					switchByIndex595 = input.ase_texcoord1.xy;
					break;
				}
				float2 appendResult141 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult144 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST151 = ( ( switchByIndex595 * appendResult141 ) + appendResult144 );
				float4 alphaSplitRGBA157 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float staticSwitch167 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch167 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72998 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult152 = dot( normalizeResult79_g72998 , ase_viewDirSafeWS );
					float temp_output_158_0 = ( 1.0 - abs( dotResult152 ) );
					staticSwitch167 = ( 1.0 - ( temp_output_158_0 * temp_output_158_0 ) );
				}
				#endif
				float lerpResult173 = lerp( 1.0 , staticSwitch167 , _EnableClipGlancingAngle);
				float lerpResult192 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA157.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA157.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult173 ) , _AlphaClip);
				float Output_Alpha226 = lerpResult192;
				
				float Output_Alpha_Clip_Threshold227 = _Cutoff;
				
				float lerpResult352 = lerp( max( _Cutoff, 0.001 ) , _AlphaCutoffShadow , _UseShadowThreshold);
				float Output_Alpha_Clip_Threshold_Shadow378 = lerpResult352;
				

				float Alpha = Output_Alpha226;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold227;
					float AlphaClipThresholdShadow = Output_Alpha_Clip_Threshold_Shadow378;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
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

			#define ASE_GEOMETRY
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile_instancing
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define _ALPHATEST_ON
			#define ASE_TRANSLUCENCY 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SHADERPASS SHADERPASS_DEPTHONLY

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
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
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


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
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BaseMap_ST;
			float4 _DetailAlbedoMap_ST;
			float4 _SpecColor;
			float3 _BaseColor;
			float3 _TranslucencyColor;
			float _UseShadowThreshold;
			float _AlphaCutoffShadow;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _SpecularStrength;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _TranslucencyFeather;
			float _ASETranslucencyAmbient;
			float _DetailNormalMapScale;
			float _TranslucencyStrength;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _Cull;
			float _ASETranslucencyShadow;
			float _ASETranslucencyStrength;
			float _ASETranslucencyNormalDistortion;
			float _ASETranslucencyScattering;
			float _ASETranslucencyDirect;
			float _DoubleSidedNormalMode;
			float _TranslucencyMapEnable;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);


			
			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				#if defined( ASE_TERRAIN )
					input.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#endif

				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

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

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				output.positionWS = vertexInput.positionWS;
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
				float4 ase_texcoord3 : TEXCOORD3;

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
				#if defined( ASE_TERRAIN )
					output.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#else
					output.tangentOS = input.tangentOS;
				#endif
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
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
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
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

			half4 frag(	PackedVaryings input
						#if defined( ASE_WRITE_DEPTH )
						,out float outputDepth : ASE_SV_DEPTH
						#endif
						 ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				#if defined( _SURFACE_TYPE_TRANSPARENT )
					const bool isTransparent = true;
				#else
					const bool isTransparent = false;
				#endif

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					#if ( UNITY_VERSION >= 60070000 )
						float4 shadowCoord = TransformWorldToShadowCoord( input.positionWS, isTransparent );
					#else
						float4 shadowCoord = TransformWorldToShadowCoord(input.positionWS);
					#endif
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( input.positionWS );
				float4 ShadowCoord = shadowCoord;
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );

				float2 switchByIndex595 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex595 = input.ase_texcoord1.xy;
						break;
					}
					case 1:
					{
						switchByIndex595 = input.ase_texcoord1.zw;
						break;
					}
					case 2:
					{
						switchByIndex595 = input.ase_texcoord2.xy;
						break;
					}
					case 3:
					{
						switchByIndex595 = input.ase_texcoord2.zw;
						break;
					}
					default:
					switchByIndex595 = input.ase_texcoord1.xy;
					break;
				}
				float2 appendResult141 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult144 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST151 = ( ( switchByIndex595 * appendResult141 ) + appendResult144 );
				float4 alphaSplitRGBA157 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float staticSwitch167 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch167 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72998 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult152 = dot( normalizeResult79_g72998 , ase_viewDirSafeWS );
					float temp_output_158_0 = ( 1.0 - abs( dotResult152 ) );
					staticSwitch167 = ( 1.0 - ( temp_output_158_0 * temp_output_158_0 ) );
				}
				#endif
				float lerpResult173 = lerp( 1.0 , staticSwitch167 , _EnableClipGlancingAngle);
				float lerpResult192 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA157.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA157.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult173 ) , _AlphaClip);
				float Output_Alpha226 = lerpResult192;
				
				float Output_Alpha_Clip_Threshold227 = _Cutoff;
				

				float Alpha = Output_Alpha226;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold227;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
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
			
			Name "Meta"
			Tags { "LightMode"="Meta" }

			Cull Off

			HLSLPROGRAM
			#define ASE_GEOMETRY
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define _ALPHATEST_ON
			#define ASE_TRANSLUCENCY 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#ifdef UNITY_COLORSPACE_GAMMA//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(2.0, 2.0, 2.0, 2.0)//ASE Color Space Def
			#else // Linear values//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(4.59479380, 4.59479380, 4.59479380, 2.0)//ASE Color Space Def
			#endif//ASE Color Space Def
			#define ASE_USING_SAMPLING_MACROS 1

			#pragma shader_feature EDITOR_VISUALIZATION

			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SHADERPASS SHADERPASS_META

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
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/MetaInput.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				float4 texcoord1 : TEXCOORD1;
				float4 texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				#ifdef EDITOR_VISUALIZATION
					float4 VizUV : TEXCOORD1;
					float4 LightCoord : TEXCOORD2;
				#endif
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BaseMap_ST;
			float4 _DetailAlbedoMap_ST;
			float4 _SpecColor;
			float3 _BaseColor;
			float3 _TranslucencyColor;
			float _UseShadowThreshold;
			float _AlphaCutoffShadow;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _SpecularStrength;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _TranslucencyFeather;
			float _ASETranslucencyAmbient;
			float _DetailNormalMapScale;
			float _TranslucencyStrength;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _Cull;
			float _ASETranslucencyShadow;
			float _ASETranslucencyStrength;
			float _ASETranslucencyNormalDistortion;
			float _ASETranslucencyScattering;
			float _ASETranslucencyDirect;
			float _DoubleSidedNormalMode;
			float _TranslucencyMapEnable;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);
			TEXTURE2D(_MetallicGlossMap);
			TEXTURE2D(_DetailAlbedoMap);
			TEXTURE2D(_DetailMask);
			SAMPLER(sampler_DetailMask);


			float3 ASEDiffuseAndSpecularFromMetallic( float3 baseColor, float metallic, out float3 specularColor, out float oneMinusReflectivity )
			{
				const float dielectricF0 = 0.04;
				specularColor = lerp( dielectricF0.xxx, baseColor, metallic );
				oneMinusReflectivity = ( 1.0 - dielectricF0 ) * ( 1.0 - metallic );
				return baseColor * oneMinusReflectivity;
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				#if defined( ASE_TERRAIN )
					input.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#endif

				output.ase_texcoord3.xy = input.texcoord.xy;
				output.ase_texcoord3.zw = input.texcoord1.xy;
				output.ase_texcoord4.xy = input.texcoord2.xy;
				output.ase_texcoord4.zw = input.ase_texcoord3.xy;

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

				#ifdef EDITOR_VISUALIZATION
					float2 VizUV = 0;
					float4 LightCoord = 0;
					UnityEditorVizData(input.positionOS.xyz, input.texcoord.xy, input.texcoord1.xy, input.texcoord2.xy, VizUV, LightCoord);
					output.VizUV = float4(VizUV, 0, 0);
					output.LightCoord = LightCoord;
				#endif

				output.positionCS = MetaVertexPosition( input.positionOS, input.texcoord1.xy, input.texcoord1.xy, unity_LightmapST, unity_DynamicLightmapST );
				output.positionWS = TransformObjectToWorld( input.positionOS.xyz );
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				float4 texcoord1 : TEXCOORD1;
				float4 texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;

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
				#if defined( ASE_TERRAIN )
					output.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#else
					output.tangentOS = input.tangentOS;
				#endif
				output.texcoord = input.texcoord;
				output.texcoord1 = input.texcoord1;
				output.texcoord2 = input.texcoord2;
				output.texcoord = input.texcoord;
				output.ase_texcoord3 = input.ase_texcoord3;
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
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.texcoord1 = patch[0].texcoord1 * bary.x + patch[1].texcoord1 * bary.y + patch[2].texcoord1 * bary.z;
				output.texcoord2 = patch[0].texcoord2 * bary.x + patch[1].texcoord2 * bary.y + patch[2].texcoord2 * bary.z;
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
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

			half4 frag(PackedVaryings input  ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				#if defined( _SURFACE_TYPE_TRANSPARENT )
					const bool isTransparent = true;
				#else
					const bool isTransparent = false;
				#endif

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					#if ( UNITY_VERSION >= 60070000 )
						float4 shadowCoord = TransformWorldToShadowCoord( input.positionWS, isTransparent );
					#else
						float4 shadowCoord = TransformWorldToShadowCoord(input.positionWS);
					#endif
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( input.positionWS );
				float4 ShadowCoord = shadowCoord;

				float2 switchByIndex595 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex595 = input.ase_texcoord3.xy;
						break;
					}
					case 1:
					{
						switchByIndex595 = input.ase_texcoord3.zw;
						break;
					}
					case 2:
					{
						switchByIndex595 = input.ase_texcoord4.xy;
						break;
					}
					case 3:
					{
						switchByIndex595 = input.ase_texcoord4.zw;
						break;
					}
					default:
					switchByIndex595 = input.ase_texcoord3.xy;
					break;
				}
				float2 appendResult141 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult144 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST151 = ( ( switchByIndex595 * appendResult141 ) + appendResult144 );
				float4 alphaSplitRGBA157 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float4 alphaSplitRGBA343 = SAMPLE_TEXTURE2D( _MetallicGlossMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float3 Output_Metallic376 = ( _Metallic * alphaSplitRGBA343.xyz );
				float3 specularColor600 = (0).xxx;
				float oneMinusReflectivity600 = 0;
				float3 diffuseColor600 = ASEDiffuseAndSpecularFromMetallic( ( alphaSplitRGBA157.xyz * _BaseColor * _Brightness ), Output_Metallic376.x, specularColor600, oneMinusReflectivity600 );
				float2 switchByIndex596 = ( float2 )0;
				switch( (int)_UVDetail )
				{
					case 0:
					{
						switchByIndex596 = input.ase_texcoord3.xy;
						break;
					}
					case 1:
					{
						switchByIndex596 = input.ase_texcoord3.zw;
						break;
					}
					case 2:
					{
						switchByIndex596 = input.ase_texcoord4.xy;
						break;
					}
					case 3:
					{
						switchByIndex596 = input.ase_texcoord4.zw;
						break;
					}
					default:
					{
						switchByIndex596 = input.ase_texcoord3.xy;
						break;
					}
				}
				float2 appendResult413 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult414 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST415 = ( ( switchByIndex596 * appendResult413 ) + appendResult414 );
				float3 DetailMap591 = (SAMPLE_TEXTURE2D( _DetailAlbedoMap, sampler_BaseMap, UV__DetailAlbedoMap_ST415 )).rgb;
				float3 lerpResult332 = lerp( DetailMap591 , ( DetailMap591 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A590 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST415 ).a;
				float3 lerpResult350 = lerp( diffuseColor600 , ( diffuseColor600 * lerp( float3( 1.0 , 1.0 , 1.0 ) , lerpResult332 , DetailMask_A590 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color379 = lerpResult350;
				
				float staticSwitch167 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch167 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72998 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult152 = dot( normalizeResult79_g72998 , ase_viewDirSafeWS );
					float temp_output_158_0 = ( 1.0 - abs( dotResult152 ) );
					staticSwitch167 = ( 1.0 - ( temp_output_158_0 * temp_output_158_0 ) );
				}
				#endif
				float lerpResult173 = lerp( 1.0 , staticSwitch167 , _EnableClipGlancingAngle);
				float lerpResult192 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA157.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA157.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult173 ) , _AlphaClip);
				float Output_Alpha226 = lerpResult192;
				
				float Output_Alpha_Clip_Threshold227 = _Cutoff;
				

				float3 BaseColor = Output_Base_Color379;
				float3 Emission = 0;
				float Alpha = Output_Alpha226;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold227;
				#endif

				#if defined( _ALPHATEST_ON )
					AlphaDiscard( Alpha, AlphaClipThreshold );
				#endif

				MetaInput metaInput = (MetaInput)0;
				metaInput.Albedo = BaseColor;
				metaInput.Emission = Emission;
				#ifdef EDITOR_VISUALIZATION
					metaInput.VizUV = input.VizUV.xy;
					metaInput.LightCoord = input.LightCoord;
				#endif

				return UnityMetaFragment(metaInput);
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "Universal2D"
			Tags { "LightMode"="Universal2D" }

			Blend One Zero, One Zero
			ZWrite On
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define _ALPHATEST_ON
			#define ASE_TRANSLUCENCY 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#ifdef UNITY_COLORSPACE_GAMMA//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(2.0, 2.0, 2.0, 2.0)//ASE Color Space Def
			#else // Linear values//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(4.59479380, 4.59479380, 4.59479380, 2.0)//ASE Color Space Def
			#endif//ASE Color Space Def
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SHADERPASS SHADERPASS_2D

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
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BaseMap_ST;
			float4 _DetailAlbedoMap_ST;
			float4 _SpecColor;
			float3 _BaseColor;
			float3 _TranslucencyColor;
			float _UseShadowThreshold;
			float _AlphaCutoffShadow;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _SpecularStrength;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _TranslucencyFeather;
			float _ASETranslucencyAmbient;
			float _DetailNormalMapScale;
			float _TranslucencyStrength;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _Cull;
			float _ASETranslucencyShadow;
			float _ASETranslucencyStrength;
			float _ASETranslucencyNormalDistortion;
			float _ASETranslucencyScattering;
			float _ASETranslucencyDirect;
			float _DoubleSidedNormalMode;
			float _TranslucencyMapEnable;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);
			TEXTURE2D(_MetallicGlossMap);
			TEXTURE2D(_DetailAlbedoMap);
			TEXTURE2D(_DetailMask);
			SAMPLER(sampler_DetailMask);


			float3 ASEDiffuseAndSpecularFromMetallic( float3 baseColor, float metallic, out float3 specularColor, out float oneMinusReflectivity )
			{
				const float dielectricF0 = 0.04;
				specularColor = lerp( dielectricF0.xxx, baseColor, metallic );
				oneMinusReflectivity = ( 1.0 - dielectricF0 ) * ( 1.0 - metallic );
				return baseColor * oneMinusReflectivity;
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID( input );
				UNITY_TRANSFER_INSTANCE_ID( input, output );
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO( output );

				#if defined( ASE_TERRAIN )
					input.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#endif

				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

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

				output.positionCS = vertexInput.positionCS;
				output.positionWS = vertexInput.positionWS;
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
				float4 ase_texcoord3 : TEXCOORD3;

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
				#if defined( ASE_TERRAIN )
					output.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#else
					output.tangentOS = input.tangentOS;
				#endif
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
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
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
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

			half4 frag(PackedVaryings input  ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID( input );
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				#if defined( _SURFACE_TYPE_TRANSPARENT )
					const bool isTransparent = true;
				#else
					const bool isTransparent = false;
				#endif

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					#if ( UNITY_VERSION >= 60070000 )
						float4 shadowCoord = TransformWorldToShadowCoord( input.positionWS, isTransparent );
					#else
						float4 shadowCoord = TransformWorldToShadowCoord(input.positionWS);
					#endif
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( input.positionWS );
				float4 ShadowCoord = shadowCoord;

				float2 switchByIndex595 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex595 = input.ase_texcoord1.xy;
						break;
					}
					case 1:
					{
						switchByIndex595 = input.ase_texcoord1.zw;
						break;
					}
					case 2:
					{
						switchByIndex595 = input.ase_texcoord2.xy;
						break;
					}
					case 3:
					{
						switchByIndex595 = input.ase_texcoord2.zw;
						break;
					}
					default:
					switchByIndex595 = input.ase_texcoord1.xy;
					break;
				}
				float2 appendResult141 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult144 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST151 = ( ( switchByIndex595 * appendResult141 ) + appendResult144 );
				float4 alphaSplitRGBA157 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float4 alphaSplitRGBA343 = SAMPLE_TEXTURE2D( _MetallicGlossMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float3 Output_Metallic376 = ( _Metallic * alphaSplitRGBA343.xyz );
				float3 specularColor600 = (0).xxx;
				float oneMinusReflectivity600 = 0;
				float3 diffuseColor600 = ASEDiffuseAndSpecularFromMetallic( ( alphaSplitRGBA157.xyz * _BaseColor * _Brightness ), Output_Metallic376.x, specularColor600, oneMinusReflectivity600 );
				float2 switchByIndex596 = ( float2 )0;
				switch( (int)_UVDetail )
				{
					case 0:
					{
						switchByIndex596 = input.ase_texcoord1.xy;
						break;
					}
					case 1:
					{
						switchByIndex596 = input.ase_texcoord1.zw;
						break;
					}
					case 2:
					{
						switchByIndex596 = input.ase_texcoord2.xy;
						break;
					}
					case 3:
					{
						switchByIndex596 = input.ase_texcoord2.zw;
						break;
					}
					default:
					{
						switchByIndex596 = input.ase_texcoord1.xy;
						break;
					}
				}
				float2 appendResult413 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult414 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST415 = ( ( switchByIndex596 * appendResult413 ) + appendResult414 );
				float3 DetailMap591 = (SAMPLE_TEXTURE2D( _DetailAlbedoMap, sampler_BaseMap, UV__DetailAlbedoMap_ST415 )).rgb;
				float3 lerpResult332 = lerp( DetailMap591 , ( DetailMap591 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A590 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST415 ).a;
				float3 lerpResult350 = lerp( diffuseColor600 , ( diffuseColor600 * lerp( float3( 1.0 , 1.0 , 1.0 ) , lerpResult332 , DetailMask_A590 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color379 = lerpResult350;
				
				float staticSwitch167 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch167 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72998 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult152 = dot( normalizeResult79_g72998 , ase_viewDirSafeWS );
					float temp_output_158_0 = ( 1.0 - abs( dotResult152 ) );
					staticSwitch167 = ( 1.0 - ( temp_output_158_0 * temp_output_158_0 ) );
				}
				#endif
				float lerpResult173 = lerp( 1.0 , staticSwitch167 , _EnableClipGlancingAngle);
				float lerpResult192 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA157.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA157.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult173 ) , _AlphaClip);
				float Output_Alpha226 = lerpResult192;
				
				float Output_Alpha_Clip_Threshold227 = _Cutoff;
				

				float3 BaseColor = Output_Base_Color379;
				float Alpha = Output_Alpha226;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold227;
				#endif

				half4 color = half4(BaseColor, Alpha );

				#if defined( _ALPHATEST_ON )
					AlphaDiscard( Alpha, AlphaClipThreshold );
				#endif

				#if defined( _ALPHAPREMULTIPLY_ON )
					color.rgb *= color.a;
				#endif

				return color;
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "DepthNormals"
			Tags { "LightMode"="DepthNormalsOnly" }

			ZWrite On
			Blend One Zero
			ZTest LEqual
			ZWrite On

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma shader_feature_local_fragment _SCREENSPACEREFLECTIONS_OFF
			#pragma shader_feature_local_fragment _SCREENSPACEREFLECTIONSCONTRIBUTETRANSPARENT_OFF
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile_instancing
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define _ALPHATEST_ON
			#define ASE_TRANSLUCENCY 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#if !defined(ASE_NEED_CULLFACE)
			#define ASE_NEED_CULLFACE 1
			#endif //ASE_NEED_CULLFACE
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#if ( UNITY_VERSION >= 60060000 )
				#pragma multi_compile _ _WRITE_SMOOTHNESS
				#pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
			#endif

			#define SHADERPASS SHADERPASS_DEPTHNORMALSONLY
			//#define SHADERPASS SHADERPASS_DEPTHNORMALS

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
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
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if ( UNITY_VERSION >= 60070000 )
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/PackNormalsTexture.hlsl"
			#endif

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if defined( UNITY_INSTANCING_ENABLED ) && defined( ASE_INSTANCED_TERRAIN ) && ( defined(_TERRAIN_INSTANCED_PERPIXEL_NORMAL) || defined(_INSTANCEDTERRAINNORMALS_PIXEL) )
				#define ENABLE_TERRAIN_PERPIXEL_NORMAL
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_VFACE
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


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
				half4 texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				half3 normalWS : TEXCOORD1;
				float4 tangentWS : TEXCOORD2; // holds terrainUV ifdef ENABLE_TERRAIN_PERPIXEL_NORMAL
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
				#if defined( SHADER_STAGE_FRAGMENT ) && defined( ASE_NEED_CULLFACE )
					uint cullFace : SV_IsFrontFace;
				#endif
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BaseMap_ST;
			float4 _DetailAlbedoMap_ST;
			float4 _SpecColor;
			float3 _BaseColor;
			float3 _TranslucencyColor;
			float _UseShadowThreshold;
			float _AlphaCutoffShadow;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _SpecularStrength;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _TranslucencyFeather;
			float _ASETranslucencyAmbient;
			float _DetailNormalMapScale;
			float _TranslucencyStrength;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _Cull;
			float _ASETranslucencyShadow;
			float _ASETranslucencyStrength;
			float _ASETranslucencyNormalDistortion;
			float _ASETranslucencyScattering;
			float _ASETranslucencyDirect;
			float _DoubleSidedNormalMode;
			float _TranslucencyMapEnable;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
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

			TEXTURE2D(_BumpMap);
			SAMPLER(sampler_BumpMap);
			TEXTURE2D(_DetailNormalMap);
			SAMPLER(sampler_DetailNormalMap);
			TEXTURE2D(_DetailMask);
			SAMPLER(sampler_DetailMask);
			TEXTURE2D(_SpecGlossMap);
			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);


			
			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				#if defined( ASE_TERRAIN )
					input.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#endif

				output.ase_texcoord3.xy = input.texcoord.xy;
				output.ase_texcoord3.zw = input.ase_texcoord1.xy;
				output.ase_texcoord4.xy = input.ase_texcoord2.xy;
				output.ase_texcoord4.zw = input.ase_texcoord3.xy;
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
				output.positionWS = vertexInput.positionWS;
				output.normalWS = normalInput.normalWS;
				output.tangentWS = float4( normalInput.tangentWS, ( input.tangentOS.w > 0.0 ? 1.0 : -1.0 ) * GetOddNegativeScale() );

				#if defined( ENABLE_TERRAIN_PERPIXEL_NORMAL )
					output.tangentWS.zw = input.texcoord.xy;
					output.tangentWS.xy = input.texcoord.xy * unity_LightmapST.xy + unity_LightmapST.zw;
				#endif
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;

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
				#if defined( ASE_TERRAIN )
					output.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#else
					output.tangentOS = input.tangentOS;
				#endif
				output.texcoord = input.texcoord;
				output.texcoord = input.texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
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
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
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

			void frag(	PackedVaryings input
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

				#if defined( _SURFACE_TYPE_TRANSPARENT )
					const bool isTransparent = true;
				#else
					const bool isTransparent = false;
				#endif

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					#if ( UNITY_VERSION >= 60070000 )
						float4 shadowCoord = TransformWorldToShadowCoord( input.positionWS, isTransparent );
					#else
						float4 shadowCoord = TransformWorldToShadowCoord(input.positionWS);
					#endif
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				// @diogo: mikktspace compliant
				float renormFactor = 1.0 / max( FLT_MIN, length( input.normalWS ) );

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( input.positionWS );
				float4 ShadowCoord = shadowCoord;
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );
				float3 TangentWS = input.tangentWS.xyz * renormFactor;
				float3 BitangentWS = cross( input.normalWS, input.tangentWS.xyz ) * input.tangentWS.w * renormFactor;
				float3 NormalWS = input.normalWS * renormFactor;

				#if defined( ENABLE_TERRAIN_PERPIXEL_NORMAL )
					float2 sampleCoords = (input.tangentWS.zw / _TerrainHeightmapRecipSize.zw + 0.5f) * _TerrainHeightmapRecipSize.xy;
					NormalWS = TransformObjectToWorldNormal(normalize(SAMPLE_TEXTURE2D(_TerrainNormalmapTexture, sampler_TerrainNormalmapTexture, sampleCoords).rgb * 2 - 1));
					TangentWS = -cross(GetObjectToWorldMatrix()._13_23_33, NormalWS);
					BitangentWS = cross(NormalWS, -TangentWS);
				#endif

				#if defined( SHADER_STAGE_FRAGMENT ) && defined( ASE_NEED_CULLFACE )
					float IsFrontFace = input.cullFace;
				#else
					float IsFrontFace = 1;
				#endif

				float2 switchByIndex595 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex595 = input.ase_texcoord3.xy;
						break;
					}
					case 1:
					{
						switchByIndex595 = input.ase_texcoord3.zw;
						break;
					}
					case 2:
					{
						switchByIndex595 = input.ase_texcoord4.xy;
						break;
					}
					case 3:
					{
						switchByIndex595 = input.ase_texcoord4.zw;
						break;
					}
					default:
					switchByIndex595 = input.ase_texcoord3.xy;
					break;
				}
				float2 appendResult141 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult144 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST151 = ( ( switchByIndex595 * appendResult141 ) + appendResult144 );
				float3 unpack340 = UnpackNormalScale( SAMPLE_TEXTURE2D( _BumpMap, sampler_BumpMap, UV__BaseMap_ST151 ), _BumpScale );
				unpack340.z = lerp( 1, unpack340.z, saturate(_BumpScale) );
				float2 switchByIndex596 = ( float2 )0;
				switch( (int)_UVDetail )
				{
					case 0:
					{
						switchByIndex596 = input.ase_texcoord3.xy;
						break;
					}
					case 1:
					{
						switchByIndex596 = input.ase_texcoord3.zw;
						break;
					}
					case 2:
					{
						switchByIndex596 = input.ase_texcoord4.xy;
						break;
					}
					case 3:
					{
						switchByIndex596 = input.ase_texcoord4.zw;
						break;
					}
					default:
					{
						switchByIndex596 = input.ase_texcoord3.xy;
						break;
					}
				}
				float2 appendResult413 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult414 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST415 = ( ( switchByIndex596 * appendResult413 ) + appendResult414 );
				float3 unpack345 = UnpackNormalScale( SAMPLE_TEXTURE2D( _DetailNormalMap, sampler_DetailNormalMap, UV__DetailAlbedoMap_ST415 ), _DetailNormalMapScale );
				unpack345.z = lerp( 1, unpack345.z, saturate(_DetailNormalMapScale) );
				float2 weightedBlendVar357 = float2( 0.5,0.5 );
				float3 weightedBlend357 = ( weightedBlendVar357.x*unpack340 + weightedBlendVar357.y*unpack345 );
				float DetailMask_A590 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST415 ).a;
				float3 lerpResult356 = lerp( unpack340 , weightedBlend357 , DetailMask_A590);
				float ENABLE_DETAIL338 = _DETAIL_MULX2;
				float3 lerpResult363 = lerp( unpack340 , lerpResult356 , ENABLE_DETAIL338);
				float3 _DoubleSidedConstantsNone3 = float3(1,1,1);
				float3 switchByIndex594 = ( float3 )0;
				switch( (int)_DoubleSidedNormalMode )
				{
					case 0:
					{
						switchByIndex594 = float3( -1, -1, -1 );
						break;
					}
					case 1:
					{
						switchByIndex594 = float3( 1, 1, -1 );
						break;
					}
					case 2:
					switchByIndex594 = _DoubleSidedConstantsNone3;
					break;
					default:
					switchByIndex594 = _DoubleSidedConstantsNone3;
					break;
				}
				float3 switchResult367 = (((IsFrontFace>0)?(lerpResult363):(( lerpResult363 * switchByIndex594 ))));
				float3 Output_Normal377 = switchResult367;
				
				float4 alphaSplitRGBA430 = SAMPLE_TEXTURE2D( _SpecGlossMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float Alpha_SpecGlossMap432 = alphaSplitRGBA430.w;
				float4 alphaSplitRGBA157 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float temp_output_157_1 = alphaSplitRGBA157.w;
				float Alpha_BaseColor347 = temp_output_157_1;
				float lerpResult372 = lerp( Alpha_SpecGlossMap432 , Alpha_BaseColor347 , _Smoothnesstexturechannel);
				float Output_Smoothness375 = saturate( ( lerpResult372 * _Glossiness ) );
				
				float staticSwitch167 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch167 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72998 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult152 = dot( normalizeResult79_g72998 , ase_viewDirSafeWS );
					float temp_output_158_0 = ( 1.0 - abs( dotResult152 ) );
					staticSwitch167 = ( 1.0 - ( temp_output_158_0 * temp_output_158_0 ) );
				}
				#endif
				float lerpResult173 = lerp( 1.0 , staticSwitch167 , _EnableClipGlancingAngle);
				float lerpResult192 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_157_1 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_157_1 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult173 ) , _AlphaClip);
				float Output_Alpha226 = lerpResult192;
				
				float Output_Alpha_Clip_Threshold227 = _Cutoff;
				

				float3 Normal = Output_Normal377;
				float Smoothness = Output_Smoothness375;
				float Alpha = Output_Alpha226;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold227;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
				#endif

				#if defined( _ALPHATEST_ON )
					AlphaDiscard( Alpha, AlphaClipThreshold );
				#endif

				#if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
				#endif

				#if ( UNITY_VERSION >= 60060000 ) && defined( _SCREENSPACEREFLECTIONSCONTRIBUTETRANSPARENT_OFF )
					discard;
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

				#if ( UNITY_VERSION >= 60060000 )
					#if defined(_WRITE_SMOOTHNESS) && !defined(_SCREENSPACEREFLECTIONS_OFF)
						outNormalWS.a = saturate( Smoothness );
					#endif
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
			
			Name "SceneSelectionPass"
			Tags { "LightMode"="SceneSelectionPass" }

			Cull Off
			AlphaToMask Off

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile_instancing
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define _ALPHATEST_ON
			#define ASE_TRANSLUCENCY 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SCENESELECTIONPASS 1

			#define ATTRIBUTES_NEED_NORMAL
			#define ATTRIBUTES_NEED_TANGENT
			#define SHADERPASS SHADERPASS_DEPTHONLY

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
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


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
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BaseMap_ST;
			float4 _DetailAlbedoMap_ST;
			float4 _SpecColor;
			float3 _BaseColor;
			float3 _TranslucencyColor;
			float _UseShadowThreshold;
			float _AlphaCutoffShadow;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _SpecularStrength;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _TranslucencyFeather;
			float _ASETranslucencyAmbient;
			float _DetailNormalMapScale;
			float _TranslucencyStrength;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _Cull;
			float _ASETranslucencyShadow;
			float _ASETranslucencyStrength;
			float _ASETranslucencyNormalDistortion;
			float _ASETranslucencyScattering;
			float _ASETranslucencyDirect;
			float _DoubleSidedNormalMode;
			float _TranslucencyMapEnable;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);


			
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

				#if defined( ASE_TERRAIN )
					input.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#endif

				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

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

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				output.positionWS = vertexInput.positionWS;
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
				float4 ase_texcoord3 : TEXCOORD3;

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
				#if defined( ASE_TERRAIN )
					output.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#else
					output.tangentOS = input.tangentOS;
				#endif
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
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
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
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

			half4 frag( PackedVaryings input
				#if defined( ASE_WRITE_DEPTH )
				,out float outputDepth : ASE_SV_DEPTH
				#endif
				 ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( PositionWS );
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );

				float2 switchByIndex595 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex595 = input.ase_texcoord1.xy;
						break;
					}
					case 1:
					{
						switchByIndex595 = input.ase_texcoord1.zw;
						break;
					}
					case 2:
					{
						switchByIndex595 = input.ase_texcoord2.xy;
						break;
					}
					case 3:
					{
						switchByIndex595 = input.ase_texcoord2.zw;
						break;
					}
					default:
					switchByIndex595 = input.ase_texcoord1.xy;
					break;
				}
				float2 appendResult141 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult144 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST151 = ( ( switchByIndex595 * appendResult141 ) + appendResult144 );
				float4 alphaSplitRGBA157 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float staticSwitch167 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch167 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72998 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult152 = dot( normalizeResult79_g72998 , ase_viewDirSafeWS );
					float temp_output_158_0 = ( 1.0 - abs( dotResult152 ) );
					staticSwitch167 = ( 1.0 - ( temp_output_158_0 * temp_output_158_0 ) );
				}
				#endif
				float lerpResult173 = lerp( 1.0 , staticSwitch167 , _EnableClipGlancingAngle);
				float lerpResult192 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA157.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA157.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult173 ) , _AlphaClip);
				float Output_Alpha226 = lerpResult192;
				
				float Output_Alpha_Clip_Threshold227 = _Cutoff;
				

				surfaceDescription.Alpha = Output_Alpha226;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					surfaceDescription.AlphaClipThreshold = Output_Alpha_Clip_Threshold227;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
				#endif

				#ifdef _ALPHATEST_ON
					clip(surfaceDescription.Alpha - surfaceDescription.AlphaClipThreshold);
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				return half4( _ObjectId, _PassValue, 1.0, 1.0 );
			}

			ENDHLSL
		}

		
		Pass
		{
			
			Name "ScenePickingPass"
			Tags { "LightMode"="Picking" }

			AlphaToMask Off

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile_instancing
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define _ALPHATEST_ON
			#define ASE_TRANSLUCENCY 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

		    #define SCENEPICKINGPASS 1

			#define ATTRIBUTES_NEED_NORMAL
			#define ATTRIBUTES_NEED_TANGENT
			#define SHADERPASS SHADERPASS_DEPTHONLY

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
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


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
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BaseMap_ST;
			float4 _DetailAlbedoMap_ST;
			float4 _SpecColor;
			float3 _BaseColor;
			float3 _TranslucencyColor;
			float _UseShadowThreshold;
			float _AlphaCutoffShadow;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _SpecularStrength;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _TranslucencyFeather;
			float _ASETranslucencyAmbient;
			float _DetailNormalMapScale;
			float _TranslucencyStrength;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _Cull;
			float _ASETranslucencyShadow;
			float _ASETranslucencyStrength;
			float _ASETranslucencyNormalDistortion;
			float _ASETranslucencyScattering;
			float _ASETranslucencyDirect;
			float _DoubleSidedNormalMode;
			float _TranslucencyMapEnable;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);


			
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

				#if defined( ASE_TERRAIN )
					input.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#endif

				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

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

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				output.positionWS = vertexInput.positionWS;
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
				float4 ase_texcoord3 : TEXCOORD3;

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
				#if defined( ASE_TERRAIN )
					output.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#else
					output.tangentOS = input.tangentOS;
				#endif
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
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
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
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

			half4 frag( PackedVaryings input
				#if defined( ASE_WRITE_DEPTH )
				,out float outputDepth : ASE_SV_DEPTH
				#endif
				 ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( PositionWS );
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );

				float2 switchByIndex595 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex595 = input.ase_texcoord1.xy;
						break;
					}
					case 1:
					{
						switchByIndex595 = input.ase_texcoord1.zw;
						break;
					}
					case 2:
					{
						switchByIndex595 = input.ase_texcoord2.xy;
						break;
					}
					case 3:
					{
						switchByIndex595 = input.ase_texcoord2.zw;
						break;
					}
					default:
					switchByIndex595 = input.ase_texcoord1.xy;
					break;
				}
				float2 appendResult141 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult144 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST151 = ( ( switchByIndex595 * appendResult141 ) + appendResult144 );
				float4 alphaSplitRGBA157 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float staticSwitch167 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch167 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72998 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult152 = dot( normalizeResult79_g72998 , ase_viewDirSafeWS );
					float temp_output_158_0 = ( 1.0 - abs( dotResult152 ) );
					staticSwitch167 = ( 1.0 - ( temp_output_158_0 * temp_output_158_0 ) );
				}
				#endif
				float lerpResult173 = lerp( 1.0 , staticSwitch167 , _EnableClipGlancingAngle);
				float lerpResult192 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA157.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA157.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult173 ) , _AlphaClip);
				float Output_Alpha226 = lerpResult192;
				
				float Output_Alpha_Clip_Threshold227 = _Cutoff;
				

				surfaceDescription.Alpha = Output_Alpha226;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					surfaceDescription.AlphaClipThreshold = Output_Alpha_Clip_Threshold227;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
				#endif

				#ifdef _ALPHATEST_ON
					clip(surfaceDescription.Alpha - surfaceDescription.AlphaClipThreshold);
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				return unity_SelectionID;
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "MotionVectors"
			Tags { "LightMode"="MotionVectors" }

			ColorMask RG

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#define ASE_TIME_BASED_MOTION_VECTORS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define _ALPHATEST_ON
			#define ASE_TRANSLUCENCY 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19916
			#define ASE_SRP_VERSION 170700
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

            #define SHADERPASS SHADERPASS_MOTION_VECTORS

            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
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
		    #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
				#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
			#endif

			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/MotionVectorsCommon.hlsl"

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_FRAG_WORLD_POSITION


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

			#if ( UNITY_VERSION < 60010000 )
				#define APPLICATION_SPACE_WARP_MOTION APLICATION_SPACE_WARP_MOTION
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
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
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
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _BaseMap_ST;
			float4 _DetailAlbedoMap_ST;
			float4 _SpecColor;
			float3 _BaseColor;
			float3 _TranslucencyColor;
			float _UseShadowThreshold;
			float _AlphaCutoffShadow;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _SpecularStrength;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _TranslucencyFeather;
			float _ASETranslucencyAmbient;
			float _DetailNormalMapScale;
			float _TranslucencyStrength;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _Cull;
			float _ASETranslucencyShadow;
			float _ASETranslucencyStrength;
			float _ASETranslucencyNormalDistortion;
			float _ASETranslucencyScattering;
			float _ASETranslucencyDirect;
			float _DoubleSidedNormalMode;
			float _TranslucencyMapEnable;
			#ifdef ASE_PROPERTY_ALPHACLIP
				float _AlphaClip;
			#endif
			#ifdef ASE_PROPERTY_CUTOFF
				float _Cutoff;
			#endif
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);


			
			// Applies the graph's vertex stage at a given time so the motion vector pass can
			// evaluate the current frame and re-evaluate the previous frame (procedural / time-based animation).
			Attributes ASEApplyVertexModification( Attributes input, float3 timeParameters, inout PackedVaryings output, out float3 customMotionVector  )
			{
				// @diogo: local copy shadows the global; DXC rejects writes to globals
				float4 _TimeParameters = float4( timeParameters, 0 );

				#if defined( ASE_TERRAIN )
					input.tangentOS = float4( cross( input.normalOS, float3( 0, 0, 1 ) ), -1 );
				#endif

				output.ase_texcoord3.xy = input.ase_texcoord.xy;
				output.ase_texcoord3.zw = input.ase_texcoord1.xy;
				output.ase_texcoord4.xy = input.ase_texcoord2.xy;
				output.ase_texcoord4.zw = input.ase_texcoord3.xy;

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

				float2 switchByIndex595 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex595 = input.ase_texcoord3.xy;
						break;
					}
					case 1:
					{
						switchByIndex595 = input.ase_texcoord3.zw;
						break;
					}
					case 2:
					{
						switchByIndex595 = input.ase_texcoord4.xy;
						break;
					}
					case 3:
					{
						switchByIndex595 = input.ase_texcoord4.zw;
						break;
					}
					default:
					switchByIndex595 = input.ase_texcoord3.xy;
					break;
				}
				float2 appendResult141 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult144 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST151 = ( ( switchByIndex595 * appendResult141 ) + appendResult144 );
				float4 alphaSplitRGBA157 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST151 );
				float staticSwitch167 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch167 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72998 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult152 = dot( normalizeResult79_g72998 , ase_viewDirSafeWS );
					float temp_output_158_0 = ( 1.0 - abs( dotResult152 ) );
					staticSwitch167 = ( 1.0 - ( temp_output_158_0 * temp_output_158_0 ) );
				}
				#endif
				float lerpResult173 = lerp( 1.0 , staticSwitch167 , _EnableClipGlancingAngle);
				float lerpResult192 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA157.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA157.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult173 ) , _AlphaClip);
				float Output_Alpha226 = lerpResult192;
				
				float Output_Alpha_Clip_Threshold227 = _Cutoff;
				

				float Alpha = Output_Alpha226;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold227;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
				#endif

				#ifdef _ALPHATEST_ON
					clip(Alpha - AlphaClipThreshold);
				#endif

				#if defined(ASE_WRITE_DEPTH) && defined( ASE_DEPTH_PORT_CONNECTED )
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

				#if defined(LOD_FADE_CROSSFADE)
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

	
	}
	

	

	CustomEditor "UnityEditor.ShaderGraphLitGUI"
	FallBack "Hidden/Shader Graph/FallbackError"
	
	Fallback Off
}
/*ASEBEGIN
Version=19916
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":121,"pos":[-9344,-624],"params":["Inherit","False","1800.808","1289.285","Texture Coordinates","42","511","510","415","414","413","412","411","391","390","389","388","386","385","383","381","151","148","144","143","141","137","136","135","134","133","132","130","129","128","127","125","124","123","122","253","252","251","236","595","596","597","598","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":122,"pos":[-9280,-144],"params":["Inherit","False","1","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":123,"pos":[-9280,-16],"params":["Inherit","False","2","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":124,"pos":[-9280,112],"params":["Inherit","False","3","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":127,"pos":[-9056,-208],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":128,"pos":[-9056,-144],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":129,"pos":[-9056,-16],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":130,"pos":[-9056,112],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":125,"pos":[-9280,-272],"params":["Inherit","False","0","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":136,"pos":[-8656,-416],"params":["Inherit","False","Property","_BaseMap_ST","Main UVs","12","0","Create","False","0","0","0","False","0","False","Object","-1","","1,1,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":137,"pos":[-9232,-512],"params":["Inherit","False","Property","_UVBase","UV Set","11","1","[Enum]","Create","False","0","4","UV0","0","UV1","1","UV2","2","UV3","3","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":132,"pos":[-9056,-320],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":133,"pos":[-9056,-352],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":134,"pos":[-9056,-384],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":135,"pos":[-9056,-400],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":141,"pos":[-8368,-432],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SwitchByIndexNode, AmplifyShaderEditor","id":595,"pos":[-9000,-512],"params":["Inherit","False","4","0","1","2","3","4","5","6","7","8","9","False","12","0","INT","0","False","1","FLOAT2","0,0","False","2","FLOAT2","0,0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT2","0,0","False","6","FLOAT2","0,0","False","7","FLOAT2","0,0","False","8","FLOAT2","0,0","False","9","FLOAT2","0,0","False","10","FLOAT2","0,0","False","11","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":143,"pos":[-8208,-512],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":144,"pos":[-8208,-352],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":148,"pos":[-8016,-512],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":126,"pos":[-5984,-80],"params":["Inherit","False","3420.892","1160.776","Alpha","17","378","516","227","193","226","186","162","593","278","277","276","275","270","198","182","165","131","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":151,"pos":[-7888,-512],"params":["Float","False","UV/_BaseMap_ST","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":131,"pos":[-5216,160],"params":["Inherit","False","1493.135","550.5086","Clip Glancing Angle","17","139","147","173","169","168","167","164","163","160","158","156","152","274","273","272","271","267","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":153,"pos":[-7088,-720],"params":["Inherit","True","Property","_BaseMap","Base Map","10","2","[SingleLineTexture]","[MainTexture]","Create","False","0","0","0","False","1","Space(15)","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":154,"pos":[-6784,-800],"params":["Inherit","False","151","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":155,"pos":[-6512,-720],"params":["Inherit","True","Property","_TextureSample12","Texture Sample 0","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":147,"pos":[-5192,368],"params":["Inherit","False","Normal Face","-1","","72998","f4725843c667a994e8a7e4987db394b2","2,88,0,86,0","0","1","FLOAT3","30"]}
{"type":"AmplifyShaderEditor.ViewDirInputsCoordNode, AmplifyShaderEditor","id":139,"pos":[-5192,440],"params":["Inherit","False","World","True","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.DotProductOpNode, AmplifyShaderEditor","id":152,"pos":[-4992,368],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.AlphaSplitNode, AmplifyShaderEditor","id":157,"pos":[-6160,-720],"params":["Inherit","False","1","0","FLOAT4","0,0,0,0","False","2","FLOAT3","0","FLOAT","1"]}
{"type":"AmplifyShaderEditor.AbsOpNode, AmplifyShaderEditor","id":156,"pos":[-4864,368],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":159,"pos":[-5952,-592],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":165,"pos":[-5912,0],"params":["Inherit","False","675.3195","564.4232","Alpha Clip Remap","11","269","268","183","180","179","178","177","175","174","172","171","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":158,"pos":[-4752,368],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":162,"pos":[-5952,32],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":160,"pos":[-4608,368],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":171,"pos":[-5768,160],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":172,"pos":[-5880,80],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":163,"pos":[-4448,368],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":164,"pos":[-4448,448],"params":["Inherit","False","Constant","_Float15","Float 1","18","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":174,"pos":[-5752,80],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":175,"pos":[-5624,176],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":177,"pos":[-5880,208],"params":["Inherit","False","Property","_AlphaRemapMin","Alpha Remap Min","3","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":178,"pos":[-5880,288],"params":["Inherit","False","Property","_AlphaRemapMax","Alpha Remap Max","4","0","Create","False","0","0","0","False","0","False","Object","-1","","1","1","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StaticSwitch, AmplifyShaderEditor","id":167,"pos":[-4256,368],"params":["Inherit","False","Property","_Keyword16","Keyword 0","16","0","Create","True","0","0","0","False","0","False","","0","0","0","False","UNITY_PASS_SHADOWCASTER","Toggle","2","Key0","Key1","Fetch","False","True","All","False","False","True","False","0","9","1","FLOAT","0","False","0","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","4","FLOAT","0","False","5","FLOAT","0","False","6","FLOAT","0","False","7","FLOAT","0","False","8","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":168,"pos":[-4064,256],"params":["Inherit","False","Constant","_Constant3","Constant","15","0","Create","True","1","","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":169,"pos":[-4224,480],"params":["Inherit","False","Property","_EnableClipGlancingAngle","Enable Clip Glancing Angle","7","1","[Toggle]","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TFHCRemapNode, AmplifyShaderEditor","id":179,"pos":[-5560,80],"params":["Inherit","False","5","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","3","FLOAT","0","False","4","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TFHCRemapNode, AmplifyShaderEditor","id":180,"pos":[-5560,256],"params":["Inherit","False","5","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","3","FLOAT","0","False","4","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":182,"pos":[-3488,-16],"params":["Inherit","False","395.7437","367.1505","URP Alpha Cutoff Enable","4","192","189","188","298","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":173,"pos":[-3888,256],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":183,"pos":[-5352,80],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":186,"pos":[-3664,80],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":188,"pos":[-3440,56],"params":["Inherit","False","Constant","_Float16","Float 3","14","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":189,"pos":[-3472,136],"params":["Inherit","False","Property","_AlphaClip","Alpha Clipping","1","2","[HideInInspector]","[Toggle]","Auto","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":194,"pos":[-5344,1184],"params":["Inherit","False","821.8861","800.4044","Detail Map","11","568","565","522","363","362","360","359","357","356","206","205","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":192,"pos":[-3232,56],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":193,"pos":[-3744,608],"params":["Float","False","Property","_Cutoff","Threshold","2","1","[HideInInspector]","Auto","False","0","0","0","False","0","False","Object","-1","","0.5","0.5","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":197,"pos":[-4992,-816],"params":["Inherit","False","898.7335","300.3524","Specular Color from Metallic","3","328","600","580","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":195,"pos":[-4992,-2120],"params":["Inherit","False","2492.756","659.2454","Translucency","21","484","495","477","496","499","482","497","471","483","602","601","472","543","498","473","290","289","287","286","282","280","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":196,"pos":[-4992,-1448],"params":["Inherit","False","2493.404","553.2196","Transmission","20","504","470","466","503","462","502","465","501","463","464","604","603","500","489","542","292","291","288","285","283","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":75,"pos":[-1408,-1280],"params":["Inherit","False","323.6836","532.5345","ASE TRANSLUCENCY","6","82","81","80","79","78","77","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":202,"pos":[-7424,1664],"params":["Inherit","False","2000.022","510.2532","Detail","8","570","520","519","345","344","258","242","241","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":203,"pos":[-7456,4304],"params":["Inherit","False","1640.25","701.5707","Detail","15","591","590","586","567","562","535","534","439","438","434","246","245","244","232","231","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":204,"pos":[-4064,-768],"params":["Inherit","False","1487.807","572.7291","Detail Map","15","578","577","507","506","350","346","338","336","335","334","333","332","331","260","250","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":207,"pos":[-4480,1152],"params":["Inherit","False","1292.086","772.2394","Normal Mode Flip","12","367","365","364","594","526","525","524","523","266","264","263","262","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":220,"pos":[-6688,2912],"params":["Inherit","False","1445.97","364.6885","Smoothness (Specular Workflow)","9","579","530","529","485","374","373","372","295","294","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":221,"pos":[-4560,4016],"params":["Inherit","False","476.7998","232.2001","Specular Color from Metallic","2","588","435","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":198,"pos":[-3576,696],"params":["Inherit","False","445.3634","352.8309","Use Shadow Threshold","4","517","352","299","605","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":205,"pos":[-5312,1344],"params":["Inherit","False","130.2314","137.3408","Normal A","1","355","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":206,"pos":[-5312,1808],"params":["Inherit","False","130.2314","137.3408","Normal B","1","361","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":226,"pos":[-3072,56],"params":["Inherit","False","Output/Alpha","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":227,"pos":[-3224,608],"params":["Inherit","False","Output/Alpha Clip Threshold","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":76,"pos":[-1776,-1264],"params":["Inherit","False","306.8","158.4936","","","0,0,0,1","_ASETranslucencyStrength\n_ASETranslucencyNormalDistortion\n_ASETranslucencyScattering\n_ASETranslucencyDirect\n_ASETranslucencyAmbient\n_ASETranslucencyShadow","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":228,"pos":[-7376,1392],"params":["Inherit","False","228.5497","100","Normal Map","","0,0,0,1","_BumpMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":229,"pos":[-7408,4080],"params":["Inherit","False","245.6435","100","Specular Map","","0,0,0,1","_SpecGlossMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":230,"pos":[-5968,3888],"params":["Inherit","False","210.1299","100","Specular Color","","0,0,0,1","_SpecColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":233,"pos":[-5568,2384],"params":["Inherit","False","199.876","100","Metallic","","0,0,0,1","_Metallic","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":239,"pos":[-7376,2560],"params":["Inherit","False","229.7402","100","Metallic Map","","0,0,0,1","_MetallicGlossMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":240,"pos":[-7424,3520],"params":["Inherit","False","222.5732","100","Occlusion Map","","0,0,0,1","_OcclusionMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":243,"pos":[-5072,3600],"params":["Inherit","False","178.6","100","","","0,0,0,1","Saturate Occclusion to Prevent Nan in Unity","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":247,"pos":[-6032,1552],"params":["Inherit","False","259.2456","100","Normal Scale","","0,0,0,1","_BumpScale","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":248,"pos":[-5504,-944],"params":["Inherit","False","192.1271","100.606","[MainColor] Base Color","","0,0,0,1","_BaseColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":249,"pos":[-7328,-720],"params":["Inherit","False","222.1816","100","[MainTexture] Base Map","","0,0,0,1","_BaseMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":256,"pos":[-3888,3920],"params":["Inherit","False","264.3614","129.7891","Specular","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":257,"pos":[-4864,3392],"params":["Inherit","False","258.418","116.7383","Occlusion","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":259,"pos":[-5056,2400],"params":["Inherit","False","259.418","128.2383","Metallic","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":293,"pos":[-5168,2832],"params":["Inherit","False","227.418","128.2383","Smoothness","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":296,"pos":[-5088,4256],"params":["Inherit","False","352.4026","175.9038","Specular Strength","","0,0,0,1","_SpecularStrength\n\nThe vast majority of non-metallic materials have a reflectance of 4 percent - which can be acheived by setting the range slider to 0.5. Setting the slider to 1 gives you a 4.8 percent reflectance and setting the slider to 0.01 gives you a reflectance of 3.4 percent.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":297,"pos":[-5776,3664],"params":["Inherit","False","252.7636","100","Occlusion Strength","","0,0,0,1","_OcclusionStrength","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":231,"pos":[-7392,4496],"params":["Inherit","False","233.498","100","Detail Mask","","0,0,0,1","_DetailMask","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":232,"pos":[-7392,4784],"params":["Inherit","False","226.9365","100","Base Map","","0,0,0,1","_DetailAlbedoMap\n  (linearGrey)","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":236,"pos":[-8656,512],"params":["Inherit","False","204.5583","104.4932","Detail UVs","","0,0,0,1","_DetailAlbedoMap_ST","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":241,"pos":[-7376,1856],"params":["Inherit","False","221.9141","107.2385","Normal Map","","0,0,0,1","_DetailNormalMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":242,"pos":[-6032,2016],"params":["Inherit","False","253.6792","105.8333","Detail Normal Scale","","0,0,0,1","_DetailNormalMapScale","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":244,"pos":[-6240,4512],"params":["Inherit","False","225.3013","114.2447","_DetailMask","","0,0,0,1","The mask use the alpha channel of the selected texture. ","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":245,"pos":[-6560,4352],"params":["Inherit","False","230.7813","126.7198","UV _DetailMask","","0,0,0,1","The Tiling and Offset settings have no effect on the mask. Use this setting to scale the Base Map","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":246,"pos":[-6240,4864],"params":["Inherit","False","225.854","115.1665","_DetailAlbedoMap","","0,0,0,1","Unity blends this map with the Surface Base Map using the overlay mode","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":250,"pos":[-3760,-320],"params":["Inherit","False","255","100","Detail Scale","","0,0,0,1","_DetailAlbedoMapScale","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":251,"pos":[-8656,-240],"params":["Inherit","False","221.1643","103.8476","Main UVs","","0,0,0,1","_BaseMap_ST","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":252,"pos":[-9264,336],"params":["Inherit","False","161.9284","106.1709","UV Set","","0,0,0,1","_UVDetail","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":253,"pos":[-9248,-432],"params":["Inherit","False","158.7292","106.1709","UV Set","","0,0,0,1","_UVBase","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":258,"pos":[-6560,1712],"params":["Inherit","False","256.5811","126.8863","UV _DetailNormalMap","","0,0,0,1","The Tiling and Offset settings have no effect on the mask. Use this setting to scale the Base Map","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":260,"pos":[-3024,-416],"params":["Inherit","False","355.8364","122.1206","ENABLE DETAIL","","0,0,0,1","_DETAIL_MULX2\n\n#pragma shader_feature_local _ _DETAIL_MULX2\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":262,"pos":[-4400,1472],"params":["Inherit","False","330.7527","175.3431","","","0,0,0,1","Float(Flip, 0, Mirror, 1, None, 2)]\n_DoubleSidedConstantsFlip\n*Flip      = (-1, -1, -1)\n_DoubleSidedConstantsMirror\n*Mirror  = (1, 1, -1)\n_DoubleSidedConstantsNone\n*None   = (1, 1, 1) \n\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":263,"pos":[-3936,1200],"params":["Inherit","False","367.2838","147.6663","Normal Mode","","0,0,0,1","_DoubleSidedNormalMode\nEnum(Flip _Mirror _None)\n\nFor the 'Flip' mode, we should not modify the tangent and the bitangent which correspond to the surface derivatives","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":264,"pos":[-3536,1560],"params":["Inherit","False","262.3634","144.2666","Switch by Face Node","","0,0,0,1","The Switch by Face outputs relays one of its inputs according to if the rendered surface is facing the camera ( Front ) or facing away from the camera ( Back ).","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":266,"pos":[-4192,1312],"params":["Inherit","False","234.5","100","Normal Mode","","0,0,0,1","_DoubleSidedNormalMode","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":270,"pos":[-3200,480],"params":["Inherit","False","267.918","112.5717","Alpha Clip Threshold","","0,0,0,1","Fragments with an alpha below this value are discarded. Expected range 0 - 1.\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":275,"pos":[-3576,496],"params":["Inherit","False","355.7114","100","[HideInInspector]  Threshold","","1,0.682353,0,1","_Cutoff(\"Alpha Cutoff\", Range(0.0, 1.0)) = 0.5\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":276,"pos":[-3072,128],"params":["Inherit","False","261.5388","123.116","Alpha","","0,0,0,1","Defines material's alpha value. Used for transparency and/or alpha clip. Expected range 0 - 1.\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":277,"pos":[-3856,872],"params":["Inherit","False","243.8592","100","Shadow Threshold","","0,0,0,1","_AlphaCutoffShadow","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":278,"pos":[-3096,856],"params":["Inherit","False","295.0291","136.9895","Alpha Clip Threshold Shadow","","0,0,0,1","this property will show in the \"Surface Options\" of template works with Opaue also when a texture has alpha channel","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":280,"pos":[-3528,-1608],"params":["Inherit","False","248.2048","100","Translucency Strength","","0,0,0,1","_TranslucencyStrength","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":282,"pos":[-3200,-2040],"params":["Inherit","False","384.24","162.0362","Translucency","","0,0,0,1","The Translucency input allows you to approximate SSS (Sub-Surface Scattering) effects in a simple and optimized manner by controlling the light-normal angle falloff offset. It is usually used for skin effects but flexible enough for other uses.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":283,"pos":[-3192,-1400],"params":["Inherit","False","378.4587","162.0362","Transmission","","0,0,0,1","The Transmission is a highly optimized way of approximating light scattering. In other words, it defines how much light passes through a surface when lit from behind, which is ideal for less detailed assets such as leaves, cloth, or even wax objects.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":285,"pos":[-4912,-1040],"params":["Inherit","False","190.9335","104.6667","Transmission Map","","0,0,0,1","_TransmissionMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":286,"pos":[-4904,-1672],"params":["Inherit","False","197.2666","100.7334","Translucency Map","","0,0,0,1","_TranslucencyMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":287,"pos":[-3976,-1720],"params":["Inherit","False","208.5335","100","Translucency Feather","","0,0,0,1","_TranslucencyFeather","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":288,"pos":[-4040,-1088],"params":["Inherit","False","257.3333","100","Transmission Feather","","0,0,0,1","_TransmissionFeather","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":289,"pos":[-3736,-1616],"params":["Inherit","False","190.7109","100","Translucency Color","","0,0,0,1","_TranslucencyColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":290,"pos":[-3216,-1656],"params":["Inherit","False","230","100","ENABLE TRANSLUCENCY","","0,0,0,1","_TranslucencyMapEnable","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":291,"pos":[-3200,-1056],"params":["Inherit","False","230","100","ENABLE TRANSMISSION","","0,0,0,1","_TransmissionMapEnable","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":292,"pos":[-3512,-1056],"params":["Inherit","False","226","100","Transmission Strength","","0,0,0,1","_TransmissionStrength","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":294,"pos":[-6640,2992],"params":["Inherit","False","257.6035","211.2","Smoothness texture channel","","0,0,0,1","_Smoothnesstexturechannel\n\nSpecular Alpha,0,Albedo Alpha,1\n\nAlpha_SpecGlossMap\nAlpha_BaseColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":295,"pos":[-5872,3136],"params":["Inherit","False","150","100","Smoothness","","0,0,0,1","_Glossiness","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":593,"pos":[-3072,264],"params":["Inherit","False","462.1143","191.4494","ASE v1.9.9.10 and higher UnityEditor.ShaderGraphUnlitGUI","","1,0,0,1","Properties used in templates so we set Variable Mode = Create \n\n_AlphaClip\n_Cutoff\n\n_UseShadowThreshold\n_AlphaCutoffShadow\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":267,"pos":[-4224,560],"params":["Inherit","False","236.0348","100","Enable Clip Glancing Angle","","0,0,0,1","_EnableClipGlancingAngle\n\nToggle","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":268,"pos":[-5880,368],"params":["Inherit","False","201.3819","121.4258","Alpha Remap","","0,0,0,1","_AlphaRemapMin\n_AlphaRemapMax","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":269,"pos":[-5560,432],"params":["Inherit","False","224.734","100","","","0,0,0,1","Controls a remap for the alpha channel in base color","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":271,"pos":[-4992,464],"params":["Inherit","False","245.1846","142.9977","","","0,0,0,1","The result of this dot product is white when the faces are pointed toward the camera, and black when they're pointed away.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":272,"pos":[-5192,256],"params":["Inherit","False","166.6361","100","Normal Face","","0,0,0,1","World Space\nSafe Normalize = Off","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":273,"pos":[-5192,584],"params":["Inherit","False","158.0075","100","View Direction","","0,0,0,1","World Space","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":274,"pos":[-4384,256],"params":["Inherit","False","283.651","102.3999","UNITY_PASS_SHADOWCASTER","","0.009433985,0.009433985,0.009433985,1","Set to False so shadows do not get included in clip for glancing angles","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":298,"pos":[-3472,216],"params":["Inherit","False","346.0405","113.2595","[HideInInspector] [ToggleUI] Alpha Clipping","","1,0.682353,0,1","[ToggleUI] _AlphaClip(\"__clip\", Float) = 0.0","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":299,"pos":[-3560,928],"params":["Inherit","False","390.7847","100","[ToggleUI] Shadow Threshold","","0,0,0,1","_UseShadowThreshold\n","0","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":347,"pos":[-5904,-624],"params":["Inherit","False","Alpha_BaseColor","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":371,"pos":[-5232,-720],"params":["Inherit","False","3","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":381,"pos":[-9056,-224],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":383,"pos":[-9056,-96],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":385,"pos":[-9056,32],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":386,"pos":[-9056,160],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":388,"pos":[-9056,368],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":389,"pos":[-9056,336],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":390,"pos":[-9056,320],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":391,"pos":[-9056,256],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":411,"pos":[-8192,256],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":412,"pos":[-8016,256],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":413,"pos":[-8368,352],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":414,"pos":[-8208,400],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":510,"pos":[-8656,336],"params":["Inherit","False","Property","_DetailAlbedoMap_ST","Detail UVs","29","0","Create","False","0","0","0","False","0","False","Object","-1","","1,1,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":511,"pos":[-9232,256],"params":["Inherit","False","Property","_UVDetail","UV Set","28","1","[Enum]","Create","False","0","4","UV0","0","UV1","1","UV2","2","UV3","3","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":561,"pos":[-6800,-576],"params":["Inherit","False","SamplerState/MainTex","-1","True","1","0","SAMPLERSTATE","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":378,"pos":[-3096,768],"params":["Inherit","False","Output/Alpha Clip Threshold Shadow","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":77,"pos":[-1392,-912],"params":["Inherit","False","Property","_ASETranslucencyAmbient","ASE Translucency Ambient","47","0","Create","False","1","","0","0","True","0","False","Object","-1","","0.8339342","0.601","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":78,"pos":[-1392,-992],"params":["Inherit","False","Property","_ASETranslucencyDirect","ASE Translucency Direct ","46","0","Create","False","1","","0","0","True","0","False","Object","-1","","0","0.604","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":79,"pos":[-1392,-1072],"params":["Inherit","False","Property","_ASETranslucencyScattering","ASE Translucency Scattering ","45","0","Create","False","1","","0","0","True","0","False","Object","-1","","2","16","1","50","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":80,"pos":[-1392,-1152],"params":["Inherit","False","Property","_ASETranslucencyNormalDistortion","ASE Translucency Normal Distortion ","44","0","Create","False","1","","0","0","True","0","False","Object","-1","","0.2735869","0.059","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":81,"pos":[-1392,-1232],"params":["Inherit","False","Property","_ASETranslucencyStrength","ASE Translucency Strength","43","0","Create","False","1","","0","0","True","2","Header(ASE TRANSLUCENCY)","Space(10)","False","Object","-1","","1","38.6","1","50","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":82,"pos":[-1392,-832],"params":["Inherit","False","Property","_ASETranslucencyShadow","ASE Translucency Shadow ","48","0","Create","False","0","0","0","True","0","False","Object","-1","","0.5","0.346","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SwitchByIndexNode, AmplifyShaderEditor","id":596,"pos":[-8992,256],"params":["Inherit","False","4","0","1","2","3","4","5","6","7","8","9","False","12","0","INT","0","False","1","FLOAT2","0,0","False","2","FLOAT2","0,0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT2","0,0","False","6","FLOAT2","0,0","False","7","FLOAT2","0,0","False","8","FLOAT2","0,0","False","9","FLOAT2","0,0","False","10","FLOAT2","0,0","False","11","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":597,"pos":[-9056,264],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":598,"pos":[-9056,-208],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":553,"pos":[-1344,-576],"params":["Inherit","False","377","Output/Normal","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":555,"pos":[-1344,-640],"params":["Inherit","False","379","Output/Base Color","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":582,"pos":[-1344,-384],"params":["Inherit","False","425","Output/Occlusion","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":587,"pos":[-1344,-512],"params":["Inherit","False","437","Output/Specular","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":585,"pos":[-1408,-256],"params":["Inherit","False","227","Output/Alpha Clip Threshold","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":554,"pos":[-1440,-192],"params":["Inherit","False","378","Output/Alpha Clip Threshold Shadow","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":556,"pos":[-1376,-128],"params":["Inherit","False","484","Output/Translucency","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":599,"pos":[-1024,-768],"params":["Inherit","False","Property","_Cull","RenderFace","0","1","[Enum]","Create","False","0","1","Option1","0","1","Front,2,Back,1,Both,0","True","0","False","Object","-1","","2","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":580,"pos":[-4960,-640],"params":["Inherit","False","376","Output/Metallic","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.DiffuseAndSpecularFromMetallicNode, AmplifyShaderEditor","id":600,"pos":[-4736,-720],"params":["Inherit","False","False","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","3","FLOAT3","0","FLOAT3","1","FLOAT","2"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":328,"pos":[-4384,-640],"params":["Inherit","False","Specular Color from Metallic","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":509,"pos":[-5504,-824],"params":["Float","False","Property","_BaseColor","Base Color","8","1","[MainColor]","Create","False","0","0","0","False","1","Space(15)","False","Object","-1","","1,1,1,1","0,0,0,0","True","False","0","6","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":508,"pos":[-5568,-640],"params":["Half","False","Property","_Brightness","Brightness","9","0","Create","False","1","","0","0","False","0","False","Object","-1","","1","1.12","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":331,"pos":[-3152,-720],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":332,"pos":[-3440,-576],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":333,"pos":[-3808,-496],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":334,"pos":[-3632,-512],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":335,"pos":[-2992,-592],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpWhiteToNode, AmplifyShaderEditor","id":336,"pos":[-3216,-576],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":338,"pos":[-2800,-496],"params":["Inherit","False","ENABLE DETAIL","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorSpaceDouble, AmplifyShaderEditor","id":346,"pos":[-4016,-496],"params":["Inherit","False","0","5","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":350,"pos":[-2784,-720],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":379,"pos":[-2512,-720],"params":["Inherit","False","Output/Base Color","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":506,"pos":[-3024,-496],"params":["Inherit","False","Property","_DETAIL_MULX2","ENABLE DETAIL","25","1","[Toggle]","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":507,"pos":[-3760,-400],"params":["Float","False","Property","_DetailAlbedoMapScale","Detail Scale","30","0","Create","False","0","0","0","False","0","False","Object","-1","","0.25","0","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":577,"pos":[-3440,-432],"params":["Inherit","False","590","DetailMask_A","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":578,"pos":[-3840,-576],"params":["Inherit","False","591","DetailMap","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":339,"pos":[-6560,1392],"params":["Inherit","True","Property","_TextureSample10","Texture Sample 1","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.UnpackScaleNormalNode, AmplifyShaderEditor","id":340,"pos":[-5696,1392],"params":["Inherit","False","Tangent","2","0","FLOAT4","0,0,0,0","False","1","FLOAT","1","False","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":341,"pos":[-5264,2544],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":342,"pos":[-6528,2560],"params":["Inherit","True","Property","_TextureSample13","Texture Sample 4","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.AlphaSplitNode, AmplifyShaderEditor","id":343,"pos":[-6208,2560],"params":["Inherit","False","1","0","FLOAT4","0,0,0,0","False","2","FLOAT3","0","FLOAT","1"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":344,"pos":[-6560,1856],"params":["Inherit","True","Property","_TextureSample14","Texture Sample 1","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.UnpackScaleNormalNode, AmplifyShaderEditor","id":345,"pos":[-5696,1856],"params":["Inherit","False","Tangent","2","0","FLOAT4","0,0,0,0","False","1","FLOAT","1","False","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":348,"pos":[-5984,2640],"params":["Inherit","False","Alpha_MetallicGlossMap","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":355,"pos":[-5296,1392],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":356,"pos":[-4880,1472],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SummedBlendNode, AmplifyShaderEditor","id":357,"pos":[-5104,1472],"params":["Inherit","False","5","0","FLOAT2","0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT","0","False","4","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":360,"pos":[-5168,1584],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":361,"pos":[-5296,1856],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":362,"pos":[-5168,1856],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":363,"pos":[-4688,1392],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":372,"pos":[-6048,2976],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":373,"pos":[-5584,2976],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":374,"pos":[-5408,2976],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":375,"pos":[-5184,2976],"params":["Inherit","False","Output/Smoothness","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":376,"pos":[-5056,2544],"params":["Inherit","False","Output/Metallic","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":377,"pos":[-3040,1392],"params":["Inherit","False","Output/Normal","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":421,"pos":[-6560,3520],"params":["Inherit","True","Property","_TextureSample15","Texture Sample 4","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":422,"pos":[-6240,3520],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.ScaleAndOffsetNode, AmplifyShaderEditor","id":423,"pos":[-5312,3520],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT","1","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":424,"pos":[-5472,3648],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":425,"pos":[-4864,3520],"params":["Inherit","False","Output/Occlusion","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":426,"pos":[-6560,4080],"params":["Inherit","True","Property","_TextureSample16","Texture Sample 2","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":427,"pos":[-5344,4048],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":428,"pos":[-5344,3952],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":429,"pos":[-5504,3888],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.AlphaSplitNode, AmplifyShaderEditor","id":430,"pos":[-6240,4080],"params":["Inherit","False","1","0","FLOAT4","0,0,0,0","False","2","FLOAT3","0","FLOAT","1"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":431,"pos":[-5280,4064],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":432,"pos":[-6016,4176],"params":["Inherit","False","Alpha_SpecGlossMap","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":433,"pos":[-4768,4064],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":434,"pos":[-6560,4496],"params":["Inherit","True","Property","_TextureSample17","Texture Sample 3","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":435,"pos":[-4208,4064],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":436,"pos":[-4048,4064],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":437,"pos":[-3888,4064],"params":["Inherit","False","Output/Specular","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":438,"pos":[-6560,4784],"params":["Inherit","True","Property","_TextureSample18","Texture Sample 4","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":439,"pos":[-6240,4784],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":485,"pos":[-6336,2976],"params":["Inherit","False","432","Alpha_SpecGlossMap","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":518,"pos":[-7120,1392],"params":["Inherit","True","Property","_BumpMap","Normal Map","23","2","[Normal]","[SingleLineTexture]","Create","False","1","","0","0","False","0","False","","None","None","False","bump","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":519,"pos":[-7120,1856],"params":["Inherit","True","Property","_DetailNormalMap","Normal Map","31","2","[Normal]","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","bump","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":520,"pos":[-6032,1936],"params":["Float","False","Property","_DetailNormalMapScale","Normal Scale","32","0","Create","False","0","0","0","False","0","False","Object","-1","","1","0","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":521,"pos":[-5936,1472],"params":["Float","False","Property","_BumpScale","Normal Scale","24","0","Create","False","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector2Node, AmplifyShaderEditor","id":522,"pos":[-5312,1232],"params":["Inherit","False","Constant","_Weight1","Weight","74","0","Create","True","0","0","0","False","0","False","Object","-1","","0.5,0.5","0,0","0","3","FLOAT2","0","FLOAT","1","FLOAT","2"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":523,"pos":[-3936,1360],"params":["Float","False","Property","_DoubleSidedNormalMode","Normal Mode","22","1","[Enum]","Create","False","0","3","Flip","0","Mirror","1","None","2","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":524,"pos":[-4048,1472],"params":["Inherit","False","Constant","_DoubleSidedConstantsFlip3","_DoubleSidedConstantsFlip","4","0","Create","True","0","0","0","False","0","False","Object","-1","","-1,-1,-1","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":525,"pos":[-4048,1616],"params":["Inherit","False","Constant","_DoubleSidedConstantsMirror3","_DoubleSidedConstantsMirror","4","0","Create","True","0","0","0","False","0","False","Object","-1","","1,1,-1","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":526,"pos":[-4048,1760],"params":["Inherit","False","Constant","_DoubleSidedConstantsNone3","_DoubleSidedConstantsNone","4","0","Create","True","0","0","0","False","0","False","Object","-1","","1,1,1","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":527,"pos":[-5568,2496],"params":["Float","False","Property","_Metallic","Metallic","14","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":528,"pos":[-7104,2560],"params":["Inherit","True","Property","_MetallicGlossMap","Metallic Map","13","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":529,"pos":[-6368,3136],"params":["Inherit","False","Property","_Smoothnesstexturechannel","Smoothness texture channel","15","1","[Enum]","Create","False","0","2","SpecularAlpha","0","AlbedoAlpha","1","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":530,"pos":[-5872,3056],"params":["Inherit","False","Property","_Glossiness","Smoothness","16","0","Create","False","0","0","0","False","0","False","Object","-1","","0.75","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":531,"pos":[-7136,3520],"params":["Inherit","True","Property","_OcclusionMap","Occlusion Map","17","1","[SingleLineTexture]","Create","False","0","0","0","False","1","Space(10)","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":532,"pos":[-5776,3584],"params":["Float","False","Property","_OcclusionStrength","Occlusion Strength","18","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":533,"pos":[-7136,4080],"params":["Inherit","True","Property","_SpecGlossMap","Specular Map","20","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":534,"pos":[-7136,4496],"params":["Inherit","True","Property","_DetailMask","Mask","27","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":535,"pos":[-7136,4784],"params":["Inherit","True","Property","_DetailAlbedoMap","Base Map","26","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","linearGrey","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":540,"pos":[-5088,4176],"params":["Inherit","False","Property","_SpecularStrength","Specular Strength","21","0","Create","False","0","0","0","False","0","False","Object","-1","","0.5","0","0","5","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":541,"pos":[-5728,3888],"params":["Float","False","Property","_SpecColor","Specular Color","19","0","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0.2,0.2,0.2,0","0.2,0.2,0.2,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":562,"pos":[-6864,4448],"params":["Inherit","False","415","UV/_DetailAlbedoMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":563,"pos":[-6864,1520],"params":["Inherit","False","SamplerState/BumpMap","-1","True","1","0","SAMPLERSTATE","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":565,"pos":[-4960,1680],"params":["Inherit","False","338","ENABLE DETAIL","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":567,"pos":[-6864,4704],"params":["Inherit","False","415","UV/_DetailAlbedoMap_ST","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":568,"pos":[-5136,1600],"params":["Inherit","False","590","DetailMask_A","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":569,"pos":[-6848,1328],"params":["Inherit","False","151","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":570,"pos":[-6880,1776],"params":["Inherit","False","415","UV/_DetailAlbedoMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":571,"pos":[-6816,2512],"params":["Inherit","False","151","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":572,"pos":[-6848,2640],"params":["Inherit","False","561","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":573,"pos":[-6848,3440],"params":["Inherit","False","151","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":574,"pos":[-6880,3600],"params":["Inherit","False","561","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":575,"pos":[-6848,4016],"params":["Inherit","False","151","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":576,"pos":[-6880,4176],"params":["Inherit","False","561","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":579,"pos":[-6304,3056],"params":["Inherit","False","347","Alpha_BaseColor","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":586,"pos":[-6848,4864],"params":["Inherit","False","561","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":588,"pos":[-4512,4144],"params":["Inherit","False","328","Specular Color from Metallic","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":589,"pos":[-5072,3520],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":590,"pos":[-6240,4656],"params":["Inherit","False","DetailMask_A","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":591,"pos":[-6080,4784],"params":["Inherit","False","DetailMap","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":359,"pos":[-5040,1392],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwitchByIndexNode, AmplifyShaderEditor","id":594,"pos":[-3728,1488],"params":["Inherit","False","3","0","1","2","3","4","5","6","7","8","9","False","12","0","INT","0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT3","0,0,0","False","4","FLOAT3","0,0,0","False","5","FLOAT3","0,0,0","False","6","FLOAT3","0,0,0","False","7","FLOAT3","0,0,0","False","8","FLOAT3","0,0,0","False","9","FLOAT3","0,0,0","False","10","FLOAT3","0,0,0","False","11","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":364,"pos":[-3672,1392],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":365,"pos":[-3536,1464],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwitchByFaceNode, AmplifyShaderEditor","id":367,"pos":[-3376,1392],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":584,"pos":[-1344,-320],"params":["Inherit","False","226","Output/Alpha","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":557,"pos":[-1376,-448],"params":["Inherit","False","375","Output/Smoothness","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":542,"pos":[-4656,-1224],"params":["Inherit","True","Property","_TextureSample24","Texture Sample 0","36","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":489,"pos":[-4920,-1320],"params":["Inherit","False","151","UV/_BaseMap_ST","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":464,"pos":[-4368,-1224],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleDivideOpNode, AmplifyShaderEditor","id":463,"pos":[-3752,-1224],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":501,"pos":[-4032,-1160],"params":["Inherit","False","Property","_TransmissionFeather","Transmission Feather","37","0","Create","False","0","0","0","False","0","False","Object","-1","","0.5","0","0.25","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":465,"pos":[-3200,-1224],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":502,"pos":[-3752,-1128],"params":["Inherit","False","Property","_TransmissionColor","Transmission Color","35","1","[HDR]","Create","False","0","0","0","False","0","False","Object","-1","","0.5,0.5,0.5,1","0,0,0,0","True","False","0","6","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":462,"pos":[-3504,-1224],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":503,"pos":[-3504,-1128],"params":["Inherit","False","Property","_TransmissionStrength","Transmission Strength","36","0","Create","False","0","0","0","False","0","False","Object","-1","","0.15","1","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":466,"pos":[-2928,-1224],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":470,"pos":[-2752,-1224],"params":["Inherit","False","Output/Transmission","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":504,"pos":[-3200,-1128],"params":["Inherit","False","Property","_TransmissionMapEnable","ENABLE TRANSMISSION","33","1","[Toggle]","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":473,"pos":[-4904,-1952],"params":["Inherit","False","151","UV/_BaseMap_ST","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":498,"pos":[-4904,-1856],"params":["Inherit","True","Property","_TranslucencyMap","Translucency Map","39","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":543,"pos":[-4640,-1856],"params":["Inherit","True","Property","_TextureSample23","Texture Sample 0","36","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":472,"pos":[-4352,-1856],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.DotProductOpNode, AmplifyShaderEditor","id":601,"pos":[-4128,-1856],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":602,"pos":[-4352,-1776],"params":["Inherit","False","Constant","_Vector5","Vector 5","37","0","Create","True","0","0","0","False","0","False","Object","-1","","0.2126,0.7152,0.0722","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":483,"pos":[-2976,-1856],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleDivideOpNode, AmplifyShaderEditor","id":471,"pos":[-3736,-1856],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":497,"pos":[-4016,-1792],"params":["Inherit","False","Property","_TranslucencyFeather","Translucency Feather","42","0","Create","False","0","0","0","False","0","False","Object","-1","","0.75","0","0.25","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":499,"pos":[-3736,-1760],"params":["Inherit","False","Property","_TranslucencyColor","Translucency Color","40","1","[HDR]","Create","False","0","0","0","False","0","False","Object","-1","","0.35,0.35,0.35,1","0,0,0,0","True","False","0","6","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":496,"pos":[-3520,-1680],"params":["Inherit","False","Property","_TranslucencyStrength","Translucency Strength","41","0","Create","False","0","0","0","False","0","False","Object","-1","","0.5","0","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":477,"pos":[-3216,-1856],"params":["Inherit","False","3","3","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":495,"pos":[-3224,-1736],"params":["Inherit","False","Property","_TranslucencyMapEnable","ENABLE TRANSLUCENCY","38","1","[Toggle]","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":484,"pos":[-2816,-1856],"params":["Inherit","False","Output/Translucency","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":500,"pos":[-4920,-1224],"params":["Inherit","True","Property","_TransmissionMap","Transmission Map","34","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":482,"pos":[-3432,-1760],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":604,"pos":[-4368,-1144],"params":["Inherit","False","Constant","_Vector6","Vector 6","37","0","Create","True","0","0","0","False","0","False","Object","-1","","0.2126,0.7152,0.0722","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.DotProductOpNode, AmplifyShaderEditor","id":603,"pos":[-4144,-1224],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":415,"pos":[-7888,248],"params":["Float","False","UV/_DetailAlbedoMap_ST","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":516,"pos":[-3864,792],"params":["Inherit","False","Property","_AlphaCutoffShadow","Shadow Threshold","6","0","Auto","False","0","0","0","False","0","False","Object","-1","","0.01","0.851","0.01","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":352,"pos":[-3288,768],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMaxOpNode, AmplifyShaderEditor","id":605,"pos":[-3424,736],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0.001","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":517,"pos":[-3560,848],"params":["Inherit","False","Property","_UseShadowThreshold","Shadow Threshold","5","1","[Toggle]","Auto","False","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":60,"pos":[-952,-640],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","ExtraPrePass","0","0","ExtraPrePass","7","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","True","1","1","False","","0","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","True","True","0","True","_Cull","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","0","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":62,"pos":[132.4658,-74.98228],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","ShadowCaster","0","2","ShadowCaster","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","True","False","False","False","False","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","False","False","True","1","LightMode=ShadowCaster","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":63,"pos":[132.4658,-74.98228],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","DepthOnly","0","3","DepthOnly","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","True","False","False","False","False","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","False","False","False","True","1","LightMode=DepthOnly","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":64,"pos":[132.4658,-74.98228],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","Meta","0","4","Meta","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=Meta","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":65,"pos":[132.4658,-74.98228],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","Universal2D","0","5","Universal2D","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","True","1","1","False","","0","False","","1","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=Universal2D","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":66,"pos":[132.4658,-74.98228],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","DepthNormals","0","6","DepthNormals","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","True","1","1","False","","0","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","False","False","True","1","LightMode=DepthNormalsOnly","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":67,"pos":[132.4658,-74.98228],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","GBuffer","0","7","GBuffer","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","True","1","1","False","","0","False","","1","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=UniversalGBuffer","False","True","10","d3d11","gles","metal","vulkan","xboxone","xboxseries","playstation","ps4","ps5","switch","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":71,"pos":[132.4658,5.017723],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","SceneSelectionPass","0","8","SceneSelectionPass","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","2","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=SceneSelectionPass","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":72,"pos":[132.4658,5.017723],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","ScenePickingPass","0","9","ScenePickingPass","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=Picking","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":73,"pos":[132.4658,25.01772],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","MotionVectors","0","10","MotionVectors","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","False","False","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=MotionVectors","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":74,"pos":[132.4658,25.01772],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","XRMotionVectors","0","11","XRMotionVectors","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","True","1","False","","255","False","","1","False","","7","False","","3","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","False","False","False","False","True","1","LightMode=XRMotionVectors","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":61,"pos":[-1024,-640],"params":["Float","False","True","-1","2","UnityEditor.ShaderGraphLitGUI","0","20","AmplifyShaderPack/Material Sample Translucent","94348b07e5e8bab40bd6c8a1e3df54cd","True","ForwardLit","0","1","ForwardLit","22","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","True","True","0","True","_Cull","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","5","RenderPipeline=UniversalPipeline","RenderType=TransparentCutout=RenderType","Queue=AlphaTest=Queue=0","UniversalMaterialType=Lit","AlwaysRenderMotionVectors=true","True","5","True","14","all","0","True","0","False","","False","True","1","1","False","","0","False","","1","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=UniversalForwardOnly","False","False","0","False","","0","0","Standard","71","Category","0","0","  Instanced Terrain Normals","1","0","Lighting Model","0","0","Workflow","0","638162338595068722","Surface","0","638670484830685877","  Keep Alpha","1","639038777930095059","  Refraction Model","0","0","  Blend","0","0","  Preserve Specular Lighting","0","0","Double-Sided","0","0","Alpha Clipping","1","639038777940499910","  Use Shadow Threshold","1","639038777951392542","Fragment Normal Space","0","0","Forward Only","1","639038811981025063","  Keep GBuffer","0","0","Transmission","0","0","  Transmission Shadow","0.5,False,","0","Translucency","1","639038776848690074","  Translucency Strength","1,True,_ASETranslucencyStrength","639246127463232772","  Normal Distortion","0.5,True,_ASETranslucencyNormalDistortion","639246127501705138","  Scattering","2,True,_ASETranslucencyScattering","639246127527223629","  Direct","0.9,True,_ASETranslucencyDirect","639246127555414190","  Ambient","0.1,True,_ASETranslucencyAmbient","639246127579536046","  Shadow","0.5,True,_ASETranslucencyShadow","639246127621732212","Cast Shadows","1","0","Receive Shadows","2","639038777627973294","Specular Highlights","2","639038777652883324","Environment Reflections","2","639038777674414461","Screen Space Reflections","2","0","Screen Space Reflections Contribute Transparent","2","0","Motion Vectors","1","0","  Additional Motion Vectors","1","0","  Alembic Motion Vectors","0","0","  XR Motion Vectors","0","0","_FinalColorxAlpha","0","0","Meta Pass","1","0","Override Baked GI","0","0","Extra Pre Pass","0","0","Tessellation","0","0","  Phong","0","0","  Strength","0.5,False,","0","  Type","0","0","  Tess","16,False,","0","  Min","10,False,","0","  Max","25,False,","0","  Edge Length","16,False,","0","  Max Displacement","25,False,","0","Write Depth","0","0","  Conservative","0","0","Vertex Position","1","0","Clear Coat","0","0","Main Light Shadows","1","0","  Shadow Cascades","1","0","  Soft Shadows","1","0","Additional Lights","1","0","  Additional Light Shadows","1","0","Light Cookies","1","0","Rendering Layers","1","0","Lightmaps","1","0","  Directional Lightmaps","1","0","  Realtime GI (Enlighten)","1","0","Adaptive Probe Volumes","1","0","Reflection Probe Blending","1","0","Decals","1","0","Receive SSAO","1","0","Debug Display","1","0","GPU Instancing","1","0","DOTS Instancing","1","0","LOD CrossFade","1","0","Built-in Fog","1","0","  Receive Fog","1","0","0","12","ExtraPrePass","False","ForwardLit","True","ShadowCaster","True","DepthOnly","True","Meta","True","Universal2D","True","DepthNormals","True","GBuffer","False","SceneSelectionPass","True","ScenePickingPass","True","MotionVectors","True","XRMotionVectors","False","False","","True","0"]}
{"wire":[127,0,125,0]}
{"wire":[128,0,122,0]}
{"wire":[129,0,123,0]}
{"wire":[130,0,124,0]}
{"wire":[132,0,130,0]}
{"wire":[133,0,129,0]}
{"wire":[134,0,128,0]}
{"wire":[135,0,127,0]}
{"wire":[141,0,136,1]}
{"wire":[141,1,136,2]}
{"wire":[595,0,137,0]}
{"wire":[595,1,125,0]}
{"wire":[595,2,135,0]}
{"wire":[595,3,134,0]}
{"wire":[595,4,133,0]}
{"wire":[595,5,132,0]}
{"wire":[143,0,595,0]}
{"wire":[143,1,141,0]}
{"wire":[144,0,136,3]}
{"wire":[144,1,136,4]}
{"wire":[148,0,143,0]}
{"wire":[148,1,144,0]}
{"wire":[151,0,148,0]}
{"wire":[155,0,153,0]}
{"wire":[155,1,154,0]}
{"wire":[155,7,153,1]}
{"wire":[152,0,147,30]}
{"wire":[152,1,139,0]}
{"wire":[157,0,155,0]}
{"wire":[156,0,152,0]}
{"wire":[159,0,157,1]}
{"wire":[158,0,156,0]}
{"wire":[162,0,159,0]}
{"wire":[160,0,158,0]}
{"wire":[160,1,158,0]}
{"wire":[171,0,172,0]}
{"wire":[172,0,162,0]}
{"wire":[163,0,160,0]}
{"wire":[174,0,172,0]}
{"wire":[175,0,171,0]}
{"wire":[167,1,163,0]}
{"wire":[167,0,164,0]}
{"wire":[179,0,174,0]}
{"wire":[179,4,177,0]}
{"wire":[180,0,175,0]}
{"wire":[180,4,178,0]}
{"wire":[173,0,168,0]}
{"wire":[173,1,167,0]}
{"wire":[173,2,169,0]}
{"wire":[183,0,179,0]}
{"wire":[183,1,180,0]}
{"wire":[186,0,183,0]}
{"wire":[186,1,173,0]}
{"wire":[192,0,188,0]}
{"wire":[192,1,186,0]}
{"wire":[192,2,189,0]}
{"wire":[226,0,192,0]}
{"wire":[227,0,193,0]}
{"wire":[347,0,157,1]}
{"wire":[371,0,157,0]}
{"wire":[371,1,509,0]}
{"wire":[371,2,508,0]}
{"wire":[381,0,125,0]}
{"wire":[383,0,122,0]}
{"wire":[385,0,123,0]}
{"wire":[386,0,124,0]}
{"wire":[388,0,386,0]}
{"wire":[389,0,385,0]}
{"wire":[390,0,383,0]}
{"wire":[391,0,381,0]}
{"wire":[411,0,596,0]}
{"wire":[411,1,413,0]}
{"wire":[412,0,411,0]}
{"wire":[412,1,414,0]}
{"wire":[413,0,510,1]}
{"wire":[413,1,510,2]}
{"wire":[414,0,510,3]}
{"wire":[414,1,510,4]}
{"wire":[561,0,153,1]}
{"wire":[378,0,352,0]}
{"wire":[596,0,511,0]}
{"wire":[596,1,597,0]}
{"wire":[596,2,391,0]}
{"wire":[596,3,390,0]}
{"wire":[596,4,389,0]}
{"wire":[596,5,388,0]}
{"wire":[597,0,598,0]}
{"wire":[598,0,125,0]}
{"wire":[600,0,371,0]}
{"wire":[600,1,580,0]}
{"wire":[328,0,600,1]}
{"wire":[331,0,600,0]}
{"wire":[332,0,578,0]}
{"wire":[332,1,334,0]}
{"wire":[332,2,507,0]}
{"wire":[333,0,346,0]}
{"wire":[334,0,578,0]}
{"wire":[334,1,333,0]}
{"wire":[335,0,331,0]}
{"wire":[335,1,336,0]}
{"wire":[336,0,332,0]}
{"wire":[336,1,577,0]}
{"wire":[338,0,506,0]}
{"wire":[350,0,331,0]}
{"wire":[350,1,335,0]}
{"wire":[350,2,506,0]}
{"wire":[379,0,350,0]}
{"wire":[339,0,518,0]}
{"wire":[339,1,569,0]}
{"wire":[339,7,518,1]}
{"wire":[340,0,339,0]}
{"wire":[340,1,521,0]}
{"wire":[341,0,527,0]}
{"wire":[341,1,343,0]}
{"wire":[342,0,528,0]}
{"wire":[342,1,571,0]}
{"wire":[342,7,572,0]}
{"wire":[343,0,342,0]}
{"wire":[344,0,519,0]}
{"wire":[344,1,570,0]}
{"wire":[344,7,519,1]}
{"wire":[345,0,344,0]}
{"wire":[345,1,520,0]}
{"wire":[348,0,343,1]}
{"wire":[355,0,340,0]}
{"wire":[356,0,359,0]}
{"wire":[356,1,357,0]}
{"wire":[356,2,568,0]}
{"wire":[357,0,522,0]}
{"wire":[357,1,355,0]}
{"wire":[357,2,360,0]}
{"wire":[360,0,362,0]}
{"wire":[361,0,345,0]}
{"wire":[362,0,361,0]}
{"wire":[363,0,359,0]}
{"wire":[363,1,356,0]}
{"wire":[363,2,565,0]}
{"wire":[372,0,485,0]}
{"wire":[372,1,579,0]}
{"wire":[372,2,529,0]}
{"wire":[373,0,372,0]}
{"wire":[373,1,530,0]}
{"wire":[374,0,373,0]}
{"wire":[375,0,374,0]}
{"wire":[376,0,341,0]}
{"wire":[377,0,367,0]}
{"wire":[421,0,531,0]}
{"wire":[421,1,573,0]}
{"wire":[421,7,574,0]}
{"wire":[422,0,421,0]}
{"wire":[423,0,422,0]}
{"wire":[423,1,532,0]}
{"wire":[423,2,424,0]}
{"wire":[424,0,532,0]}
{"wire":[425,0,589,0]}
{"wire":[426,0,533,0]}
{"wire":[426,1,575,0]}
{"wire":[426,7,576,0]}
{"wire":[427,0,428,0]}
{"wire":[428,0,429,0]}
{"wire":[429,0,541,0]}
{"wire":[430,0,426,0]}
{"wire":[431,0,427,0]}
{"wire":[431,1,430,0]}
{"wire":[432,0,430,1]}
{"wire":[433,0,431,0]}
{"wire":[433,1,540,0]}
{"wire":[434,0,534,0]}
{"wire":[434,1,562,0]}
{"wire":[434,7,534,1]}
{"wire":[435,0,433,0]}
{"wire":[435,1,588,0]}
{"wire":[436,0,435,0]}
{"wire":[437,0,436,0]}
{"wire":[438,0,535,0]}
{"wire":[438,1,567,0]}
{"wire":[438,7,586,0]}
{"wire":[439,0,438,0]}
{"wire":[563,0,518,1]}
{"wire":[589,0,423,0]}
{"wire":[590,0,434,4]}
{"wire":[591,0,439,0]}
{"wire":[359,0,355,0]}
{"wire":[594,0,523,0]}
{"wire":[594,1,526,0]}
{"wire":[594,2,524,0]}
{"wire":[594,3,525,0]}
{"wire":[594,4,526,0]}
{"wire":[364,0,363,0]}
{"wire":[365,0,364,0]}
{"wire":[365,1,594,0]}
{"wire":[367,0,364,0]}
{"wire":[367,1,365,0]}
{"wire":[542,0,500,0]}
{"wire":[542,1,489,0]}
{"wire":[542,7,500,1]}
{"wire":[464,0,542,0]}
{"wire":[463,0,603,0]}
{"wire":[463,1,501,0]}
{"wire":[465,0,462,0]}
{"wire":[465,1,503,0]}
{"wire":[462,0,463,0]}
{"wire":[462,1,502,0]}
{"wire":[466,0,465,0]}
{"wire":[466,1,504,0]}
{"wire":[470,0,466,0]}
{"wire":[543,0,498,0]}
{"wire":[543,1,473,0]}
{"wire":[543,7,498,1]}
{"wire":[472,0,543,0]}
{"wire":[601,0,472,0]}
{"wire":[601,1,602,0]}
{"wire":[483,0,477,0]}
{"wire":[483,1,495,0]}
{"wire":[471,0,601,0]}
{"wire":[471,1,497,0]}
{"wire":[477,0,471,0]}
{"wire":[477,1,482,0]}
{"wire":[477,2,496,0]}
{"wire":[484,0,483,0]}
{"wire":[482,0,499,0]}
{"wire":[603,0,464,0]}
{"wire":[603,1,604,0]}
{"wire":[415,0,412,0]}
{"wire":[352,0,605,0]}
{"wire":[352,1,516,0]}
{"wire":[352,2,517,0]}
{"wire":[605,0,193,0]}
{"wire":[61,0,555,0]}
{"wire":[61,1,553,0]}
{"wire":[61,9,587,0]}
{"wire":[61,4,557,0]}
{"wire":[61,5,582,0]}
{"wire":[61,6,584,0]}
{"wire":[61,7,585,0]}
{"wire":[61,16,554,0]}
{"wire":[61,15,556,0]}
ASEEND*/
//CHKSM=DF7501221B597B6D6C9F18C06C9A9DDD1301D000