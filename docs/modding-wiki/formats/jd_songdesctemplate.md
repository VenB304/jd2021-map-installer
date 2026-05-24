# Format: `JD_SongDescTemplate` (`.tpl`)

Purpose
- Declares song metadata used by the engine/menu: `MapName`, `JDVersion`, `Artist`, `Title`, `Credits`, `PhoneImages`, `NumCoach`, `Difficulty`, color defaults, and other gameplay flags.

Where found (example)
- [jd21/data/World/MAPS/GetGetDown/SongDesc.tpl](../jd21/data/World/MAPS/GetGetDown/SongDesc.tpl#L1-L80)

Example fields (extracted)
- `MapName` : "GetGetDown"
- `JDVersion` : 2021
- `Artist` : "Paul Johnson"
- `Title` : "Get Get Down"
- `PhoneImages` : list of `{ KEY, VAL }` pairs referencing `world/maps/getgetdown/menuart/textures/...` files
- `NumCoach`, `MainCoach`, `Difficulty`, `SweatDifficulty`, `BackgroundType`, `LyricsType`

Evidence
- Excerpt saved: [evidence/GetGetDown_SongDesc.tpl.txt](../evidence/GetGetDown_SongDesc.tpl.txt)
- Source snippet: [jd21/data/World/MAPS/GetGetDown/SongDesc.tpl](../jd21/data/World/MAPS/GetGetDown/SongDesc.tpl#L1-L40)
- Confidence: High (plain-text template with explicit keys)

Facts
- `.tpl` here is human-readable Lua-style table/template used by the engine at load-time.
- UI art references use lower-case `world/maps/...` paths relative to game root.

Inferences
- Modders can change `Artist`/`Title`/`PhoneImages` safely in copied packages to alter displayed metadata. Confidence: High.

Unknowns
- Whether additional indices (locale IDs, MojoValue) are validated by server or update caches at runtime. Confidence: Medium.

Next steps
- Provide small worked edits (done in recipe `recipes/swap-song.md`) and test local game display.
