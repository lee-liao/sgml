# Combine ACTC_CGM.DTD (DOCTYPE prolog) + ACTC.SGM (document body) into ACTC_combined.sgm
# The DTD file ends with ]> followed by a SUB (0x1A) char that must be stripped

$dtdBytes = [System.IO.File]::ReadAllBytes("D:\MyCode\xml\sgml\MTCM\ACTC_CGM.DTD")

# Find the end - strip trailing 0x1A (SUB) and any trailing whitespace
$endIdx = $dtdBytes.Length - 1
while ($endIdx -ge 0 -and ($dtdBytes[$endIdx] -eq 0x1A -or $dtdBytes[$endIdx] -eq 0x0D -or $dtdBytes[$endIdx] -eq 0x0A)) {
    $endIdx--
}

$outFile = "D:\MyCode\xml\sgml\MTCM\ACTC_combined.sgm"
$outStream = [System.IO.FileStream]::new($outFile, [System.IO.FileMode]::Create)

# Write DOCTYPE prolog (without trailing SUB)
$outStream.Write($dtdBytes, 0, $endIdx + 1)

# Write a newline separator
$nl = [System.Text.Encoding]::ASCII.GetBytes("`r`n")
$outStream.Write($nl, 0, $nl.Length)

# Write the document body
$sgmBytes = [System.IO.File]::ReadAllBytes("D:\MyCode\xml\sgml\MTCM\ACTC.SGM")
$outStream.Write($sgmBytes, 0, $sgmBytes.Length)

$outStream.Close()

Write-Host "Combined file created: $outFile"
Write-Host "Size: $((Get-Item $outFile).Length) bytes"
