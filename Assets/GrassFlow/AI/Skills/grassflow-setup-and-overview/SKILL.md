---
name: grassflow-setup-and-overview
description: "Use this skill whenever the user is getting started with GrassFlow 2 or something looks misconfigured — e.g. 'i just installed grassflow', 'is grassflow working?', 'grassflow isn't showing up', 'my project is URP, do i need to enable anything?', 'what do i click first to get grass in my scene?', 'grassflow component is red / showing warnings'. Covers verifying the asset is installed, enabling URP/HDRP support, the Renderer/GrassMesh/material model, a minimal first grass setup on an existing terrain, and where every important file and example scene lives. Do NOT use for full grass field creation on meshes (see grassflow-create-grass-field), for painting maps (see grassflow-paint-grass), or for performance work (see grassflow-performance-tuning). When in doubt whether a request is a first-setup or pipeline-configuration question about GrassFlow, use this skill — Prerequisites shows how to confirm the asset is installed."
metadata:
  asset: "GrassFlow 2"
  publisher: "Bolt-Scripts"
  asset-version: "2.85"
  skill-version: "1.0.2"
  unity: "2019.4+"
  render-pipelines: "Built-in, URP, HDRP"
  category: "vfx/shaders"
  asset-store-url: "https://assetstore.unity.com/packages/vfx/shaders/grassflow-2-219758"
  documentation-url: "https://bolt-scripts.github.io/GrassFlowDocs/"
  support-url: "https://discord.gg/CwvB2PDcqC"
  last-verified: "2026-10-21"
---

# Set Up GrassFlow 2

GrassFlow 2 renders highly interactive, GPU-instanced grass on Unity terrains and meshes. Everything is driven from a single `GrassFlowRenderer` component: you point it at a surface, a grass material and a blade mesh, and it generates grass procedurally on the GPU (no per-blade GameObjects). This skill gets the asset verified, the render pipeline configured, and the first patch of grass rendering in the current scene.

## When to use this skill

- "I just bought/installed GrassFlow 2 — how do I know it's working?"
- "My project uses URP (or HDRP) — do I need to enable anything for GrassFlow?"
- "The GrassFlow Renderer component shows warnings / red fields — what do they mean?"
- "What's the quickest way to get some grass in my scene?"
- "Where are the example scenes / shaders / docs?"
- Any first contact with GrassFlow where you need to confirm the asset is present before acting.

Not for: creating full grass fields on meshes or multiple surfaces (`grassflow-create-grass-field`), painting color/density maps (`grassflow-paint-grass`), tweaking how blades look (`grassflow-customize-look`), frame-rate tuning (`grassflow-performance-tuning`), ripple/force gameplay effects (`grassflow-interactive-grass`), or spawning grass from code (`grassflow-runtime-scripting`).

## Prerequisites

- GrassFlow 2 installed in the project. The asset lives in `Assets/GrassFlow` by default, but it may be moved (e.g. under `Assets/Plugins`); code and shaders find themselves relative to where they are placed.
- Unity 2019.4 or newer. The Asset Store listing was published for Unity 2019.4.40 and is tested against 2019.4 and 2020.3.
- Shader model 4.0 and compute shader support (true on all modern desktop and mobile platforms).
- One of: Built-in Render Pipeline, URP, or HDRP. HDRP is experimental and requires a separate add-on package from the GrassFlow Discord; the standard package ships Built-in and URP support. URP needs a one-time enable step (see workflows).

**Programmatic install check** (run in the Editor, e.g. from a temporary Editor script):

```csharp
using UnityEditor;
using System;

public static class GrassFlowInstallCheck {
    [MenuItem("Tools/Check GrassFlow Installed")]
    public static void Check() {
        var type = Type.GetType("GrassFlow.GrassFlowRenderer, GrassFlow");
        bool folder = AssetDatabase.IsValidFolder("Assets/GrassFlow");
        UnityEngine.Debug.Log(type != null
            ? "GrassFlow installed: GrassFlowRenderer found. (folder at Assets/GrassFlow: " + folder + ")"
            : "GrassFlow NOT found. Import it from the Asset Store: https://assetstore.unity.com/packages/vfx/shaders/grassflow-2-219758");
    }
}
```

If the check fails, tell the user GrassFlow is not installed (or the installation is broken) and to import it from the Asset Store. If the folder check fails but the type check passes, the folder was simply moved — that is fine.

## Quick start

Most common first task: get grass rendering on an existing Unity Terrain.

