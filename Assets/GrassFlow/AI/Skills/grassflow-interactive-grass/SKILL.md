---
name: grassflow-interactive-grass
description: "Use this skill whenever the user wants GrassFlow 2 grass to react to gameplay — e.g. 'make the grass ripple when my character walks through it', 'footsteps should push the grass', 'add a shockwave through the grass', 'flatten the grass under the player', 'explosions should affect the grass', 'the car should push the grass aside', 'let the player trample a path', 'why don't my ripples show up'. Covers ripples, point forces, and runtime painting (contact flattening, trampled paths, runtime color changes), including the material toggles 'Allow Ripples', 'Allow Multiple Forces' and the Dynamic map options, plus play-mode painting setup. Do NOT use for editor-only painting (see grassflow-paint-grass), for wind settings on the material (see grassflow-customize-look), or for spawning/removing whole grass patches at runtime (see grassflow-runtime-scripting). When in doubt whether an interactivity request could involve GrassFlow 2, use this skill — Prerequisites shows how to confirm the asset is installed."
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

# Make GrassFlow 2 Grass React

GrassFlow supports two live interaction effects plus scripted painting: **ripples** (a propagating disturbance, like brushing your hand over a field), **forces** (a constant push from a point source, like a vehicle or a character standing in grass), and **runtime painting** (paint density/height/flatness/wind/color into the detail maps while playing). This skill wires each into gameplay code.

## When to use this skill

- "Grass should ripple when the player runs through it."
- "Add a shockwave to the grass when something explodes."
- "Make the grass flatten/part under the player."
- "The car should push grass aside."
- "Footsteps should disturb the grass."
- "Paint a trampled path at runtime."
- "Ripples/forces aren't showing up."

Not for: editor painting (`grassflow-paint-grass`), material wind (`grassflow-customize-look`), adding or removing whole grass fields at runtime (`grassflow-runtime-scripting`).

## Prerequisites

- A working grass setup (`grassflow-create-grass-field`).
- Material toggles, enabled in the grass material's **Performance & Optimization** section:
  - **Allow Ripples** (`GRASS_RIPPLES`, default **off**) — required to *see* ripples. Costs a buffer read, especially on mobile.
  - **Allow Multiple Forces** (`GRASS_FORCES`, default **on**) — required for more than one simultaneous force. (With it off, a single force — e.g. the main character — still applies.)
  - Runtime painting only: **Dynamic Param Map** (`MAP_PARAM`, default on), **Dynamic Color Map** (`MAP_COLOR`, default off), **Dynamic Type Map** (`MAP_TYPE`, default off) — enable the ones you paint.
- For runtime painting: a parameter/color map already exists (`grassflow-paint-grass`), and on the GrassFlowRenderer, **Map Painting Runtime** is enabled.

**Programmatic install check**:

```csharp
using System;
bool installed = Type.GetType("GrassFlow.GrassFlowRenderer, GrassFlow") != null;
```

If false: Asset Store link — https://assetstore.unity.com/packages/vfx/shaders/grassflow-2-219758

## Quick start

Most common task: ripple when the player walks through grass.

1. On the grass material, enable **Allow Ripples**.
2. Add this script to the player (or any moving object that should disturb grass):

```csharp
using UnityEngine;
using GrassFlow;

public class PlayerGrassRipple : MonoBehaviour {
    public float rippleRate = 0.15f;
    public float strength = 0.75f;
    public float decayRate = 2.5f;
    public float speed = 25f;
    public float radius = 0f;
    public float sharpness = 0f;
    public float contactOffset = 0.5f;
    public LayerMask groundMask = ~0;

    float timer;

    void Update() {
        if (Time.time - timer < rippleRate) return;
        timer = Time.time;

        // cast down from the player to find where grass is
        Ray ray = new Ray(transform.position + Vector3.up, Vector3.down);
        if (Physics.Raycast(ray, out RaycastHit hit, 5f, groundMask)) {
            GrassFlowRenderer.AddRipple(hit.point + hit.normal * contactOffset,
                strength, decayRate, speed, radius, sharpness);
        }
    }
}
```

3. Play. Grass ripples outward around the character as it moves.

Expected observable result: a visible ring/pulse travels through the grass near the player; no Console errors; remove the script and the effect stops.

## Workflows

### Workflow: Ripples (events, footsteps, explosions)

Goal: a one-shot disturbance at a world position. The static call is:

```csharp
GrassFlowRenderer.AddRipple(pos, strength = 1f, decayRate = 2.5f, speed = 25f,
                            startRadius = 0f, sharpness = 0f);
```

