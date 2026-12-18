# GrassFlow Material Properties Reference

Complete property list for GrassFlow-compiled materials, taken from the shader template `Resources/GrassFlow/GrassFlowShaderTemplate.txt`. Defaults are the template defaults; variants compiled from it may differ where marked. `#if` conditions refer to shader variant features (`DEFERRED`, `URP`, `HDRP`, `NO_TRANSPARENCY`, `LOWER_QUALITY`).

## Shader Variants (hidden control values)

| Property | Values | Meaning |
| --- | --- | --- |
| `Pipe_Type` | 0 Standard, 1 URP, 2 HDRP | Render pipeline code path |
| `Render_Path` | 0 Forward, 1 Deferred | Render path (HDRP forces 1) |
| `Depth_Pass` | 0/1, default 1 | Depth prepass (shadows) |
| `Forward_Add` | 0/1, default 0 | Built-in additional-light pass |
| `No_Transparency` | 0/1, default 0 | Disables transparency/cutout/dithering |
| `Lower_Quality` | 0/1, default 0 | Strips secondary wind noise + edge light |
| `VERSION` | 23 | Variant version; mismatch triggers recompile |

## Grass Properties

| Property (name) | Default | Notes |
| --- | --- | --- |
| Grass Color (`_Color`) | `(1,1,1,1)` HDR | Base blade tint |
| Blade Height (`bladeHeight`) | `1.0` | Overall height |
| Blade Width (`bladeWidth`) | `0.05` | Overall width |
| Blade Sharpness (`bladeSharp`) | `0.3` | 0 pointed, 1 rectangular |
| Blade Offset (`bladeOffset`) | `0` | Positional offset from surface |
| Billboard (`_BILLBOARD`) | `1` | Face camera |
| Seek Sun (`seekSun`) | `0.6` | 0 = align to normal, 1 = straight up |
| Top View Adjust (`topViewPush`) | `0.5` | Depth/density illusion from above |
| Flatness Adjust (`flatnessMult`) | `1.25` | Strength of param-map flatness channel |
| Flatness Tint (`flatTint`) | `(1,1,1,0.15)` HDR | Tint applied to flattened grass |
| Variation Color (`altCol`) | `(0,0,0,1)` HDR | Secondary tint for variation |
| Variances (`variance`) | `(0.4,0.4,0.4,0.4)` | Position, height, color, width randomization |
| `DISABLE_DECALS` | `0` | HDRP only; toggle to disable decals |

## Lighting Properties

| Property (name) | Default | Notes |
| --- | --- | --- |
| Receive Shadows (`_ReceiveShadows`) | `1` | URP only property; toggles `_RECEIVE_SHADOWS_OFF` |
| Per-Pixel Lights (`_ppLights`) | `0` | Non-deferred; needed for normal mapping and URP extra-light shadows |
| AO (`_AO`) | `0.25` | Base darkness of blades |
| Ambient (`ambientCO`) | `0.1` | Ambient shading floor |
| Blend Surface Normal (`blendNormal`) | `0` | Use surface normal for shading |
| Shadow Ambient (`ambientCOShadow`) | `0.5` forward / `0.4` deferred | Received shadow strength |
| Edge On Light (`edgeLight`) | `0.4` | Extra brightness when light is edge-on |
| Edge On Light Sharpness (`edgeLightSharp`) | `8` | Sharpening of the above |
| Metallic (`_Metallic`) | `0` | Deferred only |
| Gloss (`_Gloss`) | `0` | Deferred only; set from Smoothness in HDRP setups |
| Enable Specular (`_GF_SPECULAR`) | `0` | Toggle `GF_SPECULAR` |
| Smoothness (`specSmooth`) | `0.16` | Specular blur |
| Specular Mult (`specularMult`) | `2` | Highlight intensity |
| Specular Height Adjust (`specHeight`) | `0.5` | Avoid highlights at blade bases |
| Specular Tint (`specTint`) | `(1,1,1,1)` | Highlight tint |

## Normal Map (sub-section of Lighting)

| Property (name) | Default | Notes |
| --- | --- | --- |
| Enable Normal Mapping (`_GF_NORMAL_MAP`) | `0` | Toggle `GF_NORMAL_MAP`; needs per-pixel lights |
| Normal Map (`bumpMap`) | `"bump"` | No scale/offset |
| Strength (`normalStrength`) | `0.1` | Intensity |

## Self Shadow

| Property (name) | Default | Notes |
| --- | --- | --- |
| Fake Self Shadow (`GF_SELF_SHADOW`) | `0` | Reprojected fake shadows; cards/cutout textures work best |
| Self Shadow Wind (`selfShadowWind`) | `0.15` | Wind modulation of the shadow |
| Self Shadow Scale/Offset (`selfShadowScaleOffset`) | `(0.75,0.75,0.5,0)` | XY scale, ZW offset |

