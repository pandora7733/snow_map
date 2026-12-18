---
name: grassflow-performance-tuning
description: "Use this skill whenever the user asks about GrassFlow 2 performance — e.g. 'grass is killing my fps', 'optimize my grass', 'too many draw calls from grass', 'grass is slow on mobile', 'why is grass so expensive', 'reduce the grass render distance', 'grass pops in too early', 'culling looks blocky', 'make lod transitions less noticeable', 'shadows on grass are too heavy'. Covers instance counts and density, LOD steps and parameters, chunk counts, batching, frustum culling, bake density/data, shadow trade-offs, and the No Transparency / Lower Quality / alpha-clip options. Do NOT use for changing grass appearance (see grassflow-customize-look), for painting workflows (see grassflow-paint-grass), or for on-the-fly runtime grass creation (see grassflow-runtime-scripting). When in doubt whether a frame-rate problem could involve GrassFlow grass rendering, use this skill — Prerequisites shows how to confirm the asset is installed."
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

# Tune GrassFlow 2 Performance

GrassFlow grass is GPU-instanced, so its cost comes from instance counts, overdraw, shading features, shadows, and draw-call/batching behavior. This skill walks the levers in the order that pays off, using the renderer and material settings that ship with the asset.

## When to use this skill

- "The grass is destroying my frame rate."
- "Make GrassFlow cheaper on my big terrain."
- "It's for mobile — what settings should I use?"
- "Too many draw calls" / "can I batch the grass?"
- "Grass pops in too early / culling looks blocky."
- "LOD transitions are noticeable."
- "Are shadows on grass worth it?"

Not for: look changes (`grassflow-customize-look`), painting (`grassflow-paint-grass`), runtime creation (`grassflow-runtime-scripting`), interaction effects (`grassflow-interactive-grass`).

## Prerequisites

- A working GrassFlow setup (`grassflow-create-grass-field`) and, for material-level changes, access to the grass materials (`grassflow-customize-look`).
- Establish a baseline first: enter Play mode and observe frame stats; the component's **Update Buffers** can be turned off for a more accurate game-performance view (it only affects editor stability).
- The **Grass Meshes** list shows a per-entry **VRAM** figure — use it to watch memory as you change settings.

**Programmatic install check**:

```csharp
using System;
bool installed = Type.GetType("GrassFlow.GrassFlowRenderer, GrassFlow") != null;
```

If false: Asset Store link — https://assetstore.unity.com/packages/vfx/shaders/grassflow-2-219758

## Quick start

Most common task: a dense terrain field is too expensive. Do these in order, checking the frame rate after each:

1. **Shadows**: on the GrassMesh, keep **Cast Shadows** off (default) and turn **Receive Shadows** off if the scene tolerates it. Shadows demand the material's `Depth_Pass` feature; dropping them removes a whole depth pass. Expect the biggest visual-vs-cost trade here.
2. **LOD**: set **LOD Steps** high enough that distant grass can thin out to almost nothing (`30` default; it is also the lower bound of visible density), shorten **Max Render Distance** (`150` default) and the LOD render distance (`LOD Parameters.X`, default `15`).
3. **Density**: lower **Instance Count** (`30` default) — the number of instances scales directly with it.
4. **Bake Density**: ensure it is on (default). With a parameter map it bakes density into instance data and skips empty areas.
5. **Material features** (see `grassflow-customize-look`): on mobile especially, enable `No_Transparency`; if needed also `Lower_Quality`. Keep **Alpha Clip** as low as the texture allows and leave **Alpha To Mask** off.
6. Click **Refresh** after structural changes (instances are rebuilt when counts change; several settings reload automatically).

Expected observable result: frame rate improves measurably; grass still renders without Console errors; the VRAM figure responds to instance/settings changes.

## Workflows

### Workflow: Diagnose where the cost comes from

Goal: pick the right lever instead of guessing.

1. In Play mode, watch the frame stats with grass visible vs. grass disabled (temporarily disable the `GrassFlowRenderer`).
2. Use the Unity **Frame Debugger** (Window > Analysis > Frame Debugger) to see grass draw calls: without frustum culling each chunk is a draw call (batched in groups of up to 4); with it, one draw call renders the culled buffer.
3. Toggle **Visualize Chunk Bounds** on the component to see the chunk grid — the LOD/culling granularity.
4. Watch the **VRAM** readout per GrassMesh entry while toggling **Frustum Cull** (extra buffers) and LOD chunk counts.

