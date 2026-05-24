Iteration 3 summary — Deep analysis (maps) and initial recipes

Covered this iteration
- Per-map discovery: inspected `D:/jd21PC/jd21/data/World/MAPS/GetGetDown/` and harvested key artifacts (`SongDesc.tpl`, `Audio/*.xml`, `Audio/*.wav`, menu art).
- Added `docs/formats/songdesc.md` describing `SongDesc.tpl` fields with evidence.
- Added `docs/recipes/swap-song.md` with a step-by-step Swap Song recipe and validation checklist.
- Saved `SongDesc.tpl` excerpt to `docs/evidence/GetGetDown_SongDesc.tpl.txt`.

What remains
- Enumerate `D:/jd21PC/jd21/data/World/AUDIO` and per-map `Audio` folders across other maps (if present).
- Analyse UI assets under `data/World/_COMMON` and `data/World/ui`.
- Cross-reference enums in `EngineData/Helpers/*.ilu` to annotate numeric fields.

Top unresolved questions
- Exact enum mappings for `Mode`, `Status`, and `BackgroundType` in `SongDesc.tpl` (need EngineData helper ILU files parsed).
- Full set of map folders installed on this machine appears limited (only `GetGetDown` present); confirm other maps are stored elsewhere or packaged differently.

Next chunk to analyze
- Audio containers & codecs: run an inventory of `*.wav`, `*.ogg`, `*.wem` and capture headers; then produce `docs/formats/audio.md` with tooling recommendations.
