# Accès aux fichiers et journaux

La matrice s’applique aux dix nids de la partie (Organisateur, 4 personnages jouables, 5 lieux). Le maître du jeu veille à son respect.

| Fichier ou information | Organisateur | Nid de personnage propriétaire | Nid de lieu propriétaire | Autres nids |
| --- | --- | --- | --- | --- |
| Brief, règles de lancement, dialogues, incarnation et accès | Lecture | Lecture | Lecture | Lecture |
| `documentation.md` du nid | Lecture | Lecture | Lecture | Inaccessible |
| `content/dossier.md` du nid | Lecture | Lecture | Lecture | Inaccessible |
| `content/receptions.md` du nid | Lecture et ajout | Lecture | Lecture | Inaccessible |
| `content/journal.md` du nid | Lecture des journaux, ajout dans le sien | Lecture et ajout dans le sien | Lecture et ajout dans le sien | Inaccessible |
| Intrigue complète et état dans `Organisateur/content/` | Lecture et écriture | Inaccessible | Inaccessible | Inaccessible |
| Tout autre fichier du projet | Gestion hors partie | Inaccessible | Inaccessible | Inaccessible |

« Ajout » signifie écrire une nouvelle entrée en fin de fichier. Une correction s’inscrit comme rectification référencée sans effacer l’historique. Un personnage ne lit la description d’un lieu qu’à travers les perceptions transmises par le maître du jeu.

## Distribution en mode isolé

Pour jouer avec des secrets strictement isolés, utiliser des conversations de jeu sans outils de lecture/écriture sur ce projet. Depuis la racine du projet, le maître du jeu prépare le dossier d’un nid avec PowerShell :

```powershell
& './nests/Organisateur/content/preparer-dossier.ps1' -Nid 'Noémie Kervadec'
```

Le texte généré rassemble les règles communes, la fiche du nid, son dossier privé, ses réceptions et son journal. En conversation sans outils, le nid rédige son entrée de journal dans sa réponse et le maître du jeu la reporte dans le fichier.

## Journal obligatoire

Chaque nid tient son `content/journal.md`. Le maître du jeu attribue une référence partagée (`E001`, `E002`…) aux nids concernés par un même événement.

```text
### E012 — lieu ou étape

- Action, parole ou observation
- Résultat confirmé ou statut en attente / refusé / passé
- Ce qu’on apprend et sa source, si applicable
```

- **Personnage** — note ce qu’il tente, dit, reçoit et apprend (en distinguant observation, témoignage et hypothèse), ainsi que ses refus ou passages.
- **Lieu** — note les entrées, sorties, examens, découvertes et transferts d’objets traités.
- **Organisateur** — note les actions acceptées ou refusées, les changements d’état, les destinataires des perceptions, les interventions de Marceline Vasseur et les décisions de pause ou de clôture.
