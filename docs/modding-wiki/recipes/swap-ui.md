# Recipe: Swap UI (menu art, coach images, texture atlases)

Goal
- Replace menu art and UI textures used by a map without breaking references.

Worked example target
- `GetGetDown` menu art (`MenuArt/Textures`)

Prerequisites
- Image editor and converters (`ImageMagick`, `texconv`, or engine texture packer if available).

Steps

1. Identify UI textures referenced by the map. Example references in `SongDesc.tpl` (`PhoneImages`) point to files under `MenuArt/Textures`.

- Source: [SongDesc.tpl](../jd21/data/World/MAPS/GetGetDown/SongDesc.tpl#L1-L40)

2. Edit or replace the texture file you want (e.g., `GetGetDown_Cover_Phone.jpg`). If replacing formats (e.g., PNG -> TGA), ensure expected pixel format and dimensions match.

Conversion example (PNG -> TGA):

```bash
magick convert newcover.png -resize 1024x1024! GetGetDown_Cover_1024.tga
```

3. If the engine uses `.tfi` or atlas `.atl`/`.atl` files, you may need to re-run the texture packer used by the engine. Check `3rdPartyTools/ubiart-archive-tools` for possible packers.

4. Update `SongDesc.tpl` if the path or filename changed (e.g., `PhoneImages` entries).

5. Deploy to game folder and clear any engine caches.

Validation checklist

- File exists in deployed `MenuArt/Textures` and matches expected dimensions.
- UI shows new cover/coach images in menus (runtime check). If not, verify atlas indices and `.tfi` files — they may require repacking.

Evidence

- `MenuArt/Textures` listing: [GetGetDown MenuArt Textures](../jd21/data/World/MAPS/GetGetDown/MenuArt/Textures) — Confidence: High

Notes & caveats

- `.tfi` files (texture info) are likely compiled; editing PNG/TGA is straightforward but repacking may be required to update `.tfi`.
- If you cannot repack, try replacing both the human-readable image files and their `.tfi` companions — sometimes the engine will prefer one over the other.