- `strength` — how forceful; `decayRate` — how quickly it fades; `speed` — how fast it travels; `startRadius` — initial size. `sharpness` is accepted for API compatibility but is **not implemented** in this version (the compute shader overwrites it); leave it at `0`.
- Ripples affect **all** grass rendered by GrassFlow in the scene.
- Rate-limit per-frame calls (a ripple every step or two looks best); see `Example Scenes/Scripts/ClickRipple.cs`, `ContactRipple.cs`, `DeerGrassinteractions.cs`.
- Engine detail: ripples live in a fixed buffer (128 slots) and are updated by compute dispatch while `GrassFlowRenderer.updateRipples` is true. It flips to true on the first `AddRipple` and stays true; set `GrassFlowRenderer.updateRipples = false` manually if you know all ripples have expired (saves a tiny dispatch).

Expected result: a traveling disturbance; multiple ripples can overlap up to the buffer limit.

### Workflow: Forces (character presence, vehicles, machines)

Goal: a persistent point force that pushes grass continuously. Pattern from `Example Scenes/Scripts/GrassFlowForce.cs`:

```csharp
using UnityEngine;
using GrassFlow;

public class GrassForceEmitter : MonoBehaviour {
    public float radius = 1f;
    public float strength = 0.75f;
    public float heightOffset = 1f;

    GrassFlowRenderer.GrassForce force;

    void CreateForce() {
        if (force == null) {
            force = GrassFlowRenderer.AddGrassForce(
                transform.position + Vector3.up * heightOffset, radius, strength);
            if (force == null) {
                // Not initialized yet, or the 64-force limit is reached.
            }
        }
    }

    void OnEnable()  { CreateForce(); }
    void OnDisable() { DestroyForce(); }
    void OnDestroy() { DestroyForce(); }

    void DestroyForce() {
        if (force != null) { force.Remove(); force = null; }
    }

    void LateUpdate() {
        if (force != null) force.position = transform.position + Vector3.up * heightOffset;
    }

    void OnValidate() {
        if (force != null) { force.strength = strength; force.radius = radius; }
    }
}
```

Notes:
- `AddGrassForce` is static and returns `null` when GrassFlow is not initialized yet or the limit (64 simultaneous forces) is reached — always null-check and retry later if needed.
- `GrassForce.position`, `.radius`, `.strength` are live-updatable.
- For a single always-present force, keeping multi-force off on the material still allows one force (recommended on mobile).
- Update position in `LateUpdate` so grass tracking matches the frame's final transform.

Expected result: a circular patch of grass is bent away from the force point and follows it while it moves.

### Workflow: Runtime painting (trampled paths, contact flatten, color changes)

Goal: modify the detail maps from gameplay. Minimal flattening-on-contact pattern (based on `Example Scenes/Scripts/ContactFlatten.cs`):

```csharp
using UnityEngine;
using GrassFlow;

public class GrassTrampler : MonoBehaviour {
    public GrassFlowRenderer grassFlow;
    public Texture2D brushTex;   // brush used for the paint
    public float flatSize = 0.5f;
    public float flatStrength = 0.5f;
    public LayerMask groundMask = ~0;

    void OnCollisionStay(Collision collision) {
        ContactPoint contact = collision.GetContact(0);
        Ray ray = new Ray(contact.point + contact.normal * 0.1f, -contact.normal);
        if (Physics.Raycast(ray, out RaycastHit hit, 0.5f, groundMask)) {
            GrassMesh gMesh = grassFlow.GetGrassMeshFromTransform(hit.transform);
            if (gMesh != null) {
                GrassFlowRenderer.SetPaintBrushTexture(brushTex);
                grassFlow.PaintParameters(gMesh, hit.textureCoord, flatSize, flatStrength,
                    0f, 0f, -1f, 0f, new Vector2(0f, 0.9f));
            }
        }
    }
}
```

Setup checklist for runtime painting:
1. A parameter map exists and **Map Painting Runtime** is enabled on the renderer (this loads the maps as uncompressed RenderTextures).
2. The material has the matching Dynamic map toggle on (`Dynamic Param Map` for `PaintParameters`, `Dynamic Color Map` for `PaintColor`).
3. Call `SetBrushTexture` (instance) or `SetPaintBrushTexture` (static) before painting; the paint functions use that global brush texture.
4. `PaintColor(gMesh, texCoord, brushSize, brushStrength, color, clampRange, blendMode)` for color; `PaintParameters(gMesh, texCoord, brushSize, brushStrength, density, height, flatten, wind, clampRange)` for parameters. Amounts are additive; negative amounts subtract.
5. Get `texCoord` from a raycast hit on the grass surface (the GrassMesh is resolved via `GetGrassMeshFromTransform`).
6. Painting is not persisted automatically — decide with the user whether runtime changes are per-session (typical) or need saving.
7. Runtime painting is fill-rate-cheap but keeps uncompressed map copies in memory; keep it off on memory-tight platforms.

