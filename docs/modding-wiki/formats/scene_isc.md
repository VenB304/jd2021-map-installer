# Format: Scene XML (`.isc`)

Purpose
- Scene description files used by the UbiArt engine for map composition. These are plain XML and reference sub-scenes, actors, and template (`.tpl`) LUA scripts.

Where found (example)
- [jd21/data/World/MAPS/GetGetDown/GetGetDown_MAIN_SCENE.isc](../jd21/data/World/MAPS/GetGetDown/GetGetDown_MAIN_SCENE.isc#L1-L40)

Example excerpt (shows SubSceneActor entries)
- `<SubSceneActor ... RELATIVEPATH="World/MAPS/GetGetDown/audio/GetGetDown_audio.isc" ...>` — Sub-scenes point to relative scene files used for audio, cinematics, timeline, menu art, etc.

Evidence
- Main scene: [GetGetDown_MAIN_SCENE.isc](../jd21/data/World/MAPS/GetGetDown/GetGetDown_MAIN_SCENE.isc#L1-L40) — Confidence: High
- Timeline subscene reference: [GetGetDown_TML.isc](../jd21/data/World/MAPS/GetGetDown/Timeline/GetGetDown_TML.isc#L1-L40) — Confidence: High

Facts
- `.isc` files are XML; they frequently reference `INSTANCEDATAFILE` and `LUA` templates (e.g., `songdesc.tpl`) and include scene configuration blocks.

Inferences
- Replacing or editing referenced `.isc` files can change which sub-scenes are loaded. Simple edits to `INSTANCEDATAFILE`/`LUA` fields may redirect templates, but care is required for engine caching. Confidence: Medium

Unknowns
- Whether `.isc` files are strictly read at runtime or preprocessed into compiled `.isc` variants during a build step. Next step: check for companion compiled files (binary `.isc` variants or timestamps). Confidence: Medium

Next steps
- Document how to add/replace a `SubSceneActor` entry to point to a modded subscene and test in-game. Provide backup and rollback steps.
