# 3Cycle 3.0 — GDL Object for Archicad

<img src="source/HSF/images/Picture_0.png" width="96" align="right" alt="Axonometric view of the 3Cycle M6 timber module">

**v1.0.0 · First Stable Release · Tested in Archicad 27 and 28**

[![Zenodo DOI for all versions](https://zenodo.org/badge/DOI/10.5281/zenodo.25768052.svg)](https://doi.org/10.5281/zenodo.25768052)

Use this object to model a timber module from the [3Cycle 3.0 building system](https://3cycle.xyz/en) in Archicad. Choose a module length, set the net height, adjust the floor finish and add optional metal legs. The floor plan and 3D model use the same parameters.

## Download and place the object

1. Open the [Archicad package](dist/3Cycle-3.0-Archicad-v1.0.0.zip), click **Download raw file** and extract the ZIP. You can also [download just the GSM](dist/3Cycle%203.0%20-%20v1.0.0.gsm) using the same button.
2. Drag `3Cycle 3.0 - v1.0.0.gsm` from File Explorer into an Archicad **Floor Plan (2D)** window.
3. Select the object and open **Object Settings**. Start with **Module Type**, then adjust **Module Settings**.

The GSM contains all 10 interface illustrations and 15 icons. No separate image library or conversion step is needed. See the [installation guide](docs/INSTALLATION.md) for the Library Manager option.

## What you can configure

| Archicad settings page | Controls |
| --- | --- |
| Module Type | Seven nominal lengths from M3 to M12, in 1.5 m increments |
| Module Settings | Net height (2.70–3.50 m), floor finish and thickness, lower floor assembly and metal legs |
| 2D Representation | Column and boundary visibility, line types, pens and fills |
| 3D Representation and Sections | Building materials, surface overrides and cut fill pens for six component groups |
| Properties and Description | Nominal weight, serial number, manufacturer, production year and notes |

For example, start with **M6**, set **Net Height** to **3.00 m** and enable **Floor Finish**. Switch to **M9** to see the extra pair of columns in plan and 3D.

The object was developed in Archicad 27 and tested in **Archicad 27 and 28**. Compatibility with other versions has not been verified.

## Work with the source

[`source/HSF/`](source/HSF/) contains the editable **Hierarchical Source Format (HSF)** files. Graphisoft’s converter assembles the GDL scripts, XML definitions and images into a single GSM library part.

- [Download the source and convert between HSF and GSM on Windows](docs/BUILD_FROM_SOURCE.md)
- [Explore the scripts, dimensions and image references](docs/GDL_ARCHITECTURE.md)
- [Read the v1.0.0 release notes](docs/RELEASE_NOTES.md) · [Changelog](CHANGELOG.md) · [Graphisoft GDL Reference Guide](https://gdl.graphisoft.com/reference-guide/)

## Author and commissioning institution

**Andriy Golovchenko** · [AGStudios](https://www.agstudios.archi/) · [office@agstudios.archi](mailto:office@agstudios.archi)

The **Estonian Academy of Arts (EKA)** commissioned the development of the 3Cycle 3.0 GDL component library.

## Citation and licences

If you used **v1.0.0**, cite the archived release on Zenodo.

> Golovchenko, A. (2026). *3Cycle 3.0 — GDL Object for Archicad* (Version 1.0.0) [Computer software]. Zenodo. <https://doi.org/10.5281/zenodo.25768053>

Choose **Cite this repository** on GitHub for APA or BibTeX, or see [CITATION.cff](CITATION.cff). For the project as a whole, use the [DOI for all versions](https://doi.org/10.5281/zenodo.25768052).

- The GDL code, project-specific HSF definitions and build script use the [MIT License](LICENSE). Copyright (c) 2026 Estonian Academy of Arts.
- The original illustrations, preview and project documentation use [CC BY 4.0](LICENSES/CC-BY-4.0.txt).
- The 15 adapted Lucide icons retain the [Lucide ISC and applicable Feather MIT notices](LICENSES/Lucide-LICENSE.txt).

See [credits and licences](NOTICE.md) for an example attribution and the terms for each component inside the GSM.
