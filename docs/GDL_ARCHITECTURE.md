# How the 3Cycle object works

Archicad runs five GDL (Geometric Description Language) scripts to draw and configure one module. The editable [HSF folder](../source/HSF/) keeps the scripts, parameter definitions and graphics together.

## From a setting to the model

Choosing **M9** on the **Module Type** page sets `moduleLength` to 8.99 m. At that length, the 3D script adds a pair of intermediate columns. The 2D script draws them when column visibility is enabled. Both scripts use the same threshold.

| Module | M3 | M4.5 | M6 | M7.5 | M9 | M10.5 | M12 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Nominal length (m) | 3 | 4.5 | 6 | 7.5 | 9 | 10.5 | 12 |
| `moduleLength` (m) | 2.99 | 4.49 | 5.99 | 7.49 | 8.99 | 10.49 | 11.99 |

The nominal width is 3 m. The width parameter `A` is 2.99 m. The default module is **M6** with a **3.00 m** net height.

## Settings and parameters

| Page | How it works |
| --- | --- |
| Module Type | `moduleLength` selects one of seven lengths and its illustration. |
| Module Settings | `netHeight1` accepts 2.70–3.50 m. `showFinish` controls the floor finish and `finishHeight` accepts 5–400 mm. Enabling `showOptLowPart` reveals the metal legs option. The minimum leg height is 200 mm. |
| 2D Representation | Columns and the module boundary have independent visibility, pens, line types and fills. |
| 3D Representation and Sections | Slabs, columns, beams, joists, floor finish and legs have separate material, surface and cut fill controls. |
| Properties and Description | The user can edit the serial number, manufacturer, production year and notes. The read-only **Weight (ton)** value comes from a lookup by module length. It does not account for individual material choices. |

## Source files

| File | Purpose |
| --- | --- |
| [`scripts/1d.gdl`](../source/HSF/scripts/1d.gdl) | Master script. Defines shared dimensions, joist spacing calculations and cut fill constants. |
| [`scripts/vl.gdl`](../source/HSF/scripts/vl.gdl) | Parameter script. Sets allowed values, visibility, locks and derived properties. |
| [`scripts/ui.gdl`](../source/HSF/scripts/ui.gdl) | Interface script. Builds the five pages, selects images and links to the building system. |
| [`scripts/2d.gdl`](../source/HSF/scripts/2d.gdl) | Draws the plan symbol and hotspots. |
| [`scripts/3d.gdl`](../source/HSF/scripts/3d.gdl) | Generates the timber frame, slabs, optional components and 3D hotspots. |
| [`paramlist.xml`](../source/HSF/paramlist.xml) | Parameter names, data types, labels and default values. |
| [`libpartdata.xml`](../source/HSF/libpartdata.xml) | Library part identity, script sections and image IDs. |
| [`libpartdocs.xml`](../source/HSF/libpartdocs.xml) | Author, description, keywords and licence metadata. |
| [`ancestry.xml`](../source/HSF/ancestry.xml) and [`calledmacros.xml`](../source/HSF/calledmacros.xml) | Subtype hierarchy and declared macro dependencies. |

## Embedded graphics

The [images folder](../source/HSF/images/) contains 25 interface graphics and a separate object preview.

| XML element | ID | Use |
| --- | ---: | --- |
| `Picture` | 0 | Object preview in Archicad |
| `GDLPict` | 1–7 | Seven PNG illustrations for the module lengths |
| `GDLPict` | 8–10 | Three PNG views of the lower assembly and legs |
| `GDLPict` | 11–15 | Five adapted Lucide SVG icons for the page tabs |
| `GDLPict` | 16–25 | Ten adapted Lucide SVG icons for settings rows |

Keep the numeric references in `ui.gdl` aligned with the `SubIdent` values in `libpartdata.xml`. Preserve the `MainGUID` when updating the same library part.

[Build or extract the object](BUILD_FROM_SOURCE.md) · [Credits and licences](../NOTICE.md) · [Project overview](../README.md)
