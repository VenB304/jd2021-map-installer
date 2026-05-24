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
