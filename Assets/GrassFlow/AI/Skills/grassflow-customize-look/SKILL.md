---
name: grassflow-customize-look
description: "Use this skill whenever the user wants to change how GrassFlow 2 grass looks — e.g. 'make the grass taller', 'my grass is too thin', 'grass is the wrong color', 'why is my grass white', 'add wind to the grass', 'grass isn't receiving/casting shadows', 'the grass material inspector is broken', 'how do i put a texture on the grass', 'add normal mapping to the grass'. Covers the material Shader Variants wizard (pipeline, Forward/Deferred, Depth Pass, features), blade shape and color properties, wind and lighting settings, alpha-clip textures and the texture atlas, and repairing a broken GrassFlow material. Do NOT use for surface coverage setup (see grassflow-create-grass-field), for painting color/density maps (see grassflow-paint-grass), or for frame-rate optimization (see grassflow-performance-tuning). When in doubt whether a look-and-feel change to in-scene grass could involve GrassFlow 2, use this skill — Prerequisites shows how to confirm the asset is installed."
metadata:
  asset: "GrassFlow 2"
  publisher: "Bolt-Scripts"
  asset-version: "2.85"
  skill-version: "1.0.1"
  unity: "2019.4+"
  render-pipelines: "Built-in, URP, HDRP"
  category: "vfx/shaders"
  asset-store-url: "https://assetstore.unity.com/packages/vfx/shaders/grassflow-2-219758"
  documentation-url: "https://bolt-scripts.github.io/GrassFlowDocs/"
  support-url: "https://discord.gg/CwvB2PDcqC"
  last-verified: "2026-10-21"
---

# Customize the Grass Look with GrassFlow 2

GrassFlow renders grass with dynamically compiled material shaders. Appearance changes happen in two places: the **Shader Variants** wizard at the top of the grass material inspector (which pipeline/path/features the material compiles for), and the material's own property groups (blade shape, color, wind, lighting, textures). This skill drives both, safely.

## When to use this skill

- "Make the grass taller / wider / sharper."
- "The grass color is wrong" / "why is my grass white?"
- "Add wind / make the wind stronger / change wind direction."
- "Enable shadows on the grass" or "the grass isn't receiving shadows."
- "Put a texture on the grass blades" / "use an alpha-clip texture."
- "The grass material inspector is broken and won't let me pick settings."
- "Make the grass look less flat from above."

Not for: getting grass onto a surface (`grassflow-create-grass-field`), painting color maps over an area (`grassflow-paint-grass`), performance tuning (`grassflow-performance-tuning`), runtime ripples/forces (`grassflow-interactive-grass`).

## Prerequisites

- GrassFlow 2 installed, pipeline support enabled for URP projects. HDRP requires the experimental HDRP add-on from the GrassFlow Discord (see `grassflow-setup-and-overview`).
- A grass material already assigned to a `GrassFlowRenderer` entry (**Grass Lods**). These materials must use a GrassFlow-compiled shader variant — duplicate an example material from `Assets/GrassFlow/Example Scenes/Materials/GrassMaterials/`.

**Programmatic install check**:

```csharp
using System;
bool installed = Type.GetType("GrassFlow.GrassFlowRenderer, GrassFlow") != null;
```

If false: Asset Store link — https://assetstore.unity.com/packages/vfx/shaders/grassflow-2-219758

## Quick start

Most common task: change blade size and color.

1. Select the grass material (in Project) or find it via the `GrassFlowRenderer` inspector (the material editor is drawn at the bottom of the Settings tab).
2. Expand **Grass Properties**.
3. Set **Blade Height** (default `1.0`) and **Blade Width** (default `0.05`).
4. Set **Grass Color** (`_Color`, HDR, default white). For per-blade variation, tint **Variation Color** (`altCol`).
5. Look at the Scene view — grass updates live; avoid mass-painting maps at the same time.

Expected result: blade geometry and tint change in the Scene view; the material keeps its GrassFlow shader (the header still reads `GrassFlow/...`).

## Workflows

### Workflow: Choose the right shader variant (pipeline, path, features)

Goal: the material compiles for the user's render pipeline and needs.

1. Select the grass material and expand the **Shader Variants** foldout at the very top of its inspector.
2. **Render Pipeline**: `Standard` (Built-in) or `URP`. HDRP appears only with the experimental HDRP add-on. Match the project. (`URP` appears once pipeline support is enabled on the component.)
3. **Render Path**: `Forward` or `Deferred`.
   - Deferred gives cheaper many-light rendering but cannot have transparency; distance fade uses dithering. With the experimental HDRP add-on, the path is forced to `Deferred` — forward HDRP is not supported.
4. **Features** (flags):
   - `Depth_Pass` — required for casting/receiving shadows and any depth-prepass effect (default on).
   - `Forward_Add` — Built-in only: lets the grass receive additional (non-main) lights; each lit chunk is re-rendered per light, so use sparingly.
   - `No_Transparency` — disables transparency/cutout and dithering; may be drastically faster, especially mobile.
   - `Lower_Quality` — strips secondary wind noise and edge-light shading; useful on mobile.
