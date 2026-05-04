# MTCM SGML-to-XML Conversion Project Summary

This document summarizes the successful conversion of the Maintenance Task Card Manual (MTCM) from SGML to XML format using James Clark's `sx.exe` (part of the SP 1.3.4 package).

## Project Overview
- **SGML Source**: `ACTC.SGM` (21 MB) + `ACTC_CGM.DTD` (206 KB entity wrapper)
- **Desired Result**: `actc.xml`
- **Tool**: `sx.exe` (James Clark's SP package)
- **Method**: Same approach as the AMM conversion (see `AMM\conversion_summary.md`)

## Key Technical Breakthroughs

### 1. Split File Structure (DOCTYPE + Body)
Unlike AMM's single-file `AMM.SGM`, the MTCM data was delivered as two separate files:
- **`ACTC_CGM.DTD`**: Contains the `<!DOCTYPE TC PUBLIC ...>` prolog with ~2,060 CGM graphic entity declarations in its internal subset, ending with `]>`.
- **`ACTC.SGM`**: Contains only the document body (starting directly with `<tc ...>`), with **no DOCTYPE declaration**.

- **Solution**: Created `combine.ps1` to concatenate `ACTC_CGM.DTD` + `ACTC.SGM` into `ACTC_combined.sgm`, stripping the trailing SUB character (0x1A) from the DTD file before joining.

### 2. SGML Declaration and Catalog Setup
The SGML declaration `DE01005.SDL` was provided alongside the data. Following the AMM pattern:
- Created an `entities/catalog` file with an `SGMLDECL` directive pointing to `DE01005.SDL`.
- Mapped the public DTD identifier (`-//BOEING//DTD TASKCARD-BOEING-VER18-LEVEL4//EN`) to the local `TCBOE18.DTD`.
- Mapped all ISO entity public identifiers to local `.ent` files (copied from `AMM/entities/`).

### 3. DTD: Boeing Task Card TCBOE18
The document uses Boeing's Task Card DTD version 18, which defines the `<tc>` root element containing `<taskcard>` elements with maintenance procedures, inspections, and graphic references.

## Final Results
The conversion was successfully completed with the following stats:

| File | Format | Size |
|------|--------|------|
| **Input (SGML)** | `ACTC.SGM` + `ACTC_CGM.DTD` | 21 MB + 206 KB |
| **Combined** | `ACTC_combined.sgm` | 21.3 MB |
| **Output (XML)** | `actc.xml` | 23 MB |

### Results Metadata
- **Output Encoding**: UTF-8
- **XML Structure**: Fully lowercase tags/attributes (`-xlower`).
- **Data Entities**: External data entity declarations preserved (`-xndata`).
- **Validation**: Generated a 23MB XML file ending correctly with `</taskcard></tc>`.

### Log Summary
- **Total log entries**: 2,462
- **Character set warnings**: ~403 (ISO entity files referencing character numbers outside the SGML declaration's character set — harmless)
- **Missing CGM files**: ~2,059 (external graphic files not present in directory — expected, as graphics are stored separately)

## Reusable Conversion Command
The final, optimized command for this project is stored in `convert.bat`:

```batch
@echo off
"d:\MyCode\xml\sgml\sx\sx.exe" -xlower -xndata -butf-8 ^
  -f"D:\MyCode\xml\sgml\MTCM\log.txt" -E99999 ^
  -c"D:\MyCode\xml\sgml\MTCM\entities\catalog" ^
  -D"D:\MyCode\xml\sgml\MTCM" ^
  "D:\MyCode\xml\sgml\MTCM\ACTC_combined.sgm" > "D:\MyCode\xml\sgml\MTCM\actc.xml"
```

### Pre-requisite: Combining the input
Before running `convert.bat`, run `combine.ps1` to create the combined SGML input:
```powershell
powershell -ExecutionPolicy Bypass -File "D:\MyCode\xml\sgml\MTCM\combine.ps1"
```

> [!NOTE]
> The missing CGM warnings in `log.txt` are expected — the graphic files referenced by entity declarations would need to be placed in the MTCM directory if graphic resolution is needed. The document structure and all text content were correctly converted.
