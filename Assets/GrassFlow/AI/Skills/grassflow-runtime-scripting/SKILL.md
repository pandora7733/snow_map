---
name: grassflow-runtime-scripting
description: "Use this skill whenever the user needs to control GrassFlow 2 from code at runtime — e.g. 'my terrain is procedurally generated, how do i add grass to it', 'spawn grass after the world builds', 'remove all the grass under a placed building', 'delete grass in a radius', 'control when the grass initializes', 'grass loads too late at startup', 'add grass meshes during gameplay', 'wait until grass is ready'. Covers the async AddMesh/AddTerrain APIs, initialization control (initOnStart, Refresh, the OnInititialized event) and the correct ordering, removing grass meshes or trimming grass instances in a radius, and querying grass data from scripts. Do NOT use for ripple/force interaction effects (see grassflow-interactive-grass), for editor map painting (see grassflow-paint-grass), or for performance tuning of existing grass (see grassflow-performance-tuning). When in doubt whether a scripting task could involve GrassFlow 2 runtime APIs, use this skill — Prerequisites shows how to confirm the asset is installed."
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

# Script GrassFlow 2 at Runtime

The `GrassFlowRenderer` exposes an async API for adding grass to generated content during gameplay, plus events and flags for controlling initialization order and utilities for removing grass. This skill covers that API surface with the ordering rules that make it reliable.

## When to use this skill

- "My terrain/world is generated at runtime — add grass to it after it spawns."
- "Spawn grass from code" / "add a grass mesh during gameplay."
- "Remove the grass under a placed building / around an impact."
- "Delete grass in a radius at runtime."
- "I need to wait until GrassFlow has finished initializing."
- "Control init order so my code runs after the grass is ready."

Not for: interaction effects (`grassflow-interactive-grass`), editor painting (`grassflow-paint-grass`), performance tuning (`grassflow-performance-tuning`).

## Prerequisites

- `GrassFlowRenderer` present in the scene with its base setup done (`grassflow-create-grass-field`).
- A grass material using a GrassFlow-compiled shader variant, for runtime-added meshes.
- The asset is loaded in a scene where driving grass from code makes sense (Play mode for the full API; the async chunk build works in the editor too).
- If using `initOnStart = false` ordering: set it **before** the renderer's `Start` runs — i.e. in `Awake` of your own component, or as the serialized value.

**Programmatic install check**:

```csharp
using System;
bool installed = Type.GetType("GrassFlow.GrassFlowRenderer, GrassFlow") != null;
```

If false: Asset Store link — https://assetstore.unity.com/packages/vfx/shaders/grassflow-2-219758

## Quick start

Most common task: add grass to a procedurally generated mesh after it exists.

```csharp
using UnityEngine;
using GrassFlow;

public class RuntimeGrassAdder : MonoBehaviour {
    public GrassFlowRenderer grassFlow;
    public Material grassMat;      // must use a GrassFlow shader variant

    async void Start() {
        await grassFlow.Refresh();                 // make sure grass is initialized
        Mesh generatedMesh = GetYourGeneratedMesh(); // your world-gen output

        GrassMesh added = await grassFlow.AddMesh(
            generatedMesh,
            transform,          // the transform the mesh lives on
            grassMat,
            renderMesh: null,   // null => built-in quad per blade
            instanceCount: 30,
            grassPerTri: 1);

        if (added != null) {
            Debug.Log("Grass added over: " + added.name);
        }
    }

    Mesh GetYourGeneratedMesh() => GetComponent<MeshFilter>().sharedMesh;
}
```

Expected observable result: after the await completes, grass renders over the generated mesh and `grassFlow.terrainMeshes` contains the new entry; no Console errors.

## Workflows

### Workflow: Control initialization (initOnStart, Refresh, OnInititialized)

Goal: run your code at the right time. The renderer auto-initializes in `Start` when `initOnStart` is true (default).

- To initialize manually: set `grassFlow.initOnStart = false` in `Awake`, then `await grassFlow.Refresh();` when you are ready. This is what `Example Scenes/Scripts/DemoGrassInitializer.cs` does to guarantee the color map RenderTexture exists before use.
- To be notified when initialization finishes, subscribe to the renderer's event (note the exact spelling — three "i"s):

