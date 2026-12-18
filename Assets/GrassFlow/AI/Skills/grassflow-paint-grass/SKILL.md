---
name: grassflow-paint-grass
description: "Use this skill whenever the user wants to paint, mask, or erase grass areas with the GrassFlow 2 editor tools — e.g. 'paint a path where no grass grows', 'erase grass under the rocks', 'i want a dirt trail through the grass', 'create the detail maps', 'grass is growing where it shouldn't', 'use the terrain splat maps to control grass', 'the grass painting isn't working', 'remove grass under my building'. Covers creating detail maps with the map creator, the color/density/height/flatness/wind/type paint tools, saving and reverting painted maps, terrain splat-map masking, and the Obstruction Eraser utility. Do NOT use for painting from game code at runtime (see grassflow-interactive-grass), for blade appearance (see grassflow-customize-look), or for initial grass setup (see grassflow-create-grass-field). When in doubt whether a 'this area should/shouldn't have grass' request could use GrassFlow 2 painting, use this skill — Prerequisites shows how to confirm the asset is installed."
metadata:
  asset: "GrassFlow 2"
  publisher: "Bolt-Scripts"
  asset-version: "2.85"
  skill-version: "1.0.0"
  unity: "2019.4+"
  render-pipelines: "Built-in, URP, HDRP"
  category: "vfx/shaders"
  asset-store-url: "https://assetstore.unity.com/packages/vfx/shaders/grassflow-2-219758"
  documentation-url: "https://bolt-scripts.github.io/GrassFlowDocs/"
  support-url: "https://discord.gg/CwvB2PDcqC"
  last-verified: "2026-10-21"
---

# Paint Grass with GrassFlow 2

GrassFlow maps grass color and parameters (density, height, flatness, wind) through three paintable detail textures: a **color map**, a **parameter map** and a **type map**. This skill covers creating those maps, painting them with the six brush tools in the Scene view, saving them, masking with terrain splat maps, and clearing grass under obstacles with the Obstruction Eraser.

## When to use this skill

- "Paint a path/trail where there's no grass."
- "Erase the grass under the rocks / building / my props."
- "Paint taller grass in one area."
- "Create the detail maps for painting."
- "The paint tools aren't doing anything."
- "Use my terrain's splat/texture layers to control where grass grows."
- "Grass won't save" / "my painted maps reverted."

Not for: runtime painting from gameplay code (`grassflow-interactive-grass`), material/blade appearance (`grassflow-customize-look`), initial field setup (`grassflow-create-grass-field`).

## Prerequisites

- A `GrassFlowRenderer` entry with its required assets assigned (`grassflow-create-grass-field`).
- The surface must be raycastable: a Terrain has its own collider; a mesh surface needs a `MeshCollider`.
- Painting operates in the **Paint Mode** tab of the `GrassFlowRenderer` inspector; the surface layer must be included in the **Raycast Layer Mask** there.
- Detail maps must be `.png` assets to be saveable.

**Programmatic install check**:

```csharp
using System;
bool installed = Type.GetType("GrassFlow.GrassFlowRenderer, GrassFlow") != null;
```

If false: Asset Store link — https://assetstore.unity.com/packages/vfx/shaders/grassflow-2-219758

## Quick start

Most common task: carve a no-grass path through a painted field.

1. Select the `GrassFlowRenderer`; open the **Paint Mode** tab.
2. In **Detail Maps**, click the **+** button next to **Param Map**. The **GrassFlow Map Creator** window opens.
3. Set **Width/Height** (default `512`; match your terrain for fine details) and click **Create**. Save the panel's proposed file (leave the name as `GrassParameters` or choose your own; keep the `.png` extension).
4. Back in the inspector, tick **Map Painting** on.
5. In the tool bar, select **Density** (hotkey `F2`). Set **Brush Size** (default `0.5`) and **Brush Strength** (default `0.1`); click the brush list to pick a brush.
6. Drag with the left mouse button in the Scene view across the surface. Hold **Shift** while painting to subtract density (erase grass).
7. Save: press `Ctrl+S` to write the map PNG, or click **Refresh** and confirm the save dialog.

Expected observable result: the path area shows no (or reduced) grass; the param map asset on disk has changed; the Console shows no errors.

## Workflows

### Workflow: Create detail maps with the map creator

Goal: paintable textures for color, parameters, and/or grass type. You only need the maps for what you plan to paint.

1. On the GrassFlowRenderer inspector (either tab; **Paint Mode** is the natural place), find **Detail Maps**:
   - **Color Map** — painted per-blade color.
   - **Param Map** — grass density, height, flatness and wind per pixel.
   - **Type Map** — which texture each blade uses from a texture atlas.
