# Format: Music Track / Markers (`.xml`, `.trk`, `.stape`)

Purpose
- Stores timeline markers and tape metadata used by choreography, lyrics, and audio playback systems.

Where found (example)
- XML tracklist: [jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.xml](../jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.xml#L1-L40)
- Track markers (script-like): [jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.trk](../jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.trk#L1-L20)
- Tape params: [jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.stape](../jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.stape#L1-L10)

Example structure
- `GetGetDown.xml` contains `MMarkerTrackEvent` entries with nested `MMarkerEvent` objects; key fields include `Start` (seconds), `Length`, and `ID`.
- `GetGetDown.trk` contains a Lua-like `structure = { MusicTrackStructure = { markers = { { VAL = <int> }, ... } } }` where marker `VAL` appear to be sample/frame offsets or tick positions.
- `GetGetDown.stape` contains a `Tape` table with `MapName` and `TapeClock` fields.

Evidence
- `GetGetDown.xml` (markers): [GetGetDown.xml](../jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.xml#L1-L40) — Confidence: High
- `GetGetDown.trk` (marker list excerpt): [GetGetDown.trk](../jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.trk#L1-L20) — Confidence: High
- `GetGetDown.stape` (params): [GetGetDown.stape](../jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.stape#L1-L10) — Confidence: High

Facts
- There are multiple representations of markers: human-readable XML (likely editor-exported) and a compact `.trk` (engine-optimized) listing numeric marker values.

Inferences
- Marker `Start` in XML is in seconds (floats); `.trk` values are likely sample/frame ticks (integers). Converting between them requires knowing audio sample rate or tick scale. Confidence: Medium

Unknowns
- Exact unit/scale used in `.trk` marker `VAL` entries (samples, frames, ticks?). Next step: compute ratio between XML `Start` values and `.trk` marker VAL differences using known WAV sample rate. Confidence: Low

Next steps
- Correlate a subset of markers: parse the first N markers from `.xml` and `.trk`, compute conversion factor using `GetGetDown.wav` sample rate (use `ffprobe`). Provide conversion command examples.

Tooling notes
- Editing `.xml` is safe for experiments; to persist engine-optimized markers you may need to update `.trk` or re-run packers used by the engine. See [known-unknowns.md](../known-unknowns.md).
