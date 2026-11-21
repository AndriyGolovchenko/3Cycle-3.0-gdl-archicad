# GDL / HSF Architecture

The 3Cycle 3.0 Archicad object is developed in Graphisoft's **GDL** (*Geometric Description Language*). Its editable source is kept in **Hierarchical Source Format (HSF)** under `source/HSF/`.

## Main source files

| File | Role |
|---|---|
| `scripts/1d.gdl` | **Master Script:** shared dimensions, structural-component constants, and calculations used by other scripts |
| `scripts/2d.gdl` | **2D Script:** floor-plan geometry and symbolic representation |
| `scripts/3d.gdl` | **3D Script:** parametric 3D model geometry |
| `scripts/vl.gdl` | **Parameter Script:** valid parameter values, visibility/locking rules, and derived parameter updates |
| `scripts/ui.gdl` | **User Interface Script:** five configuration pages, inputs, buttons, text and embedded UI graphics |
| `paramlist.xml` | Parameter names, data types, descriptions, flags, and default values |
| `libpartdata.xml` | Library-part identity (including the MainGUID), section references, and embedded image IDs |
| `libpartdocs.xml` | Author, copyright/licence metadata, and keywords |
| `ancestry.xml` | Library-part subtype hierarchy |
| `calledmacros.xml` | Declared macro dependencies |

## User-interface structure

The object presents five UI pages:

1. **Module Type** — choose a nominal module length: M3, M4.5, M6, M7.5, M9, M10.5, or M12.
2. **Module Settings** — configure height and optional lower elements, metal supports, and finish.
3. **2D Representation** — edit display and drawing-related settings.
4. **3D Representation** — edit materials/surfaces and display settings.
5. **Properties and Description** — inspect object-related properties.

The `Cost (EUR)` field is intentionally hidden in the standard UI and parameter list. Its underlying parameter and calculations remain in the source.

## Embedded UI assets

`source/HSF/images/` contains:

- **10 original PNG illustrations** (seven module-type visuals and three module-setting visuals).
- **15 adapted Lucide SVG icons**, used for page navigation and parameter rows.
- **`Picture_0.png`**, the object preview.

Their GDL picture IDs are registered in `libpartdata.xml` (1–25). The compiled GSM packages the resources needed by its UI without requiring an external image library.

## Editing and rebuilding

Edit the HSF source with a text editor, keep the source tree intact, then use Graphisoft's `LP_XMLConverter` to build a new GSM. See [Build from Source](BUILD_FROM_SOURCE.md) for a Windows PowerShell walkthrough.

Changes to parameters, image IDs, GUIDs or geometry should be tested in Archicad before a release is tagged.
