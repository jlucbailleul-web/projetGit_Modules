function Get-ModuleManifestInfo  {

     [cmdletbinding()]
     param (
         [Parameter(Mandatory = $true)]
         [string]$ManifestPath    
     )

    $Manifest  = Import-PowerShellDataFile -Path $ManifestPath



    if (-not $Manifest.ContainsKey('ModuleVersion')) {
        throw "La clé 'ModuleVersion' est absente du manifest :$ManifestPath"
    }
    
    if (-not $Manifest.ContainsKey('GUID')) {
        throw "La clé 'GUID' est absente du manifest :$ManifestPath"
    }

    if (-not $Manifest.ContainsKey('Copyright')) {
        throw "La clé 'Copyright' est absente du manifest :$ManifestPath"
    }

    
    [pscustomobject]@{
        ModuleVersion = [version]$Manifest['ModuleVersion']
        GUID          = [guid]$Manifest['GUID']
        Copyright     = [String]$Manifest['Copyright']
    }



} 