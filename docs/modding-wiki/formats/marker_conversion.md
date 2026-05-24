# Marker Conversion: XML seconds ↔ `.trk` VAL units

Purpose
- Explain how to correlate human-readable `GetGetDown.xml` marker `Start` times (seconds) with engine `GetGetDown.trk` integer `VAL` markers.

Method (recommended)

1. Use the provided script `docs/modding-wiki/tools/compute_marker_factor.py` to compute candidate factors.

Run example (from repo root):

```bash
python docs/modding-wiki/tools/compute_marker_factor.py \
  --xml jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.xml \
  --trk jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.trk \
  --wav jd21/data/World/MAPS/GetGetDown/Audio/GetGetDown.wav
```

2. Interpret results

- Script prints `Average VAL/Start` and sample pairs. If `Average VAL/Start ≈ SR` (sample rate), then VAL are sample indices. If `Average VAL/Start` is much smaller, VAL may be ticks at lower resolution (e.g., 110 units/sec). Compute `conv = VAL/(Start*SR)` to see if VAL are proportional to samples.

Notes

- In our inspected `GetGetDown` files, preliminary manual inspection suggests `VAL/Start` is around ~110 (see script to verify). That means VAL are likely engine ticks (≈110 ticks/sec), not raw samples. Use the script to compute a robust average across many markers.

Next steps

- If VAL appear to be ticks, compute `new_VAL = round(Start_seconds * avg_VAL_per_second)` and update `GetGetDown.trk` accordingly when repacking.
