<div align="center">

# Warudo Env Studio

**A Unity production workspace for building photoreal VTuber environments for [Warudo](https://warudo.app).**

![Unity](https://img.shields.io/badge/Unity-2021.3.45f2-000000?logo=unity)
![Render pipeline](https://img.shields.io/badge/Render%20Pipeline-Built--in-555555)
![Target](https://img.shields.io/badge/Target-Warudo%20.warudo%20mod-7b5cff)
![Git LFS](https://img.shields.io/badge/Git%20LFS-required-f64935?logo=git)

![AfternoonStudy in Warudo](docs/images/afternoonstudy_wide.jpg)

</div>

---

## Table of contents

- [Overview](#overview)
- [Environments](#environments)
- [Requirements](#requirements)
- [Getting started](#getting-started)
- [Repository layout](#repository-layout)
- [Production pipeline](#production-pipeline)
- [EnvHarness editor tool](#envharness-editor-tool)
- [Exporting to Warudo](#exporting-to-warudo)
- [Job records](#job-records)
- [Working rules](#working-rules)
- [Troubleshooting](#troubleshooting)
- [Credits and license](#credits-and-license)

## Overview

Warudo Env Studio is the Unity project behind a repeatable, review-gated pipeline that turns a written brief into a
Warudo environment mod (`.warudo`). Every environment is built in the same project, with the same editor tooling, and
must pass the same gates:

- **Fixed view rig.** Each stage is judged on captures from the same camera poses, framed around the avatar spot.
- **Independent review.** A stage passes only when a separate reviewer scores those captures against a written rubric.
  A tool reporting "success" is not evidence.
- **Warudo-first.** The Built-in Render Pipeline and Warudo's mod rules apply from the first blockout. A job is complete
  only after the exported `.warudo` loads in Warudo and is captured from Warudo's own viewport.
- **Sourced or hand-built geometry.** Assets come from permissively licensed libraries (Poly Haven, CC0) or are
  modelled procedurally. AI-generated meshes are not used.

The pipeline is driven by AI agents through MCP (Model Context Protocol): Unity through
[MCP for Unity](https://github.com/CoplayDev/unity-mcp), Warudo through a Warudo MCP bridge, and Blender headless for
asset normalization. The same steps can be run by hand from the Unity editor.

## Environments

| Environment | Status | Final review | Scene |
|---|---|---|---|
| **AfternoonStudy**: a late-afternoon reading room in a Central-European townhouse | Accepted, verified in Warudo | 8.24 / 10 | `Assets/AfternoonStudy/Environment.unity` |

<details>
<summary><b>AfternoonStudy: details and captures</b></summary>

<br>

| | |
|---|---|
| ![Front](docs/images/afternoonstudy_front.jpg) | ![Left](docs/images/afternoonstudy_left.jpg) |
| ![Right](docs/images/afternoonstudy_right.jpg) | ![Wide](docs/images/afternoonstudy_wide.jpg) |

Captured in Warudo from the approved camera poses with a live avatar.

| Metric | Value |
|---|---|
| Objects / renderers | 173 / 133 (all active) |
| Statically lightmapped renderers | 85 |
| Lightmaps | 1, Combined Directional |
| Unique meshes / materials | 69 / 70 |
| Triangles | ~203k (budget 900k) |
| Exterior | Modelled street and facades with a procedural sky dome, no photo backdrop |
| Custom shaders | Old window glass, two-sided foliage, equirect sky dome, atmosphere particles |
| VFX | Window light shafts with dust motes, tea steam |

Art direction: [`EnvJobs/AfternoonStudy/art/art_bible.md`](EnvJobs/AfternoonStudy/art/art_bible.md).
Full stage history: [`EnvJobs/AfternoonStudy/state.json`](EnvJobs/AfternoonStudy/state.json).

</details>

## Requirements

| Tool | Version / notes |
|---|---|
| Unity Editor | **2021.3.45f2** exactly (the Warudo SDK is pinned to Unity 2021.3) |
| Git + [Git LFS](https://git-lfs.com) | Required. Textures, models, lightmaps and `LightingData.asset` are stored in LFS |
| Warudo | Current Steam build, to load and verify exported mods |
| Blender *(optional)* | Used headless for asset normalization |
| MCP client *(optional)* | Any MCP-capable agent, for the automated pipeline |

Unity packages (Warudo Mod Tool, MCP for Unity, ProBuilder, ...) are declared in `Packages/manifest.json` and are
fetched by the Package Manager on first open. Two of them come from Git URLs, so Git must be on `PATH` for Unity.

## Getting started

```bash
# 1. Install Git LFS once per machine
git lfs install

# 2. Clone (LFS content is pulled automatically)
git clone https://github.com/<owner>/WarudoEnvStudio.git
cd WarudoEnvStudio

# If the clone was made without LFS, fetch the binaries now
git lfs pull
```

1. Add the folder in **Unity Hub** and open it with **Unity 2021.3.45f2**. The first import rebuilds `Library/` and
   resolves packages; this takes several minutes.
2. Open `Assets/AfternoonStudy/Environment.unity`.
3. *(Optional)* Open the MCP for Unity window and start the bridge so that agents can drive the editor.

> The lightmaps are pre-baked and committed. You do not need to rebake to preview or export the environment.

## Repository layout

```text
WarudoEnvStudio/
├── Assets/
│   ├── AfternoonStudy/          # One folder per environment = one Warudo mod
│   │   ├── Environment.unity    # The environment scene (root object: ENV_AfternoonStudy)
│   │   ├── Environment/         # Baked lighting: LightingData, lightmaps, reflection probes, sky dome
│   │   ├── Models/              # Normalized props (FBX + textures + materials), one folder per asset
│   │   ├── Exterior/            # Modelled street and facades seen through the windows
│   │   ├── Prefabs/             # Authoring prefabs (excluded from the mod build)
│   │   ├── Materials/ Textures/ # Shared materials and textures
│   │   ├── Shaders/             # Built-in RP shaders used by the scene
│   │   └── VFX/                 # Particle materials and spawn data
│   └── EnvHarness/              # Editor tooling shared by every environment
│       ├── Editor/              # env_harness API (capture, audit, layout, lighting, export, snapshots)
│       └── Shaders/             # Generic shaders (two-sided foliage, equirect sky dome)
├── EnvJobs/
│   └── AfternoonStudy/          # Production record for the job (see "Job records")
├── Packages/                    # Package manifest and lock file
├── ProjectSettings/             # Unity project settings (Built-in RP, Linear colour space)
├── docs/images/                 # README screenshots
├── CLAUDE.md                    # Operating notes for AI agents working in this repo
└── CREDITS.md                   # Asset sources and third-party notices
```

## Production pipeline

Each environment is a *job* named after its mod folder (`envName`). Stages run in a fixed order. Before each stage
the scene is snapshotted, and a stage passes only after an independent review of its captures.

| # | Stage | Output |
|---|---|---|
| 1 | `preflight` | Project, Unity version, packages and bridges verified |
| 2 | `art_direction` | Art bible, style targets, reference board, asset plan |
| 3 | `asset_research` | Licensed source candidates per asset slot, with provenance |
| 4 | `normalization` | Assets cleaned, scaled, re-textured and imported (Blender headless) |
| 5 | `blockout` | Room shell, avatar spot and camera rig locked |
| 6 | `assembly` | Props placed and dressed; exterior assembled |
| 7 | `materials` | PBR materials calibrated under neutral light |
| 8 | `shaders` | Custom Built-in RP shaders (glass, foliage, sky) |
| 9 | `lighting` | Sun, fills and probes; lightmaps baked |
| 10 | `vfx` | Particles and motion (dust in light shafts, steam) |
| 11 | `optimization` | Triangle, material and texture budgets; regression captures |
| 12 | `export` | `.warudo` built and loaded in Warudo, runtime parity checked |
| 13 | `report` | Final review and handoff |

With an agent runtime, the workflow skips stages already recorded as passed in `state.json`. Running it again with
the same `envName` resumes the job.

## EnvHarness editor tool

`Assets/EnvHarness` is an editor-only C# API, exposed to agents as the MCP for Unity custom tool `env_harness`.
Every action takes a JSON `args` object, and every action except `version` requires `jobDir`.

```jsonc
// MCP call
env_harness(action = "capture", args = { "jobDir": "EnvJobs/AfternoonStudy", "stage": "lighting" })

// Or from editor code
EnvHarness.Api.Run("capture", "{\"jobDir\":\"EnvJobs/AfternoonStudy\",\"stage\":\"lighting\"}");
```

| Area | Actions | Purpose |
|---|---|---|
| Job | `version`, `init_job` | Report the editor environment; create a job folder and view rig |
| Review evidence | `capture`, `board`, `audit` | Multi-view captures with scene stats; contact sheets; Warudo, BiRP and budget checks |
| Safety | `snapshot`, `restore`, `list_snapshots` | Scene and asset checkpoints before every stage |
| Assets | `import_model`, `pbr_material`, `lineup` | Import normalized models, build PBR materials, scale-check lineups |
| Layout | `place`, `remove`, `set_static` | Batched placement under the environment root; static flags for baking |
| Lighting | `ensure_lighting_settings`, `environment_settings`, `sky_dome` | Lighting settings asset, Warudo `EnvironmentSettings`, procedural sky |
| Export | `ensure_profile`, `build_mod`, `restore_profile` | Configure the Warudo Mod Tool build profile, build the `.warudo`, restore settings |

## Exporting to Warudo

1. Open the environment scene and make sure it has a Warudo `EnvironmentSettings` component
   (`env_harness environment_settings`).
2. Set the active mod (**Warudo > Switch Active Mod...**), then build with **Warudo > Build Mod** (`Ctrl+Shift+B`) or
   `env_harness build_mod`. Keep authoring `.prefab` files out of the build list: the SDK's prefab linker can stall on
   FBX prefab variants.
3. Copy the resulting `.warudo` to `<Warudo>/Warudo_Data/StreamingAssets/Environments/` and select it in an
   **Environment** asset.
4. Verify in Warudo: object and renderer counts match Unity, no pink (missing) shaders, lightmaps applied.

Built `.warudo` files are **release artefacts** and are ignored by Git. Publish them as assets on a
[GitHub Release](https://docs.github.com/repositories/releasing-projects-on-github) instead of committing them.

## Job records

`EnvJobs/<envName>/` is the job's production record. Only the durable part is versioned:

| Tracked | Content |
|---|---|
| `job.json` | Job identity: env name, mod folder, root object, avatar spot |
| `state.json` | Stage status, scores, deferred issues and waivers |
| `views.json` | The fixed camera rig used for every capture |
| `handoff.md` | Running log of decisions between stages |
| `art/*.md`, `art/*.json` | Art bible, style targets, asset plan |
| `audit/`, `reviews/` | Audit results, review requests and reviewer verdicts |

Staging files, downloaded sources, scene snapshots, capture images and run logs are large and reproducible. They stay
on the production machine and are excluded by `.gitignore`.

Check a job's progress (requires the `warudo-env-production` skill scripts):

```bash
python -I <skill>/scripts/state.py EnvJobs/AfternoonStudy completed
```

## Working rules

- **One writer per scene.** Only one agent or person edits a Unity scene at a time.
- **Scoped writes.** A job writes only to `Assets/<envName>`, `Assets/EnvHarness` and `EnvJobs/<envName>`.
  Project, quality and player settings are not changed without sign-off.
- **Snapshot first.** Run `env_harness snapshot` before every stage.
- **Real exterior.** Windows look onto modelled geometry and a procedural sky, never a photo backdrop.
- **Commit hygiene.** Unity YAML is merged with Unity Smart Merge (see `.gitattributes`). To use it, add this to your
  global Git config:

  ```ini
  [merge "unityyamlmerge"]
      name = Unity SmartMerge
      driver = '<UnityEditor>/Data/Tools/UnityYAMLMerge.exe' merge -p %O %B %A %A
      recursive = binary
  ```

## Troubleshooting

| Symptom | Cause / fix |
|---|---|
| Pink materials after cloning | LFS content missing. Run `git lfs pull`, then reimport the affected folder. |
| Package resolution fails for `app.warudo.modtool` or `com.coplaydev.unity-mcp` | Git is not on Unity's `PATH`, or GitHub is unreachable. Restart Unity Hub after installing Git. |
| `unity-mcp` returns `ECONNREFUSED` | Unity is closed or the MCP for Unity bridge is stopped. Open the project and start the bridge. |
| Warudo MCP cannot connect | Warudo must be running with the MCP Bridge asset in the scene (port 5678). |
| Lighting looks flat in the editor | `LightingData.asset` was not pulled from LFS, or the scene was opened before import finished. Reopen the scene. |

## Credits and license

All shipped models and textures are from [Poly Haven](https://polyhaven.com) (CC0). Authors and package notices are
listed in [CREDITS.md](CREDITS.md).

Copyright © 2026 Hasukatsu. All rights reserved. No license is granted for the original code, scenes and
configuration in this repository unless a `LICENSE` file is added.
