# Coverage Tracker — Modding Wiki

Iteration: 1 (discovery)

Documented folders (mod-relevant)

- `jd21/data/World/MAPS/GetGetDown` — Cataloged map package, templates, audio, menu art, and markers. (Evidence: [evidence/GetGetDown_SongDesc.tpl.txt](evidence/GetGetDown_SongDesc.tpl.txt)) — Confidence: High

Scanned but not yet analyzed in detail

- `jd21/data/World/ui` — UI assets discovered (to document next)
- `jd21/data/World/Audio` — global audio containers and music systems (next)

Marked binary-opaque (defer to specialized tools)

- `.isc` scene files and `.tfi` texture indices — binary or engine-specific container formats. Rationale: these are engine-scoped compiled assets requiring engine tools or `ubiart-archive-tools` to unpack. (See [known-unknowns.md](known-unknowns.md)) — Confidence: Medium

Next steps (priority order)

1. Deep analysis: one fully-documented map package (GetGetDown) — formats pages added for `SongDesc.tpl`, music tracks, and scene `.isc`. (Completed)
2. UI assets: catalog textures and atlases under `MenuArt/Textures` and map to in-game references.
3. Audio pipeline: document `.xml` marker format, `.trk` and `.stape` files and recommend tools for editing and repacking.