2. Click the small **+** next to a slot. The **GrassFlow Map Creator** window opens; its preview updates live on the grass.
3. Configure:
   - **Width/Height** (default `512 x 512`).
   - **Automatic Noisy Variance** (on by default) with per-channel **Scale**/**Range**; for the param map there is also a **Height Multiplier** (default `0.4`).
4. Click **Create**, choose a save location; the `.png` is created and assigned to the slot with correct import settings:
   - sRGB off, mipmaps off, read/write enabled.
   - Type map additionally: **Point filter, uncompressed, single-channel (Red)**.
5. Closing the window without creating restores the previous map.

Expected result: the map appears in the slot and as a `.png` asset; painting can begin.

### Workflow: Paint with the six tools

Goal: shape grass placement and look by hand. On the **Paint Mode** tab with **Map Painting** enabled:

| Tool | Hotkey | Paints onto | Behavior |
| --- | --- | --- | --- |
| Color | `F1` | Color map | Paints the Brush Color |
| Density | `F2` | Param map (R) | Click fills grass; Shift+click erases |
| Height | `F3` | Param map (G) | Click raises grass; Shift lowers |
| Flatness | `F4` | Param map (B) | Click flattens; Shift unflattens |
| Wind Strength | `F5` | Param map (A) | Click increases wind response; Shift decreases |
| Grass Type | `F6` | Type map | Paints the selected atlas index (1-16); Shift paints index 1 |

1. Enable **Map Painting** (and **Map Painting Runtime** only if you also need play-mode painting).
2. Pick a tool (icons or `F1`-`F6`) and a brush in the **Brushes** grid. Built-in terrain brushes are included; drop custom brush PNGs named `brush_0.png`, `brush_1.png`, … into an `Assets/Gizmos` folder to extend the list.
3. Adjust **Brush Size** (default `0.5`) and **Brush Strength** (default `0.1`):
   - `[` / `]` change brush size (hold Shift for big steps); `Ctrl + [` / `]` change strength; `Alt + [` / `]` change the grass type index (type tool).
   - **Use Delta Time Paint** (on by default) makes strength frame-rate independent; turn it off to use brushes like stamps (full strength in one click).
   - **Paint Continuously** (off by default): paint while holding still.
4. For Density/Height/Flattness/Wind, set **Clamp Range** (default `0..1`) to paint toward a target value instead of unlimited add/subtract.
5. Paint in the Scene view on the surface. If nothing paints, check: the surface has a collider, the **Raycast Layer Mask** includes its layer, and the map for that tool exists (a warning row tells you when it does not).
6. Undo/Redo works for paint strokes.

Tool defaults per the parameter map format — Red = density, Green = height, Blue = flattenedness, Alpha = wind strength.

Expected result: strokes appear on the grass immediately; the modified map is marked dirty (saved later).

### Workflow: Save, revert and manage painted maps

Goal: keep painted maps on disk in sync.

- Painted maps are written to their `.png` files when project assets are saved (`Ctrl+S`), and GrassFlow prompts when it matters (entering Play mode, clicking **Refresh**).
- **Revert Changes** (button on the Paint Mode tab) or `Shift + R` discards unsaved painting (undoable).
- Maps that are not `.png` on disk cannot be saved back — if a user complains that painting won't save, check the asset's file extension.
- Play-mode painting is off unless **Map Painting Runtime** is enabled; it keeps the maps resident as uncompressed RenderTextures.

Expected result: after saving, reopening the scene/editor shows the painted data; revert restores the last saved state.

### Workflow: Mask grass with terrain splat maps

Goal: automatically drive density from the terrain's texture layers (e.g. no grass on dirt). Terrain mode only; requires a parameter map and Map Painting enabled.

1. On the **Paint Mode** tab, find **Splat Maps**.
2. Choose the **Splat Layer** (matches the terrain layers, numbered 1..n) and a **Tolerance** (0-1).
3. Apply it with one of:
   - **Apply Additive** — adds grass where the layer is, keeps existing grass.
   - **Apply Subtractive** — removes grass where the layer is, leaves the rest.
   - **Apply Replace** — overwrites density with the layer mask.
4. Save the modified param map as usual.

Expected result: grass density follows the chosen terrain layer; the param map is marked dirty until saved.

### Workflow: Erase grass under obstacles (Obstruction Eraser)

Goal: remove grass where props, rocks, or buildings intersect the surface.

1. Create an empty GameObject; with it selected, `Add Component > Obstruction Eraser` (script `GrassFlow.ObstructionEraser`).
2. Assign **Grassflow** (the scene's `GrassFlowRenderer`), and set:
   - **Terrain Layer** — the layer of the surface collider.
   - **Obstacle Layer Mask** — the layer(s) of the obstructing objects.
3. Position and scale the object's box over the region to scan.
4. Configure painting: **Erase Size** (default `1` pixel), **Test Density** (raycast density; the editor field clamps to 0.1), **Paint Params** (`X = Density, Y = Height, Z = Flatness, W = Wind`; default `(0.5,0.5,0.5,0.25)`; use negative values to add grass instead, e.g. after deleting the obstacles), optional **Brush Texture**, **Check Overhangs** + **Overhang Tolerance** (default `0.5`) to keep grass under overhangs, and **Rays Per Frame** (default `10000`).
5. In the component's inspector, click **Check Obstructions**; a progress bar runs.
6. Click **Save Map** once it appears (dirty maps), or **Refresh Map** to discard the result.

Expected result: grass no longer pokes through the obstructed volume; the parameter map changed.

## Verification

- `GrassFlowRenderer.enableMapPainting` is `true` while painting.
- The Detail Maps slots reference real `.png` assets; type map import shows Point filter, no compression, single channel Red.
- After saving, the PNG on disk has a new write time / content (check via `AssetDatabase.GetAssetPath` + reading the file).
- Strokes are visible in the Scene view and persist after clicking **Refresh**.
- No Console errors (e.g. "GrassFlow: Texture for selected paint mode not set" means the map for the active tool is missing).

## API quick reference

| Entry point | Type | What it does |
| --- | --- | --- |
| `GrassFlowRenderer.enableMapPainting` / `enableMapPaintingRuntime` | properties | Master switches for editor / play-mode painting |
| `GrassFlowRenderer.SetPaintBrushTexture(Texture2D)` | static | Sets the brush texture used by subsequent paint calls |
| `GrassFlowRenderer.PaintColor(gMesh, texCoord, brushSize, brushStrength, color, clampRange, blendMode)` | method | Scripted color paint |
| `GrassFlowRenderer.PaintParameters(gMesh, texCoord, brushSize, brushStrength, density, height, flatness, wind, clampRange)` | method | Scripted parameter paint |
| `GrassFlowRenderer.ApplySplatTex(gMesh, splatLayer, mode, tolerance)` | method | Splat-layer masking (0 additive, 1 subtractive, 2 replace) |
| `GrassFlowRenderer.RevertDetailMaps()` | method | Reverts maps to their saved state |
| `GrassFlow.ObstructionEraser.RunObstacleChecks()` | coroutine | The obstacle scan itself |
| `GrassFlow.GrassFlowMapEditor.Open(gMesh, mapType)` | editor static | Opens the map creator for a map type |

## Common issues

- **Painting does nothing** — no collider under the raycast; surface layer not in **Raycast Layer Mask**; the required map for the current tool does not exist; **Map Painting** not enabled.
- **Warning "Texture for the selected paint type is missing."** — create that map via the + button first.
- **Density/height paint feels weak or too strong** — adjust Brush Strength or Clamp Range, or turn off Use Delta Time Paint for stamp-style painting.
- **Weird density at brush edges when painting grass type** — texture filtering of the brush texture; paint with an opacity-off approach (**Use Brush Opacity** unchecked) at full strength or accept the soft edges.
- **Painted maps won't save** — the map asset is not a `.png`; GrassFlow only writes PNGs.
- **Grass appears at terrain edges even after erasing** — set the parameter map's wrap mode to **Clamp** (import settings).
- **Type map looks corrupted / artifacts between types** — the type map must be uncompressed (or highest quality); re-import or recreate it.
- **Splat apply buttons do nothing** — no splat layers on the terrain, or missing terrain layers; the inspector shows a warning.
- **Erased area came back after undo/redo or revert** — expected: revert restores the last saved map; save after erasing.

## Boundaries

- Editor painting only; for gameplay-time painting use the runtime APIs (see `grassflow-interactive-grass`) with **Map Painting Runtime** and the material's Dynamic map toggles enabled.
- The runtime painting path requires the maps to be loaded as uncompressed RenderTextures — do not enable it on memory-constrained platforms without a plan.
- Painted maps are saved to the same PNG asset; there is no layered/non-destructive painting model.
- The type map's 16-band format (value = atlas index / 16, single red channel) is fixed; paint it with the Type tool rather than editing pixels by hand.
