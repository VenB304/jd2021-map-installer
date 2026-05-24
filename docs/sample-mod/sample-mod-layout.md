# Sample mod package layout

Purpose: Minimal zip layout modders can use to swap song metadata and assets without modifying game binaries.

Recommended structure (preserve lowercase `world/` prefix used in `SongDesc.tpl` paths):

- `my-getgetdown-mod.zip`
  - `world/`
    - `maps/`
      - `getgetdown/`
        - `SongDesc.tpl`  (edited metadata)
        - `audio/` (new or replacement audio files)
          - `gameplay.ogg`
        - `menuart/`
          - `textures/`
            - `new_cover_phone.jpg`

Notes:
- Keep file paths identical to the values referenced in `SongDesc.tpl` (case-insensitive on Windows, but maintain canonical names).
- Zip the contents so that the `world/` top-level folder is present inside the archive.
- If installing manually, unzip into a mod loader folder or follow the `jd2021-map-installer` packaging steps (see top-level README).
