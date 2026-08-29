

#Chargement des fonctions privées

Get-ChildItem "$PSScriptRoot\Private\*.ps1" |
    ForEach-Object {
       . $_.FullName
    }

#Chargement des fonctions publiques
    
Get-ChildItem "$PSScriptRoot\Public\*.ps1" |
    ForEach-Object {
       . $_.FullName
    }  

    