5. Changing any of these recompiles the material's shader variant (a new `GF <name>.shader` appears under `Assets/GrassFlow/Shaders/Variants/`) and reassigns it to the material. Wait for the import to finish.

Expected result: the material's shader becomes e.g. `GrassFlow/Forward Urp Depth_Pass`; rendering matches the selected pipeline; pipeline mismatch warnings disappear.

### Workflow: Change blade shape, color and bearing

Goal: control the silhouette and base tint. All under **Grass Properties**:

| Setting (property) | Default | Effect |
| --- | --- | --- |
| Blade Height (`bladeHeight`) | `1.0` | Overall blade height |
| Blade Width (`bladeWidth`) | `0.05` | Overall blade width |
| Blade Sharpness (`bladeSharp`) | `0.3` | 0 = pointed tip, 1 = rectangular |
| Blade Offset (`bladeOffset`) | `0` | Height offset off the surface, for fine tuning |
| Billboard (`_BILLBOARD`) | on | Blades always face the camera |
| Seek Sun (`seekSun`) | `0.6` | Alignment to surface normal (0) vs straight up (1) |
| Top View Adjust (`topViewPush`) | `0.5` | Adds perceived depth/density when looking down |
| Flatness Adjust (`flatnessMult`) | `1.25` | How strongly the param map's flatness channel flattens blades |
| Grass Color (`_Color`) | white (HDR) | Base tint |
| Variation Color (`altCol`) | black (HDR) | Secondary tint for variation |
| Variances (`variance`) | `(0.4, 0.4, 0.4, 0.4)` | Randomization of position (X), height (Y), color (Z), width (W) |

Bend behavior (skipped entirely when `Lower_Quality` is active): **Curvature** (`bladeLateralCurve`), **Droop** (`bladeVerticalCurve`), **Floppyness** (`bladeStiffness`) — all default `0`. Blades need multi-segment geometry (a mesh authored with multiple vertical segments) to bend.

Expected result: each change is visible on next Scene-view redraw.

### Workflow: Style the wind

Goal: match the scene's mood. All under **Wind Properties**:

| Setting (property) | Default | Notes |
| --- | --- | --- |
| Wind Strength Mult (`windMult`) | `1` | Overall multiplier |
| Wind Tint (`windTint`) | `(1,1,1, 0.15)` | HDR tint when wind strongly affects blades; alpha = strength |
| Noise Scale (`_noiseScale`) | `(1, 1, 0.7)` | Gust size |
| Noise Speed (`_noiseSpeed`) | `(1.5, 1, 0.35)` | How fast wind patterns scroll |
| Wind Direction (`windDir`) | `(-0.7, -0.6, 0.1)` | Blow direction; magnitude = strength |
| Secondary Noise Scale/Speed/Direction (`_noiseScale2`, `_noiseSpeed2`, `windDir2`) | `(2,2,1)`, `(2.5,2,1.35)`, `(0.5,0.5,1.2)` | Second layer for variety; unavailable under `Lower_Quality` |

Expected result: grass sways in the Scene view; adjusting direction visibly turns the sway.

### Workflow: Lighting, shadows and shading

Goal: correct illumination and shadow behavior. Start by giving the material the `Depth_Pass` feature (see variant workflow) — receiving or casting shadows requires it. Then, under **Lighting Properties** / **Self Shadow**:

| Setting (property) | Default | Notes |
| --- | --- | --- |
| Receive Shadows (`_ReceiveShadows`, URP) | on | Per-material shadow reception in URP |
| Per-Pixel Lights (`_ppLights`) | off | Costlier; required for normal mapping and URP additional-light shadows |
| AO (`_AO`) | `0.25` | Blade base darkness (0 dark .. 1 none) |
| Ambient (`ambientCO`) | `0.1` | Overall shading floor |
| Shadow Ambient (`ambientCOShadow`, forward) / Shadow Strength (deferred) | `0.5` / `0.4` | Received-shadow strength |
| Edge On Light (`edgeLight`), sharpness | `0.4`, `8` | Brightness added when light is edge-on to blades |
| Blend Surface Normal (`blendNormal`) | `0` | Blends mesh normals toward the surface normal |
| Enable Specular (`_GF_SPECULAR`) + Smoothness/Mult/Height/Tint | off | Specular highlights; ~0.1 ms worst case |
| Enable Normal Mapping (`_GF_NORMAL_MAP`) + Normal Map (`bumpMap`), Strength | off, `0.1` | Moderate cost (~1 ms worst case); requires per-pixel lights to shine |
| Fake Self Shadow (`GF_SELF_SHADOW`) + Wind/ScaleOffset | off | Cheap fake shadow reprojection; best with cutout textures and cards |

On the component, remember: `Receive Shadows` / `Cast Shadows` on the **GrassMesh** also matter, and both need the depth-pass material. Casting shadows is the expensive one.

