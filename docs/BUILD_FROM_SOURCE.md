# Build from Source — HSF ↔ GSM (Windows)

This guide explains how to **download the editable source**, **compile it into a GSM**, and **convert a GSM back to HSF**, using the official Graphisoft tool. No command-line experience is assumed.

## What are GSM and HSF?

- **GSM** (`.gsm`) is the ready-to-use compiled Archicad library part. Use it if you only want to place and configure the object.
- **HSF** (*Hierarchical Source Format*) is an editable source folder. In this repository, it is `source/HSF/`, containing `scripts/*.gdl`, XML metadata and parameters, and `images/`.
- **LP_XMLConverter.exe** is Graphisoft's utility for converting between the two formats. It is installed with Archicad on Windows and is used from PowerShell or Command Prompt.

HSF is documented by [Graphisoft](https://gdl.graphisoft.com/tips-and-tricks/hsf-source-format/).

## 1. Download the source code from GitHub

1. Open the repository home page: https://github.com/AndriyGolovchenko/3Cycle-3.0-gdl-archicad
2. Click the **Code** button, then **Download ZIP**.
3. In Windows **File Explorer**, find the downloaded ZIP, right-click and choose **Extract All**.
4. For the examples in this guide, place the extracted repository folder at:

   `C:\3Cycle\3Cycle-3.0-gdl-archicad-main\`

   Your directory should now contain:

   ```text
   C:\3Cycle\3Cycle-3.0-gdl-archicad-main\
   ├── README.md
   ├── docs\
   └── source\
       └── HSF\
           ├── libpartdata.xml
           ├── paramlist.xml
           ├── scripts\
           └── images\
   ```

**Note:** These paths are only examples. If you extract the repository elsewhere, adjust `$repo` in the commands below. The source folder must be the **HSF folder containing `libpartdata.xml`**, not its parent.

## 2. Open PowerShell

1. Press the **Windows key**, type **PowerShell**, and open **Windows PowerShell** (or **Terminal**, with the PowerShell tab).
2. A terminal window opens with a prompt such as `PS C:\Users\...>`.
3. **Paste the commands below into that PowerShell window**, then press **Enter**. Do not paste `New-Item` or other commands directly into the **Win + R** Run dialog.
4. You do not need to start PowerShell as Administrator for the example folders below.

## 3. Find LP_XMLConverter

For a standard installation of Archicad 27, the executable is typically located here:

`C:\Program Files\Graphisoft\Archicad 27\LP_XMLConverter.exe`

Other Archicad installations may use a different path. **If you use Archicad 28**, replace `Archicad 27` with `Archicad 28` in the example converter paths below. Confirm that the executable exists. This example is independent of any particular user's working directory.

## 4. Compile HSF → GSM

Copy this **entire PowerShell block**:

```powershell
# 1) Example locations: change these if you used different folders
$repo = "C:\3Cycle\3Cycle-3.0-gdl-archicad-main"
$converter = "C:\Program Files\Graphisoft\Archicad 27\LP_XMLConverter.exe"

# 2) Locate the complete HSF source
$hsf = Join-Path $repo "source\HSF"
if (-not (Test-Path -LiteralPath (Join-Path $hsf "libpartdata.xml"))) {
    throw "HSF source not found: $hsf"
}
if (-not (Test-Path -LiteralPath $converter)) {
    throw "LP_XMLConverter not found: $converter"
}

# 3) Create the destination folder
$buildDir = Join-Path $repo "build"
New-Item -ItemType Directory -Force -Path $buildDir | Out-Null
$output = Join-Path $buildDir "3Cycle 3.0 - v1.0.0.gsm"

# 4) Compile
& $converter hsf2libpart $hsf $output

# 5) Verify that the file actually exists
Write-Host "Exit code:" $LASTEXITCODE
Write-Host "GSM created:" (Test-Path -LiteralPath $output)
Write-Host "Output:" $output
```

A successful conversion should show **`GSM created: True`** and produce:

`C:\3Cycle\3Cycle-3.0-gdl-archicad-main\build\3Cycle 3.0 - v1.0.0.gsm`

The return code alone is not sufficient: **check that the GSM file exists**, then open or place it in Archicad and confirm the 2D/3D geometry, parameter settings, five UI pages, and embedded images work.

## 5. Convert GSM → HSF

To inspect or edit a compiled object, download the release GSM first. In this example, copy it to:

`C:\3Cycle\3Cycle 3.0 - v1.0.0.gsm`

Open PowerShell and run:

```powershell
$converter = "C:\Program Files\Graphisoft\Archicad 27\LP_XMLConverter.exe"
$gsm = "C:\3Cycle\3Cycle 3.0 - v1.0.0.gsm"
$destination = "C:\3Cycle\HSF-extracted"

New-Item -ItemType Directory -Force -Path $destination | Out-Null

if (-not (Test-Path -LiteralPath $gsm)) {
    throw "GSM file not found: $gsm"
}

& $converter libpart2hsf $gsm $destination

Write-Host "Exit code:" $LASTEXITCODE
Get-ChildItem -LiteralPath $destination -Filter "libpartdata.xml" -Recurse -File |
    Select-Object -ExpandProperty DirectoryName
```

The converter creates a **new subfolder named after the library part** inside `HSF-extracted`. That folder contains `libpartdata.xml`, `scripts/`, `images/`, and other XML files.

**Do not try to open or edit the compiled GSM as plain text.** Use the extracted HSF or Archicad's GDL editor.

## 6. Common issues

| Symptom | What to check |
|---|---|
| `New-Item` not recognised | You entered a command into **Win + R** rather than a PowerShell terminal |
| `HSF source not found` | Verify the actual extraction folder and find the directory containing `libpartdata.xml` |
| Converter not found | Check your Archicad installation folder for `LP_XMLConverter.exe` |
| `Exit code: 0` but no GSM | Also check `GSM created`; confirm the source HSF path and destination folder |
| Missing UI images | Compile the **whole** `source/HSF` folder, including `images/`, and test without external image libraries |
| New build behaves unexpectedly | Compare with the tested release GSM and review changes to parameters, UI image IDs, and metadata |

## 7. Developer notes

- Keep `scripts/`, `images/`, and the XML metadata together when rebuilding.
- The module's GUI uses **embedded image indices** recorded in `libpartdata.xml`; arbitrary renumbering may break image references.
- The 15 adapted Lucide icons are stored as SVG source files and compiled into display-ready image representations by `LP_XMLConverter`.
- Avoid changing the library part's **MainGUID** without a deliberate migration strategy.
- After editing any GDL/XML/image resource, rebuild and test in Archicad before treating the file as a new release.

Official reference: [Graphisoft — How to use LP_XMLConverter](https://gdl.graphisoft.com/tips-and-tricks/how-to-use-the-lp_xmlconverter-tool/).
