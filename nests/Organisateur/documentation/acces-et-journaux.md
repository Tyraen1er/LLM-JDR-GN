# Accès aux fichiers et journaux

La matrice s’applique aux quatorze nids pendant la partie. Les droits concernent les fichiers transmis aux agents de jeu. Le maître du jeu reste responsable de leur application.

| Fichier ou information | Organisateur | Nid de personnage propriétaire | Nid de lieu propriétaire | Autres nids |
| --- | --- | --- | --- | --- |
| Brief, règles de lancement, dialogues, incarnation et accès | Lecture | Lecture | Lecture | Lecture |
| `documentation.md` du nid | Lecture | Lecture | Lecture | Inaccessible |
| `content/dossier.md` du nid | Lecture | Lecture | Lecture | Inaccessible |
| `content/receptions.md` du nid | Lecture et ajout | Lecture | Lecture | Inaccessible |
| `content/journal.md` du nid | Lecture des journaux, ajout dans le sien | Lecture et ajout dans le sien | Lecture et ajout dans le sien | Inaccessible |
| Intrigue complète et état dans `Organisateur/content/` | Lecture et écriture | Inaccessible | Inaccessible | Inaccessible |
| Tout autre fichier du projet | Gestion hors partie | Inaccessible | Inaccessible | Inaccessible |

« Ajout » signifie écrire une nouvelle entrée en fin de fichier. Le propriétaire corrige une erreur en ajoutant une rectification référencée. Les agents de personnage et de lieu transmettent leurs propositions et leurs observations au maître du jeu, qui choisit les destinataires. Un personnage peut lire la description d’un lieu uniquement dans la mesure où elle lui est communiquée comme perception. Les fichiers d’un lieu n’entrent pas dans son dossier de jeu.

## Distribution en mode isolé

Un LLM en accès complet dans le projet peut techniquement lire les dossiers et les journaux des autres nids. Pour jouer avec des secrets isolés, utiliser des conversations de jeu sans outils de lecture ou d’écriture de ce projet. Le maître du jeu leur remet uniquement leur dossier de jeu et leurs réceptions. Un worktree reste un environnement de travail Git, avec les accès propres au processus qui l’utilise.

Depuis la racine du projet, le maître du jeu peut préparer un dossier en lecture avec PowerShell. Le texte préparé va dans la conversation du nid indiqué.

```powershell
& './nests/Organisateur/content/preparer-dossier.ps1' -Nid 'Nadir Belloc'
```

Le dossier contient les règles communes, la fiche du nid, son dossier de scénario, ses réceptions et son journal. La sélection du nid est une opération du maître du jeu. Les agents de jeu reçoivent le résultat de cette opération. Dans une conversation sans outils, le nid rédige son entrée et le maître du jeu l’ajoute au journal à sa place.

## Journal obligatoire

Chaque nid tient son propre `content/journal.md`. Pour chaque événement qu’il traite, il ajoute une entrée avec les champs ci-dessous. Le maître du jeu attribue une référence partagée aux nids concernés. Une proposition en attente et son résultat ultérieur se rattachent à la même référence.

```text
### E012 — lieu ou étape

- Action, parole ou observation
- Résultat confirmé ou statut en attente / refusé / passé
- Ce qu’on apprend et sa source, si applicable
```

- **Personnage** — consigne ce qu’il tente, ce qu’il dit, ce qu’il reçoit et les éléments appris. Il distingue observation, témoignage et hypothèse. Il journalise aussi un refus ou un passage lorsqu’il répond à une sollicitation.
- **Lieu** — consigne les entrées, sorties, recherches, découvertes et transferts qu’il a traités. Il transmet au maître du jeu uniquement la perception demandée.
- **Organisateur** — consigne les actions acceptées ou refusées, les changements d’état, les destinataires des perceptions et les décisions de pause ou de clôture.

Le contenu des journaux reste privé pendant la partie. Une information passe aux autres personnages par une action de jeu validée. Chaque journal contient les actions et faits utiles au jeu.
