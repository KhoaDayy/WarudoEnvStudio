# AfternoonStudy | runtime validated and final review pending

The one filtered UMod retry succeeded after Unity MCP reconnected. The transient build list excluded 40 authoring .prefab files, and the linked scene retained zero .prefab dependencies. The SDK skipped PrefabLinkProcessor. It restored Environment.unity; LightingData.asset still had its linked state, so the verified backup was restored and the scene reopened without saving the temporary linked state. Both hashes and all 40 prefab and meta hashes match the retry checkpoint. All 109 authoring prefab instances remain.

The hash-verified 341,544,652-byte package is at `export/AfternoonStudy.warudo`. Warudo loaded it and applied EnvironmentSettings. Runtime and Unity both have 173 objects, 133 renderers, 85 baked renderers and one directional lightmap. All 133 renderers are active, and the object and renderer name lists match. No missing meshes, materials or error shaders. The four 1280 by 720 Warudo views use the approved camera poses and live Surimukeki, with the runtime scene's existing render stack.

A temporary read-only Playground diagnostic wrote `audit/warudo-runtime-counts.json` and was removed. The top-level listing and all 440 readable file hashes match the pre-change baseline. Two pre-existing inaccessible directories remained in the listing comparison. Warudo logged destruction of the temporary plugin, and the loaded plugin list confirms it is absent. Frost Lane, camera, avatar transform and camera look lock were restored without saving the scene. Warudo remains running.

Final independent xhigh request is `reviews/export-r0-request.json`, intended output `reviews/export-r0-codex.json`. The issue ledger, including L008, has been left for the reviewer. Technical evidence is consolidated in `audit/warudo-export-verification.json`. Export is awaiting review.

---

# AfternoonStudy | interrupted export and pending clean retry

Lighting passed 8.13 and optimization regression passed 8.17. Export was preflighted with the authorized exact Warudo SDK EnvironmentSettings.cs allowance. The scene and assets are checkpointed as export-afternoonstudy-settings; export-afternoonstudy-pre is the rollback before L008.

The first SDK build stopped after scene linking, during PrefabLinkProcessor. Its PrefabLinker adds PrefabLinkAnchorV2 and calls ComponentUtility.MoveComponentUp on .prefab assets, which include FBX variants. No avatar or capsule helpers were saved, and EnvironmentSettings is on a plain object. The last flushed line is truncated near candle_single.prefab, so the exact object triggering the modal is unverified. No .warudo exists.

Unity restarted at 04:07:43 local before SDK cleanup. The exporter backup at C:/Users/Hasukatsu/AppData/LocalLow/DefaultCompany/WarudoEnvStudio/UMod.BuildEngine_TempBackup is intact, with all 1,076 files present. Hash comparison against the live mod found precisely two modified files: Environment.unity and Environment/LightingData.asset. Both originals match export-afternoonstudy-settings. After Unity MCP reconnects, restore only those two verified originals, reopen Environment.unity, and re-audit. The user approved exactly one clean retry using an SDK build-list filter for the authoring .prefab entries, guarded by checking the linked scene has no .prefab dependencies. All prefab assets and their authoring scene connections must survive unchanged. Stop if the component reordering pass still runs or the modal recurs. The user has authorized launching Warudo via Steam after the clean build, subject to the memory check, then validating all props and renderer counts without saving the Warudo scene.

---

# AfternoonStudy | export preflight awaiting dependency decision

Optimization regression r00 passed 8.17 and is closed, snapshot `optimization-regression-r00`. Real-avatar matched views and deferred L014/L002 are in its verdict. The optimization reviewer ran in a separate high-effort session under Orchestrator's same-account quota exception.

Export: `export-afternoonstudy-pre` scene/asset rollback; prepared candidate `export-afternoonstudy-settings` and matching asset manifest. L008 component attached and `CopyFromCurrentSettings` verified against the saved render settings. Only the independent reviewer can resolve the ledger item.

`audit/export-afternoonstudy-preflight.json` records one outside path in both scene and shipped dependency trees: the official SDK component script, `Packages/app.warudo.modtool/Warudo/Scripts/Warudo/Plugins/Core/Assets/Environment/EnvironmentSettings.cs`. No other outside dependencies. The current strict rule permits Unity built-ins only and also requires this SDK component. Ask Orchestrator whether to allow this specific Warudo runtime dependency. Once confirmed, use the in-memory Warudo SDK profile to build under the job folder, validate the package in Warudo, then request holistic review.

