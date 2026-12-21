[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string] $Nid
)

$ErrorActionPreference = 'Stop'
$organisateur = Split-Path -Parent $PSScriptRoot
$racineDesNids = Split-Path -Parent $organisateur

$personnages = @(
    'Agathe Vareuil', 'Basile Nacre', 'Iseult Sorel',
    'Marius Féral', 'Nadir Belloc', 'Sidonie Vareuil'
)
$lieux = @(
    'Hall des Arrivées', 'Salon des Ondines', 'Orangerie des Salines',
    'Cabinet des Marées', 'Office des Cuisines', 'Galerie des Pompes',
    'Belvédère des Balises'
)
$nids = $personnages + $lieux + 'Organisateur'
if ($Nid -cnotin $nids) {
    throw 'Nid inconnu. Indiquez le nom affiche sur le canevas.'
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
    'Incarne ce personnage. Propose ton action ou ta réplique au maître du jeu et rédige ton entrée de journal.'
} else {
    'Conduis la partie et applique les règles de distribution et de journalisation.'
}

@("# Dossier transmis à $Nid ($role)", $consigne) + $sections -join "`n`n---`n`n"
