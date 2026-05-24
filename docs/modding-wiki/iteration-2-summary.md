# Iteration 2 Summary — Timeline & UI formats

Covered in this pass

- Read and documented timeline templates and tape files:
  - `GetGetDown_TML_Dance.tpl` (TapeCase_Template references) — evidence captured.
  - `GetGetDown_TML_Dance.dtape` (MotionClip entries, StartTime, Duration, MotionPlatformSpecifics).
- Catalogued texture atlas files and texture metadata: `.atl` and `.tfi` observations.
- Added utilities and docs: `compute_marker_factor.py`, `marker_conversion.md`, and `build_sample_mod.ps1`.

What remains

- Verify `.tfi` binary semantics and whether repacking is required for modified textures.
- Produce an automated `.trk` regeneration tool (optional) that writes new `.trk` from XML using computed factor.

Top unresolved questions

1. Exact timebase for `StartTime` in `.dtape` vs XML seconds — to be resolved by running the factor script and inspecting WAV sample rate.
2. `.tfi` format internals — needs `ubiart-archive-tools` or a binary inspection to confirm.

Next chunk to analyze

- Run the marker conversion locally and, if consistent, generate an example `.trk` update workflow.