---

# AfternoonStudy | optimization regression r00 with Surimukeki reference awaiting independent verdict

Orchestrator lifted the hold after the real avatar reference arrived. SuriMukeki_Reference.fbx is editor-only in Assets/EnvHarness/ReferenceAvatar, transient at capture. Four Warudo cameras preserve horizontal framing, angles and FOV, and lower position and look-at together by 0.266631 m. The old proxy rig is archived in views.proxy-lighting.json. Newly matched lighting uses the same reference and camera poses. The painting, clock, candles and sideboard remain at the accepted lighting positions. No new bake.

Lighting rebake closed independently at 8.13 (PASS, best r01). L005 and L013 resolved for the proxy; L011 remains resolved. The real-avatar reference verifies head clearance in Unity; Warudo validation remains pending. The kept lighting scene and assets are `lighting-rebake-r01-layout`.

Optimization regression request: `reviews/optimization-regression-r0-request.json`. Expected verdict: `reviews/optimization-regression-r0-codex.json`. Snapshot `optimization-regression-r00` and asset manifest, pre-stage rollback `optimization-regression-pre`. The saved scene is byte-identical to accepted lighting. The ten VFX YAML records and six assets match accepted VFX. The matched seeded capture contains the Surimukeki reference, 16 dust and eight steam particles. Matched t=0 lighting manifest is captures/lighting_rebake_layout_avatar_matched/r01/manifest.json. Audit `audit/optimization-regression-r00.json`.

Next: wait for the independent optimization verdict. On pass, record closure and start export. Add and copy EnvironmentSettings (L008), audit dependencies and build the .warudo. Runtime capture requires Warudo and port 5678; if offline, report needs-input. Final acceptance requires the independent holistic verdict and blocking-ledger clearance.

---

# AfternoonStudy | optimization regression r00 awaiting independent verdict

Lighting rebake closed independently at 8.13 (PASS, best r01). L005 and L013 resolved for the proxy; L011 remains resolved. The real-avatar clearance still needs runtime validation. The kept lighting scene and assets are `lighting-rebake-r01-layout`.

Optimization regression request: `reviews/optimization-regression-r0-request.json`. Expected verdict: `reviews/optimization-regression-r0-codex.json`. Snapshot `optimization-regression-r00` and asset manifest, pre-stage rollback `optimization-regression-pre`. The saved scene is byte-identical to accepted lighting. The ten VFX YAML records and six assets match accepted VFX. The matched seeded capture contains 16 dust and eight steam particles. Audit `audit/optimization-regression-r00.json`.

Next: wait for the independent optimization verdict. On pass, record closure and start export. Add and copy EnvironmentSettings (L008), audit dependencies and build the .warudo. Runtime capture requires Warudo and port 5678; if offline, report needs-input. Final acceptance requires the independent holistic verdict and blocking-ledger clearance.

---

# AfternoonStudy | lighting rebake r01 awaiting independent verdict

Round 1 of 2. Review `reviews/lighting-rebake-r1-request.json`, with expected verdict `reviews/lighting-rebake-r1-codex.json`. The previous ceiling-only attempt was superseded and not reviewed. Prior reviewed r00 failed on L005. Assembly exterior is closed at r02, 7.76 passed_with_waiver for L009.

Candidate: `snapshots/lighting-rebake-r01-layout.unity` plus `snapshots/lighting-rebake-r01-layout_assets/manifest.json`. Before-round rollback: `lighting-rebake-r01-pre`. Before-layout rollback: `lighting-rebake-r01-layout-pre`, byte-identical to ceiling-only r01 on arrival.

Kept the 36° rear-wall bounce. Centered the smaller, still enlarged Painting_High at x 0 and y 1.968, with a 41 px gap to the front proxy crown. The frame is cropped by the top edge in the tight front camera and appears complete in the wider shots. Both curtain roots are x -3.142; the new shared hem mesh clears the radiator by 2.5–2.7 cm at the sampled folds. One Progressive CPU bake completed without new allocation errors. There is one 512 px directional atlas, 180 probes and all 64 exterior meshes are lightmapped. Reload verified the calibrated probes.

