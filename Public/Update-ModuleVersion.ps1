

Function Update-ModuleVersion {
	
	 $manifestPath = Join-Path $PSScriptRoot '..\moduleGit_1.psd1'

    $manifest = Get-Content $manifestPath -Raw

    $currentVersion = [version](
        [regex]::Match(
            $manifest,
            "ModuleVersion\s*=\s*'([^']+)'"
        ).Groups[1].Value
    )

    $newVersion = [version]::new(
        $currentVersion.Major,
        $currentVersion.Minor + 1
    )

    $manifest = $manifest -replace `
        "ModuleVersion\s*=\s*'[^']+'", `
        "ModuleVersion = '$newVersion'"

    Set-Content -Path $manifestPath -Value $manifest -Encoding UTF8

    Write-Host "Version mise à jour : $currentVersion -> $newVersion"
}



