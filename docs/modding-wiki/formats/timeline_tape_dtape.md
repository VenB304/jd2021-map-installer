# Format: Timeline Tape (`.dtape`, TapeCase_Template)

Purpose
- Describes choreography clips (motion clips), timings, coach assignments, and platform-specific scoring parameters.

Where found (example)
- [jd21/data/World/MAPS/GetGetDown/Timeline/GetGetDown_TML_Dance.dtape](../jd21/data/World/MAPS/GetGetDown/Timeline/GetGetDown_TML_Dance.dtape#L1-L80)
- Referenced from: [GetGetDown_TML_Dance.tpl](../jd21/data/World/MAPS/GetGetDown/Timeline/GetGetDown_TML_Dance.tpl#L1-L40)

Example fields (extracted)
- `MotionClip` entries contain:
  - `Id` (numeric)
  - `TrackId` (numeric)
  - `IsActive` (1/0)
  - `StartTime` (integer, appears in beats/frames or timed units — e.g., `108`)
  - `Duration` (integer)
  - `ClassifierPath` (path to `.msm` move classifier)
  - `CoachId` (coach index)
  - `MoveType`, `Color`
  - `MotionPlatformSpecifics` — per-platform scoring thresholds and scales

Evidence
- Excerpt: [GetGetDown_TML_Dance.dtape](../jd21/data/World/MAPS/GetGetDown/Timeline/GetGetDown_TML_Dance.dtape#L1-L40) — Confidence: High

Facts
- `.dtape` is a Lua-style params table that the engine reads to assemble motion clips for timeline playback.
- `StartTime` and `Duration` are integer units; correlate with audio markers to align choreography (see `formats/marker_conversion.md`).

Inferences
- Motion clips reference `.msm` classifier files under `timeline/moves/` which define motion scoring; to change choreography, modders can replace `ClassifierPath` files or add new `MotionClip` entries. Confidence: Medium

Unknowns
- Exact time unit for `StartTime` (frames, beats, ticks). Next step: correlate `StartTime` with XML marker seconds and `.trk` units using sample data and the `compute_marker_factor.py` script. Confidence: Low

Next steps
- Provide a small worked example that shifts a `MotionClip` start by a fixed offset and test in-game, with backups.
