# Iteration 1 — Discovery pass

Covered in this iteration
- Read existing `docs/coverage.md` and resumed progress state.
- Performed discovery scan across `jd21/` for mod-relevant files.
- Created initial wiki pages: `docs/inventory.md`, `docs/index.md` and this summary.

What remains (next iteration)
- Deep analysis of a representative map (`GetGetDown`): extract `songdesc.tpl`, `songdesc.act`, `Timeline/` JSON/sequence data and `Audio/` subfolder layout.
- Enumerate audio file formats and capture file headers for tooling recommendations.
- Start `docs/recipes/` with a `Swap Song` recipe using a minimal sample mod.

Top unresolved questions
- Are map audio files packed or raw (WAV/OGG/ADX/etc.)? (investigate by sampling `jd21/data/World/MAPS/*/Audio`).
- What exact fields exist in `songdesc.tpl` and how they map to runtime metadata keys.

Next chunk to analyze
- Read `jd21/data/World/maps/GetGetDown/songdesc.tpl` and `.../Audio/*` and produce a `docs/formats/songdesc.md` page with evidence and sample edits.
Iteration 1 — Discovery pass

Covered this iteration
- Located and inspected a sample map: `D:\jd21PC\jd21\data\World\MAPS\GetGetDown`.
- Extracted `SongDesc.tpl` and `SongDesc.act` as concrete evidence of map metadata and templating.
- Created initial wiki skeleton files and an evidence excerpt.

What remains
- Enumerate audio and UI folders and extract representative samples.
- Deep analysis of timeline and map asset references (e.g., `Timeline/`, `Graph/`, `VideosCoach/`).

Top unresolved questions
- Audio container formats and encoding specifics.
- Map timeline file format structure.

Next chunk to analyze
- Enumerate `D:\jd21PC\jd21\data\World\AUDIO` and pick 2-3 audio files to sample.
- Inspect one `Timeline` file from `GetGetDown\Timeline\`.
