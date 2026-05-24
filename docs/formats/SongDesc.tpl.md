File format: `SongDesc.tpl`

Purpose
- Template-based actor describing song metadata and menu assets for a map.

Key fields (observed)
- `MapName` — string, map folder name.
- `JDVersion` / `OriginalJDVersion` — integers, engine/content version.
- `Artist`, `Title`, `Credits` — strings.
- `PhoneImages` — table of keyed image paths.
- `Difficulty`, `SweatDifficulty` — numeric enums.

Example (excerpt)
- See `docs/evidence/GetGetDown_SongDesc.tpl.txt`.

Evidence
- Source: `D:\jd21PC\jd21\data\World\MAPS\GetGetDown\SongDesc.tpl` — excerpt placed in `docs/evidence/GetGetDown_SongDesc.tpl.txt` — Confidence: High.

Facts, Inferences, Unknowns
- Facts: Template files are Lua-like parameter tables used by the engine (see `includeReference` at top).
- Inference: `PhoneImages` paths are relative to the `world/` root and are used by the UI.
- Unknown: full set of numeric enums and their meanings (need to crosscheck EngineData enum definitions).

Next steps
- Locate `EngineData/Helpers/SongDatabase.ilu` to cross-reference enum constants.