Evidence: `captures/lighting_rebake_layout/r01/manifest.json`, technical audit `audit/lighting-rebake-r01-layout.json`, metrics `runs/lighting-rebake-r01-layout-measurements.json`. No global settings changed.

Next: wait for independent verdict. On FAIL, hold for Orchestrator guidance or about 3 minutes before the last authorized lighting fix. On PASS, close lighting via state.py and auto-advance to optimization regression, then export with Warudo validation and holistic review. L008 belongs to export. Only reviewers edit the ledger.

---

# AfternoonStudy | lighting rebake r01 layout bake in progress

Fix round 1 of 2. No reviewer should use the superseded ceiling-only request. The prior r00 verdict failed on L005. On arrival Unity was clean and the scene plus seven backed-up assets matched the two ceiling-only snapshots. The pre-round scene differed only by the 36° rear-wall bounce and its backup had four differing bake files. Assembly exterior r00 predates the later passes. It is closed at r02, 7.76 passed_with_waiver for L009.

Rollback: `lighting-rebake-r01-pre` (before ceiling fix), `lighting-rebake-r01-ceiling-only` and `lighting-rebake-r01-layout-pre` (before layout; scenes and asset manifests). Painting now centered at x 0 and y 1.968, widened relative to original, with 41 px of front crown clearance in preview. Both curtain roots are x -3.142 and use the shared radiator-clearance mesh.

Next: verify the single CPU bake using `runs/lighting-rebake-r01-layout-bake-start.json`, restore the documented avatar probe calibration, capture/audit, snapshot the final candidate separately and overwrite the r1 request.

---

# AfternoonStudy production handoff | lighting rebake r01 awaiting review

Lighting r00 independent verdict FAIL 7.81, sole owned blocker L005 ceiling-band hierarchy. The fix round re-aimed the baked rear-wall bounce downward 36° and rebaked on scene-local Progressive CPU. User layout edit 2026-12-07 remains as approved. Fresh r01 atlas and avatar probe calibration are verified after reload.

- Snapshot and assets: snapshots/lighting-rebake-r01.unity and lighting-rebake-r01_assets/manifest.json. Pre-round rollback: lighting-rebake-r01-pre.unity and lighting-rebake-r01-pre_assets/manifest.json.
- Review request: reviews/lighting-rebake-r1-request.json. Expected independent verdict: reviews/lighting-rebake-r1-codex.json.
- Technical evidence: audit/lighting-rebake-r01.json and runs/lighting-rebake-r01-ceiling-regression.json. Ceiling region means in wide/nook/desk change .843/.728/.728 to .592/.597/.547; corresponding stripe p99 .648/.653/.643. Face medians .533–.557, right 1.968:1 and frame means .319–.402. Shaded hue 24.8–25.5°.
- Next: wait for independent r01 verdict. Close lighting on PASS and start optimization regression. On FAIL apply only remaining owned blockers for the last allowed fix round. Preserve the user-approved layout.

---

# AfternoonStudy production handoff | lighting rebake r00 awaiting review

Assembly exterior is closed passed_with_waiver at 7.76, best r02, L009 waived. Lighting was baked with the real exterior and the current user-approved layout. A preceding calibration frame already shows both edits and the final CPU atlas was written afterward. The final bake has 180 probes, one 512 px directional lightmap and all 64 exterior renderers lightmapped.

## user layout edit 2026-12-07

- Painting_High local position (0, 2.86, -1.99) to (0, 1.108, -1.947). Local scale (0.58, 0.58, 0.58) to (3.21, 2.5656781, 2.5656781).
- Curtains_1 and Curtains_2 local x -2.915 to -3.142 m.
- User confirmed these intentional changes. Review the current framing, including the painting behind the avatar in warudo_front.

## Checkpoints and next step

