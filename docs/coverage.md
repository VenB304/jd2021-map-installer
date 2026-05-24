Coverage and progress tracker

This file tracks which mod-relevant folders and file types have been inspected.

Summary table

| Area | Path (example) | Status | Notes |
|---|---|---:|---|
| Maps / Song packages | D:\jd21PC\jd21\data\World\MAPS\* | In-progress | Sample map `GetGetDown` examined (SongDesc.tpl) |
| Audio | D:\jd21PC\jd21\data\World\AUDIO\* | Not started | Needs enumeration |
| UI | D:\jd21PC\jd21\data\World\ui\* | Not started | |
| Engine data / textures | D:\jd21PC\jd21\data\EngineData\* | Not started | Large; treat binaries as opaque |
| Installer repo docs | C:\Github\jd2021-map-installer\docs\* | Existing docs reviewed | Useful pipeline notes present |

Next actions
- Deep analysis: extract `Timeline/` and `Audio/` structure from a representative map (GetGetDown chosen).
- Deep analysis: extract `Timeline/` and `Audio/` structure from a representative map (GetGetDown chosen). Evidence files added: `docs/evidence/GetGetDown_SongDesc.tpl.txt` and `docs/formats/songdesc.md`.
- Enumerate audio codecs and container formats under `D:\jd21PC\jd21\data\World\MAPS\*/Audio` and `data/World/AUDIO` for packaging guidance.
- Inspect UI assets in `data/World/_COMMON/` and `data/World/ui` and capture evidence for menu textures and templates.
- Cross-reference numeric enums in `SongDesc.tpl` with `EngineData/Helpers/*.ilu` files to raise confidence levels.

Progress notes
- `SongDesc.tpl` for `GetGetDown` inspected and excerpted (evidence cited in inventory) — Confidence: High.
 - `SongDesc.tpl` for `GetGetDown` inspected and excerpted (evidence cited in inventory) — Confidence: High.
 - Evidence excerpt added: `docs/evidence/GetGetDown_SongDesc.tpl.txt` and format page `docs/formats/songdesc.md` — Confidence: High.
- Initial inventory created: `docs/inventory.md` and iteration summary `docs/iteration-1-summary.md`.
