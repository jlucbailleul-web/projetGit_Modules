Laboratoire PowerShell + VS Code + Git
1. Objectif

Ce laboratoire sert à apprendre et expérimenter progressivement :

PowerShell 5.1
les modules PowerShell
VS Code
Git
le versionnement d'un module
l'automatisation avec PowerShell

Le principe est de comprendre ce que font les outils, et pas seulement de mémoriser les commandes.

2. Structure actuelle du projet
projetGit_Modules
│
├── moduleGit_1.psd1
├── moduleGit_1.psm1
│
├── Public
│   ├── Get-TestModule.ps1
│   ├── Get-TestVersion.ps1
│   └── Update-ModuleVersion.ps1
│
├── Private
│
├── Documentation
│   └── LABORATOIRE.md
│
└── .git

3. Repères du laboratoire
[01] PowerShell 5.1 + VS Code

Terminal utilisé :

Windows PowerShell 5.1 x64

Vérification :

$PSVersionTable.PSVersion
[02] Structure d'un module PowerShell

Le module ModuleGit_1 utilise :

Public pour les fonctions destinées à être exportées.
Private pour les fonctions internes.
.psm1 comme module principal.
.psd1 comme manifeste du module.

Le manifeste contient notamment :

FunctionsToExport = @(
    'Get-TestModule'
    'Get-TestVersion'
    'Get-DateActuelle'
    'Update-ModuleVersion'
)

[03] Git : cycle de base

Commandes étudiées :

git status
git diff
git add .
git diff --cached
git commit -m "message"
git log --oneline --decorate --graph --all

Modèle mental :

Working Tree
     │
   git add
     ▼
Staging Area
     │
 git commit
     ▼
Repository
[04] Branches Git

Branches utilisées :

master
Main

HEAD indique le commit actuellement utilisé par la branche courante.

Exemple :

* 28e4b96 (HEAD -> Main)

[05] Encodage

Le manifeste a initialement été enregistré en UTF-16 LE avec BOM :

FF FE

Il a ensuite été normalisé en UTF-8 avec BOM :

EF BB BF

Vérification :

Format-Hex .\moduleGit_1.psd1 | Select-Object -First 2

Cette normalisation a permis à Git de traiter le manifeste comme un fichier texte et de produire des diffs ligne par ligne.

symptôme
  ↓
vérification OutputEncoding
  ↓
lecture des octets
  ↓
195 160 / 195 169
  ↓
preuve de l'UTF-8
  ↓
absence du BOM
  ↓
sauvegarde UTF-8 with BOM
  ↓
nouveau test
  ↓
problème résolu

[06] Disque et mémoire PowerShell

Un fichier du module existe sur le disque, mais le module chargé possède une représentation en mémoire dans la session PowerShell.

Chargement :

Import-Module .\moduleGit_1.psd1

Rechargement explicite :

Remove-Module ModuleGit_1
Import-Module .\moduleGit_1.psd1

Informations sur le module chargé :

Get-Module ModuleGit_1

Version :

(Get-Module ModuleGit_1).Version

Principe :

Disque
moduleGit_1.psd1
      │
      │ Import-Module
      ▼
Mémoire
ModuleGit_1

Une modification du fichier sur disque ne modifie pas automatiquement l'instance déjà chargée en mémoire.
[07] Scope / portée des variables

La portée répond à la question :

Où une variable existe-t-elle et où est-elle visible ?

Exemple :

function Test-Scope {
    $interne = "Je suis dans la fonction"
    Write-Host $interne
}

Test-Scope

$interne est locale à la fonction.

À ne pas confondre avec :

Public / Private du module
passage par valeur / référence

[08] $PSScriptRoot

Dans un script PowerShell, $PSScriptRoot représente le répertoire du script actuellement exécuté.

Dans :

Public\Update-ModuleVersion.ps1

il permet de retrouver le dossier du module.

Exemple :

$manifestPath = Join-Path $PSScriptRoot '..\moduleGit_1.psd1'

Schéma :

$PSScriptRoot
      │
      ▼
...\projetGit_Modules\Public
      │
      │ ..\
      ▼
...\projetGit_Modules
      │
      ▼
moduleGit_1.psd1

[09] Parsing et Regex

Le manifeste est lu sous forme de texte :

$manifest = Get-Content $manifestPath -Raw

Recherche de ModuleVersion :

[regex]::Match(
    $manifest,
    "ModuleVersion\s*=\s*'([^']+)'"
)

Le groupe capturant :

