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
