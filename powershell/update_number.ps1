# powershell -ExecutionPolicy Bypass -File .\update_number.ps1 
$dir = "c:\Users\CzempikG\GitLab\Eudora7.2\Eudora71\Eudora"
foreach ($f in "summary.cpp","TocFrame.h","TocFrame.cpp","msgdoc.h","msgdoc.cpp") {
    $p = Join-Path $dir $f
    ((Get-Content $p -Raw) -replace 'E-240','E-249' -replace 'E240','E249') |
        Set-Content $p -NoNewline -Encoding Default
}