[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string] $Nid
)

$ErrorActionPreference = 'Stop'
$organisateur = Split-Path -Parent $PSScriptRoot
$racineDesNids = Split-Path -Parent $organisateur

$personnages = @(
    'Claire Montfort', 'Léonard Chassagne',
    'Noémie Kervadec', 'Sébastien Orlov'
)
$lieux = @(
    'Coupole du Télescope', 'Vestibule des Cartes',
    'Bibliothèque des Éphémérides', 'Laboratoire Photographique',
    'Galerie de la Terrasse'
)
$nids = $personnages + $lieux + 'Organisateur'
if ($Nid -cnotin $nids) {
    throw "Nid inconnu : '$Nid'. Nids valides : $($nids -join ', ')."
}

$dossierDuNid = Join-Path $racineDesNids $Nid
$regles = @(
    'documentation/lancement.md', 'documentation/dialogues.md',
    'documentation/incarnation.md', 'documentation/acces-et-journaux.md'
)
$fichiers = $regles | ForEach-Object { Join-Path $organisateur $_ }
$fichiers += Join-Path $dossierDuNid 'documentation.md'

if ($Nid -ceq 'Organisateur') {
    $role = 'maître du jeu'
    $documentsDeJeu = @('intrigue.md', 'etat.md', 'journal.md')
} else {
    $role = if ($Nid -cin $personnages) { 'personnage' } else { 'lieu' }
    $documentsDeJeu = @('dossier.md', 'receptions.md', 'journal.md')
}
$fichiers += $documentsDeJeu | ForEach-Object { Join-Path $dossierDuNid "content/$_" }

$sections = foreach ($fichier in $fichiers) {
    (Get-Content -LiteralPath $fichier -Raw -Encoding UTF8).TrimEnd()
}

$consigne = if ($role -eq 'lieu') {
    'Incarne ce lieu. Réponds uniquement au maître du jeu avec le constat demandé et une entrée de journal.'
} elseif ($role -eq 'personnage') {
    'Incarne ce personnage. Propose ton action ou ta réplique au maître du jeu (40 mots / 300 caractères max par réplique) et rédige ton entrée de journal.'
} else {
    'Conduis la partie, incarne les PNJ (Henri Delacroix, Marceline Vasseur) et applique les règles de distribution et de journalisation.'
}

@("# Dossier transmis à $Nid ($role)", $consigne) + $sections -join "`n`n---`n`n"