1. Open a scene that contains a Terrain (`GameObject > 3D Object > Terrain`), or make one.
2. Select the Terrain GameObject, then add the component: `Add Component > Rendering > GrassFlow Renderer`. (Menu string: `Rendering/GrassFlow Renderer`.) When added to a Terrain, the component auto-fills `Terrain Transform` and `Terrain Object` and sets Render Type to `Terrain`.
3. In the component's **Settings** tab, find the **Grass Lods** list. Fill the first entry:
   - **Mesh**: a blade mesh, e.g. `Assets/GrassFlow/Example Scenes/Meshes/TriangleGrass.obj` (for card-style blades use `GrassCards.fbx`).
   - **Material**: duplicate an example material first (`Ctrl+D` on e.g. `Assets/GrassFlow/Example Scenes/Materials/GrassMaterials/GrassMat Field.mat`), then drag the copy here. GrassFlow materials use dynamically compiled shader variants — never build one from a bare shader pick.
4. Click the **Refresh** button at the top of the component. This regenerates everything.
5. Press Play or look at the Scene view. Grass blades should render across the terrain surface.

Expected observable result: no red warnings in the inspector, the **Grass Meshes** list at the bottom shows one entry (Transform : Terrain : Material) with a VRAM figure, and blades are visible on the terrain in the Scene view.

If the project uses URP, first run the URP workflow below; a Standard-pipeline material will not render correctly there. For HDRP, install the experimental HDRP add-on first (see workflows).

## Workflows

### Workflow: Verify a working installation

Goal: confirm the asset is present and functional before doing anything else.

1. Run the install check above (or confirm `Assets/GrassFlow` exists and the Add Component menu contains `Rendering > GrassFlow Renderer`).
2. Open `Assets/GrassFlow/Example Scenes/TerrainExample.unity` and press Play.
3. Expect: grass visible on the terrain, no errors in the Console, and the `GrassFlowRenderer` inspector showing a filled **Grass Meshes** list.

### Workflow: Enable URP support

Goal: make GrassFlow use its URP shader code paths in a URP project.

1. Make sure URP is the active render pipeline (`Project Settings > Graphics > Scriptable Render Pipeline Settings` points at a Universal Render Pipeline asset).
2. Select the `GrassFlowRenderer` component. If URP is detected but not enabled, the inspector shows a warning row: "URP project detected." with a button "Enable URP support?". Click it.
   - Alternative: right-click the component's header in the Inspector and use the context menu item `Enable URP Support (READ DOC)`. (Same context menu: `Enable HDRP Support (READ DOC)`, `Disable URP Support (READ DOC)`, and `Change Language`.)
3. This sets the scripting define `GRASSFLOW_SRP` for the common build targets and Unity recompiles scripts. Wait for the reload.
4. Confirm: the inspector now shows the label "GrassFlow is in URP mode." at the top.

Expected result: the URP warning is gone, the mode label is shown, and URP information is compiled into the shaders. Materials still need their pipeline set to `URP` in their Shader Variants section (see `grassflow-customize-look`).

### Workflow: Enable HDRP support (experimental add-on)

Goal: enable GrassFlow's experimental HDRP code paths.

0. Install the experimental HDRP add-on from the GrassFlow Discord first. It is not part of the standard package; the standard package ships Built-in and URP support.
1. Make sure HDRP is the active render pipeline.
2. Select the `GrassFlowRenderer` component and click the "Enable HDRP support?" button on the "HDRP project detected." warning (or right-click the component header and choose `Enable HDRP Support (READ DOC)`).
3. This sets the scripting define `GRASSFLOW_HDRP` and Unity recompiles scripts. Wait for the reload.
4. Confirm: the inspector shows the label "GrassFlow is in HDRP mode." at the top.
5. HDRP only supports deferred rendering in GrassFlow. When a material's pipeline is set to `HDRP` in its Shader Variants section, its Render Path is forced to `Deferred`.

Expected result: HDRP warning gone, mode label shown. Materials must use the `HDRP` pipeline option and the Deferred path.

### Workflow: Understand the object model

Goal: know what you are configuring before you configure it.

- `GrassFlowRenderer` (namespace `GrassFlow`) is the single scene component. It manages all grass in the scene. Use **one** renderer per scene and put every surface on it — multiple renderers raise an error banner and cause performance/rendering problems.
- Each surface (a Terrain or a source Mesh) is an entry in the renderer's `terrainMeshes` list — one serializable `GrassMesh` each, shown in the **Grass Meshes** list at the bottom of the inspector.
- A `GrassMesh` binds: the surface (`terrainTransform` + `terrainObject` or `grassMesh`), a blade render mesh and material per LOD (**Grass Lods**), detail maps (color/param/type) and LOD/chunk settings.
- Grass is rendered by GPU instancing into the chosen `Render Layer` — there are no grass GameObjects in the hierarchy, so do not look for them in the Scene hierarchy.

