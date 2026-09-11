

Function Update-ModuleVersion {

    Param(
          [ValidateSet('Major','Minor','Patch')]
          [string]$Type = 'Minor',
          [string]$ManifestPath = (Join-Path $PSScriptRoot '..\moduleGit_1.psd1'),
          [switch]$Preview
    )

	

    try {
      
      $Manifest = Get-Content $ManifestPath -Raw  -ErrorAction Stop
      
      $match = [regex]::Match(
      $Manifest,
      "ModuleVersion\s*=\s*'([^']+)'"
      )
 
      if (-not $match.Success) {
         throw "Impossible de trouver ModuleVersion dans le manifeste."
      } 

      $currentVersion = [version]$match.Groups[1].Value

   }
   Catch {
        Write-Host "Erreur : $($_.Exception.Message)" -ForegroundColor Red
        return
   }
   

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
        $Manifest = $Manifest -replace `
        "ModuleVersion\s*=\s*'[^']+'", `
        "ModuleVersion = '$newVersion'"

        Set-Content -Path $ManifestPath -Value $Manifest -Encoding UTF8
        Write-Host "Version mise à jour : $currentVersion -> $newVersion" -ForegroundColor Green
        }
        else {
             Write-Host "Aucune modification effectuée." -ForegroundColor Yellow    
        }
}



