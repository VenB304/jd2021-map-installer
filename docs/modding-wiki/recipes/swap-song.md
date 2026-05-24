# Recipe: Swap Song (worked example)

Goal: Replace the audio for a map with a new song file and update metadata so the game shows the new title/artist.

Scope: Minimal, low-risk example using `GetGetDown` map package. This recipe focuses on file-replacement and metadata edits that are reversible.

Prerequisites

- Back up the original map folder: `jd21/data/World/MAPS/GetGetDown` (do not modify source repository files; copy to a working folder).
- `ffmpeg` installed for audio conversion.
- Editor for text files (e.g., VS Code, Notepad++)

Steps (worked example)

1. Copy the original map to a working folder (outside game folder):

```powershell
mkdir C:\temp\GetGetDown_work
robocopy jd21\data\World\MAPS\GetGetDown C:\temp\GetGetDown_work /e
```

2. Convert your new song to the game's expected WAV format (example):

```bash
ffmpeg -i mynewsong.mp3 -ar 44100 -ac 2 -sample_fmt s16 C:\temp\GetGetDown_work\Audio\GetGetDown.wav
```

3. Update metadata: open `SongDesc.tpl` and change `Artist` and `Title` fields. Example fields are in the template:

- Source: [jd21/data/World/MAPS/GetGetDown/SongDesc.tpl](../jd21/data/World/MAPS/GetGetDown/SongDesc.tpl#L1-L40)
- Excerpt (evidence): [evidence/GetGetDown_SongDesc.tpl.txt](../evidence/GetGetDown_SongDesc.tpl.txt)

Example edit (pseudo-diff):

- Artist = "Paul Johnson",
- Title = "Get Get Down",
+ Artist = "My Artist",
+ Title = "My New Song",

4. (Optional) If the new song length differs substantially, update timeline markers in `Audio/GetGetDown.xml` or re-create markers using your authoring tool. The `GetGetDown.xml` tracklist contains `MMarkerEvent` entries with `Start` times (see evidence):

- Source: [jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.xml](../jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.xml#L1-L40)

5. Copy the working folder back into the game (or point a mod loader to it). Example deploy (backup game first):

```powershell
robocopy C:\temp\GetGetDown_work jd21\data\World\MAPS\GetGetDown /mir
```

Validation checklist

- `SongDesc.tpl` fields updated: check the file shows new `Title` and `Artist`. (Open file)
- `Audio/GetGetDown.wav` exists and has expected format and duration: run `ffmpeg -i` or `sox --info`.
- Game UI shows new title/artist in menu (runtime check) — if not, verify `MenuArt/Textures` references and caching.

Evidence

- `SongDesc.tpl` excerpt saved as [evidence/GetGetDown_SongDesc.tpl.txt](../evidence/GetGetDown_SongDesc.tpl.txt) — Confidence: High
- `GetGetDown.xml` contains markers: [Audio/GetGetDown.xml](../jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.xml#L1-L40) — Confidence: High

Notes and caveats

- This minimal swap may work for local testing but may cause timing mismatch in choreography if markers are not adjusted.
- For full compatibility, consider editing `.trk`/`.stape` with dedicated audio/timeline tools; these are treated as engine-specific and may need specialized tooling. See [known-unknowns.md](../known-unknowns.md).