Expected result: a clear split between fill-rate cost (blade size/overdraw), instance cost (count), draw-call cost (chunks/batching), and shadow cost.

### Workflow: Tune density and LOD

Goal: render fewer blades with distance without obvious popping. Settings on the selected GrassMesh (Settings tab):

| Setting | Default | Direction & reason |
| --- | --- | --- |
| Instance Count | `30` | The direct density control; lower = cheaper, sparser |
| LOD Steps (`lodSteps`) | `30` | Number of density falloff steps; also the minimum visible density, so raise rather than lower if distant grass looks wrong, lower carefully |
| LOD Parameters X | `15` | Render distance of grass; lower = grass stops sooner |
| LOD Parameters Y | `1.1` | Falloff sharpness; higher = density drops faster with distance |
| LOD Parameters Z | `0` | Offset that prevents popping near the camera; keep small |
| Max Render Distance | `150` | Chunk rejection distance; lower = far chunks skipped entirely |
| Cross Fade (multi-LOD only) | off | Smoother transitions at the cost of drawing chunks twice during fades |

Expected result: distant areas thin out; adjusting X/Y changes where thinning starts and how aggressively.

### Workflow: Tune chunks, batching and culling

Goal: control draw calls and culling granularity.

1. **Chunk counts** (`Mesh Lod Chunks` / `Terrain Lod Chunks`, default `5 x 1 x 5`): fewer chunks = fewer draw calls but blockier distance culling; more chunks = smoother but costlier. The inspector tooltip's rule: use as few as you can get away with.
2. **Batching**: without frustum culling, visible chunks are batched in groups (limit `4`; mobile-safe default). The limit is a constant at the top of both `Assets/GrassFlow/Scripts/CullingZone.cs` (`MAX_BATCH_LENGTH`) and `Assets/GrassFlow/Shaders/GrassStructsVars.cginc` — raising it (e.g. `16` on PC) reduces draw calls but adds per-draw decode cost, and both files must stay in sync. This is expert territory; do not change it unless draw calls are proven to be the bottleneck.
3. **Frustum Cull** (per GrassMesh, off by default): a compute shader culls individual blades, then renders everything in one draw call. Use it when chunk counts are high. Costs extra VRAM, forces `bakeData` on, requires `Grass Per Instance = 1`, and does not cull shadows properly (grass outside view can still be needed for shadows). Perform a visual check for shadow artifacts before shipping.
4. Re-check the VRAM readout after enabling frustum culling.

Expected result: draw-call count and VRAM change in the expected direction; grass culling looks closer to/further from the chosen chunk granularity.

### Workflow: Reduce shading and overdraw cost

Goal: cut per-pixel work. Material-side (`grassflow-customize-look` for how to edit):

- `No_Transparency` feature: disables transparency/cutout/dithering — "may perform drastically better especially on Mobile". Grass then renders opaque.
- `Lower_Quality` feature: strips secondary wind noise and edge-light shading; also removes the bend section.
- **Alpha Clip** (`alphaClip`): keep as low as reasonable — clipping more pixels is more expensive, and **Alpha To Mask** is costly with lots of transparency. Any transparency is costly; LOD fading adds some.
- **Grass Fade** (`grassFade`, default `120`) is a visual fade, not LOD; a longer fade makes grass render — and shade — further out.
- Turn off **Per-Pixel Lights** (`_ppLights`, off by default) and **Enable Normal Mapping** (~1 ms worst case) unless needed; **Enable Specular** costs ~0.1 ms worst case.
- Blade size matters: larger `bladeHeight`/`bladeWidth` means more pixels to shade and more overdraw.
- For cutout-style textures, the Transparent render queue can be faster, but transparent-queue objects cannot receive shadows outside URP.

Expected result: fill-rate cost drops; look degrades in the ways the flags specify.

### Workflow: Decide on shadows

Goal: keep shadows only where they pay for themselves.

- Receiving/casting shadows requires the material's `Depth_Pass` feature. If the grass neither receives nor casts, drop that feature (or expect other depth-dependent effects like DOF to need it).
- Casting is the expensive direction; receiving is cheap until screen-space shadows force a depth pre-pass. If shadows do not matter for the scene, disabling the depth pass is the single biggest material win.
- In URP with additional shadow-casting lights, per-pixel lights may be needed or shadows will look wrong (documented URP quirk).
- With **Frustum Cull** enabled, shadow correctness is not guaranteed — verify visually or leave it off for shadow-heavy scenes.

