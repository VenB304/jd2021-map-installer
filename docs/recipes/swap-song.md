# Recipe: Swap Song (map-level)

Goal
- Replace the music used by an existing map so the game uses a different track while keeping menus, timings and choreography intact.

Scope & assumptions
- Works at the map folder level: `D:/jd21PC/jd21/data/World/MAPS/<MapName>/`.
- Treat original files read-only; work on a copy or a mod package that overlays the original files.
- Requires external audio tools: `ffmpeg`, `sox` or `ffprobe` for inspection.

Minimal sample flow
1. Choose the target map folder (example: `GetGetDown`).
   - Path: `D:/jd21PC/jd21/data/World/MAPS/GetGetDown/`
2. Inspect existing audio assets and timeline.
   - `Audio/GetGetDown.xml` (timing markers) — open to confirm marker names and seconds.
   - `Audio/GetGetDown.wav` (original master audio) — verify sample rate & channels with `ffprobe`.

Commands (example)
```
ffprobe -hide_banner D:/jd21PC/jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.wav
ffmpeg -i mynewtrack.mp3 -ar 44100 -ac 2 -y newtrack.wav
```

Replacement steps
- Prepare `newtrack.wav` matching original sample rate & channels (use `ffmpeg` to convert).
- Place `newtrack.wav` into a mod overlay package that mirrors the map path: `World/MAPS/GetGetDown/Audio/GetGetDown.wav`.
- If the map uses separate stems (AMB, Intro/Outro), match filenames under `Audio/AMB/` and other subfolders.
- Do NOT change `Audio/*.xml` timings unless you also adjust choreography/timeline — safer to keep timings and replace audio file only.

Validation checklist
- Open `Audio/GetGetDown.xml` and confirm track length and marker timings match expected song structure (evidence: `D:/.../Audio/GetGetDown.xml`). Confidence: High for marker format.
- Use `ffprobe` on deployed `GetGetDown.wav` to confirm sample rate and duration.
- Optional: run the map installer tool in this repo (read-only guidance) to build a local mod package and test in-game.

Evidence
- Timing markers: `D:/jd21PC/jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.xml` (excerpt shows `MMarkerEvent` entries). Confidence: High (direct XML).
- Audio file: `D:/jd21PC/jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.wav` (binary RIFF/WAV) — inspect with `ffprobe`. Confidence: Medium (binary header only).

Notes & gotchas
- Some maps include additional derived audio assets (`.trk`, `.stape`, `.advideo`); replacing the primary `.wav` is safest.
- If multiple locales or preview clips exist, update respective preview files (e.g., `Autodance/*.ogg`, preview `.mpd` webm manifests) to keep UIs consistent.

Sample mod layout (zip)
```
MySongMod/
  World/MAPS/GetGetDown/Audio/GetGetDown.wav
  World/MAPS/GetGetDown/SongDesc.tpl  # optional: override metadata if desired
```
Swap Song (recipe)

Goal: Replace a song's metadata and audio with a new song while keeping the map playable.

Prerequisites
- Backup the original map folder (do not modify game files inline).
- Tools: an editor for `.tpl`/`.act` text files, and external audio tools (ffmpeg/ffprobe) for inspecting audio.

Worked example (high level)
1. Copy `D:\jd21PC\jd21\data\World\MAPS\GetGetDown` -> `mods/GetGetDown_mod`.
2. Edit `GetGetDown_mod\SongDesc.tpl`: update `Artist`, `Title`, `PhoneImages` as needed.
3. Replace audio files under `GetGetDown_mod\Audio\` with the matching codec/samples (use ffprobe to verify).
4. Update any timeline offsets (see `docs/formats/timeline.md` for format notes once analyzed).

Validation checklist
- Confirm `SongDesc.tpl` contains correct `MapName` and `JDVersion`.
- Use `ffprobe` to check audio format, sample rate, channels match originals.

Evidence
- Example metadata: `D:\jd21PC\jd21\data\World\MAPS\GetGetDown\SongDesc.tpl` (excerpt in `docs/evidence/GetGetDown_SongDesc.tpl.txt`) — Confidence: High.