([^']+)

permet de récupérer la valeur située entre les apostrophes.

Exemple :

ModuleVersion = '1.15.0'

donne :

1.15.0

Extraction :

.Groups[1].Value


[10] Regex avec -replace

Remplacement :

$manifest = $manifest -replace `
    "ModuleVersion\s*=\s*'[^']+'", `
    "ModuleVersion = '$newVersion'"

Principe :

ModuleVersion = 'ancienne'
          │
          │ -replace
          ▼
ModuleVersion = 'nouvelle'

Le caractère backtick ` permet ici de poursuivre l'instruction sur la ligne suivante.


[11] Type [version]

Une chaîne :

"1.15.0"

peut être convertie en objet Version :

[version]"1.15.0"

Ses composants sont notamment :

Major
Minor
Build
Revision

Pour notre modèle :

Major.Minor.Patch

nous utilisons :

Major → Major
Minor → Minor
Build → Patch

Exemple :

1.15.0

Major = 1
Minor = 15
Build = 0

Revision = -1 n'est pas utilisé dans notre modèle.

12. Update-ModuleVersion

La fonction a d'abord été conçue pour incrémenter automatiquement le numéro mineur.

Elle a ensuite évolué pour devenir notre outil de versionnement.

Principe actuel :

Version actuelle
      │
      ▼
calcul de la nouvelle version
      │
      ▼
modification du manifeste

La version est stockée officiellement dans :

ModuleVersion = '...'

du fichier :

moduleGit_1.psd1

13. ValidateSet

Le paramètre -Type utilise :

[ValidateSet('Major', 'Minor', 'Patch')]
[string]$Type = 'Minor'

Valeurs acceptées :

Update-ModuleVersion -Type Major
Update-ModuleVersion -Type Minor
Update-ModuleVersion -Type Patch

Une valeur telle que :

Update-ModuleVersion -Type Truc

est refusée par PowerShell.

14. Versionnement Major / Minor / Patch

Convention adoptée :

Major.Minor.Patch

Exemples :

1.15.0 → 1.15.1    Patch
1.15.0 → 1.16.0    Minor
1.15.0 → 2.0.0     Major

Interprétation retenue :

Major : évolution importante ou rupture de compatibilité.
Minor : nouvelle fonctionnalité.
Patch : correction.

15. Mode Preview

Le mode -Preview permet de calculer la prochaine version sans modifier le manifeste.

Exemple :

Update-ModuleVersion -Type Patch -Preview

Résultat attendu :

Version actuelle : 1.15.3
Prochaine version : 1.15.4

Principe :

-Preview
   │
   ▼
lecture
   │
calcul
   │
affichage
   │
return
   │
aucune modification du .psd1

Le mode réel, lui, modifie le manifeste.

16. Principe de travail retenu

Le changement de version est une décision volontaire de publication.

Workflow :

Modification du module
        ↓
Tests
        ↓
Validation
        ↓
Décision du niveau de version
        ↓
Update-ModuleVersion
        ↓
git diff
        ↓
git add
        ↓
git diff --cached
        ↓
git commit

Update-ModuleVersion ne doit donc pas être exécutée simplement parce qu'un fichier a été modifié.

17. Historique Git

Historique notable du projet :

a1152c5  Initialcommit - moduleGit_1 1.0
db0bd1f  Mise à jour Get-TestVersion to 1.1
809911f  Mise à jour Get-TestVersion vers 1.2
28e4b96  Mise à jour Get-TestVersion 1.3
bd1fad3  Normalisation Encodage UTF-8-BOM du script Manifest
ed67d37  Ajout de Update-ModuleVersion et gestion automatique de la version

La branche de travail est :

Main
18. Prochaine étape du laboratoire

Faire évoluer Update-ModuleVersion afin de disposer proprement de :

Update-ModuleVersion -Type Major
Update-ModuleVersion -Type Minor
Update-ModuleVersion -Type Patch
Update-ModuleVersion -Type Patch -Preview

Puis améliorer progressivement l'outil sans perdre la compréhension de chacune de ses étapes.

19. Règle pédagogique du laboratoire

Ne pas automatiser une opération avant d'avoir compris ce que l'automatisation réalise.

Chaque nouvelle fonction doit être :

comprise
   ↓
testée
   ↓
validée
   ↓
versionnée
   ↓
commitée

[20] Détection future « Disque ≠ Mémoire »

Idée pour une évolution ultérieure du laboratoire.

Objectif :

Module chargé
     │
     ├── Version disque
     └── Version mémoire
            │
            ▼
        comparaison
            │
       ┌────┴────┐
       │         │
     égales   différentes
       │         │
       ▼         ▼
      OK      ATTENTION

Une future fonction pourrait par exemple signaler :

Module : ModuleGit_1
Disque  : 1.15.4
Mémoire : 1.15.3
État    : ATTENTION — rechargement nécessaire

Cette fonctionnalité est volontairement laissée pour une étape ultérieure.

[21] Philosophie de versionnement

Le changement de version est une décision volontaire de publication.

Workflow retenu :

Modification du module
        ↓
Tests
        ↓
Validation
        ↓
Choix du niveau de version
        ↓
Update-ModuleVersion
        ↓
git diff
        ↓
git add
        ↓
git diff --cached
        ↓
git commit

Nous évitons d'exécuter Update-ModuleVersion simplement parce qu'un fichier a été modifié.

Le mode -Preview permet de vérifier une future version sans la modifier.

[22] Manuel versionné
q
Le fichier :

Documentation\Laboratoire.md

fait partie du projet Git.

Il constitue le manuel vivant du laboratoire.

Les notions importantes sont ajoutées au fur et à mesure de leur compréhension et de leur validation.

Le manuel est donc lui-même soumis au versionnement Git.

[23] Corriger le dernier commit avec --amend
git commit --amend
        ↓
reconstruit le dernier commit
        ↓
le message peut être corrigé
        ↓
le SHA du commit change

ancien SHA ≠ nouveau SHA

[24]la boucle do { } while;
-in / -notin;
@('O','N');
.ToUpper();
la confirmation O/N;
le test réel Patch;
et la synchronisation disque → mémoire après Import-Module.

[25] Synthèse évolutive
Synthèse des notions abordées
PowerShell
objets
méthodes
propriétés
scope
regex
[version]
do / while
-in / -notin
try / catch / throw
dot-sourcing
Modules PowerShell
.psd1
.psm1
Public
Private
Git
Working Tree
Staging Area
commit
SHA
parent
tree
blob
diff
amend
Versionnement
Major
Minor
Patch
Preview
Autres notions importantes
encodage UTF-8 / BOM
disque ≠ mémoire
Fil conducteur

L'objectif du laboratoire est de comprendre progressivement les relations entre ces différentes notions :

PowerShell
    ↓
Modules
    ↓
Versionnement
    ↓
Git
    ↓
Historique et traçabilité

Chaque notion est introduite, expérimentée, vérifiée puis intégrée au projet réel.

Le principe reste :

comprendre
 
  ↓
expérimenter
   ↓
vérifier
   ↓
intégrer
   ↓
versionner
   ↓
committer
[26]concepts.

Test-ManifestSansVersion.ps1 résume notre progression
                 Test-ManifestSansVersion.ps1
                           │
             ┌─────────────┴─────────────┐
             ▼                           ▼
       `$PSScriptRoot`              `Join-Path`
             │                           │
             └─────────────┬─────────────┘
                           ▼
                    chemin du manifeste
                           │
                           ▼
                 `-ManifestPath`
                           │
                           ▼
                Update-ModuleVersion
                           │
              ┌────────────┴────────────┐
              ▼                         ▼
          -Type Patch              -Preview
              │                         │
              ▼                         ▼
        calcul version             simulation
              │
              ▼
        confirmation O/N
              │
              ▼
          `-replace`
              │
              ▼
          `Set-Content`
              │
              ▼
        fichier modifié
        
Et derrière ce petit enchaînement, on retrouve pratiquement tout notre laboratoire :

PowerShell 5.1 : syntaxe, fonctions, paramètres, variables ;
scope / $PSScriptRoot : comprendre où s'exécute le code ;
chemins relatifs : .\ et ..\ ;
Join-Path : construire un chemin ;
Get-Content -Raw : lire un fichier ;
Regex : rechercher ModuleVersion ;
[version] : manipuler une version comme un objet ;
Switch : choisir Major / Minor / Patch ;
ValidateSet : contrôler les valeurs acceptées ;
try / catch / throw : gérer une situation anormale ;
-Preview : séparer simulation et exécution ;
Read-Host : demander une confirmation ;
-replace : modifier précisément le contenu ;
Set-Content : écrire sur le disque ;
couleurs Write-Host : distinguer succès, annulation et erreur ;
module PowerShell : la fonction est chargée depuis Public par le .psm1 ;
rechargement du module : distinguer le fichier sur disque de la version chargée en mémoire ;
tests reproductibles : ne plus dépendre uniquement d'une manipulation manuelle dans la console ;
et finalement Git, puisque toute cette évolution devient une suite de modifications que nous pouvons observer, comparer et versionner. 
JGalon de validation : premier test automatisé avec modification effective du manifeste.

[27] Modifier Laboratoire.md sans faire git add et voir changement entre le Working Tree, l'Index et le Tree commit