---
name: grassflow-create-grass-field
description: "Use this skill whenever the user wants grass rendering on a surface with GrassFlow 2 — e.g. 'make me a grass field', 'cover my terrain in grass', 'add grass to this mesh', 'my ground is a mesh, not a terrain', 'set up grass on the hills', 'i need grass over the whole island'. Covers adding the GrassFlow Renderer component, wiring required references (terrain transform, terrain object or source mesh, blade mesh, material), choosing Terrain vs Mesh mode, adding multiple grass meshes to one surface, and the core instance-count/LOD settings that decide how much grass renders where. Do NOT use for blade appearance, colors or wind (see grassflow-customize-look), for hand-painting density or color maps (see grassflow-paint-grass), for frame-rate tuning (see grassflow-performance-tuning), or for spawning grass at runtime (see grassflow-runtime-scripting). When in doubt whether a 'make grass' request could be handled by GrassFlow 2, use this skill — Prerequisites shows how to confirm the asset is installed."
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

# Create a Grass Field with GrassFlow 2

This skill covers the core GrassFlow workflow: attaching grass to a Unity Terrain or to a mesh surface, wiring the required references, choosing between Terrain and Mesh mode, and controlling how much grass renders where through instance count and LOD settings.

## When to use this skill

- "Cover my terrain in grass" / "make me a grass field".
- "My ground is a mesh, not a terrain — can GrassFlow do that?"
- "Add grass to these hills / this island / this plane."
- "I want two kinds of grass on the same terrain."
- "Set up grass on the mountains up north but not the beaches."
- "The setup works in the example scenes but I can't get it working on my own surface."

Not for: visual styling of blades (`grassflow-customize-look`), painting density/color maps (`grassflow-paint-grass`), performance work (`grassflow-performance-tuning`), interactivity (`grassflow-interactive-grass`), runtime spawning (`grassflow-runtime-scripting`).

## Prerequisites

- GrassFlow 2 installed, and the render pipeline enabled if the project uses URP or HDRP (see `grassflow-setup-and-overview`).
- The target surface exists in the scene: a Unity `Terrain`, or a GameObject with a `MeshFilter`/mesh.
- A grass material that uses a GrassFlow-generated shader variant. Duplicate one of the example materials under `Assets/GrassFlow/Example Scenes/Materials/GrassMaterials/` rather than creating a material from an arbitrary shader.
- A blade render mesh — any of `Assets/GrassFlow/Example Scenes/Meshes/` (e.g. `TriangleGrass.obj`, `Strip3.obj`, `Strip5.obj`, `grasses.fbx`, `GrassCards.fbx`).

**Programmatic install check**:

```csharp
using System;
bool installed = Type.GetType("GrassFlow.GrassFlowRenderer, GrassFlow") != null;
```

If false, the asset is not imported — send the user to the Asset Store: https://assetstore.unity.com/packages/vfx/shaders/grassflow-2-219758

## Quick start

Most common task: grass on an existing Terrain, end to end.

1. Select the Terrain GameObject. `Add Component > Rendering > GrassFlow Renderer`. When added to a Terrain the component auto-fills `Terrain Transform` and `Terrain Object` and sets Render Type to `Terrain`.
2. Open the **Settings** tab of the component.
3. In **Grass Lods** set the first entry: **Mesh** = a blade mesh (e.g. `TriangleGrass.obj`), **Material** = a duplicated example material (e.g. a copy of `GrassMat Field.mat`).
4. Keep the defaults for a first pass: Instance Count `30`, LOD Steps `30`, LOD Parameters `(15, 1.1, 0)`, Max Render Distance `150`, Terrain Lod Chunks `5 x 5`.
5. Click **Refresh**.
6. Look at the Scene view (and press Play for the runtime build).

Expected observable result: grass blades cover the terrain in the Scene view; the **Grass Meshes** list shows one entry with a VRAM value; no errors in the Console.

## Workflows

### Workflow: Cover a Terrain with grass

Goal: a working terrain-mode grass field.

1. Select the Terrain GameObject and add the component (`Rendering/GrassFlow Renderer`). If the component is on a different GameObject, set **Terrain Transform** to the Terrain's Transform and **Terrain Object** to the Terrain; set **Render Type** to `Terrain`.
2. Assign **Grass Lods**: a Mesh and Material per entry. With **Frustum Cull** off (default) the inspector shows the full **Grass Lods** array — you can add more LODs with distances later (see `grassflow-performance-tuning`).
3. Set density: **Instance Count** scales the number of grass instances (default `30`; in terrain mode a base density factor of 12 also applies). The exact number of instances is this value combined with grass-per-instance and the number of surface triangles — raise it for denser grass, lower it for performance.
4. Optionally limit where grass grows:
   - **Terrain Slope Threshold** (default `0`, range -1..1): excludes steep terrain by comparing the surface angle to up.
   - **Terrain Slope Fade** (default `0`): softens the cutoff instead of an abrupt line.
5. Click **Refresh**. Re-check after moving the Terrain Transform — grass position is baked from the transform matrix and needs `UpdateTransform()`/Refresh when the surface moves.

Expected result: the **Grass Meshes** list entry reads `"<Terrain name> : <Terrain name> : <material>"`, with `chunks` generated (the entry is no longer red), and blades render across the terrain.

### Workflow: Cover a mesh surface with grass

Goal: grass on arbitrary geometry (hills, planes, islands built from meshes).

