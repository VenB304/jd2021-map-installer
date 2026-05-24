# Iteration 1 Summary — Discovery Pass

Covered in this pass

- Scanned existing installer docs at `docs/` in this repo.
- Performed a focused inventory of `jd21/data/World/MAPS/GetGetDown`: templates, audio, textures, and track markers.
- Captured evidence: `SongDesc.tpl` excerpt stored at `evidence/GetGetDown_SongDesc.tpl.txt`.
- Created initial wiki scaffolding and a first recipe (`recipes/swap-song.md`).

What remains

- Deep analysis of `GetGetDown` timeline formats (`.trk`, `.stape`) and scene files (`.isc`).
- Catalog other MAPS packages and UI assets under `jd21/data/World/ui` and `jd21/data/World/Avatars`.
- Produce `formats/` pages documenting `.tpl`, `.xml` marker structure, and texture atlases.

Top unresolved questions

1. Exact binary semantics of `.isc` and `.tfi` files and the required repacking steps.
2. Tooling to edit and recompile `.trk`/`.stape` containers without losing engine compatibility.

Next chunk to analyze

- Deep analysis of the `GetGetDown` package: map-level `.isc`, `Timeline/`, `Audio/` binaries, and `MenuArt/Textures` atlas.
