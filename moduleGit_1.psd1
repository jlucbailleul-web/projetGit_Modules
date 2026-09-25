##
# Manifeste de module pour le module Â«Â moduleGit_1Â Â»
#
# GÃ©nÃ©rÃ© parÂ : JLB
#
# GÃ©nÃ©rÃ© leÂ : 27-08-26
#

@{

# Module de script ou fichier de module binaire associÃ© Ã  ce manifeste
RootModule = 'moduleGit_1.psm1'

# NumÃ©ro de version de ce module.
ModuleVersion = '1.15.6'

# Ã‰ditions PS prises en charge
# CompatiblePSEditions = @()

# ID utilisÃ© pour identifier de maniÃ¨re unique ce module
GUID = '8dbe22a7-507a-46e7-bab0-ee004d153182'

# Auteur de ce module
Author = 'JLB'

# Company or vendor of this module
CompanyName = 'Unknown'

# DÃ©claration de copyright pour ce module
Copyright = '(c) 2026 JLB. Tous droits rÃ©servÃ©s.'

# Description de la fonctionnalitÃ© fournie par ce module
# Description = ''

# Version minimale du moteur Windows PowerShell requise par ce module
# PowerShellVersion = ''

# Nom de l'hÃ´te Windows PowerShell requis par ce module
# PowerShellHostName = ''

# Version minimale de l'hÃ´te Windows PowerShell requise par ce module
# PowerShellHostVersion = ''

# Version minimale du Microsoft .NET Framework requise par ce module. Cette configuration requise est valide uniquement pour PowerShell Desktop Edition.
# DotNetFrameworkVersion = ''

# Version minimale de lâ€™environnement CLR (Common Language Runtime) requise par ce module. Cette configuration requise est valide uniquement pour PowerShell Desktop Edition.
# CLRVersion = ''

# Architecture de processeur (None, X86, Amd64) requise par ce module
# ProcessorArchitecture = ''

# Modules qui doivent Ãªtre importÃ©s dans l'environnement global prÃ©alablement Ã  l'importation de ce module
# RequiredModules = @()

# Assemblys qui doivent Ãªtre chargÃ©s prÃ©alablement Ã  l'importation de ce module
# RequiredAssemblies = @()

# Fichiers de script (.ps1) exÃ©cutÃ©s dans lâ€™environnement de lâ€™appelant prÃ©alablement Ã  lâ€™importation de ce module
# ScriptsToProcess = @()

# Fichiers de types (.ps1xml) Ã  charger lors de l'importation de ce module
# TypesToProcess = @()

# Fichiers de format (.ps1xml) Ã  charger lors de l'importation de ce module
# FormatsToProcess = @()

# Modules Ã  importer en tant que modules imbriquÃ©s du module spÃ©cifiÃ© dans RootModule/ModuleToProcess
# NestedModules = @()

# Fonctions Ã  exporter Ã  partir de ce module. Pour de meilleures performances, nâ€™utilisez pas de caractÃ¨res gÃ©nÃ©riques et ne supprimez pas lâ€™entrÃ©e. Utilisez un tableau vide si vous nâ€™avez aucune fonction Ã  exporter.
FunctionsToExport = @(
    'Get-TestModule'
    'Get-TestVersion'
    'Get-DateActuelle' 
	'Update-ModuleVersion'
)
                   

# Applets de commande Ã  exporter Ã  partir de ce module. Pour de meilleures performances, nâ€™utilisez pas de caractÃ¨res gÃ©nÃ©riques et ne supprimez pas lâ€™entrÃ©e. Utilisez un tableau vide si vous nâ€™avez aucune applet de commande Ã  exporter.
CmdletsToExport = @()

# Variables Ã  exporter Ã  partir de ce module
VariablesToExport = '*'

# Alias Ã  exporter Ã  partir de ce module. Pour de meilleures performances, nâ€™utilisez pas de caractÃ¨res gÃ©nÃ©riques et ne supprimez pas lâ€™entrÃ©e. Utilisez un tableau vide si vous nâ€™avez aucun alias Ã  exporter.
AliasesToExport = @()

# Ressources DSC Ã  exporter depuis ce module
# DscResourcesToExport = @()

# Liste de tous les modules empaquetÃ©s avec ce module
# ModuleList = @()

# Liste de tous les fichiers empaquetÃ©s avec ce module
# FileList = @()

# DonnÃ©es privÃ©es Ã  transmettre au module spÃ©cifiÃ© dans RootModule/ModuleToProcess. Cela peut Ã©galement inclure une table de hachage PSData avec des mÃ©tadonnÃ©es de modules supplÃ©mentaires utilisÃ©es par PowerShell.
PrivateData = @{

    PSData = @{

        # Des balises ont Ã©tÃ© appliquÃ©es Ã  ce module. Elles facilitent la dÃ©couverte des modules dans les galeries en ligne.
        # Tags = @()

        # URL vers la licence de ce module.
        # LicenseUri = ''

        # URL vers le site web principal de ce projet.
        # ProjectUri = ''

        # URL vers une icÃ´ne reprÃ©sentant ce module.
        # IconUri = ''

        # PropriÃ©tÃ© ReleaseNotes de ce module
        # ReleaseNotes = ''

    } # Fin de la table PSData
} #Fin de la table PrivateData

} #Fin de Manifest

















