@echo off
"d:\MyCode\xml\sgml\sx\sx.exe" -xlower -xndata -butf-8 ^
  -f"D:\MyCode\xml\sgml\MTCM\log.txt" -E99999 ^
  -c"D:\MyCode\xml\sgml\MTCM\entities\catalog" ^
  -D"D:\MyCode\xml\sgml\MTCM" ^
  "D:\MyCode\xml\sgml\MTCM\ACTC_combined.sgm" > "D:\MyCode\xml\sgml\MTCM\actc.xml"
