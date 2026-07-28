$map = @{
    "ara" = "Arabic"
    "cze" = "Czech"
    "dan" = "Danish"
    "dut" = "Dutch"
    "nl" = "Dutch"
    "fin" = "Finnish"
    "fre" = "French"
    "fr" = "French"
    "ger" = "German"
    "de"= "German"
    "ita" = "Italian"
    "it" = "Italian"
    "ja" = "Japanese"
    "jpn" = "Japanese"
    "ko" = "Korean"
    "kor" = "Korean"
    "nnb" = "Norwegian"
    "pol" = "Polish"
    "pl" = "Polish"
    "pt-BR" = "Brazilian_Portuguese"
    "por-BR" = "Brazilian_Portuguese"
    "por-PT" = "Portuguese"
    "rus" = "Russian"
    "ru" = "Russian"
    "spa-ES" = "Spanish"
    "spa-MX" = "LatAm"
    "sv" = "Swedish"
    "swe" = "Swedish"
    "tha" = "Thai"
    "tur" = "Turkish"
    "ukr" = "Ukrainian"
    "zho-CN" = "Simplified_Chinese"
    "zho-TW" = "Traditional_Chinese"
}

$renamed = 0

Get-ChildItem -File | ForEach-Object {

    foreach ($code in $map.Keys) {

        if ($_.BaseName -match "[-_]$code$") {

            $newName = $_.Name -replace "[-_]$code(\.[^.]+)$", "_$($map[$code])`$1"

            Rename-Item -LiteralPath $_.FullName -NewName $newName

            Write-Host "$($_.Name) -> $newName"

            $renamed++
            break
        }
    }
}

Write-Host ""
Write-Host "$renamed file(s) have been given their true name."
Write-Host ""
Write-Host "`"For magic consists in this, the true naming of a thing.`" --A Wizard of Earthsea" -ForegroundColor Cyan
Write-Host ""
Pause