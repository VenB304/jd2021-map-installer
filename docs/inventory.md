# Inventory — mod-relevant files (discovery pass)

This page enumerates the high-priority folders and representative files useful to modders. Each row includes a short evidence pointer and confidence.

Summary table

| Area | Path (example) | Representative evidence | Confidence |
|---|---|---|---:|
| Maps / Song packages | `jd21/data/World/MAPS/*` | Actors in SKU scenes reference `world/maps/<MapName>/songdesc.tpl` — see [jd21/data/World/SkuScenes/SkuScene_Maps_XOne_All.isc](jd21/data/World/SkuScenes/SkuScene_Maps_XOne_All.isc#L180) (excerpt below) | High |
| Map audio folders | `jd21/data/World/MAPS/*/Audio` | Many maps include an `Audio/` subfolder (enumeration pending) | Medium |
| Global audio assets | `jd21/data/World/AUDIO/*` | Contains global audio containers used by maps and UI (needs enumeration) | Medium |
| UI templates & Video screens | `jd21/data/World/_COMMON/VideoScreen/*` | Template files: `video_player_main.tpl`, `video_player_preview.tpl` (see [jd21/data/World/_COMMON/VideoScreen/video_player_main.tpl](jd21/data/World/_COMMON/VideoScreen/video_player_main.tpl)) | Medium |
| Engine configs & helpers | `jd21/data/EngineData/*` | `GameConfig`, `Helpers`, and `.ilu` behaviour files present (e.g., `data/EngineData/AgingbotBehaviours/*.ilu`) | Medium |

Excerpt (evidence)

From [jd21/data/World/SkuScenes/SkuScene_Maps_XOne_All.isc](jd21/data/World/SkuScenes/SkuScene_Maps_XOne_All.isc#L172-L186):

```
          <ACTORS NAME="Actor">
              <Actor RELATIVEZ="0.000000" SCALE="1.000000 1.000000" xFLIPPED="0" USERFRIENDLY="GetGetDown" POS2D="0 0" ANGLE="0.000000" INSTANCEDATAFILE="world/maps/GetGetDown/songdesc.act" LUA="world/maps/GetGetDown/songdesc.tpl">
                  <COMPONENTS NAME="JD_SongDescComponent">
                      <JD_SongDescComponent />
                  </COMPONENTS>
              </Actor>
          </ACTORS>
```

Facts
- SKU scene files reference per-map `songdesc.tpl` and `songdesc.act` files located under `world/maps/<MapName>/` (evidence above). Confidence: High.

Inferences
- `songdesc.tpl` is likely a Lua/template script that populates a `JD_SongDescComponent` used by the engine to gather map metadata (inferred from `LUA="...songdesc.tpl"` attribute). Confidence: Medium.

Unknowns / Next steps
- Exact structure and fields inside `songdesc.tpl` and associated `.act` files — perform deep analysis on one map (GetGetDown). Action: extract and document `songdesc.tpl` contents and map `Timeline/` and `Audio/` subfolders.
- Precise audio container formats used in `AUDIO/` and `MAPS/*/Audio` — run a file-type enumeration and sample header extraction.
