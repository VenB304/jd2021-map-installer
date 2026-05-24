# SongDesc.tpl — Song description template

Name: SongDesc.tpl
Path examples: D:\jd21PC\jd21\data\World\MAPS\<MapName>\SongDesc.tpl
Purpose: Describes a song/map metadata object used by the JD2021 build to populate song lists, menu art, coaches, and gameplay metadata.

Fields (observed example from `GetGetDown`):

- **MapName**: string — `GetGetDown` (evidence: [docs/evidence/GetGetDown_SongDesc.tpl.txt](evidence/GetGetDown_SongDesc.tpl.txt)) — Confidence: High
- **JDVersion / OriginalJDVersion**: integer — `2021` — Confidence: High
- **Artist**: string — `Paul Johnson` — Confidence: High
- **Title**: string — `Get Get Down` — Confidence: High
- **PhoneImages**: map of KEY/VAL path strings — paths point into `world/maps/<mapname>/menuart/textures/` — Confidence: High
- **NumCoach / MainCoach**: numeric enums (coach count / selection) — Confidence: Medium
- **Difficulty / SweatDifficulty**: numeric enums — Confidence: Medium
- **BackgroundType / LyricsType**: numeric enums — Confidence: Medium
- **Tags**: array of tag strings — Confidence: High
- **Status**: numeric enum (availability) — Confidence: Medium
- **LocaleID / MojoValue / CountInProgression**: numeric values — Confidence: Medium
- **DefaultColors**: array of KEY/VAL hex color strings — Confidence: High
- **Mode**: numeric enum for game modes — Confidence: Medium

Facts:
- `SongDesc.tpl` is a Lua-like template that includes `EngineData/Helpers/*.ilu` and sets `JD_SongDescTemplate` (evidence in file) — Confidence: High

Inferences:
- Numeric fields correspond to engine enums (e.g., `SongDifficulty_*`, `SongCoachNum_*`). Mapping to readable names requires cross-referencing `EngineData/Helpers` files. — Confidence: Medium

Unknowns / Next steps:
- Exact enum numeric-to-name mappings (e.g., what value 6 means for `Mode`) — next step: grep `EngineData/Helpers` for enum definitions. Tooling: text search in `EngineData/Helpers/*.ilu`. — Confidence: Low until corroborated.

Evidence:
- Source path: `D:\jd21PC\jd21\data\World\MAPS\GetGetDown\SongDesc.tpl` — excerpt stored at [docs/evidence/GetGetDown_SongDesc.tpl.txt](evidence/GetGetDown_SongDesc.tpl.txt) — Confidence: High

Minimal authoring notes:
- To change the displayed song metadata, edit the `JD_SongDescTemplate` block values: `Title`, `Artist`, `PhoneImages` paths, and `DefaultColors`.
- Avoid changing `MapName` unless the folder name is changed to match.

Related pages: ../recipes/swap-song.md
# SongDesc.tpl — Song descriptor template

Purpose
- Defines per-song metadata used by the game menu and gameplay (artist, title, map name, coaches, colors, difficulty, tags).

Location (example)
- D:/jd21PC/jd21/data/World/MAPS/GetGetDown/SongDesc.tpl

Template fields (observed)
- `MapName`: map folder name (string)
- `JDVersion`, `OriginalJDVersion`: numeric version
- `Artist`, `Title`, `DancerName`, `Credits`: strings
- `PhoneImages`: list of `{KEY, VAL}`  (menu artwork paths)
- `NumCoach`, `MainCoach`: coach counts/indices
- `Difficulty`, `SweatDifficulty`: numeric enums
- `BackgroundType`, `LyricsType`: numeric enums
- `Tags`: list of strings
- `Status`: numeric enum (availability)
- `LocaleID`, `MojoValue`, `CountInProgression`: numeric fields
- `DefaultColors`: map of color keys to ARGB hex values
- `VideoPreviewPath`, `Mode`, `AudioPreviewFadeTime`

Example (excerpt)
```
JD_SongDescTemplate = {
  MapName = "GetGetDown",
  JDVersion = 2021,
  Artist = "Paul Johnson",
  Title = "Get Get Down",
  PhoneImages = { {KEY="cover", VAL="world/maps/getgetdown/menuart/textures/getgetdown_cover_phone.jpg"}, ... },
  NumCoach = 4,
  Difficulty = 2,
  DefaultColors = { {KEY="lyrics", VAL="0xFF1B34AA"}, ... }
}
```

Evidence
- Source: [D:/jd21PC/jd21/data/World/MAPS/GetGetDown/SongDesc.tpl](D:/jd21PC/jd21/data/World/MAPS/GetGetDown/SongDesc.tpl#L1-L120)
- Excerpt saved: [docs/evidence/GetGetDown_SongDesc.tpl.txt](docs/evidence/GetGetDown_SongDesc.tpl.txt)
- Confidence: High (direct template file from map folder)

Facts, Inferences, Unknowns
- Facts: fields listed above appear verbatim in `SongDesc.tpl` for `GetGetDown` (see evidence).
- Inference: `NumCoach` uses values matching `SongCoachNum_*` enums used in other JD docs (likely mapping: 1=Solo,2=Duet,4=Quartet).
- Unknown: exact numeric enum meanings for `Mode`, `Status`, and `BackgroundType` — see crossrefs and next steps.

Next steps
- Cross-reference numeric enums with `EngineData/Helpers` ILU files to assign human-readable names.
- Document other SongDesc usages from additional maps to generalize optional fields.
