# Convert between HSF and GSM on Windows

A **GSM** is a single Archicad library part. The [installation guide](INSTALLATION.md) shows how to place the ready-made GSM directly in a project.

**HSF** stands for **Hierarchical Source Format**. It stores the same object as editable GDL scripts, XML files and images. Use Graphisoft’s **LP_XMLConverter** to turn an HSF folder into a GSM or extract the source from a GSM.

## 1. Download the source and open PowerShell

1. Open the [GitHub repository](https://github.com/AndriyGolovchenko/3Cycle-3.0-gdl-archicad). Choose **Code → Download ZIP**. For a specific release, use its **Source code (zip)** asset.
2. In File Explorer, right-click the ZIP and choose **Extract All**. Open the extracted folder containing `README.md`, `source`, `dist` and `tools`.
3. Click File Explorer’s address bar, type `powershell` and press **Enter**. PowerShell opens in this folder.
4. Paste the following commands into PowerShell. Press **Enter** to run them.

```powershell
Get-Location
Test-Path -LiteralPath '.\source\HSF\libpartdata.xml'
```

The last line should return `True`. If it returns `False`, open the folder that contains `README.md` and repeat step 3. For example, if you extracted the project to `C:\3Cycle\project`, you can also open **Windows PowerShell** from the Start menu and run `Set-Location -LiteralPath 'C:\3Cycle\project'`.

## 2. Build the GSM and package

With Archicad 27 installed in its default location, run this command from the repository folder.

```powershell
.\tools\Build-Release.ps1
```

If PowerShell reports that running scripts is disabled, go to **step 3** to build the GSM directly. You can leave your Windows security settings unchanged.

If the converter is installed elsewhere, pass its full path. For example, for a local Archicad 28 build, run the following command.

```powershell
.\tools\Build-Release.ps1 -Converter 'C:\Program Files\Graphisoft\Archicad 28\LP_XMLConverter.exe'
```

Use the **Archicad 27 converter** for a build intended for both 27 and 28. Test the resulting GSM in each target version.

The [build script](../tools/Build-Release.ps1) checks the five scripts, XML files, image references and licence files. Each run creates a new timestamped folder under `build` and prints the paths to the outputs.

- `package\3Cycle 3.0 - v1.0.0.gsm` is the newly compiled library part.
- `3Cycle-3.0-Archicad-v1.0.0.zip` contains the GSM, `NOTICE.md`, `LICENSE` and the `LICENSES` folder.

The script leaves `dist` untouched. To package the existing GSM without recompiling it, run `.\tools\Build-Release.ps1 -UseExistingGsm`.

The standalone GSM in `dist` and the GSM inside the release ZIP are identical. This build was tested in Archicad 27 and 28.

The converter may create an extra `_svg_source` folder beside the GSM. The interface icons are embedded in the GSM. The release ZIP omits these duplicate files. The editable SVGs are in [the HSF images folder](../source/HSF/images/).

## 3. Compile manually with LP_XMLConverter

This is an alternative to step 2. You can use it if PowerShell does not allow local scripts. Paste the entire block into PowerShell from the repository folder. Adjust `$converter` if necessary.

```powershell
$ErrorActionPreference = 'Stop'
$converter = 'C:\Program Files\Graphisoft\Archicad 27\LP_XMLConverter.exe'
$hsf = (Resolve-Path -LiteralPath '.\source\HSF').Path
if (-not (Test-Path -LiteralPath $converter -PathType Leaf)) { throw 'Check the converter path.' }
if (-not (Test-Path -LiteralPath (Join-Path $hsf 'libpartdata.xml'))) { throw 'Check the HSF folder.' }
$folder = Join-Path (Get-Location).Path ('build\manual-' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
[void][System.IO.Directory]::CreateDirectory($folder)
$gsm = Join-Path $folder '3Cycle 3.0 - v1.0.0.gsm'
& $converter hsf2libpart $hsf $gsm
if ($LASTEXITCODE -ne 0) { throw "Converter exit code: $LASTEXITCODE" }
if (-not (Test-Path -LiteralPath $gsm -PathType Leaf)) { throw 'No GSM was created. Check the HSF path.' }
if ((Get-Item -LiteralPath $gsm).Length -eq 0) { throw 'The GSM is empty.' }
Write-Host "GSM created: $gsm"
```

The input must be the folder that directly contains `libpartdata.xml`. An exit code of zero alone does not confirm that the converter wrote a file.

## 4. Extract HSF from a GSM

This step is independent of steps 2 and 3. The example reads the GSM in `dist`. To extract a different GSM, change `$gsm` to the full path of that file. Run this block from the repository folder.

```powershell
$ErrorActionPreference = 'Stop'
$converter = 'C:\Program Files\Graphisoft\Archicad 27\LP_XMLConverter.exe'
$gsm = (Resolve-Path -LiteralPath '.\dist\3Cycle 3.0 - v1.0.0.gsm').Path
if (-not (Test-Path -LiteralPath $converter -PathType Leaf)) { throw 'Check the converter path.' }
$target = Join-Path (Get-Location).Path ('build\extracted-' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
[void][System.IO.Directory]::CreateDirectory($target)
& $converter libpart2hsf $gsm $target
if ($LASTEXITCODE -ne 0) { throw "Converter exit code: $LASTEXITCODE" }
$files = @(Get-ChildItem -LiteralPath $target -Recurse -File -Filter 'libpartdata.xml')
if ($files.Count -ne 1) { throw 'Expected one extracted library part. Check the input GSM.' }
Write-Host "HSF folder: $($files[0].DirectoryName)"
```

Open the printed folder. Keep the XML files, `scripts` and `images` together. Edit the [original HSF source](../source/HSF/) to retain the editable SVG artwork. The converter may store compiled graphics in a different format.

## 5. Check the result in Archicad

1. In a fresh project, drag the new GSM into the 2D floor plan. Use only one copy of the object.
2. Check the illustrations and icons on all five settings pages.
3. Change M6 to M9 and compare the columns in plan and 3D.
4. Adjust the net height, floor finish and metal legs. Check the materials and cut fills in a section.
5. Check the object description and the **More About Building System** link.

[HSF file guide](GDL_ARCHITECTURE.md) · [Graphisoft HSF documentation](https://gdl.graphisoft.com/tips-and-tricks/hsf-source-format/) · [Graphisoft LP_XMLConverter documentation](https://gdl.graphisoft.com/tips-and-tricks/how-to-use-the-lp_xmlconverter-tool/)
