Import-Module .\moduleGit_1.psm1 -Force
Write-Host "[VIGIE POWERSHELL] En attente d'ordres depuis le DSKY (Ctrl+C pour quitter)..." -ForegroundColor Green

while ($true) {
    if (Test-Path ".\trigger_patch.txt") {
        Remove-Item ".\trigger_patch.txt" -Force
        "O" | Update-ModuleVersion -ManifestPath ".\moduleGit_1-test.psd1" -Type Patch
        Write-Host "[OK] Version incrementee automatiquement suite a VERB 38 NOUN 99 !" -ForegroundColor Cyan
    }
    Start-Sleep -Milliseconds 300
}