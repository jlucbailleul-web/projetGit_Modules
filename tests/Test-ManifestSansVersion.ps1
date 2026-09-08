$manifestTestPath = Join-Path $PSScriptRoot '..\manifest-test.psd1'

#Write-Host "Répertoire du script : $PSScriptRoot"

Write-Host "Manifeste de test : $manifestTestPath" -ForegroundColor Blue
Write-Host "PSScriptRoot = $PSScriptRoot" -ForegroundColor Blue
Write-Host "ManifestPath = $manifestTestPath"  -ForegroundColor Blue
Write-Host "Existe ?     = $(Test-Path $manifestTestPath)"

Update-ModuleVersion -ManifestPath $manifestTestPath -Type Patch 





