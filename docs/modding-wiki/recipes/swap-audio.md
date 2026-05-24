# Recipe: Swap Audio (replace music safely)

Goal
- Replace a map's audio with a new music file and keep markers/timeline in sync.

Worked example target
- Map: `GetGetDown` (`jd21/data/World/MAPS/GetGetDown/Audio`)

Prerequisites
- `ffmpeg` (for conversion and probes).
- Backup the original `Audio/` folder.

Steps

1. Inspect original WAV sample rate and duration:

```bash
ffprobe -hide_banner -show_format -show_streams jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.wav
```

2. Convert your replacement audio to match sample rate/channels/format. Example to 44.1kHz stereo 16-bit PCM:

```bash
ffmpeg -i mynewsong.mp3 -ar 44100 -ac 2 -sample_fmt s16 GetGetDown.wav
```

3. Place converted `GetGetDown.wav` into your working copy's `Audio/` folder.

4. Correlate markers if necessary:

- The human-readable markers are in `GetGetDown.xml` with `Start` fields in seconds.
- The engine `GetGetDown.trk` contains integer `VAL` markers; the unit is not yet fully documented. To compute a conversion factor:

  a. Extract first N `Start` times from `GetGetDown.xml` (seconds).
  b. Extract first N `VAL` entries from `GetGetDown.trk` (integers).
  c. Get WAV sample rate `SR` from `ffprobe`.
  d. Compute factor `F = VAL / (Start * SR)` for several points; if near-constant, use average to convert.

Example Python snippet (run externally):

```python
# run outside repo; pseudocode
import xml.etree.ElementTree as ET
xml=ET.parse('GetGetDown.xml')
starts=[float(e.get('value')) for e in xml.findall('.//float[@name="Start"]')][:10]
vals=[int(l.split('=')[1].strip().strip(' },')) for l in open('GetGetDown.trk').read().split('markers =')[1].split('}')[0].splitlines() if 'VAL' in l][:10]
sr=44100
factors=[v/(s*sr) for v,s in zip(vals,starts)]
print(sum(factors)/len(factors))
```

5. If marker units convert cleanly, regenerate `.trk` marker values for your new audio by computing `new_VAL = round(Start_seconds * SR * F)` and update the `GetGetDown.trk` file in your working copy.

6. Deploy the working copy back to the game (see Swap Map recipe).

Validation checklist

- `GetGetDown.wav` exists and `ffprobe` reports sample rate/channels as expected.
- `GetGetDown.xml` markers align with music (spot-check with an audio editor like Audacity by importing WAV and visually comparing marker times).
- If the engine uses `.trk`, ensure updated `.trk` is syntactically correct; backup original before replacing.

Evidence

- Markers (XML): [GetGetDown.xml](../jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.xml#L1-L40) — Confidence: High
- `.trk` marker list: [GetGetDown.trk](../jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.trk#L1-L20) — Confidence: High

Notes & caveats

- Editing `.trk` is an advanced step — prefer using XML + audio length matching first.
- For repacking compiled audio containers or platform-specific formats, use `ubiart-archive-tools` or engine packers (see `3rdPartyTools/`).