Expected result: shadows appear/disappear on grass as toggled, with no shader errors in the Console.

### Workflow: Texture the grass (alpha clip and atlas)

Goal: textured blades. Under **Maps and Textures**:

1. Enable **Enable Alpha Clip** (`_SEMI_TRANSPARENT`, default off) to use textures with alpha.
2. Assign **Grass Texture** (`_MainTex`). Design textures that use most of their pixels — clipping more pixels is more costly. Set **Alpha Clip** (`alphaClip`, default `0.25`) as low as reasonable.
3. **Discard Texture Alpha** (`alphaLock`, default on) keeps alpha clipping but ignores the texture's own alpha; **Alpha Multiplier** (`alphaMult`) fine-tunes.
4. For a texture atlas (multiple textures randomly assigned per instance via the type map): set **Number of Textures** (`numTextures`) to the atlas count and (optionally) **Type Texture Scaling Cutoff** (`textureAtlasScalingCutoff`, default `16`). The type map is painted via `grassflow-paint-grass`.
5. Do **not** hand-assign **Grass Color Map** / **Parameter Map** / **Type Map** on the material — the `GrassFlowRenderer` sets those from the GrassMesh's detail maps.

Expected result: textured blades render with clean cutouts; changing `numTextures` alters which atlas tiles appear.

### Workflow: Repair a broken material inspector

Goal: the material inspector is empty/broken or the shader shows errors.

1. Change the material's shader to `GrassFlow/Grass Material Repair`.
2. Let the wizard run (it recompiles the variant from the material's stored `Pipe_Type` / `Render_Path` / feature values).
3. If the material's properties look reset, re-apply the intended Shader Variants settings and re-open the material.

Expected result: the normal GrassFlow material inspector returns with all property groups.

## Verification

- The material's shader name starts with `GrassFlow/` and matches the intended pipeline/path/features.
- The material inspector shows the **Shader Variants** foldout plus the property groups (Grass Properties, Lighting, LOD, Wind, Bend, Maps, Performance & Optimization, Other).
- The Console has no shader compile errors after variant changes.
- Scene view: shape/color/wind/shadow changes are visible without pressing Play.

## API quick reference

| Entry point | Type | What it does |
| --- | --- | --- |
| Material **Shader Variants** foldout | inspector UI | Picks `Pipe_Type`, `Render_Path`, feature toggles; triggers variant recompilation |
| `GrassFlow/Grass Material Repair` | shader | Fix shader for a broken material inspector |
| `GrassFlow.ShaderVariantHelper.HandleVariantGuiAndCompilation` | editor static | The underlying wizard (compilation + UI) |
| `GrassFlow.ShaderVariantHelper.shaderVersionNum` | const (`23`) | Variant version; mismatches force recompiles |
| `PipelineMaterialChecker.CheckURP()` / `CheckHDRP()` | editor static | Pipeline detection used by warnings |

Full property list with defaults: read `references/material-properties.md` in this skill folder when you need every material property, its default, and which variant features it depends on.

## Common issues

- **Grass renders unshaded/white in URP (or HDRP with the add-on)** — the material's Render Pipeline in Shader Variants is still `Standard`; set it to `URP`, or to HDRP after installing the experimental add-on. (The wizard warns "URP detected but material not set to URP.")
- **Inspector shows "Shader Variants" but no normal properties** — variant failed to compile; check the Console, then assign the Repair shader.
- **"GrassFlow Shader variant folder could not be found"** — the asset was moved and `GrassFlow/Shaders/Variants` no longer matches; restore the folder structure.
- **Shadows don't appear on grass** — material lacks the `Depth_Pass` feature, or Cast/Receive Shadows are off on the GrassMesh.
- **Forward Add suddenly re-renders the whole chunk per light** — expected in Built-in forward; use deferred or URP to avoid it.
- **Transparency looks wrong / no blending in deferred** — deferred cannot blend; use dithering (`Use Dither`) and accept hard edges, or switch path to Forward.
- **Material texture changes get overwritten when painting** — the renderer pushes detail maps onto the material; edit the maps on the GrassMesh (Detail Maps), not on the material.

## Boundaries

- Material changes only work on materials using GrassFlow-compiled shader variants. Applying GrassFlow behavior to a completely custom user shader is not supported by the asset (the documentation asks users to contact the author).
- HDRP support is experimental and supplied as a separate add-on; it has no forward path (deferred only).
- Deferred rendering cannot do transparency and does not support MSAA — distance fade is dither-based.
- `No_Transparency` and `Lower_Quality` remove capabilities (alpha textures/dithering; secondary wind noise/edge light/bending) in exchange for speed. Do not enable them and then chase "missing" features.
- Legacy shader names (e.g. `Hidden/Grass Material Shader With Depth Pass`) are ported automatically when such a material is opened. Do not assign them manually.
- The full material property reference lives in `references/material-properties.md` — read it when a specific property name, default or variant dependency is needed.
