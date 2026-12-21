[CmdletBinding()]
param(
    [string] $Racine = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'
$nestsDir = Join-Path $Racine 'nests'
if (-not (Test-Path -LiteralPath $nestsDir)) {
    throw "Dossier nests introuvable dans $Racine"
}

$erreurs = New-Object System.Collections.Generic.List[string]
$avertissements = New-Object System.Collections.Generic.List[string]

$nids = Get-ChildItem -LiteralPath $nestsDir -Directory
$organisateur = Join-Path $nestsDir 'Organisateur'

foreach ($requis in @('content/intrigue.md', 'content/etat.md', 'content/fil-public.md', 'content/journal.md')) {
    $chemin = Join-Path $organisateur $requis
    if (-not (Test-Path -LiteralPath $chemin)) {
        $avertissements.Add("Organisateur : fichier manquant ($requis) — normal sur main, requis avant une partie.")
    }
}

$autresNids = $nids | Where-Object { $_.Name -cne 'Organisateur' }
foreach ($nid in $autresNids) {
    $intentPath = Join-Path $nid.FullName 'intent.md'
    if (-not (Test-Path -LiteralPath $intentPath)) {
        $erreurs.Add("$($nid.Name) : intent.md manquant.")
    } else {
        $intentText = Get-Content -LiteralPath $intentPath -Raw -Encoding UTF8
        if ($intentText -notmatch 'Lecture' -or $intentText -notmatch 'Écriture' -or $intentText -notmatch 'Accès interdits') {
            $erreurs.Add("$($nid.Name) : Working rules incomplètes dans intent.md (Lecture / Écriture / Accès interdits attendus).")
        }
    }

    foreach ($fichier in @('documentation.md', 'content/dossier.md', 'content/receptions.md', 'content/journal.md')) {
        $chemin = Join-Path $nid.FullName $fichier
        if (-not (Test-Path -LiteralPath $chemin)) {
            $erreurs.Add("$($nid.Name) : fichier manquant ($fichier).")
        }
    }
}

Write-Output "Nids détectés : $($nids.Count) (dont $($autresNids.Count) hors Organisateur)"
foreach ($a in $avertissements) { Write-Output "[AVERTISSEMENT] $a" }
foreach ($e in $erreurs) { Write-Output "[ERREUR] $e" }

if ($erreurs.Count -gt 0) {
    exit 1
}
Write-Output "Validation OK."
