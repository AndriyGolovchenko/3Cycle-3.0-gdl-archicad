# Install 3Cycle 3.0 in Archicad

The object has been tested in **Archicad 27 and 28**. To place it, you only need `3Cycle 3.0 - v1.0.0.gsm`.

## Get the file

- **Archicad package** — Open [3Cycle-3.0-Archicad-v1.0.0.zip](../dist/3Cycle-3.0-Archicad-v1.0.0.zip) and click **Download raw file**. In Windows File Explorer, right-click the ZIP and select **Extract All**. The folder includes the GSM and licence notices.
- **GSM only** — Open [3Cycle 3.0 - v1.0.0.gsm](../dist/3Cycle%203.0%20-%20v1.0.0.gsm) and click **Download raw file**.
- **Full repository** — If you chose **Code → Download ZIP**, extract the archive and open `dist` to find the same GSM. The [source guide](BUILD_FROM_SOURCE.md) explains the other files.

## Drag and drop

1. Open a project and switch to a **Floor Plan (2D)** window in Archicad.
2. Drag the extracted `.gsm` file from File Explorer onto the floor plan and place the module.
3. Select it and open **Object Settings**. Choose **Module Type** to change the length.
4. Under **Module Settings**, adjust **Net Height** and **Floor Finish**. Enable **Bottom of the module** to reveal **Metal Legs**.
5. Switch to 3D to inspect the result.

The illustrations and icons are embedded. You can move the GSM without copying the source image folder.

## Use Library Manager instead

1. Open **File → Libraries and Objects → Library Manager**.
2. Select **Embedded Library** and use **Add** to select the extracted GSM.
3. Confirm the changes and reload the libraries if prompted.
4. Choose the **Object Tool**, search for `3Cycle` in **Object Settings** and place the module.

If the object appears twice, check whether the project already contains a copy. Use one installation method per project.

[Graphisoft’s drag-and-drop guide](https://help.graphisoft.com/AC/27/INT/_AC27_Help/030_Interaction/030_Interaction-97.htm) · [Credits and licences](../NOTICE.md) · [Project overview](../README.md)
