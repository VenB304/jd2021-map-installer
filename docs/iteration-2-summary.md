Iteration 2 summary

Covered this iteration
- Completed discovery scan across `D:\jd21PC\jd21` and `C:\Github\jd2021-map-installer/docs`.
- Deep analysis start: opened and captured `SongDesc.tpl` for `GetGetDown` (placed excerpt in `docs/evidence/GetGetDown_SongDesc.tpl.txt`).
- Added `docs/formats/map-folder-structure.md` describing typical map folder layout and actionable next steps.

What remains
- Enumerate audio containers/formats under `data/World/Audio` and per-map `Audio/` subfolders.
- Inspect UI assets under `data/World/_COMMON/` and `data/World/ui`.
- Reverse-explain timeline formats (next deep analysis target).

Top unresolved questions
- What exact audio container/codec is required by the engine for in-game audio? (ffprobe/hex inspection needed)
- Where are enum constants defined for `SongDesc.tpl` numeric fields? (EngineData helpers ILU files to check)

Next chunk to analyze
- Deep analysis of a single map's `Timeline/` files and per-map `Audio/` files to extract concrete file-format recipes.

References
- Evidence: `docs/evidence/GetGetDown_SongDesc.tpl.txt`
- Coverage: `docs/coverage.md`
