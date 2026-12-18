// Made with Amplify Shader Editor v1.9.9.16
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "AmplifyShaderPack/Material Sample Simple"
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


		//_TransmissionShadow( "Transmission Shadow", Range( 0, 1 ) ) = 0.5
		//_TransStrength( "Trans Strength", Range( 0, 50 ) ) = 1
		//_TransNormal( "Trans Normal Distortion", Range( 0, 1 ) ) = 0.5
		//_TransScattering( "Trans Scattering", Range( 1, 50 ) ) = 2
		//_TransDirect( "Trans Direct", Range( 0, 1 ) ) = 0.9
		//_TransAmbient( "Trans Ambient", Range( 0, 1 ) ) = 0.1
		//_TransShadow( "Trans Shadow", Range( 0, 1 ) ) = 0.5

		//_TessPhongStrength( "Tess Phong Strength", Range( 0, 1 ) ) = 0.5
		//_TessValue( "Tess Max Tessellation", Range( 1, 32 ) ) = 16
		//_TessMin( "Tess Min Distance", Float ) = 10
		//_TessMax( "Tess Max Distance", Float ) = 25
		//_TessEdgeLength ( "Tess Edge length", Range( 2, 50 ) ) = 16
		//_TessMaxDisp( "Tess Max Displacement", Float ) = 25

		//_InstancedTerrainNormals("Instanced Terrain Normals", Float) = 1.0

		[ToggleOff(_SPECULARHIGHLIGHTS_OFF)] _SpecularHighlights("Specular Highlights", Float) = 1.0
		//[ToggleOff] _EnvironmentReflections("Environment Reflections", Float) = 1.0
		[HideInInspector][ToggleOff] _ScreenSpaceReflections("Screen Space Reflections", Float) = 1.0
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

		

		

		

		Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="TransparentCutout" "Queue"="AlphaTest" "UniversalMaterialType"="SimpleLit" "AlwaysRenderMotionVectors"="true" }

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
			Tags { "LightMode"="UniversalForward" }

			Blend One Zero, One Zero
			ZWrite On
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA

			

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma shader_feature_local_fragment _SCREENSPACEREFLECTIONS_OFF
			#pragma multi_compile_fragment _ _SCREEN_SPACE_OCCLUSION
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile_instancing
			#pragma instancing_options renderinglayer
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define ASE_LIGHTING_SIMPLE
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#pragma shader_feature_local_fragment _RECEIVE_SHADOWS_OFF
			#pragma shader_feature_local_fragment _SPECULARHIGHLIGHTS_OFF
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
			float _Cull;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _AlphaCutoffShadow;
			float _UseShadowThreshold;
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

				float2 switchByIndex525 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex525 = input.ase_texcoord7.xy;
						break;
					}
					case 1:
					{
						switchByIndex525 = input.ase_texcoord7.zw;
						break;
					}
					case 2:
					{
						switchByIndex525 = input.ase_texcoord8.xy;
						break;
					}
					case 3:
					{
						switchByIndex525 = input.ase_texcoord8.zw;
						break;
					}
					default:
					switchByIndex525 = input.ase_texcoord7.xy;
					break;
				}
				float2 appendResult54 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult57 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST64 = ( ( switchByIndex525 * appendResult54 ) + appendResult57 );
				float4 alphaSplitRGBA70 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float4 alphaSplitRGBA276 = SAMPLE_TEXTURE2D( _MetallicGlossMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float3 Output_Metallic315 = ( _Metallic * alphaSplitRGBA276.xyz );
				float3 specularColor534 = (0).xxx;
				float oneMinusReflectivity534 = 0;
				float3 diffuseColor534 = ASEDiffuseAndSpecularFromMetallic( ( alphaSplitRGBA70.xyz * _BaseColor * _Brightness ), Output_Metallic315.x, specularColor534, oneMinusReflectivity534 );
				float2 switchByIndex526 = ( float2 )0;
				switch( (int)_UVDetail )
				{
					case 0:
					{
						switchByIndex526 = input.ase_texcoord7.xy;
						break;
					}
					case 1:
					{
						switchByIndex526 = input.ase_texcoord7.zw;
						break;
					}
					case 2:
					{
						switchByIndex526 = input.ase_texcoord8.xy;
						break;
					}
					case 3:
					{
						switchByIndex526 = input.ase_texcoord8.zw;
						break;
					}
					default:
					{
						switchByIndex526 = input.ase_texcoord7.xy;
						break;
					}
				}
				float2 appendResult353 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult354 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST355 = ( ( switchByIndex526 * appendResult353 ) + appendResult354 );
				float3 DetailMap390 = (SAMPLE_TEXTURE2D( _DetailAlbedoMap, sampler_BaseMap, UV__DetailAlbedoMap_ST355 )).rgb;
				float3 lerpResult262 = lerp( DetailMap390 , ( DetailMap390 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A382 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST355 ).a;
				float3 lerpResult287 = lerp( diffuseColor534 , ( diffuseColor534 * lerp( float3( 1.0 , 1.0 , 1.0 ) , lerpResult262 , DetailMask_A382 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color318 = lerpResult287;
				
				float3 unpack272 = UnpackNormalScale( SAMPLE_TEXTURE2D( _BumpMap, sampler_BumpMap, UV__BaseMap_ST64 ), _BumpScale );
				unpack272.z = lerp( 1, unpack272.z, saturate(_BumpScale) );
				float3 unpack281 = UnpackNormalScale( SAMPLE_TEXTURE2D( _DetailNormalMap, sampler_DetailNormalMap, UV__DetailAlbedoMap_ST355 ), _DetailNormalMapScale );
				unpack281.z = lerp( 1, unpack281.z, saturate(_DetailNormalMapScale) );
				float2 weightedBlendVar295 = float2( 0.5,0.5 );
				float3 weightedBlend295 = ( weightedBlendVar295.x*unpack272 + weightedBlendVar295.y*unpack281 );
				float3 lerpResult293 = lerp( unpack272 , weightedBlend295 , DetailMask_A382);
				float ENABLE_DETAIL270 = _DETAIL_MULX2;
				float3 lerpResult301 = lerp( unpack272 , lerpResult293 , ENABLE_DETAIL270);
				float3 _DoubleSidedConstantsNone3 = float3(1,1,1);
				float3 switchByIndex532 = ( float3 )0;
				switch( (int)_DoubleSidedNormalMode )
				{
					case 0:
					{
						switchByIndex532 = float3( -1, -1, -1 );
						break;
					}
					case 1:
					{
						switchByIndex532 = float3( 1, 1, -1 );
						break;
					}
					case 2:
					switchByIndex532 = _DoubleSidedConstantsNone3;
					break;
					default:
					switchByIndex532 = _DoubleSidedConstantsNone3;
					break;
				}
				float3 switchResult305 = (((IsFrontFace>0)?(lerpResult301):(( lerpResult301 * switchByIndex532 ))));
				float3 Output_Normal316 = switchResult305;
				
				float4 alphaSplitRGBA374 = SAMPLE_TEXTURE2D( _SpecGlossMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float3 Specular_Color_from_Metallic257 = specularColor534;
				float3 Output_Specular385 = saturate( ( ( ( (_SpecColor).rgb * alphaSplitRGBA374.xyz ) * _SpecularStrength ) + Specular_Color_from_Metallic257 ) );
				
				float Alpha_SpecGlossMap376 = alphaSplitRGBA374.w;
				float temp_output_70_1 = alphaSplitRGBA70.w;
				float Alpha_BaseColor284 = temp_output_70_1;
				float lerpResult310 = lerp( Alpha_SpecGlossMap376 , Alpha_BaseColor284 , _Smoothnesstexturechannel);
				float Output_Smoothness314 = saturate( ( lerpResult310 * _Glossiness ) );
				
				float3 Output_Occlusion368 = saturate( ((SAMPLE_TEXTURE2D( _OcclusionMap, sampler_BaseMap, UV__BaseMap_ST64 )).rgb*_OcclusionStrength + ( 1.0 - _OcclusionStrength )) );
				
				float staticSwitch80 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch80 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72750 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float dotResult66 = dot( normalizeResult79_g72750 , ViewDirWS );
					float temp_output_71_0 = ( 1.0 - abs( dotResult66 ) );
					staticSwitch80 = ( 1.0 - ( temp_output_71_0 * temp_output_71_0 ) );
				}
				#endif
				float lerpResult87 = lerp( 1.0 , staticSwitch80 , _EnableClipGlancingAngle);
				float lerpResult118 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_70_1 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_70_1 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult87 ) , _AlphaClip);
				float Output_Alpha152 = lerpResult118;
				
				float Output_Alpha_Clip_Threshold156 = _Cutoff;
				
				float lerpResult289 = lerp( max( _Cutoff, 0.001 ) , _AlphaCutoffShadow , _UseShadowThreshold);
				float Output_Alpha_Clip_Threshold_Shadow317 = lerpResult289;
				

				float3 BaseColor = Output_Base_Color318;
				float3 Normal = Output_Normal316;
				float3 Specular = Output_Specular385;
				float Metallic = 0;
				float Smoothness = Output_Smoothness314;
				float Occlusion = Output_Occlusion368.x;
				float3 Emission = 0;
				float Alpha = Output_Alpha152;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold156;
					float AlphaClipThresholdShadow = Output_Alpha_Clip_Threshold_Shadow317;
				#endif
				float3 BakedGI = 0;
				float3 RefractionColor = 1;
				float RefractionIndex = 1;
				float3 Transmission = 1;
				float3 Translucency = 1;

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
					float shadow = _TransShadow;
					float normal = _TransNormal;
					float scattering = _TransScattering;
					float direct = _TransDirect;
					float ambient = _TransAmbient;
					float strength = _TransStrength;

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
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile_instancing
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define ASE_LIGHTING_SIMPLE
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
			float _Cull;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _AlphaCutoffShadow;
			float _UseShadowThreshold;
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

				float2 switchByIndex525 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex525 = input.ase_texcoord1.xy;
						break;
					}
					case 1:
					{
						switchByIndex525 = input.ase_texcoord1.zw;
						break;
					}
					case 2:
					{
						switchByIndex525 = input.ase_texcoord2.xy;
						break;
					}
					case 3:
					{
						switchByIndex525 = input.ase_texcoord2.zw;
						break;
					}
					default:
					switchByIndex525 = input.ase_texcoord1.xy;
					break;
				}
				float2 appendResult54 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult57 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST64 = ( ( switchByIndex525 * appendResult54 ) + appendResult57 );
				float4 alphaSplitRGBA70 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float staticSwitch80 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch80 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72750 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult66 = dot( normalizeResult79_g72750 , ase_viewDirSafeWS );
					float temp_output_71_0 = ( 1.0 - abs( dotResult66 ) );
					staticSwitch80 = ( 1.0 - ( temp_output_71_0 * temp_output_71_0 ) );
				}
				#endif
				float lerpResult87 = lerp( 1.0 , staticSwitch80 , _EnableClipGlancingAngle);
				float lerpResult118 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA70.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA70.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult87 ) , _AlphaClip);
				float Output_Alpha152 = lerpResult118;
				
				float Output_Alpha_Clip_Threshold156 = _Cutoff;
				
				float lerpResult289 = lerp( max( _Cutoff, 0.001 ) , _AlphaCutoffShadow , _UseShadowThreshold);
				float Output_Alpha_Clip_Threshold_Shadow317 = lerpResult289;
				

				float Alpha = Output_Alpha152;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold156;
					float AlphaClipThresholdShadow = Output_Alpha_Clip_Threshold_Shadow317;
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
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile_instancing
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define ASE_LIGHTING_SIMPLE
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
			float _Cull;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _AlphaCutoffShadow;
			float _UseShadowThreshold;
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

				float2 switchByIndex525 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex525 = input.ase_texcoord1.xy;
						break;
					}
					case 1:
					{
						switchByIndex525 = input.ase_texcoord1.zw;
						break;
					}
					case 2:
					{
						switchByIndex525 = input.ase_texcoord2.xy;
						break;
					}
					case 3:
					{
						switchByIndex525 = input.ase_texcoord2.zw;
						break;
					}
					default:
					switchByIndex525 = input.ase_texcoord1.xy;
					break;
				}
				float2 appendResult54 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult57 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST64 = ( ( switchByIndex525 * appendResult54 ) + appendResult57 );
				float4 alphaSplitRGBA70 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float staticSwitch80 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch80 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72750 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult66 = dot( normalizeResult79_g72750 , ase_viewDirSafeWS );
					float temp_output_71_0 = ( 1.0 - abs( dotResult66 ) );
					staticSwitch80 = ( 1.0 - ( temp_output_71_0 * temp_output_71_0 ) );
				}
				#endif
				float lerpResult87 = lerp( 1.0 , staticSwitch80 , _EnableClipGlancingAngle);
				float lerpResult118 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA70.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA70.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult87 ) , _AlphaClip);
				float Output_Alpha152 = lerpResult118;
				
				float Output_Alpha_Clip_Threshold156 = _Cutoff;
				

				float Alpha = Output_Alpha152;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold156;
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
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define ASE_LIGHTING_SIMPLE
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
			float _Cull;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _AlphaCutoffShadow;
			float _UseShadowThreshold;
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

				float2 switchByIndex525 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex525 = input.ase_texcoord3.xy;
						break;
					}
					case 1:
					{
						switchByIndex525 = input.ase_texcoord3.zw;
						break;
					}
					case 2:
					{
						switchByIndex525 = input.ase_texcoord4.xy;
						break;
					}
					case 3:
					{
						switchByIndex525 = input.ase_texcoord4.zw;
						break;
					}
					default:
					switchByIndex525 = input.ase_texcoord3.xy;
					break;
				}
				float2 appendResult54 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult57 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST64 = ( ( switchByIndex525 * appendResult54 ) + appendResult57 );
				float4 alphaSplitRGBA70 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float4 alphaSplitRGBA276 = SAMPLE_TEXTURE2D( _MetallicGlossMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float3 Output_Metallic315 = ( _Metallic * alphaSplitRGBA276.xyz );
				float3 specularColor534 = (0).xxx;
				float oneMinusReflectivity534 = 0;
				float3 diffuseColor534 = ASEDiffuseAndSpecularFromMetallic( ( alphaSplitRGBA70.xyz * _BaseColor * _Brightness ), Output_Metallic315.x, specularColor534, oneMinusReflectivity534 );
				float2 switchByIndex526 = ( float2 )0;
				switch( (int)_UVDetail )
				{
					case 0:
					{
						switchByIndex526 = input.ase_texcoord3.xy;
						break;
					}
					case 1:
					{
						switchByIndex526 = input.ase_texcoord3.zw;
						break;
					}
					case 2:
					{
						switchByIndex526 = input.ase_texcoord4.xy;
						break;
					}
					case 3:
					{
						switchByIndex526 = input.ase_texcoord4.zw;
						break;
					}
					default:
					{
						switchByIndex526 = input.ase_texcoord3.xy;
						break;
					}
				}
				float2 appendResult353 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult354 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST355 = ( ( switchByIndex526 * appendResult353 ) + appendResult354 );
				float3 DetailMap390 = (SAMPLE_TEXTURE2D( _DetailAlbedoMap, sampler_BaseMap, UV__DetailAlbedoMap_ST355 )).rgb;
				float3 lerpResult262 = lerp( DetailMap390 , ( DetailMap390 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A382 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST355 ).a;
				float3 lerpResult287 = lerp( diffuseColor534 , ( diffuseColor534 * lerp( float3( 1.0 , 1.0 , 1.0 ) , lerpResult262 , DetailMask_A382 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color318 = lerpResult287;
				
				float staticSwitch80 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch80 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72750 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult66 = dot( normalizeResult79_g72750 , ase_viewDirSafeWS );
					float temp_output_71_0 = ( 1.0 - abs( dotResult66 ) );
					staticSwitch80 = ( 1.0 - ( temp_output_71_0 * temp_output_71_0 ) );
				}
				#endif
				float lerpResult87 = lerp( 1.0 , staticSwitch80 , _EnableClipGlancingAngle);
				float lerpResult118 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA70.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA70.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult87 ) , _AlphaClip);
				float Output_Alpha152 = lerpResult118;
				
				float Output_Alpha_Clip_Threshold156 = _Cutoff;
				

				float3 BaseColor = Output_Base_Color318;
				float3 Emission = 0;
				float Alpha = Output_Alpha152;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold156;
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
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define ASE_LIGHTING_SIMPLE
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
			float _Cull;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _AlphaCutoffShadow;
			float _UseShadowThreshold;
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

				float2 switchByIndex525 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex525 = input.ase_texcoord1.xy;
						break;
					}
					case 1:
					{
						switchByIndex525 = input.ase_texcoord1.zw;
						break;
					}
					case 2:
					{
						switchByIndex525 = input.ase_texcoord2.xy;
						break;
					}
					case 3:
					{
						switchByIndex525 = input.ase_texcoord2.zw;
						break;
					}
					default:
					switchByIndex525 = input.ase_texcoord1.xy;
					break;
				}
				float2 appendResult54 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult57 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST64 = ( ( switchByIndex525 * appendResult54 ) + appendResult57 );
				float4 alphaSplitRGBA70 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float4 alphaSplitRGBA276 = SAMPLE_TEXTURE2D( _MetallicGlossMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float3 Output_Metallic315 = ( _Metallic * alphaSplitRGBA276.xyz );
				float3 specularColor534 = (0).xxx;
				float oneMinusReflectivity534 = 0;
				float3 diffuseColor534 = ASEDiffuseAndSpecularFromMetallic( ( alphaSplitRGBA70.xyz * _BaseColor * _Brightness ), Output_Metallic315.x, specularColor534, oneMinusReflectivity534 );
				float2 switchByIndex526 = ( float2 )0;
				switch( (int)_UVDetail )
				{
					case 0:
					{
						switchByIndex526 = input.ase_texcoord1.xy;
						break;
					}
					case 1:
					{
						switchByIndex526 = input.ase_texcoord1.zw;
						break;
					}
					case 2:
					{
						switchByIndex526 = input.ase_texcoord2.xy;
						break;
					}
					case 3:
					{
						switchByIndex526 = input.ase_texcoord2.zw;
						break;
					}
					default:
					{
						switchByIndex526 = input.ase_texcoord1.xy;
						break;
					}
				}
				float2 appendResult353 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult354 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST355 = ( ( switchByIndex526 * appendResult353 ) + appendResult354 );
				float3 DetailMap390 = (SAMPLE_TEXTURE2D( _DetailAlbedoMap, sampler_BaseMap, UV__DetailAlbedoMap_ST355 )).rgb;
				float3 lerpResult262 = lerp( DetailMap390 , ( DetailMap390 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A382 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST355 ).a;
				float3 lerpResult287 = lerp( diffuseColor534 , ( diffuseColor534 * lerp( float3( 1.0 , 1.0 , 1.0 ) , lerpResult262 , DetailMask_A382 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color318 = lerpResult287;
				
				float staticSwitch80 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch80 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72750 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult66 = dot( normalizeResult79_g72750 , ase_viewDirSafeWS );
					float temp_output_71_0 = ( 1.0 - abs( dotResult66 ) );
					staticSwitch80 = ( 1.0 - ( temp_output_71_0 * temp_output_71_0 ) );
				}
				#endif
				float lerpResult87 = lerp( 1.0 , staticSwitch80 , _EnableClipGlancingAngle);
				float lerpResult118 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA70.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA70.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult87 ) , _AlphaClip);
				float Output_Alpha152 = lerpResult118;
				
				float Output_Alpha_Clip_Threshold156 = _Cutoff;
				

				float3 BaseColor = Output_Base_Color318;
				float Alpha = Output_Alpha152;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold156;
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
			Tags { "LightMode"="DepthNormals" }

			ZWrite On
			Blend One Zero
			ZTest LEqual
			ZWrite On

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma shader_feature_local_fragment _SCREENSPACEREFLECTIONS_OFF
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile_instancing
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define ASE_LIGHTING_SIMPLE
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
			float _Cull;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _AlphaCutoffShadow;
			float _UseShadowThreshold;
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

				float2 switchByIndex525 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex525 = input.ase_texcoord3.xy;
						break;
					}
					case 1:
					{
						switchByIndex525 = input.ase_texcoord3.zw;
						break;
					}
					case 2:
					{
						switchByIndex525 = input.ase_texcoord4.xy;
						break;
					}
					case 3:
					{
						switchByIndex525 = input.ase_texcoord4.zw;
						break;
					}
					default:
					switchByIndex525 = input.ase_texcoord3.xy;
					break;
				}
				float2 appendResult54 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult57 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST64 = ( ( switchByIndex525 * appendResult54 ) + appendResult57 );
				float3 unpack272 = UnpackNormalScale( SAMPLE_TEXTURE2D( _BumpMap, sampler_BumpMap, UV__BaseMap_ST64 ), _BumpScale );
				unpack272.z = lerp( 1, unpack272.z, saturate(_BumpScale) );
				float2 switchByIndex526 = ( float2 )0;
				switch( (int)_UVDetail )
				{
					case 0:
					{
						switchByIndex526 = input.ase_texcoord3.xy;
						break;
					}
					case 1:
					{
						switchByIndex526 = input.ase_texcoord3.zw;
						break;
					}
					case 2:
					{
						switchByIndex526 = input.ase_texcoord4.xy;
						break;
					}
					case 3:
					{
						switchByIndex526 = input.ase_texcoord4.zw;
						break;
					}
					default:
					{
						switchByIndex526 = input.ase_texcoord3.xy;
						break;
					}
				}
				float2 appendResult353 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult354 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST355 = ( ( switchByIndex526 * appendResult353 ) + appendResult354 );
				float3 unpack281 = UnpackNormalScale( SAMPLE_TEXTURE2D( _DetailNormalMap, sampler_DetailNormalMap, UV__DetailAlbedoMap_ST355 ), _DetailNormalMapScale );
				unpack281.z = lerp( 1, unpack281.z, saturate(_DetailNormalMapScale) );
				float2 weightedBlendVar295 = float2( 0.5,0.5 );
				float3 weightedBlend295 = ( weightedBlendVar295.x*unpack272 + weightedBlendVar295.y*unpack281 );
				float DetailMask_A382 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST355 ).a;
				float3 lerpResult293 = lerp( unpack272 , weightedBlend295 , DetailMask_A382);
				float ENABLE_DETAIL270 = _DETAIL_MULX2;
				float3 lerpResult301 = lerp( unpack272 , lerpResult293 , ENABLE_DETAIL270);
				float3 _DoubleSidedConstantsNone3 = float3(1,1,1);
				float3 switchByIndex532 = ( float3 )0;
				switch( (int)_DoubleSidedNormalMode )
				{
					case 0:
					{
						switchByIndex532 = float3( -1, -1, -1 );
						break;
					}
					case 1:
					{
						switchByIndex532 = float3( 1, 1, -1 );
						break;
					}
					case 2:
					switchByIndex532 = _DoubleSidedConstantsNone3;
					break;
					default:
					switchByIndex532 = _DoubleSidedConstantsNone3;
					break;
				}
				float3 switchResult305 = (((IsFrontFace>0)?(lerpResult301):(( lerpResult301 * switchByIndex532 ))));
				float3 Output_Normal316 = switchResult305;
				
				float4 alphaSplitRGBA374 = SAMPLE_TEXTURE2D( _SpecGlossMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float Alpha_SpecGlossMap376 = alphaSplitRGBA374.w;
				float4 alphaSplitRGBA70 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float temp_output_70_1 = alphaSplitRGBA70.w;
				float Alpha_BaseColor284 = temp_output_70_1;
				float lerpResult310 = lerp( Alpha_SpecGlossMap376 , Alpha_BaseColor284 , _Smoothnesstexturechannel);
				float Output_Smoothness314 = saturate( ( lerpResult310 * _Glossiness ) );
				
				float staticSwitch80 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch80 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72750 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult66 = dot( normalizeResult79_g72750 , ase_viewDirSafeWS );
					float temp_output_71_0 = ( 1.0 - abs( dotResult66 ) );
					staticSwitch80 = ( 1.0 - ( temp_output_71_0 * temp_output_71_0 ) );
				}
				#endif
				float lerpResult87 = lerp( 1.0 , staticSwitch80 , _EnableClipGlancingAngle);
				float lerpResult118 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_70_1 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_70_1 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult87 ) , _AlphaClip);
				float Output_Alpha152 = lerpResult118;
				
				float Output_Alpha_Clip_Threshold156 = _Cutoff;
				

				float3 Normal = Output_Normal316;
				float Smoothness = Output_Smoothness314;
				float Alpha = Output_Alpha152;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold156;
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
			
			Name "GBuffer"
			Tags { "LightMode"="UniversalGBuffer" }

			Blend One Zero, One Zero
			ZWrite On
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA
			

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma shader_feature_local_fragment _SCREENSPACEREFLECTIONS_OFF
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile_instancing
			#pragma instancing_options renderinglayer
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define ASE_LIGHTING_SIMPLE
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#pragma shader_feature_local_fragment _RECEIVE_SHADOWS_OFF
			#pragma shader_feature_local_fragment _SPECULARHIGHLIGHTS_OFF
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


			// Deferred Rendering Path does not support the OpenGL-based graphics API:
			// Desktop OpenGL, OpenGL ES 3.0, WebGL 2.0.
			#pragma exclude_renderers glcore gles3 switch2 webgpu 

			#if ( UNITY_VERSION >= 60070000 )
			#pragma multi_compile _ _EXPOSURE
			#endif

			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN

			#if ( UNITY_VERSION >= 60000058 )
			#pragma multi_compile _ EVALUATE_SH_MIXED EVALUATE_SH_VERTEX
			#endif

			#pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
			#pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH

			#if ( UNITY_VERSION >= 60030000 )
			#pragma multi_compile_fragment _ _SCREEN_SPACE_IRRADIANCE
			#endif

			#if ( UNITY_VERSION >= 60060000 ) && defined( ASE_SCREEN_SPACE_REFLECTIONS )
			#pragma multi_compile_fragment _ _SCREEN_SPACE_REFLECTION
			#endif

			#pragma multi_compile_fragment _ _DBUFFER_MRT1 _DBUFFER_MRT2 _DBUFFER_MRT3
			#pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
			#pragma multi_compile_fragment _ _RENDER_PASS_ENABLED

			#if ( UNITY_VERSION >= 60070000 )
			#pragma multi_compile_fragment _ _CLUSTER_LIGHT_LOOP
			#elif ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile _ _CLUSTER_LIGHT_LOOP
			#endif

			#pragma multi_compile _ LIGHTMAP_SHADOW_MIXING

			#if ( UNITY_VERSION < 60070000 )
			#pragma multi_compile _ _MIXED_LIGHTING_SUBTRACTIVE
			#endif

			#pragma multi_compile _ SHADOWS_SHADOWMASK
			#pragma multi_compile _ DIRLIGHTMAP_COMBINED
			#pragma multi_compile _ USE_LEGACY_LIGHTMAPS
			#pragma multi_compile _ LIGHTMAP_ON

			#if ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile _ LIGHTMAP_BICUBIC_SAMPLING
			#endif

			#if ( UNITY_VERSION >= 60030000 )
			#pragma multi_compile_fragment _ REFLECTION_PROBE_ROTATION
			#endif

			#pragma multi_compile _ DYNAMICLIGHTMAP_ON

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

			#define SHADERPASS SHADERPASS_GBUFFER

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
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
			float _Cull;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _AlphaCutoffShadow;
			float _UseShadowThreshold;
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


			#if ( UNITY_VERSION >= 60010000 )
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/GBufferOutput.hlsl"
			#else
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/UnityGBuffer.hlsl"
			#endif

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
						// @diogo: no fog applied in GBuffer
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

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS)
					#if ( UNITY_VERSION >= 60070000 )
						float4 shadowCoord = TransformWorldToShadowCoord( input.positionWS, false );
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

				float2 switchByIndex525 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex525 = input.ase_texcoord7.xy;
						break;
					}
					case 1:
					{
						switchByIndex525 = input.ase_texcoord7.zw;
						break;
					}
					case 2:
					{
						switchByIndex525 = input.ase_texcoord8.xy;
						break;
					}
					case 3:
					{
						switchByIndex525 = input.ase_texcoord8.zw;
						break;
					}
					default:
					switchByIndex525 = input.ase_texcoord7.xy;
					break;
				}
				float2 appendResult54 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult57 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST64 = ( ( switchByIndex525 * appendResult54 ) + appendResult57 );
				float4 alphaSplitRGBA70 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float4 alphaSplitRGBA276 = SAMPLE_TEXTURE2D( _MetallicGlossMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float3 Output_Metallic315 = ( _Metallic * alphaSplitRGBA276.xyz );
				float3 specularColor534 = (0).xxx;
				float oneMinusReflectivity534 = 0;
				float3 diffuseColor534 = ASEDiffuseAndSpecularFromMetallic( ( alphaSplitRGBA70.xyz * _BaseColor * _Brightness ), Output_Metallic315.x, specularColor534, oneMinusReflectivity534 );
				float2 switchByIndex526 = ( float2 )0;
				switch( (int)_UVDetail )
				{
					case 0:
					{
						switchByIndex526 = input.ase_texcoord7.xy;
						break;
					}
					case 1:
					{
						switchByIndex526 = input.ase_texcoord7.zw;
						break;
					}
					case 2:
					{
						switchByIndex526 = input.ase_texcoord8.xy;
						break;
					}
					case 3:
					{
						switchByIndex526 = input.ase_texcoord8.zw;
						break;
					}
					default:
					{
						switchByIndex526 = input.ase_texcoord7.xy;
						break;
					}
				}
				float2 appendResult353 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult354 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST355 = ( ( switchByIndex526 * appendResult353 ) + appendResult354 );
				float3 DetailMap390 = (SAMPLE_TEXTURE2D( _DetailAlbedoMap, sampler_BaseMap, UV__DetailAlbedoMap_ST355 )).rgb;
				float3 lerpResult262 = lerp( DetailMap390 , ( DetailMap390 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A382 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST355 ).a;
				float3 lerpResult287 = lerp( diffuseColor534 , ( diffuseColor534 * lerp( float3( 1.0 , 1.0 , 1.0 ) , lerpResult262 , DetailMask_A382 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color318 = lerpResult287;
				
				float3 unpack272 = UnpackNormalScale( SAMPLE_TEXTURE2D( _BumpMap, sampler_BumpMap, UV__BaseMap_ST64 ), _BumpScale );
				unpack272.z = lerp( 1, unpack272.z, saturate(_BumpScale) );
				float3 unpack281 = UnpackNormalScale( SAMPLE_TEXTURE2D( _DetailNormalMap, sampler_DetailNormalMap, UV__DetailAlbedoMap_ST355 ), _DetailNormalMapScale );
				unpack281.z = lerp( 1, unpack281.z, saturate(_DetailNormalMapScale) );
				float2 weightedBlendVar295 = float2( 0.5,0.5 );
				float3 weightedBlend295 = ( weightedBlendVar295.x*unpack272 + weightedBlendVar295.y*unpack281 );
				float3 lerpResult293 = lerp( unpack272 , weightedBlend295 , DetailMask_A382);
				float ENABLE_DETAIL270 = _DETAIL_MULX2;
				float3 lerpResult301 = lerp( unpack272 , lerpResult293 , ENABLE_DETAIL270);
				float3 _DoubleSidedConstantsNone3 = float3(1,1,1);
				float3 switchByIndex532 = ( float3 )0;
				switch( (int)_DoubleSidedNormalMode )
				{
					case 0:
					{
						switchByIndex532 = float3( -1, -1, -1 );
						break;
					}
					case 1:
					{
						switchByIndex532 = float3( 1, 1, -1 );
						break;
					}
					case 2:
					switchByIndex532 = _DoubleSidedConstantsNone3;
					break;
					default:
					switchByIndex532 = _DoubleSidedConstantsNone3;
					break;
				}
				float3 switchResult305 = (((IsFrontFace>0)?(lerpResult301):(( lerpResult301 * switchByIndex532 ))));
				float3 Output_Normal316 = switchResult305;
				
				float4 alphaSplitRGBA374 = SAMPLE_TEXTURE2D( _SpecGlossMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float3 Specular_Color_from_Metallic257 = specularColor534;
				float3 Output_Specular385 = saturate( ( ( ( (_SpecColor).rgb * alphaSplitRGBA374.xyz ) * _SpecularStrength ) + Specular_Color_from_Metallic257 ) );
				
				float Alpha_SpecGlossMap376 = alphaSplitRGBA374.w;
				float temp_output_70_1 = alphaSplitRGBA70.w;
				float Alpha_BaseColor284 = temp_output_70_1;
				float lerpResult310 = lerp( Alpha_SpecGlossMap376 , Alpha_BaseColor284 , _Smoothnesstexturechannel);
				float Output_Smoothness314 = saturate( ( lerpResult310 * _Glossiness ) );
				
				float3 Output_Occlusion368 = saturate( ((SAMPLE_TEXTURE2D( _OcclusionMap, sampler_BaseMap, UV__BaseMap_ST64 )).rgb*_OcclusionStrength + ( 1.0 - _OcclusionStrength )) );
				
				float staticSwitch80 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch80 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72750 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float dotResult66 = dot( normalizeResult79_g72750 , ViewDirWS );
					float temp_output_71_0 = ( 1.0 - abs( dotResult66 ) );
					staticSwitch80 = ( 1.0 - ( temp_output_71_0 * temp_output_71_0 ) );
				}
				#endif
				float lerpResult87 = lerp( 1.0 , staticSwitch80 , _EnableClipGlancingAngle);
				float lerpResult118 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_70_1 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_70_1 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult87 ) , _AlphaClip);
				float Output_Alpha152 = lerpResult118;
				
				float Output_Alpha_Clip_Threshold156 = _Cutoff;
				
				float lerpResult289 = lerp( max( _Cutoff, 0.001 ) , _AlphaCutoffShadow , _UseShadowThreshold);
				float Output_Alpha_Clip_Threshold_Shadow317 = lerpResult289;
				

				float3 BaseColor = Output_Base_Color318;
				float3 Normal = Output_Normal316;
				float3 Specular = Output_Specular385;
				float Metallic = 0;
				float Smoothness = Output_Smoothness314;
				float Occlusion = Output_Occlusion368.x;
				float3 Emission = 0;
				float Alpha = Output_Alpha152;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold156;
					float AlphaClipThresholdShadow = Output_Alpha_Clip_Threshold_Shadow317;
				#endif
				float3 BakedGI = 0;
				float3 RefractionColor = 1;
				float RefractionIndex = 1;
				float3 Transmission = 1;
				float3 Translucency = 1;

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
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
						ShadowCoord = TransformWorldToShadowCoord( PositionWS, false );
					#else
						ShadowCoord = TransformWorldToShadowCoord( PositionWS );
					#endif
				#endif

				InputData inputData = (InputData)0;
				inputData.positionWS = PositionWS;
				inputData.positionCS = input.positionCS;
				inputData.normalizedScreenSpaceUV = ScreenPosNorm.xy;
				inputData.shadowCoord = ShadowCoord;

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
				#else
					inputData.normalWS = NormalWS;
				#endif

				inputData.normalWS = NormalizeNormalPerPixel(inputData.normalWS);
				inputData.viewDirectionWS = SafeNormalize( ViewDirWS );

				#ifdef ASE_FOG
					// @diogo: no fog applied in GBuffer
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
						inputData.shadowMask);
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

				#ifdef _DBUFFER
					ApplyDecal(input.positionCS,
						BaseColor,
						Specular,
						inputData.normalWS,
						Metallic,
						Occlusion,
						Smoothness);
				#endif

				BRDFData brdfData;
				InitializeBRDFData(BaseColor, Metallic, Specular, Smoothness, Alpha, brdfData);

				Light mainLight = GetMainLight(inputData.shadowCoord, inputData.positionWS, inputData.shadowMask);
				ASE_LIGHT_ACCUM4 color;
				MixRealtimeAndBakedGI(mainLight, inputData.normalWS, inputData.bakedGI, inputData.shadowMask);

			#if ( UNITY_VERSION >= 60010000 )
				color.rgb = GlobalIllumination(brdfData, (BRDFData)0, 0,
                              inputData.bakedGI, Occlusion, inputData.positionWS,
                              inputData.normalWS, inputData.viewDirectionWS, inputData.normalizedScreenSpaceUV);
			#else
				color.rgb = GlobalIllumination(brdfData, inputData.bakedGI, Occlusion, inputData.positionWS, inputData.normalWS, inputData.viewDirectionWS);
			#endif

				color.a = Alpha;

				#ifdef ASE_FINAL_COLOR_ALPHA_MULTIPLY
					color.rgb *= color.a;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

			#if ( UNITY_VERSION >= 60070000 )
				return PackGBuffersBRDFData(brdfData, inputData, Smoothness, ClampExposed(inputData.preExposureMultiplier * (Emission + color.rgb)), Occlusion);
			#elif ( UNITY_VERSION >= 60010000 )
				return PackGBuffersBRDFData(brdfData, inputData, Smoothness, Emission + color.rgb, Occlusion);
			#else
				return BRDFDataToGbuffer(brdfData, inputData, Smoothness, Emission + color.rgb, Occlusion);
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
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile_instancing
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define ASE_LIGHTING_SIMPLE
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
			float _Cull;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _AlphaCutoffShadow;
			float _UseShadowThreshold;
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

				float2 switchByIndex525 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex525 = input.ase_texcoord1.xy;
						break;
					}
					case 1:
					{
						switchByIndex525 = input.ase_texcoord1.zw;
						break;
					}
					case 2:
					{
						switchByIndex525 = input.ase_texcoord2.xy;
						break;
					}
					case 3:
					{
						switchByIndex525 = input.ase_texcoord2.zw;
						break;
					}
					default:
					switchByIndex525 = input.ase_texcoord1.xy;
					break;
				}
				float2 appendResult54 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult57 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST64 = ( ( switchByIndex525 * appendResult54 ) + appendResult57 );
				float4 alphaSplitRGBA70 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float staticSwitch80 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch80 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72750 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult66 = dot( normalizeResult79_g72750 , ase_viewDirSafeWS );
					float temp_output_71_0 = ( 1.0 - abs( dotResult66 ) );
					staticSwitch80 = ( 1.0 - ( temp_output_71_0 * temp_output_71_0 ) );
				}
				#endif
				float lerpResult87 = lerp( 1.0 , staticSwitch80 , _EnableClipGlancingAngle);
				float lerpResult118 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA70.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA70.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult87 ) , _AlphaClip);
				float Output_Alpha152 = lerpResult118;
				
				float Output_Alpha_Clip_Threshold156 = _Cutoff;
				

				surfaceDescription.Alpha = Output_Alpha152;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					surfaceDescription.AlphaClipThreshold = Output_Alpha_Clip_Threshold156;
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
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile_instancing
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define ASE_LIGHTING_SIMPLE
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
			float _Cull;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _AlphaCutoffShadow;
			float _UseShadowThreshold;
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

				float2 switchByIndex525 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex525 = input.ase_texcoord1.xy;
						break;
					}
					case 1:
					{
						switchByIndex525 = input.ase_texcoord1.zw;
						break;
					}
					case 2:
					{
						switchByIndex525 = input.ase_texcoord2.xy;
						break;
					}
					case 3:
					{
						switchByIndex525 = input.ase_texcoord2.zw;
						break;
					}
					default:
					switchByIndex525 = input.ase_texcoord1.xy;
					break;
				}
				float2 appendResult54 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult57 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST64 = ( ( switchByIndex525 * appendResult54 ) + appendResult57 );
				float4 alphaSplitRGBA70 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float staticSwitch80 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch80 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72750 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult66 = dot( normalizeResult79_g72750 , ase_viewDirSafeWS );
					float temp_output_71_0 = ( 1.0 - abs( dotResult66 ) );
					staticSwitch80 = ( 1.0 - ( temp_output_71_0 * temp_output_71_0 ) );
				}
				#endif
				float lerpResult87 = lerp( 1.0 , staticSwitch80 , _EnableClipGlancingAngle);
				float lerpResult118 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA70.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA70.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult87 ) , _AlphaClip);
				float Output_Alpha152 = lerpResult118;
				
				float Output_Alpha_Clip_Threshold156 = _Cutoff;
				

				surfaceDescription.Alpha = Output_Alpha152;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					surfaceDescription.AlphaClipThreshold = Output_Alpha_Clip_Threshold156;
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
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_SCREEN_SPACE_REFLECTIONS
			#define ASE_TIME_BASED_MOTION_VECTORS
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define _SPECULAR_SETUP 1
			#define ASE_LIGHTING_SIMPLE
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
			float _Cull;
			float _Cutoff;
			float _AlphaClip;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _AlphaCutoffShadow;
			float _UseShadowThreshold;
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

				float2 switchByIndex525 = ( float2 )0;
				switch( (int)_UVBase )
				{
					case 0:
					{
						switchByIndex525 = input.ase_texcoord3.xy;
						break;
					}
					case 1:
					{
						switchByIndex525 = input.ase_texcoord3.zw;
						break;
					}
					case 2:
					{
						switchByIndex525 = input.ase_texcoord4.xy;
						break;
					}
					case 3:
					{
						switchByIndex525 = input.ase_texcoord4.zw;
						break;
					}
					default:
					switchByIndex525 = input.ase_texcoord3.xy;
					break;
				}
				float2 appendResult54 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult57 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST64 = ( ( switchByIndex525 * appendResult54 ) + appendResult57 );
				float4 alphaSplitRGBA70 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST64 );
				float staticSwitch80 = ( float )0;
				#ifdef UNITY_PASS_SHADOWCASTER
				{
					staticSwitch80 = 1.0;
				}
				#else
				{
					float3 normalizeResult79_g72750 = normalize( ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x ) );
					float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
					float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
					float dotResult66 = dot( normalizeResult79_g72750 , ase_viewDirSafeWS );
					float temp_output_71_0 = ( 1.0 - abs( dotResult66 ) );
					staticSwitch80 = ( 1.0 - ( temp_output_71_0 * temp_output_71_0 ) );
				}
				#endif
				float lerpResult87 = lerp( 1.0 , staticSwitch80 , _EnableClipGlancingAngle);
				float lerpResult118 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - alphaSplitRGBA70.w ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( alphaSplitRGBA70.w - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult87 ) , _AlphaClip);
				float Output_Alpha152 = lerpResult118;
				
				float Output_Alpha_Clip_Threshold156 = _Cutoff;
				

				float Alpha = Output_Alpha152;
				#if defined( _ALPHATEST_ON )
					#ifdef ASE_PROPERTY_CUTOFF
					float alphaCutoff = _Cutoff;
					#else
					float alphaCutoff = 0.5;
					#endif
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold156;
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
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":34,"pos":[-5631.645,-915.7744],"params":["Inherit","False","1762.368","1272.091","Texture Coordinates","42","528","527","526","467","466","355","354","353","352","351","330","329","328","327","325","324","322","320","64","61","57","56","525","54","48","47","46","45","50","49","38","43","42","41","40","37","36","35","183","182","181","166","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":35,"pos":[-5567.645,-435.7744],"params":["Inherit","False","1","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":36,"pos":[-5567.645,-307.7744],"params":["Inherit","False","2","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":37,"pos":[-5567.645,-179.7744],"params":["Inherit","False","3","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":40,"pos":[-5343.645,-499.7744],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":41,"pos":[-5343.645,-435.7744],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":42,"pos":[-5343.645,-307.7744],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":43,"pos":[-5343.645,-179.7744],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":38,"pos":[-5567.645,-563.7744],"params":["Inherit","False","0","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":49,"pos":[-4943.645,-707.7744],"params":["Inherit","False","Property","_BaseMap_ST","Main UVs","12","0","Create","False","0","0","0","False","0","False","Object","-1","","1,1,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":45,"pos":[-5344,-600],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":46,"pos":[-5344,-632],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":47,"pos":[-5344,-664],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":48,"pos":[-5344,-680],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":50,"pos":[-5504,-800],"params":["Inherit","False","Property","_UVBase","UV Set","11","1","[Enum]","Create","False","0","4","UV0","0","UV1","1","UV2","2","UV3","3","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":54,"pos":[-4655.645,-723.7744],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SwitchByIndexNode, AmplifyShaderEditor","id":525,"pos":[-5288,-800],"params":["Inherit","False","4","0","1","2","3","4","5","6","7","8","9","False","12","0","INT","0","False","1","FLOAT2","0,0","False","2","FLOAT2","0,0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT2","0,0","False","6","FLOAT2","0,0","False","7","FLOAT2","0,0","False","8","FLOAT2","0,0","False","9","FLOAT2","0,0","False","10","FLOAT2","0,0","False","11","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":56,"pos":[-4495.645,-803.7744],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":57,"pos":[-4495.645,-643.7744],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":61,"pos":[-4303.645,-803.7744],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":39,"pos":[-2271.645,-371.7744],"params":["Inherit","False","3433.029","1191.947","Alpha","27","317","472","154","156","152","26","25","24","23","22","21","20","19","18","17","108","75","524","208","207","206","205","200","124","101","78","44","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":64,"pos":[-4176,-800],"params":["Float","False","UV/_BaseMap_ST","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":44,"pos":[-1480,-136],"params":["Inherit","False","1508.106","556.2719","Clip Glancing Angle","17","66","60","52","87","82","81","80","77","76","73","71","69","204","203","202","201","197","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":67,"pos":[-3375.645,-1011.774],"params":["Inherit","True","Property","_BaseMap","Base Map","10","2","[SingleLineTexture]","[MainTexture]","Create","False","0","0","0","False","1","Space(15)","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":65,"pos":[-3071.645,-1091.774],"params":["Inherit","False","64","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":68,"pos":[-2799.645,-1011.774],"params":["Inherit","True","Property","_TextureSample12","Texture Sample 0","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.ViewDirInputsCoordNode, AmplifyShaderEditor","id":52,"pos":[-1440,144],"params":["Inherit","False","World","True","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":60,"pos":[-1440,72],"params":["Inherit","False","Normal Face","-1","","72750","f4725843c667a994e8a7e4987db394b2","2,88,0,86,0","0","1","FLOAT3","30"]}
{"type":"AmplifyShaderEditor.AlphaSplitNode, AmplifyShaderEditor","id":70,"pos":[-2447.645,-1011.774],"params":["Inherit","False","1","0","FLOAT4","0,0,0,0","False","2","FLOAT3","0","FLOAT","1"]}
{"type":"AmplifyShaderEditor.DotProductOpNode, AmplifyShaderEditor","id":66,"pos":[-1240,72],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.AbsOpNode, AmplifyShaderEditor","id":69,"pos":[-1112,72],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":72,"pos":[-2239.645,-883.7744],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":78,"pos":[-2192,-296],"params":["Inherit","False","675.3195","564.4232","Alpha Clip Remap","11","199","198","102","97","96","93","92","90","89","86","85","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":71,"pos":[-1000,72],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":75,"pos":[-2239.645,-259.7744],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":73,"pos":[-856,72],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":85,"pos":[-2048,-136],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":86,"pos":[-2160,-216],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":76,"pos":[-696,72],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":77,"pos":[-696,152],"params":["Inherit","False","Constant","_Float15","Float 1","18","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":89,"pos":[-2032,-216],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":90,"pos":[-1904,-120],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":92,"pos":[-2160,-88],"params":["Inherit","False","Property","_AlphaRemapMin","Alpha Remap Min","3","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":93,"pos":[-2160,-8],"params":["Inherit","False","Property","_AlphaRemapMax","Alpha Remap Max","4","0","Create","False","0","0","0","False","0","False","Object","-1","","1","1","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StaticSwitch, AmplifyShaderEditor","id":80,"pos":[-504,72],"params":["Inherit","False","Property","_Keyword16","Keyword 0","16","0","Create","True","0","0","0","False","0","False","","0","0","0","False","UNITY_PASS_SHADOWCASTER","Toggle","2","Key0","Key1","Fetch","False","True","All","False","False","True","False","0","9","1","FLOAT","0","False","0","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","4","FLOAT","0","False","5","FLOAT","0","False","6","FLOAT","0","False","7","FLOAT","0","False","8","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":81,"pos":[-312,-40],"params":["Inherit","False","Constant","_Constant3","Constant","15","0","Create","True","1","","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":82,"pos":[-472,184],"params":["Inherit","False","Property","_EnableClipGlancingAngle","Enable Clip Glancing Angle","7","1","[Toggle]","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TFHCRemapNode, AmplifyShaderEditor","id":96,"pos":[-1840,-216],"params":["Inherit","False","5","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","3","FLOAT","0","False","4","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TFHCRemapNode, AmplifyShaderEditor","id":97,"pos":[-1840,-40],"params":["Inherit","False","5","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","3","FLOAT","0","False","4","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":101,"pos":[224.3555,-307.7744],"params":["Inherit","False","422.21","356.9631","URP Alpha Cutoff Enable","4","118","114","113","228","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":87,"pos":[-136,-40],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":102,"pos":[-1632,-216],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":108,"pos":[48.35547,-211.7744],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":113,"pos":[288,-240],"params":["Inherit","False","Constant","_Float16","Float 3","14","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":114,"pos":[256,-160],"params":["Inherit","False","Property","_AlphaClip","Alpha Clipping","1","2","[HideInInspector]","[Toggle]","Auto","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":120,"pos":[-1568,936],"params":["Inherit","False","821.8861","800.4044","Detail Map","11","478","446","301","300","298","297","295","294","293","133","132","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":118,"pos":[496,-240],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":154,"pos":[-32,320],"params":["Float","False","Property","_Cutoff","Threshold","2","1","[HideInInspector]","Auto","False","0","0","0","False","0","False","Object","-1","","0.5","0.5","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":129,"pos":[-3648,1416],"params":["Inherit","False","2000.022","510.2532","Detail","8","476","475","282","281","280","188","172","171","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":130,"pos":[-3680,4056],"params":["Inherit","False","1640.25","701.5707","Detail","15","491","490","390","389","388","387","386","382","381","380","176","175","174","162","161","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":131,"pos":[-344,-1056],"params":["Inherit","False","1487.807","572.7291","Detail Map","15","463","462","287","283","270","268","267","266","265","264","263","262","261","190","180","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":134,"pos":[-704,904],"params":["Inherit","False","1183.846","768.4797","Normal Mode Flip","12","305","303","302","532","482","481","480","479","196","194","193","192","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":147,"pos":[-2912,2664],"params":["Inherit","False","1445.97","364.6885","Smoothness (Specular Workflow)","9","486","485","437","313","312","311","310","225","224","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":123,"pos":[-1279.645,-1107.774],"params":["Inherit","False","898.0969","287.6531","Specular Color from Metallic","3","257","534","510","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":148,"pos":[-784,3768],"params":["Inherit","False","476.7998","232.2001","Specular Color from Metallic","2","383","379","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":124,"pos":[128,400],"params":["Inherit","False","458.9634","376.8309","Use Shadow Threshold","3","473","289","229","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":132,"pos":[-1536,1096],"params":["Inherit","False","130.2314","137.3408","Normal A","1","292","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":133,"pos":[-1536,1560],"params":["Inherit","False","130.2314","137.3408","Normal B","1","299","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":152,"pos":[672,-240],"params":["Inherit","False","Output/Alpha","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":156,"pos":[440,320],"params":["Inherit","False","Output/Alpha Clip Threshold","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":158,"pos":[-3600,1144],"params":["Inherit","False","228.5497","100","Normal Map","","0,0,0,1","_BumpMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":159,"pos":[-3632,3832],"params":["Inherit","False","245.6435","100","Specular Map","","0,0,0,1","_SpecGlossMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":160,"pos":[-2192,3640],"params":["Inherit","False","210.1299","100","Specular Color","","0,0,0,1","_SpecColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":163,"pos":[-1792,2136],"params":["Inherit","False","199.876","100","Metallic","","0,0,0,1","_Metallic","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":169,"pos":[-3600,2312],"params":["Inherit","False","229.7402","100","Metallic Map","","0,0,0,1","_MetallicGlossMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":170,"pos":[-3648,3272],"params":["Inherit","False","222.5732","100","Occlusion Map","","0,0,0,1","_OcclusionMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":173,"pos":[-1296,3352],"params":["Inherit","False","178.6","100","","","0,0,0,1","Saturate Occclusion to Prevent Nan in Unity","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":177,"pos":[-2256,1304],"params":["Inherit","False","259.2456","100","Normal Scale","","0,0,0,1","_BumpScale","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":178,"pos":[-1792,-1232],"params":["Inherit","False","196.9272","100.606","[MainColor] Base Color","","0,0,0,1","_BaseColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":179,"pos":[-3615.645,-1011.774],"params":["Inherit","False","222.1816","100","[MainTexture] Base Map","","0,0,0,1","_BaseMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":186,"pos":[-112,3672],"params":["Inherit","False","264.3614","129.7891","Specular","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":187,"pos":[-1088,3144],"params":["Inherit","False","258.418","116.7383","Occlusion","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":189,"pos":[-1280,2152],"params":["Inherit","False","259.418","128.2383","Metallic","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":223,"pos":[-1392,2584],"params":["Inherit","False","227.418","128.2383","Smoothness","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":226,"pos":[-1312,4008],"params":["Inherit","False","352.4026","175.9038","Specular Strength","","0,0,0,1","_SpecularStrength\n\nThe vast majority of non-metallic materials have a reflectance of 4 percent - which can be acheived by setting the range slider to 0.5. Setting the slider to 1 gives you a 4.8 percent reflectance and setting the slider to 0.01 gives you a reflectance of 3.4 percent.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":227,"pos":[-2000,3416],"params":["Inherit","False","252.7636","100","Occlusion Strength","","0,0,0,1","_OcclusionStrength","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":161,"pos":[-3616,4248],"params":["Inherit","False","233.498","100","Detail Mask","","0,0,0,1","_DetailMask","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":162,"pos":[-3616,4536],"params":["Inherit","False","226.9365","100","Base Map","","0,0,0,1","_DetailAlbedoMap\n  (linearGrey)","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":166,"pos":[-4943.645,220.2256],"params":["Inherit","False","204.5583","104.4932","Detail UVs","","0,0,0,1","_DetailAlbedoMap_ST","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":171,"pos":[-3600,1608],"params":["Inherit","False","221.9141","107.2385","Normal Map","","0,0,0,1","_DetailNormalMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":172,"pos":[-2256,1768],"params":["Inherit","False","253.6792","105.8333","Detail Normal Scale","","0,0,0,1","_DetailNormalMapScale","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":174,"pos":[-2464,4264],"params":["Inherit","False","225.3013","114.2447","_DetailMask","","0,0,0,1","The mask use the alpha channel of the selected texture. ","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":175,"pos":[-2784,4104],"params":["Inherit","False","230.7813","126.7198","UV _DetailMask","","0,0,0,1","The Tiling and Offset settings have no effect on the mask. Use this setting to scale the Base Map","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":176,"pos":[-2464,4616],"params":["Inherit","False","225.854","115.1665","_DetailAlbedoMap","","0,0,0,1","Unity blends this map with the Surface Base Map using the overlay mode","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":180,"pos":[-40,-608],"params":["Inherit","False","255","100","Detail Scale","","0,0,0,1","_DetailAlbedoMapScale","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":181,"pos":[-4943.645,-531.7744],"params":["Inherit","False","221.1643","103.8476","Main UVs","","0,0,0,1","_BaseMap_ST","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":182,"pos":[-5551.645,44.22565],"params":["Inherit","False","161.9284","106.1709","UV Set","","0,0,0,1","_UVDetail","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":183,"pos":[-5536,-720],"params":["Inherit","False","158.7292","106.1709","UV Set","","0,0,0,1","_UVBase","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":188,"pos":[-2784,1464],"params":["Inherit","False","256.5811","126.8863","UV _DetailNormalMap","","0,0,0,1","The Tiling and Offset settings have no effect on the mask. Use this setting to scale the Base Map","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":190,"pos":[696,-704],"params":["Inherit","False","355.8364","122.1206","ENABLE DETAIL","","0,0,0,1","_DETAIL_MULX2\n\n#pragma shader_feature_local _ _DETAIL_MULX2\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":192,"pos":[-680,1224],"params":["Inherit","False","270.7527","183.3431","","","0,0,0,1","Float(Flip, 0, Mirror, 1, None, 2)]\n_DoubleSidedConstantsFlip\n*Flip      = (-1, -1, -1)\n_DoubleSidedConstantsMirror\n*Mirror  = (1, 1, -1)\n_DoubleSidedConstantsNone\n*None   = (1, 1, 1) \n\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":193,"pos":[-280,952],"params":["Inherit","False","367.2838","147.6663","Normal Mode","","0,0,0,1","_DoubleSidedNormalMode\nEnum(Flip _Mirror _None)\n\nFor the 'Flip' mode, we should not modify the tangent and the bitangent which correspond to the surface derivatives","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":194,"pos":[128,1320],"params":["Inherit","False","262.3634","144.2666","Switch by Face Node","","0,0,0,1","The Switch by Face outputs relays one of its inputs according to if the rendered surface is facing the camera ( Front ) or facing away from the camera ( Back ).","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":196,"pos":[-536,1064],"params":["Inherit","False","234.5","100","Normal Mode","","0,0,0,1","_DoubleSidedNormalMode","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":200,"pos":[440,200],"params":["Inherit","False","267.918","112.5717","Alpha Clip Threshold","","0,0,0,1","Fragments with an alpha below this value are discarded. Expected range 0 - 1.\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":205,"pos":[64,208],"params":["Inherit","False","355.7114","100","[HideInInspector]  Threshold","","1,0.682353,0,1","_Cutoff(\"Alpha Cutoff\", Range(0.0, 1.0)) = 0.5\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":206,"pos":[672,-160],"params":["Inherit","False","261.5388","123.116","Alpha","","0,0,0,1","Defines material's alpha value. Used for transparency and/or alpha clip. Expected range 0 - 1.\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":207,"pos":[-176,568],"params":["Inherit","False","227.8592","100","Shadow Threshold","","0,0,0,1","_AlphaCutoffShadow","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":208,"pos":[608,560],"params":["Inherit","False","295.0291","136.9895","Alpha Clip Threshold Shadow","","0,0,0,1","this property will show in the \"Surface Options\" of template works with Opaue also when a texture has alpha channel","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":224,"pos":[-2864,2744],"params":["Inherit","False","257.6035","211.2","Smoothness texture channel","","0,0,0,1","_Smoothnesstexturechannel\n\nSpecular Alpha,0,Albedo Alpha,1\n\nAlpha_SpecGlossMap\nAlpha_BaseColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":225,"pos":[-2096,2888],"params":["Inherit","False","150","100","Smoothness","","0,0,0,1","_Glossiness","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":524,"pos":[664,-8],"params":["Inherit","False","462.1143","191.4494","ASE v1.9.9.10 and higher UnityEditor.ShaderGraphUnlitGUI","","1,0,0,1","Properties used in templates so we set Variable Mode = Create \n\n_AlphaClip\n_Cutoff\n\n_UseShadowThreshold\n_AlphaCutoffShadow\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":197,"pos":[-472,264],"params":["Inherit","False","236.0348","100","Enable Clip Glancing Angle","","0,0,0,1","_EnableClipGlancingAngle\n\nToggle","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":198,"pos":[-2160,72],"params":["Inherit","False","201.3819","121.4258","Alpha Remap","","0,0,0,1","_AlphaRemapMin\n_AlphaRemapMax","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":199,"pos":[-1840,136],"params":["Inherit","False","224.734","100","","","0,0,0,1","Controls a remap for the alpha channel in base color","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":201,"pos":[-1240,168],"params":["Inherit","False","245.1846","142.9977","","","0,0,0,1","The result of this dot product is white when the faces are pointed toward the camera, and black when they're pointed away.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":202,"pos":[-1440,-40],"params":["Inherit","False","166.6361","100","Normal Face","","0,0,0,1","World Space\nSafe Normalize = Off","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":203,"pos":[-1440,288],"params":["Inherit","False","158.0075","100","View Direction","","0,0,0,1","World Space","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":204,"pos":[-632,-40],"params":["Inherit","False","283.651","102.3999","UNITY_PASS_SHADOWCASTER","","0.009433985,0.009433985,0.009433985,1","Set to False so shadows do not get included in clip for glancing angles","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":228,"pos":[256,-80],"params":["Inherit","False","346.0405","113.2595","[HideInInspector] [ToggleUI] Alpha Clipping","","1,0.682353,0,1","[ToggleUI] _AlphaClip(\"__clip\", Float) = 0.0","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":229,"pos":[152,624],"params":["Inherit","False","410.7847","119.7227","[ToggleUI] Shadow Threshold","","0,0,0,1","_UseShadowThreshold\n","0","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":284,"pos":[-2191.645,-915.7744],"params":["Inherit","False","Alpha_BaseColor","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":309,"pos":[-1519.645,-1011.774],"params":["Inherit","False","3","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":320,"pos":[-5343.645,-515.7744],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":322,"pos":[-5343.645,-387.7744],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":324,"pos":[-5343.645,-259.7744],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":325,"pos":[-5343.645,-131.7744],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":327,"pos":[-5343.645,76.22565],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":328,"pos":[-5343.645,44.22565],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":329,"pos":[-5343.645,28.22565],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":330,"pos":[-5343.645,-35.77435],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":351,"pos":[-4479.645,-35.77435],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":352,"pos":[-4303.645,-35.77435],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":353,"pos":[-4655.645,60.22565],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":354,"pos":[-4495.645,108.2256],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":355,"pos":[-4175.645,-35.77435],"params":["Float","False","UV/_DetailAlbedoMap_ST","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":464,"pos":[-1839.645,-931.7744],"params":["Half","False","Property","_Brightness","Brightness","9","0","Create","False","1","","0","0","False","0","False","Object","-1","","1","1.12","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":466,"pos":[-4943.645,44.22565],"params":["Inherit","False","Property","_DetailAlbedoMap_ST","Detail UVs","29","0","Create","False","0","0","0","False","0","False","Object","-1","","1,1,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":467,"pos":[-5519.645,-35.77435],"params":["Inherit","False","Property","_UVDetail","UV Set","28","1","[Enum]","Create","False","0","4","UV0","0","UV1","1","UV2","2","UV3","3","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":242,"pos":[-3087.645,-867.7744],"params":["Inherit","False","SamplerState/MainTex","-1","True","1","0","SAMPLERSTATE","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":289,"pos":[424,464],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":317,"pos":[608,464],"params":["Inherit","False","Output/Alpha Clip Threshold Shadow","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SwitchByIndexNode, AmplifyShaderEditor","id":526,"pos":[-5272,-32],"params":["Inherit","False","4","0","1","2","3","4","5","6","7","8","9","False","12","0","INT","0","False","1","FLOAT2","0,0","False","2","FLOAT2","0,0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT2","0,0","False","6","FLOAT2","0,0","False","7","FLOAT2","0,0","False","8","FLOAT2","0,0","False","9","FLOAT2","0,0","False","10","FLOAT2","0,0","False","11","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":527,"pos":[-5344,-32],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":528,"pos":[-5344,-504],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":271,"pos":[-2784,1144],"params":["Inherit","True","Property","_TextureSample10","Texture Sample 1","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.UnpackScaleNormalNode, AmplifyShaderEditor","id":272,"pos":[-1920,1144],"params":["Inherit","False","Tangent","2","0","FLOAT4","0,0,0,0","False","1","FLOAT","1","False","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":273,"pos":[-3056,1080],"params":["Inherit","False","64","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":274,"pos":[-1488,2296],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":275,"pos":[-2752,2312],"params":["Inherit","True","Property","_TextureSample13","Texture Sample 4","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.AlphaSplitNode, AmplifyShaderEditor","id":276,"pos":[-2432,2312],"params":["Inherit","False","1","0","FLOAT4","0,0,0,0","False","2","FLOAT3","0","FLOAT","1"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":280,"pos":[-2784,1608],"params":["Inherit","True","Property","_TextureSample14","Texture Sample 1","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.UnpackScaleNormalNode, AmplifyShaderEditor","id":281,"pos":[-1920,1608],"params":["Inherit","False","Tangent","2","0","FLOAT4","0,0,0,0","False","1","FLOAT","1","False","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":285,"pos":[-2208,2392],"params":["Inherit","False","Alpha_MetallicGlossMap","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":292,"pos":[-1520,1144],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":293,"pos":[-1104,1224],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SummedBlendNode, AmplifyShaderEditor","id":295,"pos":[-1328,1224],"params":["Inherit","False","5","0","FLOAT2","0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT","0","False","4","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":297,"pos":[-1264,1144],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":298,"pos":[-1392,1336],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":299,"pos":[-1520,1608],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":300,"pos":[-1392,1608],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":301,"pos":[-912,1144],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":310,"pos":[-2272,2728],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":312,"pos":[-1808,2728],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":313,"pos":[-1632,2728],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":314,"pos":[-1408,2728],"params":["Inherit","False","Output/Smoothness","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":315,"pos":[-1280,2296],"params":["Inherit","False","Output/Metallic","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":361,"pos":[-2784,3272],"params":["Inherit","True","Property","_TextureSample15","Texture Sample 4","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":362,"pos":[-2464,3272],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.ScaleAndOffsetNode, AmplifyShaderEditor","id":365,"pos":[-1536,3272],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT","1","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":366,"pos":[-1696,3400],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":367,"pos":[-1248,3272],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":368,"pos":[-1088,3272],"params":["Inherit","False","Output/Occlusion","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":369,"pos":[-2784,3832],"params":["Inherit","True","Property","_TextureSample16","Texture Sample 2","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":370,"pos":[-1568,3800],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":371,"pos":[-1568,3704],"params":["Inherit","False","Tensions","1","1","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":372,"pos":[-1728,3640],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.AlphaSplitNode, AmplifyShaderEditor","id":374,"pos":[-2464,3832],"params":["Inherit","False","1","0","FLOAT4","0,0,0,0","False","2","FLOAT3","0","FLOAT","1"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":375,"pos":[-1504,3816],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":376,"pos":[-2240,3928],"params":["Inherit","False","Alpha_SpecGlossMap","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":377,"pos":[-992,3816],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":380,"pos":[-2784,4248],"params":["Inherit","True","Property","_TextureSample17","Texture Sample 3","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":384,"pos":[-272,3816],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":385,"pos":[-112,3816],"params":["Inherit","False","Output/Specular","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":386,"pos":[-2784,4536],"params":["Inherit","True","Property","_TextureSample18","Texture Sample 4","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":389,"pos":[-2464,4536],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":437,"pos":[-2560,2728],"params":["Inherit","False","376","Alpha_SpecGlossMap","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":446,"pos":[-1360,1352],"params":["Inherit","False","382","DetailMask_A","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":474,"pos":[-3344,1144],"params":["Inherit","True","Property","_BumpMap","Normal Map","23","2","[Normal]","[SingleLineTexture]","Create","False","1","","0","0","False","0","False","","None","None","False","bump","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":475,"pos":[-3344,1608],"params":["Inherit","True","Property","_DetailNormalMap","Normal Map","31","2","[Normal]","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","bump","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":476,"pos":[-2256,1688],"params":["Float","False","Property","_DetailNormalMapScale","Normal Scale","32","0","Create","False","0","0","0","False","0","False","Object","-1","","1","0","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":477,"pos":[-2160,1224],"params":["Float","False","Property","_BumpScale","Normal Scale","24","0","Create","False","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector2Node, AmplifyShaderEditor","id":478,"pos":[-1536,984],"params":["Inherit","False","Constant","_Weight1","Weight","74","0","Create","True","0","0","0","False","0","False","Object","-1","","0.5,0.5","0,0","0","3","FLOAT2","0","FLOAT","1","FLOAT","2"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":479,"pos":[-280,1112],"params":["Float","False","Property","_DoubleSidedNormalMode","Normal Mode","22","1","[Enum]","Create","False","0","3","Flip","0","Mirror","1","None","2","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":480,"pos":[-392,1224],"params":["Inherit","False","Constant","_DoubleSidedConstantsFlip3","_DoubleSidedConstantsFlip","4","0","Create","True","0","0","0","False","0","False","Object","-1","","-1,-1,-1","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":481,"pos":[-392,1368],"params":["Inherit","False","Constant","_DoubleSidedConstantsMirror3","_DoubleSidedConstantsMirror","4","0","Create","True","0","0","0","False","0","False","Object","-1","","1,1,-1","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":482,"pos":[-392,1512],"params":["Inherit","False","Constant","_DoubleSidedConstantsNone3","_DoubleSidedConstantsNone","4","0","Create","True","0","0","0","False","0","False","Object","-1","","1,1,1","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":483,"pos":[-1792,2248],"params":["Float","False","Property","_Metallic","Metallic","14","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":484,"pos":[-3328,2312],"params":["Inherit","True","Property","_MetallicGlossMap","Metallic Map","13","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":485,"pos":[-2592,2888],"params":["Inherit","False","Property","_Smoothnesstexturechannel","Smoothness texture channel","15","1","[Enum]","Create","False","0","2","SpecularAlpha","0","AlbedoAlpha","1","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":486,"pos":[-2096,2808],"params":["Inherit","False","Property","_Glossiness","Smoothness","16","0","Create","False","0","0","0","False","0","False","Object","-1","","0.75","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":487,"pos":[-3360,3272],"params":["Inherit","True","Property","_OcclusionMap","Occlusion Map","17","1","[SingleLineTexture]","Create","False","0","0","0","False","1","Space(10)","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":488,"pos":[-2000,3336],"params":["Float","False","Property","_OcclusionStrength","Occlusion Strength","18","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":489,"pos":[-3360,3832],"params":["Inherit","True","Property","_SpecGlossMap","Specular Map","20","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":490,"pos":[-3360,4248],"params":["Inherit","True","Property","_DetailMask","Mask","27","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":491,"pos":[-3360,4536],"params":["Inherit","True","Property","_DetailAlbedoMap","Base Map","26","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","linearGrey","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":496,"pos":[-1312,3928],"params":["Inherit","False","Property","_SpecularStrength","Specular Strength","21","0","Create","False","0","0","0","False","0","False","Object","-1","","0.5","0","0","5","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":497,"pos":[-1952,3640],"params":["Float","False","Property","_SpecColor","Specular Color","19","0","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0.2,0.2,0.2,0","0.2,0.2,0.2,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":378,"pos":[-3072,3936],"params":["Inherit","False","242","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":381,"pos":[-3088,4208],"params":["Inherit","False","355","UV/_DetailAlbedoMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":373,"pos":[-3056,3776],"params":["Inherit","False","64","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":364,"pos":[-3088,3360],"params":["Inherit","False","242","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":363,"pos":[-3056,3200],"params":["Inherit","False","64","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":311,"pos":[-2528,2816],"params":["Inherit","False","284","Alpha_BaseColor","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":277,"pos":[-3024,2272],"params":["Inherit","False","64","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":278,"pos":[-3056,2400],"params":["Inherit","False","242","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":282,"pos":[-3104,1536],"params":["Inherit","False","355","UV/_DetailAlbedoMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":279,"pos":[-3088,1280],"params":["Inherit","False","SamplerState/BumpMap","-1","True","1","0","SAMPLERSTATE","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":294,"pos":[-1184,1440],"params":["Inherit","False","270","ENABLE DETAIL","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":387,"pos":[-3088,4464],"params":["Inherit","False","355","UV/_DetailAlbedoMap_ST","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":388,"pos":[-3056,4608],"params":["Inherit","False","242","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":382,"pos":[-2464,4408],"params":["Inherit","False","DetailMask_A","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":390,"pos":[-2304,4536],"params":["Inherit","False","DetailMap","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":383,"pos":[-432,3816],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":379,"pos":[-752,3904],"params":["Inherit","False","257","Specular Color from Metallic","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":510,"pos":[-1248,-936],"params":["Inherit","False","315","Output/Metallic","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.DiffuseAndSpecularFromMetallicNode, AmplifyShaderEditor","id":534,"pos":[-1024,-1008],"params":["Inherit","False","False","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","3","FLOAT3","0","FLOAT3","1","FLOAT","2"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":257,"pos":[-672,-936],"params":["Inherit","False","Specular Color from Metallic","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":261,"pos":[568,-1008],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":262,"pos":[280,-864],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":263,"pos":[-88,-784],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":264,"pos":[88,-800],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":265,"pos":[728,-880],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpWhiteToNode, AmplifyShaderEditor","id":266,"pos":[504,-864],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":267,"pos":[-136,-864],"params":["Inherit","False","390","DetailMap","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":270,"pos":[920,-784],"params":["Inherit","False","ENABLE DETAIL","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorSpaceDouble, AmplifyShaderEditor","id":283,"pos":[-296,-784],"params":["Inherit","False","0","5","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":287,"pos":[936,-1008],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":462,"pos":[696,-784],"params":["Inherit","False","Property","_DETAIL_MULX2","ENABLE DETAIL","25","1","[Toggle]","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":463,"pos":[-40,-688],"params":["Float","False","Property","_DetailAlbedoMapScale","Detail Scale","30","0","Create","False","0","0","0","False","0","False","Object","-1","","0.25","0","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":268,"pos":[280,-720],"params":["Inherit","False","382","DetailMask_A","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":318,"pos":[1184,-1008],"params":["Inherit","False","Output/Base Color","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":465,"pos":[-1792,-1120],"params":["Float","False","Property","_BaseColor","Base Color","8","1","[MainColor]","Create","False","0","0","0","False","1","Space(15)","False","Object","-1","","1,1,1,1","0,0,0,0","True","False","0","6","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":511,"pos":[1728,-960],"params":["Inherit","False","316","Output/Normal","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":513,"pos":[1728,-768],"params":["Inherit","False","368","Output/Occlusion","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":518,"pos":[1728,-1024],"params":["Inherit","False","318","Output/Base Color","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":520,"pos":[1696,-832],"params":["Inherit","False","314","Output/Smoothness","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":512,"pos":[1728,-896],"params":["Inherit","False","385","Output/Specular","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":515,"pos":[1728,-704],"params":["Inherit","False","152","Output/Alpha","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":516,"pos":[1632,-576],"params":["Inherit","False","317","Output/Alpha Clip Threshold Shadow","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":521,"pos":[1664,-640],"params":["Inherit","False","156","Output/Alpha Clip Threshold","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":533,"pos":[2040,-1152],"params":["Inherit","False","Property","_Cull","RenderFace","0","1","[Enum]","Create","False","0","1","Option1","0","1","Front,2,Back,1,Both,0","True","0","False","Object","-1","","2","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SwitchByIndexNode, AmplifyShaderEditor","id":532,"pos":[-72,1224],"params":["Inherit","False","3","0","1","2","3","4","5","6","7","8","9","False","12","0","INT","0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT3","0,0,0","False","4","FLOAT3","0,0,0","False","5","FLOAT3","0,0,0","False","6","FLOAT3","0,0,0","False","7","FLOAT3","0,0,0","False","8","FLOAT3","0,0,0","False","9","FLOAT3","0,0,0","False","10","FLOAT3","0,0,0","False","11","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":302,"pos":[-16,1152],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":303,"pos":[128,1216],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwitchByFaceNode, AmplifyShaderEditor","id":305,"pos":[296,1152],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":316,"pos":[512,1152],"params":["Inherit","False","Output/Normal","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":472,"pos":[-176,488],"params":["Inherit","False","Property","_AlphaCutoffShadow","Shadow Threshold","6","0","Auto","False","0","0","0","False","0","False","Object","-1","","0.01","0.851","0.01","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMaxOpNode, AmplifyShaderEditor","id":535,"pos":[288,432],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0.001","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":473,"pos":[160,560],"params":["Inherit","False","Property","_UseShadowThreshold","Shadow Threshold","5","1","[Toggle]","Auto","False","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":15,"pos":[129.9,-416],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","ExtraPrePass","0","0","ExtraPrePass","7","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","True","1","1","False","","0","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","True","True","0","True","_Cull","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","0","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":17,"pos":[129.9,91.3],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","ShadowCaster","0","2","ShadowCaster","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","True","False","False","False","False","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","False","False","True","1","LightMode=ShadowCaster","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":18,"pos":[129.9,91.3],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","DepthOnly","0","3","DepthOnly","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","True","False","False","False","False","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","False","False","False","True","1","LightMode=DepthOnly","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":19,"pos":[129.9,91.3],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","Meta","0","4","Meta","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=Meta","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":20,"pos":[129.9,91.3],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","Universal2D","0","5","Universal2D","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","True","1","1","False","","0","False","","1","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=Universal2D","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":21,"pos":[129.9,91.3],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","DepthNormals","0","6","DepthNormals","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","True","1","1","False","","0","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","False","False","True","1","LightMode=DepthNormals","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":22,"pos":[129.9,91.3],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","GBuffer","0","7","GBuffer","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","True","1","1","False","","0","False","","1","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=UniversalGBuffer","False","True","10","d3d11","gles","metal","vulkan","xboxone","xboxseries","playstation","ps4","ps5","switch","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":23,"pos":[129.9,171.3],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","SceneSelectionPass","0","8","SceneSelectionPass","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","2","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=SceneSelectionPass","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":24,"pos":[129.9,171.3],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","ScenePickingPass","0","9","ScenePickingPass","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=Picking","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":25,"pos":[129.9,191.3],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","MotionVectors","0","10","MotionVectors","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","False","False","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=MotionVectors","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":26,"pos":[129.9,191.3],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","XRMotionVectors","0","11","XRMotionVectors","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","True","1","False","","255","False","","1","False","","7","False","","3","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","False","False","False","False","True","1","LightMode=XRMotionVectors","False","False","0","False","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":16,"pos":[2048,-1024],"params":["Float","False","True","-1","2","UnityEditor.ShaderGraphLitGUI","0","20","AmplifyShaderPack/Material Sample Simple","94348b07e5e8bab40bd6c8a1e3df54cd","True","ForwardLit","0","1","ForwardLit","22","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","True","True","0","True","_Cull","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","True","1","False","","True","5","RenderPipeline=UniversalPipeline","RenderType=TransparentCutout=RenderType","Queue=AlphaTest=Queue=0","UniversalMaterialType=SimpleLit","AlwaysRenderMotionVectors=true","True","5","True","14","all","0","True","0","False","","False","True","1","1","False","","0","False","","1","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=UniversalForward","False","False","0","False","","0","0","Standard","71","Category","0","0","  Instanced Terrain Normals","1","0","Lighting Model","1","638508938956598761","Workflow","0","638162308050509838","Surface","0","0","  Keep Alpha","1","639038775960333552","  Refraction Model","0","0","  Blend","0","0","  Preserve Specular Lighting","0","0","Double-Sided","0","0","Alpha Clipping","1","639038775969660882","  Use Shadow Threshold","1","639038775975879815","Fragment Normal Space","0","0","Forward Only","0","639044484963437257","  Keep GBuffer","0","0","Transmission","0","0","  Transmission Shadow","0.5,False,","0","Translucency","0","0","  Translucency Strength","1,False,","0","  Normal Distortion","0.5,False,","0","  Scattering","2,False,","0","  Direct","0.9,False,","0","  Ambient","0.1,False,","0","  Shadow","0.5,False,","0","Cast Shadows","1","0","Receive Shadows","2","639038776074911827","Specular Highlights","2","639038776087559051","Environment Reflections","1","0","Screen Space Reflections","2","0","Screen Space Reflections Contribute Transparent","2","0","Motion Vectors","1","0","  Additional Motion Vectors","1","0","  Alembic Motion Vectors","0","0","  XR Motion Vectors","0","0","_FinalColorxAlpha","0","0","Meta Pass","1","0","Override Baked GI","0","0","Extra Pre Pass","0","0","Tessellation","0","0","  Phong","0","0","  Strength","0.5,False,","0","  Type","0","0","  Tess","16,False,","0","  Min","10,False,","0","  Max","25,False,","0","  Edge Length","16,False,","0","  Max Displacement","25,False,","0","Write Depth","0","0","  Conservative","0","0","Vertex Position","1","0","Clear Coat","0","0","Main Light Shadows","1","0","  Shadow Cascades","1","0","  Soft Shadows","1","0","Additional Lights","1","0","  Additional Light Shadows","1","0","Light Cookies","1","0","Rendering Layers","1","0","Lightmaps","1","0","  Directional Lightmaps","1","0","  Realtime GI (Enlighten)","1","0","Adaptive Probe Volumes","1","0","Reflection Probe Blending","1","0","Decals","1","0","Receive SSAO","1","0","Debug Display","1","0","GPU Instancing","1","0","DOTS Instancing","1","0","LOD CrossFade","1","0","Built-in Fog","1","0","  Receive Fog","1","0","0","12","ExtraPrePass","False","ForwardLit","True","ShadowCaster","True","DepthOnly","True","Meta","True","Universal2D","True","DepthNormals","True","GBuffer","True","SceneSelectionPass","True","ScenePickingPass","True","MotionVectors","True","XRMotionVectors","False","False","","True","0"]}
{"wire":[40,0,38,0]}
{"wire":[41,0,35,0]}
{"wire":[42,0,36,0]}
{"wire":[43,0,37,0]}
{"wire":[45,0,43,0]}
{"wire":[46,0,42,0]}
{"wire":[47,0,41,0]}
{"wire":[48,0,40,0]}
{"wire":[54,0,49,1]}
{"wire":[54,1,49,2]}
{"wire":[525,0,50,0]}
{"wire":[525,1,38,0]}
{"wire":[525,2,48,0]}
{"wire":[525,3,47,0]}
{"wire":[525,4,46,0]}
{"wire":[525,5,45,0]}
{"wire":[56,0,525,0]}
{"wire":[56,1,54,0]}
{"wire":[57,0,49,3]}
{"wire":[57,1,49,4]}
{"wire":[61,0,56,0]}
{"wire":[61,1,57,0]}
{"wire":[64,0,61,0]}
{"wire":[68,0,67,0]}
{"wire":[68,1,65,0]}
{"wire":[68,7,67,1]}
{"wire":[70,0,68,0]}
{"wire":[66,0,60,30]}
{"wire":[66,1,52,0]}
{"wire":[69,0,66,0]}
{"wire":[72,0,70,1]}
{"wire":[71,0,69,0]}
{"wire":[75,0,72,0]}
{"wire":[73,0,71,0]}
{"wire":[73,1,71,0]}
{"wire":[85,0,86,0]}
{"wire":[86,0,75,0]}
{"wire":[76,0,73,0]}
{"wire":[89,0,86,0]}
{"wire":[90,0,85,0]}
{"wire":[80,1,76,0]}
{"wire":[80,0,77,0]}
{"wire":[96,0,89,0]}
{"wire":[96,4,92,0]}
{"wire":[97,0,90,0]}
{"wire":[97,4,93,0]}
{"wire":[87,0,81,0]}
{"wire":[87,1,80,0]}
{"wire":[87,2,82,0]}
{"wire":[102,0,96,0]}
{"wire":[102,1,97,0]}
{"wire":[108,0,102,0]}
{"wire":[108,1,87,0]}
{"wire":[118,0,113,0]}
{"wire":[118,1,108,0]}
{"wire":[118,2,114,0]}
{"wire":[152,0,118,0]}
{"wire":[156,0,154,0]}
{"wire":[284,0,70,1]}
{"wire":[309,0,70,0]}
{"wire":[309,1,465,0]}
{"wire":[309,2,464,0]}
{"wire":[320,0,38,0]}
{"wire":[322,0,35,0]}
{"wire":[324,0,36,0]}
{"wire":[325,0,37,0]}
{"wire":[327,0,325,0]}
{"wire":[328,0,324,0]}
{"wire":[329,0,322,0]}
{"wire":[330,0,320,0]}
{"wire":[351,0,526,0]}
{"wire":[351,1,353,0]}
{"wire":[352,0,351,0]}
{"wire":[352,1,354,0]}
{"wire":[353,0,466,1]}
{"wire":[353,1,466,2]}
{"wire":[354,0,466,3]}
{"wire":[354,1,466,4]}
{"wire":[355,0,352,0]}
{"wire":[242,0,67,1]}
{"wire":[289,0,535,0]}
{"wire":[289,1,472,0]}
{"wire":[289,2,473,0]}
{"wire":[317,0,289,0]}
{"wire":[526,0,467,0]}
{"wire":[526,1,527,0]}
{"wire":[526,2,330,0]}
{"wire":[526,3,329,0]}
{"wire":[526,4,328,0]}
{"wire":[526,5,327,0]}
{"wire":[527,0,528,0]}
{"wire":[528,0,38,0]}
{"wire":[271,0,474,0]}
{"wire":[271,1,273,0]}
{"wire":[271,7,474,1]}
{"wire":[272,0,271,0]}
{"wire":[272,1,477,0]}
{"wire":[274,0,483,0]}
{"wire":[274,1,276,0]}
{"wire":[275,0,484,0]}
{"wire":[275,1,277,0]}
{"wire":[275,7,278,0]}
{"wire":[276,0,275,0]}
{"wire":[280,0,475,0]}
{"wire":[280,1,282,0]}
{"wire":[280,7,475,1]}
{"wire":[281,0,280,0]}
{"wire":[281,1,476,0]}
{"wire":[285,0,276,1]}
{"wire":[292,0,272,0]}
{"wire":[293,0,297,0]}
{"wire":[293,1,295,0]}
{"wire":[293,2,446,0]}
{"wire":[295,0,478,0]}
{"wire":[295,1,292,0]}
{"wire":[295,2,298,0]}
{"wire":[297,0,292,0]}
{"wire":[298,0,300,0]}
{"wire":[299,0,281,0]}
{"wire":[300,0,299,0]}
{"wire":[301,0,297,0]}
{"wire":[301,1,293,0]}
{"wire":[301,2,294,0]}
{"wire":[310,0,437,0]}
{"wire":[310,1,311,0]}
{"wire":[310,2,485,0]}
{"wire":[312,0,310,0]}
{"wire":[312,1,486,0]}
{"wire":[313,0,312,0]}
{"wire":[314,0,313,0]}
{"wire":[315,0,274,0]}
{"wire":[361,0,487,0]}
{"wire":[361,1,363,0]}
{"wire":[361,7,364,0]}
{"wire":[362,0,361,0]}
{"wire":[365,0,362,0]}
{"wire":[365,1,488,0]}
{"wire":[365,2,366,0]}
{"wire":[366,0,488,0]}
{"wire":[367,0,365,0]}
{"wire":[368,0,367,0]}
{"wire":[369,0,489,0]}
{"wire":[369,1,373,0]}
{"wire":[369,7,378,0]}
{"wire":[370,0,371,0]}
{"wire":[371,0,372,0]}
{"wire":[372,0,497,0]}
{"wire":[374,0,369,0]}
{"wire":[375,0,370,0]}
{"wire":[375,1,374,0]}
{"wire":[376,0,374,1]}
{"wire":[377,0,375,0]}
{"wire":[377,1,496,0]}
{"wire":[380,0,490,0]}
{"wire":[380,1,381,0]}
{"wire":[380,7,490,1]}
{"wire":[384,0,383,0]}
{"wire":[385,0,384,0]}
{"wire":[386,0,491,0]}
{"wire":[386,1,387,0]}
{"wire":[386,7,388,0]}
{"wire":[389,0,386,0]}
{"wire":[279,0,474,1]}
{"wire":[382,0,380,4]}
{"wire":[390,0,389,0]}
{"wire":[383,0,377,0]}
{"wire":[383,1,379,0]}
{"wire":[534,0,309,0]}
{"wire":[534,1,510,0]}
{"wire":[257,0,534,1]}
{"wire":[261,0,534,0]}
{"wire":[262,0,267,0]}
{"wire":[262,1,264,0]}
{"wire":[262,2,463,0]}
{"wire":[263,0,283,0]}
{"wire":[264,0,267,0]}
{"wire":[264,1,263,0]}
{"wire":[265,0,261,0]}
{"wire":[265,1,266,0]}
{"wire":[266,0,262,0]}
{"wire":[266,1,268,0]}
{"wire":[270,0,462,0]}
{"wire":[287,0,261,0]}
{"wire":[287,1,265,0]}
{"wire":[287,2,462,0]}
{"wire":[318,0,287,0]}
{"wire":[532,0,479,0]}
{"wire":[532,1,482,0]}
{"wire":[532,2,480,0]}
{"wire":[532,3,481,0]}
{"wire":[532,4,482,0]}
{"wire":[302,0,301,0]}
{"wire":[303,0,302,0]}
{"wire":[303,1,532,0]}
{"wire":[305,0,302,0]}
{"wire":[305,1,303,0]}
{"wire":[316,0,305,0]}
{"wire":[535,0,154,0]}
{"wire":[16,0,518,0]}
{"wire":[16,1,511,0]}
{"wire":[16,9,512,0]}
{"wire":[16,4,520,0]}
{"wire":[16,5,513,0]}
{"wire":[16,6,515,0]}
{"wire":[16,7,521,0]}
{"wire":[16,16,516,0]}
ASEEND*/
//CHKSM=66C073F0EBBE393119B20FD04A98C585696C0251