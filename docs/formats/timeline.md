File format: Timeline (`.dtape`, `.ktape`, `.btape`)

Purpose
- Timelines define timed clips (motion, karaoke lyrics, stingers, etc.) for a map. They reference classifier/move assets and include timing, duration, and platform-specific scoring parameters.

Observed clip structure (from `GetGetDown_TML_Dance.dtape`)
- `Clips` is a table of clip entries. Example clip type: `MotionClip`.
- Common fields inside a `MotionClip`:
  - `Id` — numeric identifier.
  - `TrackId` — numeric track reference.
  - `IsActive` — boolean (1/0).
  - `StartTime` — integer frames/units (verify units; likely ticks/frames).
  - `Duration` — integer.
  - `ClassifierPath` — path to `.msm` move classifier or similar.
  - `CoachId` — coach index (0..3 observed).
  - `MoveType` — numeric enum (e.g., HandOnly).
  - `MotionPlatformSpecifics` — per-platform scoring parameters (ScoreScale, ScoreSmoothing, LowThreshold, HighThreshold).

Example
- See `docs/evidence/GetGetDown_TML_Dance.dtape.txt` (excerpt) — Confidence: High.

Facts, Inferences, Unknowns
- Facts: Clips list contains `MotionClip` entries with `StartTime`, `Duration`, and `ClassifierPath`.
- Inference: `StartTime`/`Duration` likely measured in game ticks or audio frames — need to correlate with audio sample timing to confirm units.
- Unknown: Exact timebase unit and mapping to audio samples; meaning of some numeric enums like `MoveType` and `TrackId` semantics.

Next steps
- Correlate `StartTime` values with `GetGetDown_Lyrics.txt` and audio sample offsets to determine timebase.
- Search `EngineData` for enum definitions (`CoachId`, `MoveType`) to map numeric values to constants.

Evidence
- `D:\jd21PC\jd21\data\World\MAPS\GetGetDown\Timeline\GetGetDown_TML_Dance.dtape` (excerpt in `docs/evidence/GetGetDown_TML_Dance.dtape.txt`).
