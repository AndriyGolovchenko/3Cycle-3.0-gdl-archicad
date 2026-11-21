# Installation — 3Cycle 3.0 for Archicad

This guide is for users who want to place the ready-to-use **`3Cycle 3.0 - v1.0.0.gsm`** in an Archicad project. No GDL programming or source conversion is necessary.

## Option A — Drag and drop (recommended)

1. Open the [Releases page](https://github.com/AndriyGolovchenko/3Cycle-3.0-gdl-archicad/releases).
2. Open **v1.0.0 — First Stable Release** and download **`3Cycle 3.0 - v1.0.0.gsm`** under **Assets**.
3. Open your project in **Archicad 27 or 28**, then open a **Floor Plan (2D)** window.
4. In Windows **File Explorer**, locate the downloaded `.gsm` file.
5. Drag the GSM file onto the Archicad Floor Plan window and place the object.
6. Select the placed object and open **Object Settings** to adjust its five interface pages.

This is a standard Graphisoft-supported workflow for GDL objects: https://help.graphisoft.com/AC/25/INT/_AC25_Help/030_Interaction/030_Interaction-101.htm

## Option B — Add to the Embedded Library

1. Open **File → Libraries and Objects → Library Manager** in Archicad.
2. Select **Embedded Library** and add/import the downloaded GSM file (menu wording varies slightly by Archicad version).
3. Confirm/reload the library as requested.
4. Use the **Object Tool** to select and place the 3Cycle 3.0 object.

## Which GitHub file should I download?

- **`.gsm` in Release Assets:** the working Archicad object; best for normal use.
- **`Source code (zip)` / `Code → Download ZIP`:** a repository snapshot for developers; it does **not** replace the instructions above.
- **`source/HSF/`:** editable GDL source, which requires Graphisoft's `LP_XMLConverter` to compile a new GSM.

All **25 UI images** are embedded in the ready-made GSM, so there is no need to add an external image folder. See [Build from source](BUILD_FROM_SOURCE.md) only if you plan to inspect or modify the GDL source.