## LOD Properties

| Property (name) | Default | Notes |
| --- | --- | --- |
| Alpha To Mask (`_ALPHA_TO_MASK`) | `0` | Not available under `NO_TRANSPARENCY`; costly with much transparency |
| Use Dither (`_GF_USE_DITHER`) | `0` | Hides LOD transitions; forced on in deferred fade regions |
| Use LOD Scaling (`_LOD_SCALING`) | `0` | Vertical scaling for LOD fade-in |
| Width LOD Scale (`widthLODscale`) | `0.04` | Blades widen with distance to cover ground |
| Culling Mode (`_Cull`) | `0` (Off) | UnityEngine.Rendering.CullMode; most meshes want Back |
| Grass Fade (`grassFade`) | `120` | Visual fade distance (not the renderer's LOD distance) |
| Fade Sharpness (`grassFadeSharpness`) | `8` | Sharpness of the visual fade |

## Wind Properties

| Property (name) | Default | Notes |
| --- | --- | --- |
| Wind Strength Mult (`windMult`) | `1` | Multiplier |
| Wind Tint (`windTint`) | `(1,1,1,0.15)` HDR | Tint strength in alpha while affected |
| Noise Scale (`_noiseScale`) | `(1,1,0.7)` | Gust size |
| Noise Speed (`_noiseSpeed`) | `(1.5,1,0.35)` | Gust scroll speed |
| Wind Direction (`windDir`) | `(-0.7,-0.6,0.1)` | Direction & strength |
| Secondary Noise Scale (`_noiseScale2`) | `(2,2,1)` | Not under `LOWER_QUALITY` |
| Secondary Noise Speed (`_noiseSpeed2`) | `(2.5,2,1.35)` | Not under `LOWER_QUALITY` |
| Secondary Wind Direction (`windDir2`) | `(0.5,0.5,1.2)` | Not under `LOWER_QUALITY` |

## Bendable Settings

Only available without `LOWER_QUALITY`; blades need multi-segment geometry.

| Property (name) | Default | Notes |
| --- | --- | --- |
| Curvature (`bladeLateralCurve`) | `0` | Natural bend |
| Droop (`bladeVerticalCurve`) | `0` | Pulls blades toward the surface |
| Floppyness (`bladeStiffness`) | `0` | Bend response to wind/ripples |

## Maps and Textures

| Property (name) | Default | Notes |
| --- | --- | --- |
| Discard Texture Alpha (`alphaLock`) | `1` | Ignore texture alpha, keep clipping |
| Alpha Multiplier (`alphaMult`) | `1` | Texture alpha scale |
| Enable Alpha Clip (`_SEMI_TRANSPARENT`) | `0` | Toggle `SEMI_TRANSPARENT`; use alpha textures |
| Alpha Clip (`alphaClip`) | `0.25` | Cutoff; keep as low as reasonable |
| Number of Textures (`numTextures`) | `1` | Atlas tile count for type-map selection |
| Type Texture Scaling Cutoff (`textureAtlasScalingCutoff`) | `16` | Last atlas index that gets LOD width scaling |
| Grass Texture (`_MainTex`) | white | Blade texture / atlas |
| Specular Map (`_SpecMap`) | white | Deferred only |
| Occlusion Map (`_OccMap`) | white | Deferred only |
| Occlusion Strength (`occMult`) | `1` | Deferred only |
| (`colorMap`, `dhfParamMap`, `typeMap`) | — | Driven by the GrassFlowRenderer; do not hand-edit |

## Performance & Optimization

| Property (name) | Default | Notes |
| --- | --- | --- |
| Use Mesh UVs (`MESH_UVS`) | `1` | Off if the grass mesh has no UVs/textures |
| Use Mesh Normals (`MESH_NORMALS`) | `0` | Use mesh's own normals instead of terrain normal |
| Use Vertex Height Colors (`MESH_COLORS`) | `0` | Red vertex channel drives wind sensitivity |
| Dynamic Color Map (`MAP_COLOR`) | `0` | Required for runtime color-map painting |
| Dynamic Param Map (`MAP_PARAM`) | `1` | Required for runtime param-map painting |
| Dynamic Type Map (`MAP_TYPE`) | `0` | Required for runtime type-map painting |
| Allow Ripples (`GRASS_RIPPLES`) | `0` | Required to receive ripples; buffer read cost |
| Allow Multiple Forces (`GRASS_FORCES`) | `1` | Multiple point forces; buffer read cost |

"Other" section in the material inspector also exposes Render Queue and Enable Instancing (instancing is part of the rendering path; toggling it off can break grass rendering).
