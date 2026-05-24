Known unknowns and open questions

- Role and format of map timeline files in `World/MAPS/*/Timeline/` — need to inspect a Timeline file.
- Exact audio container formats used under `World/AUDIO` (codec, sample rates, channel mapping).
- Packaging and manifest format for map bundles if any (opaque binary packages may be present elsewhere).
- UI atlas/texture naming conventions and localization keys mapping.

Next steps to resolve
- Extract a Timeline file to document fields.
- Enumerate `World/AUDIO` and sample a few files with `ffprobe` externally.
