# Format: Texture Atlas (`.atl`) and Texture Info (`.tfi`)

Purpose
- `.atl` files appear to be human-readable atlas descriptors (UV rectangles, indices) used by the engine to map sub-images inside a texture atlas. `.tfi` files next to textures are likely compiled texture metadata used by the engine.

Where found (example)
- [MenuArt/Textures/GetGetDown_Coach_1.atl](../jd21/data/World/MAPS/GetGetDown/MenuArt/Textures/GetGetDown_Coach_1.atl#L1-L40)
- Texture files: `.tga`, `.jpg` with corresponding `.tfi` (e.g., `GetGetDown_Cover_Phone.jpg.tfi`)

Example excerpt
- `ITF_GFX_UV_ATLAS` block with `TextureHeight`, `TextureAspectRatio`, and `index`/`uv` coordinates (vectors between 0 and 1).

Evidence
- `GetGetDown_Coach_1.atl` content: [GetGetDown_Coach_1.atl](../jd21/data/World/MAPS/GetGetDown/MenuArt/Textures/GetGetDown_Coach_1.atl#L1-L20) — Confidence: High

Facts
- `.atl` provides UV mapping used to extract sub-images from an atlas texture; `.tga`/`.jpg` are source bitmaps.

Inferences
- Replacing `.tga`/`.jpg` images is straightforward; if `.atl` defines UVs that assume specific atlas layouts, replacing with different dimensions may misalign UI unless UVs are updated. Confidence: High

Unknowns
- `.tfi` format is likely engine-specific binary metadata; editing it directly is not practical without the packer tool. Next step: attempt to read `.tfi` with community `ubiart-archive-tools` or inspect with `strings` to glean structure. Confidence: Medium

Next steps
- When replacing atlas images, prefer matching original texture sizes or update `.atl` UVs to match new layout. If `.tfi` prevents changes, repack atlas using engine packer tools.
