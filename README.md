# 3Cycle 3.0 — GDL Object for Archicad

**Version:** v1.0.0 · **Release:** First Stable Release · **Tested in:** Archicad 27

A configurable GDL library object for the [3Cycle 3.0 timber building system](https://3cycle.xyz/en), developed for Graphisoft Archicad.

The object provides seven nominal module lengths (M3, M4.5, M6, M7.5, M9, M10.5, and M12), configurable module settings, and dedicated 2D and 3D representation controls.

## Download and quick installation

**For Archicad users, download the ready-to-use `3Cycle 3.0 - v1.0.0.gsm` from [GitHub Releases](https://github.com/AndriyGolovchenko/3Cycle-3.0-gdl-archicad/releases).** Once the first release is published, the GSM will appear in the release's **Assets** section.

1. Download the **GSM file** (not the automatically generated “Source code (zip)” archive).
2. Open an Archicad project and switch to a **Floor Plan (2D) window**.
3. Drag `3Cycle 3.0 - v1.0.0.gsm` from File Explorer directly into the Floor Plan.
4. Select the object and open its settings to configure the module.

The GSM contains **10 original 3Cycle interface illustrations and 15 adapted Lucide icons**, all embedded. No additional PNG/SVG folder needs to be loaded to display the object's interface.

For a Library Manager-based installation, see [Installation](docs/INSTALLATION.md).

## Features

- Seven module lengths, from nominal **3 × 3 m** to **3 × 12 m**
- Parameter-based module height and optional floor-finish and lower-support components
- Dedicated pages for **Module Type**, **Module Settings**, **2D Representation**, **3D Representation**, and **Properties and Description**
- Self-contained graphical user interface, with embedded images and icons
- Editable GDL source in Hierarchical Source Format (HSF)

## Source code and development

The **`source/HSF/`** directory contains the complete editable HSF representation of the GDL object: scripts, parameter definitions, metadata, and embedded image resources.

- [Build from Source: HSF ↔ GSM (Windows/PowerShell)](docs/BUILD_FROM_SOURCE.md)
- [GDL architecture and file structure](docs/GDL_ARCHITECTURE.md)
- [Graphisoft GDL Reference Guide](https://gdl.graphisoft.com/reference-guide/)

**To download the source:** open the repository, choose **Code → Download ZIP**, extract the ZIP, and open `source/HSF/`. The source ZIP is intended for development; ordinary users should download the ready-made GSM from Releases.

## Compatibility

Developed and tested in **Archicad 27**. Compatibility with newer Archicad versions should be checked in the target version.

## Author and institutional acknowledgement

**Author and developer:** Andriy Golovchenko · [AGStudios](https://www.agstudios.archi/)

The development of the **3Cycle 3.0 GDL component library** was commissioned by the **Estonian Academy of Arts (EKA)**.

## Licence and third-party assets

The current object's internal metadata identifies **CC BY 4.0**. The final repository-wide licensing arrangement for the GDL source, compiled object, and original illustrations is being reviewed before public publication.

The adapted interface icons are based on [Lucide](https://lucide.dev/) (ISC licence; relevant Feather-derived components retain their MIT notice). Their licence notices are included in `LICENSES/`.

## Contact

[office@agstudios.archi](mailto:office@agstudios.archi) · [agstudios.archi](https://www.agstudios.archi/) · [3cycle.xyz/en](https://3cycle.xyz/en)