```csharp
void Awake() {
    grassFlow.OnInititialized += HandleGrassReady;
}

void HandleGrassReady() {
    // grass instances now exist; safe to add meshes, paint, or query buffers
}

void OnDestroy() {
    grassFlow.OnInititialized -= HandleGrassReady;
}
```

- `Refresh(bool isAsync = false)` releases and rebuilds everything. Warning: it resets current map paint status — if you only want to discard unsaved paint, call `RevertDetailMaps()` instead.
- Wait for the await to finish before touching grass data that depends on buffers.

Expected result: your callback/await continuation runs after buffers and chunk data exist.

### Workflow: Add a mesh (AddMesh)

Goal: generate grass over a runtime-created mesh.

```csharp
GrassMesh added = await renderer.AddMesh(
    addMesh: mesh,              // source mesh grass is attached to
    transform: t,               // transform of that mesh
    grassMat: material,
    renderMesh: null,           // blade render mesh (null = built-in quad)
    colorMap, paramMap, typeMap,// optional detail maps
    instanceCount: 30,          // density
    grassPerTri: 1,
    normalizeMaxRatio: 12f,
    chunksX: 5, chunksY: 1, chunksZ: 5,
    isAsync: true);
```

- Returns `Task<GrassMesh>` — await it; the returned `GrassMesh` is the live entry (also present in `renderer.terrainMeshes`).
- Mesh mode is chosen automatically for `AddMesh`; terrain mode for `AddTerrain`.
- Large meshes take a moment to chunk; `isAsync` allows frame-friendly processing.

Expected result: a new `GrassMesh` entry renders grass on the mesh; `added.hasRequiredAssets` is true.

### Workflow: Add a terrain (AddTerrain)

Goal: grass over a runtime-created Unity `Terrain`.

```csharp
GrassMesh added = await renderer.AddTerrain(
    addTerrain: terrain,
    transform: terrain.transform,
    grassMat: material,
    renderMesh: null,
    colorMap: null, paramMap: null, typeMap: null,
    instanceCount: 30,
    grassPerChunk: 1,
    normalizeMaxRatio: 12f,
    chunksX: 5, chunksZ: 5,
    isAsync: true);
```

Expected result: terrain-mode grass over the new terrain; slope/height use the terrain's live data.

### Workflow: Add a fully configured GrassMesh

Goal: copy an existing setup (e.g. clone an entry and add many surfaces). `GrassMesh.Clone()` copies settings; then:

```csharp
GrassMesh clone = existing.Clone();
clone.grassMesh = otherMesh;
clone.terrainTransform = otherTransform;
clone.mainGrassMat = material;
await renderer.AddGrassMesh(clone);
```

Expected result: the configured clone is added and initialized (owner, LODs, chunks handled by the API).

### Workflow: Remove grass

Goal: delete grass when the world changes.

- Remove by mesh / terrain / entry:

```csharp
renderer.RemoveMesh(mesh);          // removes the entry whose grassMesh == mesh
renderer.RemoveTerrain(terrain);    // removes the entry whose terrainObject == terrain
renderer.RemoveGrassMesh(gMesh);    // or RemoveGrassMesh(int index)
```

  `RemoveGrassMesh(int)` deliberately refuses to remove the last remaining entry (a renderer always keeps at least one).

- Trim instances in a radius (e.g. under a placed building), matching `Example Scenes/Scripts/RemoveGrassFromBuffer.cs`:

```csharp
using GrassFlow;
MeshChunker.RemoveGrass(gMesh, worldPosition, radius);
```

  `MeshChunker.RemoveGrass(GrassMesh, Vector4, float)` trims instances inside the radius from currently loaded sub-chunk buffers (shader-grade removal — much cheaper than hiding objects). It processes loaded chunks only; combine with a radius covering the area of interest.

- Caveat: re-adding grass at runtime in removed areas is blocked where **Bake Density** is enabled (baked density removes empty instances entirely); disable bake density if runtime re-growth is required (see `grassflow-performance-tuning`).

Expected result: the affected entry disappears from the **Grass Meshes** list, or the trimmed area renders without grass, with counts updated.

### Workflow: Query grass data

Goal: find grass entries and keep transforms in sync.

