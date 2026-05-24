# Just Dance 2021 Modding Wiki (development build)

This modding reference documents the Just Dance 2021 PC development build at `jd21/` and the companion map-installer tools in this repository. It is written for modders who want to swap songs, maps, UI, and audio assets safely and reproducibly.

Quick links

- **Coverage tracker**: [coverage.md](coverage.md)
- **Recipes**: [recipes/](recipes/)
- **Formats & evidence**: [formats/](formats/) and [evidence/](evidence/)
- **Sample mod**: [sample-mod/](sample-mod/)

How this wiki is organized

- Discovery-first: we enumerate folders and files, then deep-dive on representative packages (maps/songs).
- Each substantive claim includes source path(s), a short excerpt, and a confidence level (High/Medium/Low).
- Sections separate Facts, Inferences, and Unknowns, with targeted next steps.

Getting started (quick)

1. Read the coverage tracker: [coverage.md](coverage.md) to see what is documented.
2. For an immediate experiment, try the Swap Song recipe: [recipes/swap-song.md](recipes/swap-song.md) (uses the `GetGetDown` example).

Evidence sample (example)

- Source: [jd21/data/World/MAPS/GetGetDown/SongDesc.tpl](../jd21/data/World/MAPS/GetGetDown/SongDesc.tpl#L1-L80)
- Excerpt saved in evidence: [evidence/GetGetDown_SongDesc.tpl.txt](evidence/GetGetDown_SongDesc.tpl.txt)
- Confidence: High (plain-text template directly readable in game files)

Next: see [iteration-1-summary.md](iteration-1-summary.md) for what was done in the first pass.