Expected result: shadow rendering matches expectations; cost changes are visible in the profiler.

### Workflow: Mobile checklist

Goal: a stable mobile setup.

1. `No_Transparency` on; `Lower_Quality` on when acceptable.
2. Alpha-texture cost kept low (low `alphaClip`, no Alpha To Mask); consider opaque, texture-free blades.
3. Instance Count reduced; LOD distances and Max Render Distance shortened.
4. Shadows off on grass (cast off, receive off) unless essential.
5. Keep batching at its default (`4`); avoid frustum culling's extra VRAM on low-memory devices.
6. Disable runtime features not used: the material's **Allow Ripples** / **Allow Multiple Forces** toggles remove buffer reads — but keep **Allow Multiple Forces** on only if the game uses multiple forces.

Expected result: grass renders on device on budget; no feature is enabled "just in case".

## Verification

- Frame rate (or frame time) measurably improves after each change step; worst offenders (shadows, blade size) show the largest deltas.
- `GrassFlowRenderer.visualizeChunkBounds` shows the intended chunk grid.
- VRAM figures in the **Grass Meshes** list match expectations after frustum-cull/chunk changes.
- If **Frustum Cull** is on: `bakeData` is on, `Grass Per Instance` is 1, and shadows have been visually checked.
- No Console errors after Refresh; grass still renders in Play mode.

## API quick reference

| Entry point | Type | What it does |
| --- | --- | --- |
| `GrassMesh.instanceCount` | property (default 30) | Direct density scale |
| `GrassMesh.lodSteps` | property (default 30) | Density falloff steps and minimum density |
| `GrassMesh.lodParams` | property `(15, 1.1, 0)` | X render distance, Y falloff sharpness, Z pop offset |
| `GrassMesh.maxRenderDist` | property (default 150) | Chunk rejection distance |
| `GrassMesh.chunksX/Y/Z` | properties (default 5/1/5) | Chunk grid resolution |
| `GrassMesh.frustumCull` + `frustumCullThresh` | properties (default off; `(1.2, 1.5)`) | Per-instance GPU culling + threshold padding |
| `GrassMesh.bakeDensity` / `bakeData` | properties (both default on) | Instance-count pruning / data layout optimizations |
| `GrassMesh.castShadows` / `receiveShadows` | properties | Shadow directions (require `Depth_Pass`) |
| `GrassFlowRenderer.visualizeChunkBounds` | property | Draws chunk bounds gizmos |
| `CullingZone.MAX_BATCH_LENGTH` | const (4) | Batching limit (change with the shader include — expert only) |
| Material `No_Transparency` / `Lower_Quality` | shader variant features | Big mobile wins (see `grassflow-customize-look`) |

## Common issues

- **Grass pops out at a distance** — `lodParams.X` (render distance) or `maxRenderDist` too low; chunks may also be too few.
- **Chunk-culling is visibly blocky** — too few chunks; increase X/Z, accepting more draw calls.
- **Distant grass never fully disappears** — raise `lodSteps` (it controls the minimum density) and/or sharpen falloff (`lodParams.Y`).
- **Bake Density broke runtime density painting** — by design: baked density removes instances entirely, so runtime painting cannot add grass back there. Disable bake density when runtime density changes are needed.
- **Weird shadow patches with Frustum Cull** — known limitation; disable frustum culling in shadow-critical scenes or accept the artifacts after visual review.
- **Turning off Bake Data requires material changes** — with maps, enable the material's Dynamic Color/Param/Type Map settings; frustum culling is incompatible with `bakeData` off.
- **Everything is still slow** — the remaining cost is likely fill rate: shrink blade size, reduce `grassFade`, kill normal mapping/specular, and check texture transparency costs.
- **Big VRAM usage** — frustum culling and many chunks add buffers; watch the per-mesh VRAM readout and lower chunk counts.

## Boundaries

- Changing the batching constant (`MAX_BATCH_LENGTH` in `CullingZone.cs` and `GrassStructsVars.cginc`) is an expert modification outside the supported workflow; keep both files consistent or restore from the package.
- GrassFlow cannot use different meshes/materials per LOD chunk when frustum culling is on.
- Deferred rendering cannot use MSAA (Unity limitation) and has no transparency; those trade-offs are pipeline-level, not performance bugs.
- Shadow behavior with custom shadow solutions is untested by the author (per documentation); verify before shipping.
- This skill tunes only GrassFlow's own levers; scene-level costs (post-processing, other systems) are outside its scope.
