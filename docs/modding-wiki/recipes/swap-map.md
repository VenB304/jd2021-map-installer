# Recipe: Swap Map (replace or redirect a map package)

Goal
- Replace an entire map package or redirect a map's subscenes to load modded content.

Worked example target
- Map: `GetGetDown` (path: `jd21/data/World/MAPS/GetGetDown`)

Prerequisites
- Work outside the original game folder. Copy map to a working directory.
- Have a backup of the original map folder.

Steps

1. Copy the map to your work folder:

```powershell
robocopy jd21\data\World\MAPS\GetGetDown C:\temp\GetGetDown_mod /e
```

2. To replace the whole map at runtime, prepare a folder with the same relative structure and deploy it to `jd21/data/World/MAPS/` (see Deploy below).

3. To redirect a subscene only (less invasive): edit `GetGetDown_MAIN_SCENE.isc` and change the `RELATIVEPATH` on the `SubSceneActor` you want to override. Example: point timeline to your modded timeline:

- Source: [jd21/data/World/MAPS/GetGetDown/GetGetDown_MAIN_SCENE.isc](../jd21/data/World/MAPS/GetGetDown/GetGetDown_MAIN_SCENE.isc#L1-L40)

Example edit (manual change inside your working copy):

- RELATIVEPATH="World/MAPS/GetGetDown/timeline/GetGetDown_tml.isc"
+ RELATIVEPATH="World/MAPS/GetGetDown/timeline/GetGetDown_tml_mod.isc"

4. If you add new scenes, ensure referenced `INSTANCEDATAFILE` and `LUA` templates exist or are available under the same relative path.

Deploy (copy back to game)

```powershell
robocopy C:\temp\GetGetDown_mod jd21\data\World\MAPS\GetGetDown /mir
```

Validation checklist

- Confirm `GetGetDown_MAIN_SCENE.isc` in the deployed folder points to your modified `RELATIVEPATH`.
- Confirm any new `*.isc` or `.tpl` you added are present and readable.
- Runtime test: run the game and open the map; if problems occur, revert via backup.

Evidence

- Main scene: [GetGetDown_MAIN_SCENE.isc](../jd21/data/World/MAPS/GetGetDown/GetGetDown_MAIN_SCENE.isc#L1-L40) — Confidence: High

Notes & caveats

- `.isc` files are readable XML here; however some engine builds may rely on precompiled assets or caching. If edits are ignored at runtime, clear engine cache or use the engine's packer tools.
- When in doubt, use the less invasive `RELATIVEPATH` redirect approach.