### Workflow: Know where files live

Goal: locate anything quickly.

| Path | Contents |
| --- | --- |
| `Assets/GrassFlow/GrassFlowRenderer.cs` | The main component (namespace `GrassFlow`) |
| `Assets/GrassFlow/Scripts/` | Runtime support: `GrassMesh`, `MeshChunker`, `CullingZone`, `ObstructionEraser`, `PipelineMaterialChecker`, shader-variant tooling |
| `Assets/GrassFlow/Editor/` | Custom inspectors, the `GrassFlowMapEditor` map-creator window, localization |
| `Assets/GrassFlow/Shaders/` | Hand-written shader sources and `Shaders/Variants/` (dynamically compiled material shaders) |
| `Assets/GrassFlow/Resources/GrassFlow/` | Compute shaders, shader template, shader pragma includes, built-in noise |
| `Assets/GrassFlow/Example Scenes/` | 11 example scenes plus example interaction scripts and assets |
| `Assets/GrassFlow/documentation.html` | Bundled manual; it redirects to the online docs when online |

Other skills in this package:

- `grassflow-create-grass-field` — put grass on terrains and meshes.
- `grassflow-customize-look` — materials, shader variants, blade shape, wind, lighting.
- `grassflow-paint-grass` — paint/erase grass with detail maps, splat maps, Obstruction Eraser.
- `grassflow-performance-tuning` — LOD, chunks, batching, shadows, mobile options.
- `grassflow-interactive-grass` — ripples, forces, runtime painting.
- `grassflow-runtime-scripting` — add/remove grass and control initialization from code.

## Verification

- Install check reports the `GrassFlow.GrassFlowRenderer` type exists.
- `Assets/GrassFlow` folder is present (wherever it was placed).
- After adding the component to a Terrain: `Terrain Transform` and `Terrain Object` are filled (auto-set by the component's Reset when added to a Terrain object).
- In URP/HDRP projects: `GRASSFLOW_SRP` / `GRASSFLOW_HDRP` appears in `Project Settings > Player > Scripting Define Symbols` and the inspector shows the mode label.
- The Console stays free of errors after Refresh.

## API quick reference

| Entry point | Type | What it does |
| --- | --- | --- |
| `GrassFlow.GrassFlowRenderer` | `MonoBehaviour` | Single component managing all grass; added via `Rendering/GrassFlow Renderer` |
| `GrassFlowRenderer.hasRequiredAssets` | property | True when the selected GrassMesh entry has all required references |
| `GrassFlowRenderer.instances` | static set | All renderers currently registered |
| `GrassFlowRenderer.ToggleSRP()` / `ToggleHDRP()` | static methods | Set/clear the `GRASSFLOW_SRP` / `GRASSFLOW_HDRP` defines |
| `GrassFlow.PipelineMaterialChecker` | editor helper | `CheckURP()` / `CheckHDRP()` — detects the active render pipeline |

## Common issues

- **Component full of red fields / warnings** — required references are missing: Grass Lods need a Mesh and Material; Terrain mode needs `Terrain Object`, Mesh mode needs `Grass Mesh`. Fill them; the warnings name what is missing.
- **"There are multiple GrassFlowRenderers in the scene!"** — delete the extra components; put every terrain/mesh on one renderer.
- **Grass renders grey/white in a URP project (or HDRP with the add-on)** — pipeline support is not enabled, or the material's Shader Variants pipeline is still `Standard`. Run the pipeline workflow, then set the material pipeline (see `grassflow-customize-look`).
- **Nothing renders after scripts recompile** — click **Refresh** on the component.
- **Add Component menu has no GrassFlow Renderer** — the asset is not imported; use the install check and the Asset Store link.
- **Everything works in the example scenes but not in my scene** — compare with an example scene; usually a missing material, missing blade mesh, or the render layer not being in the camera's culling mask.
- **A one-time `NullReferenceException` from `GrassFlow.ShaderVariantHelper` appears when the renderer is added before any grass material is assigned** — assign the material to the Grass Lods entry and click Refresh; it does not recur.

## Boundaries

- GrassFlow requires GPU compute shaders and shader model 4.0; it does not run on platforms without them.
- HDRP support is experimental, supplied as a separate add-on (not in the standard package), and uses deferred-only rendering; forward HDRP is not supported.
- The component drives rendering itself; do not attempt to move, parent, or spawn "grass objects" — there are none.
- The bundled `documentation.html` matches this version. If an online copy differs, the bundled file and the code are authoritative.
