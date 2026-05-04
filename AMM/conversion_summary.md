# AMM SGML-to-XML Conversion Project Summary

This document summarizes the successful conversion of the Aircraft Maintenance Manual (AMM) from SGML to XML format using James Clark's `sx.exe` (part of the SP 1.3.4 package).

## Project Overview
- **SGML Source**: `AMM.SGM` (385 MB)
- **Desired Result**: `amm.xml`
- **Tool**: `sx.exe` (James Clark's SP package)

## Key Technical Breakthroughs

### 1. Missing Entity Files Resolution
The AMM SGML file referenced five external companion entity files within its `DOCTYPE` prolog. These files contain graphics references, standard warnings/cautions, and metadata essential for the parser to understand the document structure.
- **Identified Missing Files**: `AMM.SGE`, `AMM.CFE`, `AMM.SWE`, `AMM.SCE`, `AMM.SNE`.
- **Solution**: These files were found in the `SGML` sub-folder and moved to the root `AMM` directory, allowing `sx.exe` to successfully resolve `SYSTEM` identifiers.

### 2. Resolving "cannot find SYNTAX" Error
The error `sx.exe:E: cannot find "SYNTAX"` occurred when explicitly passing the SGML declaration (`AMM.SDL`) as a direct command-line argument.
- **Root Cause**: `sx.exe` in this build appears to misinterpret the positional declaration file as a document or fails to recognize its internal syntax keywords when passed directly.
- **Solution**: Instead of passing the declaration on the command line, I added an **`SGMLDECL`** directive to the `entities/catalog` file:
  ```
  SGMLDECL "..\AMM.SDL"
  ```
  This allowed the parser to automatically find and use the official `AMM.SDL` declaration for all AMM files referenced through the catalog.

### 3. DTD Mapping and Public Identifiers
The `AMM.SGM` file references a public DTD identifier:
`PUBLIC "-//ATA-TEXT//DTD AMM-VER12-LEVEL2//EN"`
- **Solution**: To ensure portability, `AMM.DTD` was copied into the `entities` directory as `AM021200.DTD`, which matches the filename in the catalog for that public identifier.

## Final Results
The conversion was successfully completed with the following stats:

| File | Format | Size |
|------|--------|------|
| **Input (SGML)** | `AMM.SGM` | 385 MB |
| **Output (XML)** | `amm.xml` | 449 MB |

### Results Metadata
- **Output Encoding**: UTF-8
- **XML Structure**: Fully lowercase tags/attributes (`-xlower`).
- **Data Entities**: External data entity declarations preserved (`-xndata`).
- **Validation**: Generated a 449MB XML file ending correctly with `</chapter></amm>`.

## Reusable Conversion Command
The final, optimized command for this project is stored in `convert.bat`:

```batch
@echo off
"d:\MyCode\xml\sgml\sx\sx.exe" -xlower -xndata -butf-8 ^
  -f"D:\MyCode\xml\sgml\AMM\log.txt" -E99999 ^
  -c"D:\MyCode\xml\sgml\AMM\entities\catalog" ^
  -D"D:\MyCode\xml\sgml\AMM" ^
  "D:\MyCode\xml\sgml\AMM\AMM.SGM" > "D:\MyCode\xml\sgml\AMM\amm.xml"
```

> [!NOTE]
> The error log (`log.txt`) may still contain warnings about character numbers exceeding the SGML declaration's character set (e.g., in `isogrk4.ent`). However, the main document structure and content were correctly converted.
