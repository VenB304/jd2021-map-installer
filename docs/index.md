# Just Dance 2021 PC — Modding Wiki (map-installer companion)

This wiki documents the mod-relevant artifacts discovered in the local Just Dance 2021 development build at `jd21/` and the companion map-installer project at the repository root. It focuses on practical recipes (swap song, swap map, swap audio, swap UI), file-format references, and actionable evidence pulled from the workspace.

Navigation
- Inventory: [docs/inventory.md](inventory.md)
- Quick Start & Recipes: [docs/recipes/README.md](recipes/README.md)
- Formats reference: [docs/formats/README.md](formats/README.md)
- Sample mod: [docs/sample-mod/README.md](sample-mod/README.md)
- Coverage tracker: [docs/coverage.md](coverage.md)
- Iteration notes: [docs/iteration-1-summary.md](iteration-1-summary.md)

How to use
- Start at the Inventory page to locate the area you want to modify.
- Follow a recipe (in `docs/recipes/`) for step-by-step instructions and a verification checklist.
- Each substantive claim includes evidence (workspace path + excerpt) and a confidence level.

Conventions
- Paths to game files use the workspace-relative `jd21/...` prefix. Do not modify game files from this repo — docs are read-only.
- Pages separate: Facts, Inferences, Unknowns.
JD2021 Modding Wiki (jd2021-map-installer)

This wiki documents mod-relevant artifacts in the Just Dance 2021 PC build at D:\jd21PC\jd21 and the helper project at C:\Github\jd2021-map-installer.

Quick links
- Overview & coverage: [docs/coverage.md](docs/coverage.md)
- Recipes: [docs/recipes/](docs/recipes/)
- File formats: [docs/formats/](docs/formats/)
- Evidence: [docs/evidence/](docs/evidence/)
- Iteration summaries: [docs/iteration-1-summary.md](docs/iteration-1-summary.md)

Goals
- Practical, evidence-backed how-tos for swapping maps, songs, audio, and UI assets.
- Provide a minimal sample mod layout and validation checks.

How this repo is organized
- `docs/recipes/` — step-by-step modding recipes.
- `docs/formats/` — file-format reference pages.
- `docs/evidence/` — larger excerpts and binary pointers.
- `docs/iteration-*.md` — iteration summaries.

Start here: read the coverage and the iteration summary to see what was analyzed so far.