Expected result: grass flattens where the object touches it, paths accumulate while running around; the effect resets when maps are reloaded/reverted.

### Workflow: Intensity tuning cheat sheet

| Want | Change |
| --- | --- |
| Wider ripple | raise `startRadius` |
| Faster shockwave | raise `speed` |
| Longer-lasting disturbance | lower `decayRate` |
| Stronger push | raise `strength` (ripples) or `strength` (forces) |
| Bigger force area | raise `radius` |
| Subtler trample | lower `flatStrength`, smaller `flatSize` |
| Visible trample but walkable through | clamp range e.g. `(0, 0.9)` as in the example |

## Verification

- Material has **Allow Ripples** enabled when ripples are requested; **Allow Multiple Forces** for >1 force.
- `GrassFlowRenderer.AddGrassForce(...)` returns non-null once the scene is initialized (null indicates "not initialized" or the 64-force cap).
- `GrassFlowRenderer.updateRipples` becomes true after the first `AddRipple`.
- Runtime painting: renderer `enableMapPaintingRuntime` is true, the map RTs exist (paint visibly changes the grass), no Console errors about missing paint textures.
- Effects are visible in Play mode and stop when the triggering objects are disabled.

## API quick reference

| Entry point | Type | What it does |
| --- | --- | --- |
| `GrassFlowRenderer.AddRipple(pos, strength, decayRate, speed, startRadius, sharpness)` | static method | One-shot ripple affecting all grass |
| `GrassFlowRenderer.AddARipple(...)` | instance method | Same as `AddRipple` |
| `GrassFlowRenderer.updateRipples` | static bool | Whether ripple compute updates run |
| `GrassFlowRenderer.AddGrassForce(pos, radius, strength)` / `AddForce` | method (static/instance) | Create a persistent point force (`null` if unavailable) |
| `GrassFlowRenderer.GrassForce` | class | `.position` / `.radius` / `.strength`, `.Remove()` |
| `GrassFlowRenderer.RemoveGrassForce(force)` / `RemoveForce` | method | Remove a force |
| `GrassFlowRenderer.SetPaintBrushTexture(tex)` / `SetBrushTexture(tex)` | static / instance | Set the brush for runtime painting |
| `GrassFlowRenderer.PaintParameters(gMesh, uv, size, strength, density, height, flatten, wind, clampRange)` | method | Runtime parameter painting |
| `GrassFlowRenderer.PaintColor(gMesh, uv, size, strength, color, clampRange, blendMode)` | method | Runtime color painting |
| `GrassFlowRenderer.GetGrassMeshFromTransform(t)` | method | Resolve which GrassMesh a hit belongs to |

## Common issues

- **Ripples don't show** — **Allow Ripples** is off on the material (default off); also check the ripple is actually being called (add a log) and that the position is above the surface.
- **Forces don't show** — `AddGrassForce` returned null (called before initialization / 64-force cap) — retry after init (see `grassflow-runtime-scripting` for `OnInititialized`/init ordering); or the force position is under the terrain.
- **Only one force applies** — more than one force needs **Allow Multiple Forces** enabled.
- **Runtime painting does nothing** — **Map Painting Runtime** off; the Dynamic map toggle for that channel off; no map asset assigned; or painting before renderer init.
- **Runtime paint smears at wrong location** — texture coordinate from a stale raycast; resolve via `GetGrassMeshFromTransform(hit.transform)` immediately.
- **Mobile performance drops after enabling interactions** — both ripples and multi-forces add buffer reads per blade; disable what the game doesn't use.
- **Ripples keep running forever** — expected: `updateRipples` stays true until manually cleared; set it false when no ripples are alive.

## Boundaries

- Ripples and forces are global effects across all GrassFlow renderers in the scene; there is no per-surface filtering in the public API.
- Fixed limits: 128 concurrent ripples and 64 forces; extra `AddRipple` calls overwrite the oldest slot behavior is not exposed — rate-limit instead of spamming.
- Runtime painting needs a map asset to paint onto and uncompressed RT copies; it is not a path-rendering system and has no persistence of its own.
- GrassFlow grass is GPU-simulated; it does not produce gameplay physics, collision, or sound from these effects — pair with your own systems.