1. Add the component to any GameObject (or to the mesh object itself). Set **Terrain Transform** to the mesh object's Transform.
2. Set **Render Type** to `Mesh` and assign the source mesh to **Terrain Mesh**.
3. In Mesh mode, grass is generated per triangle of the source mesh. Uniform triangles give uniform grass; if the mesh has very non-uniform density, enable **Normalize Mesh Density** (adds initial processing time; it subdivides triangles to equalize them).
4. Mesh chunking depends on the mesh's import orientation — import/orient the mesh the way you want it chunked before setting up.
5. Assign **Grass Lods**, click **Refresh**, and inspect the result.

Expected result: grass appears over the mesh surface. Chunks are built in mesh mode the same way as terrain mode; **Mesh Lod Chunks** accepts X/Y/Z (Y matters for very vertical meshes).

### Workflow: Add a second grass mesh to the same surface

Goal: e.g. flowers or a second grass species on the same terrain, or grass on two different surfaces from one renderer.

1. Expand the **Grass Meshes** list at the bottom of the inspector.
2. Click **Add/Copy Grass Mesh** to clone the selected entry (keeps settings; swap its mesh/material/maps), or **Add From Selected** to bulk-add from the current Hierarchy selection (lock the inspector first; it auto-fills transform/mesh from each selected object).
3. Select the new entry in the list and configure it; click **Refresh** if the overall asset state changed.
4. Give different grass entries their own materials (enable **Use Material Instance** on the component if entries share one material but need different maps — the default is on).

Expected result: the list contains multiple entries; each is independently paintable/selectable; no "multiple GrassFlowRenderers" error (keep ONE component per scene).

### Workflow: Start from an example scene

Goal: fastest reliable baseline. Example scenes, all under `Assets/GrassFlow/Example Scenes/`:

| Scene | What it demonstrates |
| --- | --- |
| `TerrainExample` / `TerrainExampleOptimized` | Terrain mode, full feature demo |
| `Demo` | Flagship scene: mesh + terrain grass, ripples, forces, painting |
| `MeshGrassField` | Mesh mode on a large ground mesh |
| `MeshGrassBunches` / `MeshGrassCubes` | Custom grass meshes (bunches, cubes) |
| `GrassField` | Mesh-mode field with LOD behavior |
| `GrassFieldCurvedLODs` | Custom LOD meshes |
| `GrassFieldDeferred` | Deferred-path material setup |
| `GrassFieldOptimized` | Performance-oriented settings |
| `GrassFieldStylized` | Stylized look |

Open one and inspect the `GrassFlowRenderer` component to see how its references are wired, then copy that structure into the user's scene.

## Verification

- `GrassFlowRenderer.hasRequiredAssets` is `true` (all required references assigned).
- The **Grass Meshes** list entry is not red, and shows a VRAM figure.
- After Refresh: `renderer.terrainMeshes[0].chunks` is non-null and non-empty; at runtime `subGrassMeshes[i].totalInstances > 0`.
- Blades are visible in the Scene view and there are no Console errors.
- Camera culling mask includes the component's **Render Layer** (grass is drawn on that layer, default `Default`).

## API quick reference

| Entry point | Type | What it does |
| --- | --- | --- |
| `GrassFlowRenderer` | component | Owns the scene's grass; add via `Rendering/GrassFlow Renderer` |
| `GrassFlowRenderer.terrainMeshes` | `List<GrassMesh>` | One entry per surface (terrain or mesh) |
| `GrassFlow.GrassMesh` | serializable class | Per-surface settings: references, LODs, chunks, maps |
| `GrassMesh.renderType` | enum | `Terrain` or `Mesh` |
| `GrassMesh.instanceCount` | int (default 30) | Density knob, combined with grass-per-triangle and surface triangles |
| `GrassMesh.lodSteps` | int (default 30) | Number of density decrease steps toward the distance |
| `GrassMesh.lodParams` | Vector3 (default `(15, 1.1, 0)`) | X = render distance, Y = falloff sharpness, Z = pop-prevention offset |
| `GrassMesh.maxRenderDist` | float (default 150) | Far rejection distance for chunks |
| `GrassFlowRenderer.Refresh()` | method | Releases and regenerates all grass data |
| `GrassFlowRenderer.UpdateTransform()` | method | Call after moving the terrain/surface transform |

## Common issues

- **Chunks list all red** — required references missing; check Mesh, Material, Terrain Mesh/Terrain Object.
- **Grass floats above or sinks into terrain** — the `Terrain Transform` is rotated or scaled (Unity ignores that for terrain rendering but GrassFlow does not); reset the terrain's transform rotation/scale. Click **Refresh** after any transform change.
- **Grass disappears at distance too early** — raise `LOD Parameters.X` (render distance) and/or `Max Render Distance`; chunks also honor chunk distances, so review the chunk grid.
- **Grass looks blocky in patches when culling** — too few chunks; more chunks = smoother culling but more draw calls. The inspector tooltip's rule of thumb: use as few chunks as you can get away with.
- **Mesh mode: grass density wildly uneven** — source mesh triangles are non-uniform; enable **Normalize Mesh Density** or supply a more even mesh.
- **Second grass mesh shows the first mesh's maps** — enable **Use Material Instance** on the component (default on) so each entry gets its own material instance.
- **Moving the surface leaves grass behind** — call `GrassFlowRenderer.UpdateTransform()` (or click Refresh) after moving the transform; ask the author for moving-surface support if needed (the documentation notes this is not a built-in feature).

## Boundaries

- GrassFlow does not support grass on moving objects out of the box; the surface's transform is baked into instance data (documentation: "Message me if you need to have grass on a moving object").
- In Mesh mode, grass is generated per triangle — a degenerate or extremely sparse mesh will produce sparse/erratic grass; fix the source mesh first.
- One `GrassFlowRenderer` per scene; do not spread surfaces across multiple renderer components.
- Terrain mode requires an actual Unity `Terrain` component; for mesh-based grounds use Mesh mode.