- Scene/asset checkpoint: snapshots/lighting-rebake-r00.unity and lighting-rebake-r00_assets/manifest.json. Rollback: lighting-rebake-pre.unity and lighting-rebake-pre_assets/manifest.json.
- Review: reviews/lighting-rebake-r0-request.json. Expected verdict: reviews/lighting-rebake-r0-codex.json. Capture and audit paths are in the request.
- Frame means 0.315–0.410. Face medians 0.533–0.557. The right-view key-to-fill is 1.968:1. Shade hue 24.8–25.5° against 27.2° (#8E5F38); the floor material was preserved.
- Next: wait for the independent verdict. On PASS close lighting and advance to optimization regression. On FAIL use the verdict to fix only blocking issues owned by lighting. L008 remains an export item. Only reviewers edit the ledger.

---

# AfternoonStudy production handoff | lighting layout decision pending

Assembly exterior is closed passed_with_waiver. Lighting calibration succeeded with a fresh complete CPU bake and the probe adjustment verified after reload. Final technical candidate: snapshots/lighting-rebake-r00.unity. Captures and metrics: captures/lighting_rebake/r00, captures/lighting_rebake_fill/r00 and runs/lighting_rebake-measurements-r00.json. Frame means .312–.409; face medians .530–.555; right-view key:fill 1.983:1. Shade medians #915930, #975D33, #965C33, #955C32 (24.8–25.5°, target 27.2°).

Before submitting the lighting gate, confirm the live layout changes that occurred outside this lighting work. Diff against lighting-rebake-pre: Painting_High moved from (0,2.86,-1.99), uniform .58, to (0,1.108,-1.947), scale (3.21,2.5657,2.5657). Curtains_1 and Curtains_2 moved in X from −2.915 to −3.142 m. Both tall windows added negligible scale/constraint overrides. The live candidate with the current layout is preserved. The accepted layout is in lighting-rebake-pre / assembly_exterior-r02. If restored, restore only the affected layout overrides and rebake/reapply the documented probe calibration. If kept, include the authorized layout change in the lighting review packet. No r00 review was requested yet.

---

# AfternoonStudy production handoff | lighting r00 waiting for bake memory

Assembly exterior is passed_with_waiver (7.76, best r02), L009 waived by the user. Lighting re-gate is in progress. Pre-stage rollback: snapshots/lighting-rebake-pre.unity and lighting-rebake-pre_assets/manifest.json. Working scene: snapshots/lighting-rebake-working.unity. The saved scene includes GI-only sky tuning, reduced front parquet bounce and a broad baked ceiling sky bounce. The visible dome and floor material were preserved. Current lightmaps from calibration attempts are unverified.

- Baseline: captures/lighting_rebake_baseline/r00/manifest.json. Calibration A data: runs/lighting_rebake_tuning-measurements-r00.json. Shade hue moved to 24–25°, but the floor was too dark and the face too bright. Calibration B is in the saved working scene.
- GPU and CPU attempts had out-of-memory errors on lightmap/probe jobs. Even the reduced 14 texel/m CPU attempt failed to allocate the directional atlas with about 2.4 GB Windows commit headroom and 1.7 GB free VRAM. Blender and Warudo are closed. An unrelated game has multiple large processes. No processes outside this bake were stopped.
- Next: once more system memory is free, rebake the current scene, verify the new Editor.log contains no allocation skips, capture and measure the paired fixed views and shaded floor, then request lighting r00. No lighting review request has been filed yet.

---

# AfternoonStudy production handoff | lighting rebake r00 in progress

User waived L009. Assembly exterior closed passed_with_waiver at 7.76, best r02. Pre-lighting scene and assets: snapshots/lighting-rebake-pre.unity and lighting-rebake-pre_assets/manifest.json. The seven-view baseline is in captures/lighting_rebake_baseline/r00/manifest.json. Next: check the asynchronous GPU bake, verify and tune shade hue and avatar fill, capture final-lit r00, audit and request an independent review. Preserve earlier lighting evidence.

---

# AfternoonStudy production handoff | stopped at assembly_exterior

The independent r02 verdict was FAIL at 7.76. Both authorized fix rounds are exhausted. L009 remains blocking: the two aligned openings read more clearly in the fixed warudo_wide frame, but their left surrounds still meet the room-side sash/reveal. L010 and L012 are resolved in the reviewer ledger. The best reviewed r02 scene and all three backed-up round assets match the live files. No rollback was needed.

- Kept snapshot: snapshots/assembly_exterior-r02.unity and assembly_exterior-r02_assets/manifest.json.
- Verdict: reviews/assembly_exterior-r2-codex.json. Request: reviews/assembly_exterior-r2-request.json. Audit: audit/assembly_exterior-r02.json.
- state.json records the failure and defers L002/L011/exterior preview values to lighting and L008 to export.
- Next: await a user decision on any further exterior scope. Lighting, optimization and export remain gated. The next entry preserves the capture paths and pre-rebake shade measurements.

---

# AfternoonStudy production handoff | assembly_exterior r02

Producer #3 completed assembly_exterior fix round 2 of 2 and is waiting for independent review. r01 failed at 7.67, with L010 resolved, L009 partially resolved and a new roof-junction blocker. r02 adjusts only the wide stack and the adjacent roof seam/chimney. Live scene matches assembly_exterior-r02.unity. Pre-round snapshot assembly_exterior-r02-pre.unity and corresponding _assets manifest preserve r01.

- Review request: reviews/assembly_exterior-r2-request.json. Expected verdict: reviews/assembly_exterior-r2-codex.json.
- Captures: captures/assembly_exterior/r02/ and captures/assembly_exterior_overview/r02/. The matched r01/r02 capture conditions and all r00 baseline evidence are linked in the request.
- Audit: audit/assembly_exterior-r02.json. 70,480 exterior tris including dome, 8 materials, 1024 px max, 0 realtime exterior lights or outside dependencies, 14 accepted bake hashes unchanged.
- On PASS close assembly_exterior in state.py and start lighting. Use separate AfternoonSkyGI material for source warmth. Shaded floor medians from original assembly_exterior/r00 in 1280x720 top-left xyxy boxes: warudo_wide [438,477,485,526] #90695B (15.8 deg); est_nook [938,575,1070,650] #67535A (339 deg); est_desk [235,567,345,650] #73656D (325.7 deg); top [430,125,760,225] #66545E (326.7 deg). Remeasure same patches against target #8E5F38 (about 27 deg). See lighting-r2-request.json for face ellipse and ceiling measures. Then optimization, Warudo export and holistic review.
- On FAIL with an owned blocker, the two-round limit stops the workflow; apply the profile best-snapshot stop rule and report. Only reviewers edit the ledger.

---

# AfternoonStudy production handoff | assembly_exterior r01

Producer #3 finished fix round 1 and is waiting for the independent verdict. The live production scene matches snapshot assembly_exterior-r01.unity. Pre-round rollback: assembly_exterior-r01-pre.unity and assembly_exterior-r01-pre_assets/manifest.json. The original r00 scene and its 61 backed-up files matched at resume. The r01 asset backup contains five new mesh variants.

- Request: reviews/assembly_exterior-r1-request.json. Expected verdict: reviews/assembly_exterior-r1-codex.json.
- Evidence: captures/assembly_exterior/r01/ and captures/assembly_exterior_overview/r01/. Compare with captures/assembly_exterior_matched/r00/ and captures/assembly_exterior_overview_matched/r00/. Preserve historical r00 captures. Both matched sets use the same capture-only ambient probe to reproduce the exterior exposure after Unity's cache refresh.
- Audit: audit/assembly_exterior-r01.json. The saved exterior has 70,639 tris including dome, 8 materials, 1024 px max exterior textures, no realtime exterior lights and no out-of-mod dependency. The 14 existing bake hashes match r00.
- Next: read the verdict. On PASS close assembly_exterior via state.py and start lighting (rebake procedural sky and exterior, measure shaded parquet and avatar key-to-fill). On FAIL apply only outstanding owned blockers for round 2. VFX stays accepted. Then optimization, Warudo export and holistic review. L008 belongs to export. Only reviewers edit the ledger.

---

# AfternoonStudy handoff: lighting -> export

Handoff from the Claude production worker on 2026-12-06. Stages closed in `state.json`: art_direction, asset_research,
normalization, blockout, assembly (8.0), materials (7.8), shaders (8.0). Next stage: **lighting**. Nothing is half-done
inside Unity: the saved `Assets/AfternoonStudy/Environment.unity` is byte-identical to `snapshots/shaders-r01.unity`.

Read first: `~/.claude/skills/warudo-env-production/SKILL.md`, `references/stages.md` (sections 8-11),
`references/warudo-compat.md`, `references/review-rubric.md`, `references/lessons.md`.

## Paths and names
| Item | Value |
|---|---|
| Project | `C:/Users/Hasukatsu/Documents/WarudoEnvStudio` (Unity 2021.3.45f2, BiRP) |
| Job dir | `EnvJobs/AfternoonStudy` (state via `python -I ~/.claude/skills/warudo-env-production/scripts/state.py <jobDir> ...`) |
| Scene | `Assets/AfternoonStudy/Environment.unity` (only scene in the mod folder) |
| Root | `ENV_AfternoonStudy` with groups `Shell` (RoomShell, Windows, Door), `Props` (BackWall, Nook, Rug, Desk, Shelves), `Foliage`, `Lighting` (empty), `VFX` (empty), `Probes` (empty) |
| Room | interior x -3.2..3.2, z -2..6, floor y 0, ceiling 3.4. Windows on the -X wall at z -0.75 and z 2.4 (sill 0.55, top 3.15). Door on +X at z 4.4. RoomShell placed at (-0.075, 0, 2) yaw 180 |
| Avatar spot | (0, 0, 0) facing +Z. Back wall (z -2) is behind the head; keep it plain |
| Unity instance | `WarudoEnvStudio@874f49efe0bac068` |

## Capture rig
- `views.json` in the job dir: `warudo_front` is overridden (not auto): position [0, 1.35, 2.6], lookAt [0, 0.85, 0],
  fov 42 (set in assembly r01; backup `views.json.bak-assembly-r00`). `warudo_wide/left/right` are harness auto
  framings. `est_nook` [2.45,2.1,5.5] -> [-1.7,0.9,-0.6] fov 62, `est_desk` [-2.55,2.1,5.5] -> [1.7,0.9,-0.6] fov 62,
  `top` [0,3.32,2] -> [0,0,2] fov 102 (interior plan camera).
- Capture args used for materials and shaders, every round: `{"stage":..., "round":N, "width":1280, "height":720,
  "neutralLight":true, "neutralFill":true}`.
- `neutralLight` adds a temporary Directional (intensity 1.1, rotation (45,-35,0), soft shadows). `neutralFill` is an
  opt-in I added to `Assets/EnvHarness/Editor/EnvCapture.cs`: a shadowless Directional (0.35, rotation (-60,145,0)),
  so down-facing surfaces (the ceiling) show their albedo. Both are removed after the capture.
- Lighting is captured final-lit (no neutralLight/neutralFill) per stages.md. Per user policy, keep one set of
  capture args for every round of a stage and write the conditions into each request. If the rig must change,
  recapture the previous round under the new conditions as well.
- Audit budget keys are `maxTris, maxMaterials, maxRealtimeLights, maxTextureMB, maxTextureSize`. Standard profile:
  `{"maxTris":900000,"maxMaterials":120,"maxRealtimeLights":3,"maxTextureMB":500,"maxTextureSize":2048}`.
  `maxTexMB` / `maxTexSize` are silently ignored (defaults 700 / 4096).

## Snapshots and backups (user policy)
- `env_harness snapshot` saves the `.unity` scene only. Before each stage and each fix round, also back up every
  material, texture, prefab, mesh and settings asset you will modify:
  `python -I EnvJobs/AfternoonStudy/runs/backup_assets.py <project> <jobDir> <snapshotId> "<note>" <asset paths...>`
  -> `snapshots/<snapshotId>_assets/` with `manifest.json` (.meta copied; paths not yet existing are listed as absent).
- Latest: scene `shaders-r01`, assets `shaders-r01_assets`. Others: `materials-r02` + `materials-r02_assets`,
  `materials-pre_assets` (pre-materials originals, mostly from git HEAD 16e1459 of the session worktree), `shaders-pre_assets`,
  `shaders-r01-pre_assets`, `assembly-r02`.

## Asset locations (all inside `Assets/AfternoonStudy`)
- `Models/<asset>/{Materials,Textures}`: imported assets. Corrected metallic/smoothness maps are `*_MS_fix.png` next
  to the untouched originals (`*_MS.png`).
- `Models/split/`: job-made meshes: `open_book`, `throw_folded`, `sideboard_low_lidsplit` (lid on submesh 1),
  `potted_plant_01_dedup`, plus the tea-set, candle, book-stack and cushion splits.
- `Materials/`: `throw_knit`, `GothicCommode_lid`, `canvas_crop_hills`, `canvas_crop_mill`, `open_book_cover`, `open_book_pages`.
- `Textures/throw_knit/`: Poly Haven knitted_fleece (CC0) maps.
- `Shaders/`: `OldGlass.shader` (`AfternoonStudy/OldGlass`: window and clock glass, premultiplied transparent,
  Fresnel from `unity_SpecCube0`, **no ShadowCaster**, Fallback Off), `AfternoonStudy_FoliageTwoSided.shader`
  (`AfternoonStudy/FoliageTwoSided`: curtains and both large plants). `FoliageTwoSided.shader` and
  `SkyDomeEquirect.shader` are harness copies that still use the names `EnvHarness/...`. The foliage one is
  unreferenced. **Before building the sky dome, make a uniquely named copy `AfternoonStudy/SkyDomeEquirect` and bind
  the dome material to it** (same root cause as ledger L001). Per user rule, load the `shader-art-coding` skill before
  writing or modifying any shader, then port by hand to BiRP CG.
- `Prefabs/`: placed prefabs (`open_book`, `throw_folded` and others).
- Emissive already enabled: `fl_linen` (floor lamp shade) and `lamp_glass_opal` (desk lamp). Tune them after the bake.

## Lighting-stage to-do carried from earlier stages
1. **RoomShell renderers have shadowCastingMode Off** (all 9 parts), a blockout/assembly convention for neutral
   captures. Set walls/ceiling/floor back to On or TwoSided before baking the sun, or the window key leaks.
2. Sky dome with a late-afternoon HDRI showing a leafy or townhouse exterior through the casements; Warudo ignores the skybox.
3. Bake the 18-degree window key (art bible: sun 3800 K #FFCF94, sky fill 7000 K), with soft bounce on the avatar face plane.
   Keep the hard proxy shadow off the rug medallion and the direct patches off the avatar and the head backdrop.
4. **Keep the sideboard lid out of the final window-key patch** (materials verdict: the lid brightness is a lighting issue).
5. Check the ceiling against the cornice under the bake. Ceiling albedo is already #DFD5BE (L 0.84).
6. Box-projected reflection probe(s), so the glass and walnut reflect the room instead of the default sky.
7. Directional lightmaps, one LightingSettings asset in the mod folder (`ensure_lighting_settings`). Close Blender/Warudo before baking (16 GB RAM).
8. Export: EnvironmentSettings component + "Copy from current environment settings".

## Open review items
- `reviews/issue_ledger.json`: L001 (foliage shader outside the mod folder) is **resolved**. No open items.
  Only reviewers edit the ledger. Export acceptance requires all blocking ledger items to be resolved.
- `state.json` holds the minors per owning stage. Most are re-reports of the same items, so the counts include repeats:
  - lighting (`deferred`, 8 entries / 4 topics): dim proxy face + shadow on rug, ceiling taupe vs cornice, blue-grey preview horizon in the casements, sideboard lid lighter than the drawers.
  - export (`deferred`): EnvironmentSettings missing.
  - optimization (`deferred`): stair-stepping on the thin picture rail (AA).
  - assembly (`deferred_after_close`): floor book stack clipped at warudo_front bottom-right, window 1 a narrow strip in warudo_wide, repeated book rows on both bookcases, plus earlier composition minors.
  - materials (`unresolved`): small glints on the candlesticks, knit weave faint on the throw.
- Verdicts tag issues with `owner_stage` / `blocking`. Fix only blocking items owned by the current stage. Overall
  artistic quality comes before isolated minor polish.

## Tool gotchas and workarounds
- Large tool outputs get condensed or indexed by hooks (RTK / context-mode). From `execute_code`, write results to a file
  under `EnvJobs/AfternoonStudy/runs/` with `System.IO.File.WriteAllText` and read it back in pieces. Never write back JSON
  read through a condensed view; edit `state.json` only via `state.py`.
- `execute_code` (Roslyn): write `UnityEngine.Object` (plain `Object` is ambiguous). `Lightmapping.lightingSettings` throws
  while unassigned, so wrap it in try/catch.
- `env_harness place` with `snap:true` raycasts down from y+20 and can hit the ceiling. Use `snap:false` with explicit y.
- `manage_camera screenshot` writes to `Assets/Screenshots` by default. Always pass `output_folder` inside the job dir.
- Texture-wide means mislead for atlases with empty space. Measure albedo/smoothness/metallic on the surface (sample at each
  triangle UV, area-weighted). Example: `runs/materials-surface-r01.txt`, `runs/materials-sideboard-r02.txt`.
- Standard shader: with `_MetallicGlossMap` set, `_Metallic` is ignored and smoothness = map A x `_GlossMapScale`.
- After editing `.cs` / `.shader`: `refresh_unity`, wait for `ready_for_tools`, check `ShaderUtil.ShaderHasError` and `read_console`.
  `UNITY_SPECCUBE_LOD_STEPS` is not in UnityCG.cginc (use 6). Keep line endings consistent per file.
- A capture marks the scene dirty (temporary proxy). Save after capturing if you need the file to equal the snapshot.
- Warudo MCP: `ws://localhost:5678` (Warudo listens on IPv6 ::1 only; 127.0.0.1 is refused). The StudioRaming
  NullReferenceException popup at Warudo start comes from the Outfit Switcher mod and is harmless. Warudo does not
  hot-reload a loaded environment: reselect it. Do not save the user's Warudo scene; restore their previous environment.

## Settings touched
No project, quality or player settings changed. Tooling change: `Assets/EnvHarness/Editor/EnvCapture.cs` gained the
opt-in `neutralFill` argument (backed up in `materials-r02_assets` / `materials-pre_assets`).

Lighting calibration A baked the new exterior. Shade hue reached 24–25°, but the floor was dark and the face overfilled. Calibration B reduces the upward front parquet bounce to .85, adds a broad baked ceiling bounce and lifts GI sky exposure to .66. Check GPU bake and remeasure.

GPU calibration B logged out-of-memory on lightmap and probe jobs. Retrying the same scene lighting on Progressive CPU in EnvLighting.lighting. Next check the bake log and inspect measurements.

CPU retry also logged memory allocation skips; Windows commit headroom was about 2 GB. Canceled current bake if active and scheduled Unity unused-asset release. Verify memory and retry only when able to produce a complete bake. The pre-lighting backup is intact.

Started a reduced-sample Progressive CPU bake after releasing unused Unity assets; saved directional maps remain 512 px. Audit only new Editor.log lines after the recorded byte offset before using the result.

Windows commit headroom improved to about 4 GB after cancellation. Retrying reduced-sample CPU bake once. The new Editor.log byte offset is in runs/lighting-bake-log-offset.txt.

Memory recovered enough for calibration B to finish on Progressive CPU with 180 probes and one directional map and no new OOM log lines. B shade hue 24–26°, face medians .516–.556, but room means .163–.256 and ratios 2.49–3.10. Calibration C redirects the parquet bounce upward, lifts the floor-facing ceiling bounce, and centers the realtime avatar key modestly. Next check completed bake and measurements.

Calibration C finished without OOM. Room means hit .345–.498, but near floor was too bright, ceiling .816–.824 and fill-only face .621–.629. Calibration D reduces the two bounced lights and raises cool window fill slightly. When complete, measure and calibrate the baked avatar probes only if the paired view still needs it.

Calibration D: shaded parquet in the three distant sample patches is #955C32–#965D33 at 24.8–25.5°. Tight room views remain .251–.267, ceiling .623–.628. Calibration E adds a broad baked rear-wall bounce and raises the same 18 degree sun to 1.86 for the direct floor strip. Check final room targets, then balance the avatar probe volume if needed.

Calibration E left tight frame means .265–.280, shaded hue within 2.4° and a shaded ceiling at .631. Calibration F raises the broad rear-wall bounce and retains the fixed 18° sun with slightly stronger direct energy. Next measure with room geometry fixed and adjust local avatar probes against L002.

Calibration F at 2.62 rear-wall bounce overshot window clipping and filled the face heavily. Calibration G uses 1.50 wall intensity and unchanged floor-facing fill. Next verify the fixed frame means, floor and clipping, then calibrate the avatar-zone probes.

The held measurement candidate now has a separate rollback checkpoint: snapshots/lighting-rebake-layout-hold.unity and lighting-rebake-layout-hold_assets/manifest.json. Technical audit: audit/lighting-rebake-r00.json. The orchestrator is waiting for the user to select the layout.

Lighting r00 independently failed 7.81, with sole owned blocker L005 ceiling-band hierarchy. User layout stays current. Round-1 rollback: lighting-rebake-r01-pre scene and asset manifest. Saved calibration frames isolate rear-wall spill (same ceiling bounce at r04–r06; the measured wide ceiling changes 0.623, 0.999, 0.843 with rear-wall intensity). Round 1 aims that area lamp down 36° and rebakes on the existing CPU settings. Next validate ceiling and retained floor/face targets, recalibrate local probes if needed, capture and request r01.
