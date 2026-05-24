# Known Unknowns and Next Steps

This page lists items we intentionally did not fully reverse-engineer in iteration 1 and practical next steps for modders.

- `.isc` (scene) files: appear throughout `World/*/*.isc`. These are likely compiled scene descriptors used by the UbiArt engine. Unknown: exact binary/text structure and how references map to on-disk templates. Next step: use `ubiart-archive-tools` or inspect engine importer logs. Confidence: Medium

- `.tfi` files next to textures: likely compiled texture metadata / video frames. Unknown: container format and whether they embed compressed data. Next step: test `ubiart-archive-tools` or try `strings` and `hexdump` to detect headers. Confidence: Medium

- `.stape` and `.trk`: audio timeline and stape containers — `.xml` tracklists are human-readable and appear to accompany `.trk`. Unknown: whether `.trk` is binary compiled timeline or merely an index; `.stape` may be an audio package. Next step: compare `.xml` to `.trk` binary differences, and use `ffmpeg` to verify `.wav` formats. Confidence: High for `.xml` readability; Medium for `.trk/.stape` semantics.

- Engine-only compiled archives (pak/arc): not encountered as plain files here, but if present may require specialized extractors. Next step: run repository helper tools in `3rdPartyTools/` to identify recommended extractors.

Recommended external tools (examples)

- `ffmpeg` — audio transcoding and sample-rate conversion. Example:

```bash
ffmpeg -i newsong.mp3 -ar 44100 -ac 2 -sample_fmt s16 GetGetDown.wav
```

- `ubiart-archive-tools` (see `3rdPartyTools/ubiart-archive-tools` in repo) — used by the community to unpack UbiArt archives.

- `ImageMagick`/`texconv` — convert `.tga`/`.jpg` to engine formats if required.