- `GrassFlowRenderer.instances` — static set of all renderers in the scene.
- `renderer.terrainMeshes` — all entries; `renderer.GetSelectedGrassMesh()` / `GetSelectedGrassMesh(idx)` — editor selection helpers.
- `renderer.GetGrassMeshFromTransform(t)` — the entry attached to a transform (used by painting/interaction code).
- After moving a surface's transform: call `renderer.UpdateTransform()` (async internally) or `Refresh()`.

Expected result: your code can resolve which GrassMesh owns any world point and refresh positions after world edits.

## Verification

- `await renderer.AddMesh(...)` / `AddTerrain(...)` returns a non-null `GrassMesh` with `hasRequiredAssets == true`; `renderer.terrainMeshes.Count` increased by one.
- After `RemoveGrass` / `RemoveGrassMesh`, the entry is gone (or sub-`totalInstances` decreased), and no Console errors appear.
- Manual-init ordering: nothing runs against grass buffers before `Refresh()`/`OnInititialized`.
- In the editor, a temporary script can assert the above and log PASS/FAIL.

## API quick reference

| Entry point | Type | What it does |
| --- | --- | --- |
| `GrassFlowRenderer.initOnStart` | bool (default true) | Auto-initialize in `Start` |
| `GrassFlowRenderer.Refresh(bool isAsync = false)` | `Task` | Full release + rebuild (resets unsaved map paint) |
| `GrassFlowRenderer.OnInititialized` | event (`GrassEvent`) | Fires after successful initialization (exact spelling) |
| `GrassFlowRenderer.CheckRequiresChunks()` | method | Lightweight probe: true when chunk data already exists (initialized) |
| `GrassFlowRenderer.AddMesh(Mesh, Transform, Material, ...)` | `Task<GrassMesh>` | Add a mesh surface with grass |
| `GrassFlowRenderer.AddTerrain(Terrain, Transform, Material, ...)` | `Task<GrassMesh>` | Add a terrain surface with grass |
| `GrassFlowRenderer.AddGrassMesh(GrassMesh)` | `Task` | Add a fully configured `GrassMesh` (e.g. a `Clone()`) |
| `GrassFlowRenderer.RemoveMesh/RemoveTerrain/RemoveGrassMesh` | methods | Remove entries (never removes the last one) |
| `GrassFlow.GrassMesh.Clone()` | method | Copy a configured entry (clears surface refs) |
| `GrassFlow.MeshChunker.RemoveGrass(gMesh, pos, radius)` | static async | Trim instances in a radius from loaded chunks |
| `GrassFlowRenderer.GetGrassMeshFromTransform(t)` | method | Resolve entry from a transform |
| `GrassFlowRenderer.instances` | static set | All renderers in the scene |

## Common issues

- **Compile error: `OnInititialized` not found** — check spelling; the event has three "i"s (`OnInititialized`), matching the source.
- **`AddMesh` grass appears at the wrong place** — pass the transform the mesh actually renders with; grass positions bake from `terrainTransform`.
- **Nothing renders after `AddMesh`** — confirm the material uses a GrassFlow shader variant, and that `hasRequiredAssets` is true on the returned entry.
- **Added meshes later vanish** — `RemoveGrassMesh(int)` keeps at least one entry; ensure external code is not removing your entry, and that you keep a reference to the returned `GrassMesh`.
- **`Refresh()` wiped my painted maps** — by design; use `RevertDetailMaps()` when you only want to reset unsaved paint.
- **Grass stops re-growing after runtime removal** — Bake Density removes empty instances; disable it for runtime regrowth scenarios.
- **Code runs before grass exists** — await `Refresh()` or use `OnInititialized`; do not rely on `Start` ordering between scripts.
- **Non-initialized force/ripple calls return null/no-op** — initialize first (this skill) before interaction calls (`grassflow-interactive-grass`).

## Boundaries

- GrassFlow keeps at least one GrassMesh entry per renderer; removal of the final entry is intentionally impossible.
- Runtime-added content is not persisted to scenes/prefabs — it exists for the session unless saved through normal Unity serialization of your own generation system.
- `Refresh()` is the heavy hammer (full rebuild, resets paint); prefer targeted APIs for incremental changes.
- The API is asynchronous; calling into buffers before the await completes is not supported.
- Interaction effects and painting have their own limits (64 forces, 128 ripples, uncompressed paint maps) — see `grassflow-interactive-grass`.
