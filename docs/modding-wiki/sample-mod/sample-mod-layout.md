# Sample Mod Package — minimal layout

This describes a minimal mod package structure that can be deployed into `jd21/data/World/MAPS/` to override a single map.

Minimal ZIP layout (example name: `GetGetDown_mod.zip`)

GetGetDown_mod/
- Audio/
  - GetGetDown.wav            # replaced audio
- SongDesc.tpl                # modified template with new Artist/Title
- MenuArt/Textures/
  - GetGetDown_Cover_Phone.jpg
  - (other textures you replace)
- manifest.json               # describes target path and version

Example `manifest.json` (simple manifest to help an installer)

```json
{
  "map": "GetGetDown",
  "target_path": "data/World/MAPS/GetGetDown",
  "version": "0.1",
  "files": ["Audio/GetGetDown.wav","SongDesc.tpl","MenuArt/Textures/GetGetDown_Cover_Phone.jpg"]
}
```

Deploying the ZIP (manual)

1. Unzip into a temporary folder.
2. Backup game folder.
3. Copy files into `jd21/data/World/MAPS/GetGetDown` preserving structure:

```powershell
Expand-Archive -Path GetGetDown_mod.zip -DestinationPath C:\temp\GetGetDown_mod
robocopy C:\temp\GetGetDown_mod jd21\data\World\MAPS\GetGetDown /mir
```

Validation checklist

- Files from the mod package are present in the deployed map folder.
- `ffprobe` reports the new WAV properties.
- Game shows updated metadata/UI (runtime verification).

Notes

- This sample layout is intentionally minimal — advanced mods may include `.isc` scene overrides, atlas repacks, or platform-specific binaries which require additional toolchains.
