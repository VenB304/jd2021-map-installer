File format: Map folder layout

Purpose
- Describe the on-disk structure of a single map/song package in `data/World/MAPS/<MapName>` and what modders typically need to edit or replace.

Typical layout (example: GetGetDown)
- `SongDesc.tpl` — song metadata and menu assets (see `docs/formats/SongDesc.tpl.md`).
- `Timeline/` — dance timelines and pictograms used by the map (TPL/DTAPE files). Example: `Timeline/Pictos/*.png`.
- `Audio/` — packaged audio assets and previews (may be containerized).
- `VideosCoach/` — preview videos and MPD manifests for adaptive streaming assets.
- `menuart/` — menu images and textures used in UI previews (`textures/` inside).
- `Actors/` or `Templates/` — actor templates (.tpl/.act) used by the map.
- `Config/` (optional) — map-specific config overrides.

Example evidence
- Source: [D:\jd21PC\jd21\data\World\MAPS\GetGetDown\SongDesc.tpl](D:\jd21PC\jd21\data\World\MAPS\GetGetDown\SongDesc.tpl#L1-L120) — excerpt placed in `docs/evidence/GetGetDown_SongDesc.tpl.txt` — Confidence: High.

Facts
- Maps are per-song folders under `data/World/MAPS/` and contain `SongDesc.tpl` describing metadata used by the UI and song selection.
- Timeline assets (dance steps) and pictograms are kept in the `Timeline/` subfolder; images are standard formats like PNG/JPG.

Inferences
- `PhoneImages` and `menuart/textures` paths in `SongDesc.tpl` are relative to the `world/` root and drive UI thumbnails.
- Audio preview and in-game audio are stored in `Audio/` and may require format matching (sample rate, codec).

Unknowns
- Exact container format for some audio files (may be proprietary or packaged); verifying requires inspecting file headers and using `ffprobe`.
- Full meaning of numeric enum values (e.g., `Mode = 6`) — cross-reference with `EngineData/Helpers` ILU files is suggested.

Next steps
- Parse `Timeline/` files for step/event formats (see `docs/formats/timeline.md`).
- Enumerate `Audio/` to determine codecs and packaging.
