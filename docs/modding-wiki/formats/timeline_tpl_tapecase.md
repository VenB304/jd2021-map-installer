# Format: Timeline Template (`TapeCase_Template`, `.tpl`)

Purpose
- Template that references one or more tape files (e.g., `.dtape`) via `TapesRack` → `TapeGroup` → `Entries` → `TapeEntry.Path`.

Where found (example)
- [GetGetDown_TML_Dance.tpl](../jd21/data/World/MAPS/GetGetDown/Timeline/GetGetDown_TML_Dance.tpl#L1-L40)

Example excerpt
- `TapeEntry` contains `Label` and `Path` fields; `Path` points to `GetGetDown_TML_Dance.dtape`.

Evidence
- `GetGetDown_TML_Dance.tpl` (TapeEntry Path): [GetGetDown_TML_Dance.tpl](../jd21/data/World/MAPS/GetGetDown/Timeline/GetGetDown_TML_Dance.tpl#L1-L40) — Confidence: High

Facts
- The `.tpl` links to `.dtape` files which contain clip definitions. Editing the `.tpl` allows swapping which tape a timeline loads.

Inferences
- Modders can add alternate `.dtape` files and update the `Path` in a copied `.tpl` to redirect the timeline to a new choreography set. Confidence: High

Unknowns
- Whether the engine validates tape file checksums or timestamps when loading; if edits are ignored, an additional repack step may be required. Confidence: Medium
