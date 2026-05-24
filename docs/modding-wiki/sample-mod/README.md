# Sample Mod — Build & Deploy

Use `build_sample_mod.ps1` to assemble a minimal mod ZIP for `GetGetDown` by copying files from your local game installation. The script will not modify original game files.

Example (PowerShell):

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
.\build_sample_mod.ps1 -GameRoot "D:\jd21PC\jd21" -OutDir "docs/modding-wiki/sample-mod/working" -ZipPath "docs/modding-wiki/sample-mod/GetGetDown_mod.zip"
```

After creating the ZIP, deploy by unzipping into the game folder or using the `robocopy` commands in the recipes.
