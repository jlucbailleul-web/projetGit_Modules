

Function Update-ModuleVersion {

    Param(
          [ValidateSet('Major','Minor','Patch')]
          [string]$Type = 'Minor',
        
          [switch]$Preview
    )

	
	$manifestPath = Join-Path $PSScriptRoot '..\moduleGit_1.psd1'

    $manifest = Get-Content $manifestPath -Raw

    $currentVersion = [version](
        [regex]::Match(
            $manifest,
            "ModuleVersion\s*=\s*'([^']+)'"
        ).Groups[1].Value
    )

    Switch ($Type) { 

        'Major' {
            $newVersion = [version]::new(
            $currentVersion.Major + 1,
            0,
            0
            )
                  
        }
        'Minor' {
            $newVersion = [version]::new(
            $currentVersion.Major,
            $currentVersion.Minor + 1,
            0
            )
                  
        }

        'Patch' {
            $newVersion = [version]::new(
            $currentVersion.Major,
            $currentVersion.Minor,
            $currentVersion.Build + 1
            )
                  
        }
    }

    if ($Preview) {
        Write-Host "Version actuelle : $currentVersion"
        Write-Host "Prochaine version : $newVersion"
        return
    }
    
    do {
    $answer = Read-Host "Confirmer la mise à jour ? (O/N)"
    $answer = $answer.ToUpper()
    }
    While ($answer -notin @('O', 'N'))
    
    if ($answer -eq 'O') {
        $manifest = $manifest -replace `
        "ModuleVersion\s*=\s*'[^']+'", `
        "ModuleVersion = '$newVersion'"

        Set-Content -Path $manifestPath -Value $manifest -Encoding UTF8
        Write-Host "Version mise à jour : $currentVersion -> $newVersion" -ForegroundColor Green
        }
        else {
             Write-Host "Aucune modification effectuée." -ForegroundColor Yellow    }

    
   #$manifest = $manifest -replace 
   #"ModuleVersion\s*=\s*'[^']+'", `
   #"ModuleVersion = '$newVersion'"

   #Set-Content -Path $manifestPath -Value $manifest -Encoding UTF8

   
}



