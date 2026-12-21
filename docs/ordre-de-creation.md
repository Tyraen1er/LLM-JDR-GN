# Ordre de création d’un jeu

Créer une branche dédiée au jeu à partir de `main`. Dans Trieste, prévoir un nid `Organisateur` pour le jeu et un nid par personnage jouable. Pour les lieux, choisir l’un des deux modes :

- **Mode léger (par défaut)** : les lieux sont des fiches dans `nests/Organisateur/content/lieux/` tenues par le maître du jeu (canevas plus lisible, moins de latence).
- **Mode distribué** : créer un nid par lieu uniquement si chaque lieu doit être incarné par son propre agent LLM.

Des gabarits réutilisables sont disponibles dans [docs/gabarits/](gabarits/) et peuvent être contrôlés avant lancement avec [docs/verifier-jeu.ps1](verifier-jeu.ps1).

1. **Poser le cadre.** Choisir le type de jeu, le cadre commun, le ton, le mode de gestion des lieux et le rôle du maître du jeu (et des PNJ éventuels). Rassembler les décisions du jeu dans le nid `Organisateur`.
2. **Créer les lieux.** Décrire ce qu’un personnage y voit ou entend, ce qu’il peut y faire et les accès qui relient chaque lieu aux autres. Vérifier que les déplacements et les apartés sont compréhensibles à partir de ces descriptions, et prévoir au moins une accroche concrète vers chaque lieu pour éviter qu’une salle ne reste inexplorée.
3. **Créer les personnages.** Donner à chacun un rôle dans ce monde, une motivation, des liens, une voix reconnaissable et des exemples de décisions. Prévoir ce qu’il connaît en raison de son parcours.
4. **Attribuer les statistiques et les compétences.** Noter Corps, Esprit, Nerfs et Présence, puis préciser ce que chaque score change dans son comportement. Ajouter quelques compétences secondaires liées à son parcours et indiquer les situations où elles peuvent servir.
5. **Fixer les règles de scène et les permissions.** Décider comment les agents ouvrent une conversation, se déplacent, examinent un lieu ou manipulent un objet. Régler la longueur des répliques, la visibilité des informations, les actions simultanées, les micro-tours par lieu, les propositions conditionnelles et la pause. Inscrire explicitement dans les `## Working rules` du `intent.md` de chaque nid (personnage, et lieu en mode distribué) ses permissions de lecture, d’écriture et ses accès interdits. [Règles générales du jeu](regles-generales.md)
6. **Essayer une scène courte.** Tester d’abord un échange à deux, puis à plusieurs. Vérifier que chaque LLM joue avec sa voix et ses seules informations, que les apartés atteignent les bonnes personnes et que la scène avance quand une réponse tarde.
7. **Écrire l’intrigue.** Fixer la vérité et les faits à établir. Répartir les informations initiales, les secrets, le contre-récit et les indices dans les dossiers concernés. Définir les conditions de révélation et la fin. [Concevoir une intrigue d’enquête](#concevoir-une-intrigue-denquête)
8. **Tester le parcours complet et valider le dossier.** Exécuter [verifier-jeu.ps1](verifier-jeu.ps1) pour vérifier les permissions et la complétude des fichiers. Vérifier l’ouverture, les voies de découverte indépendantes et la clôture. Mettre à l’épreuve la révélation précoce, la rétention d’un indice, le contre-récit et une accusation précipitée.
9. **Clore, raconter et tirer le bilan.** Une fois la partie jouée, archiver le dénouement (`content/denouement.md`), rédiger un **récit grand public** (`content/recit.md`) compréhensible sans connaître les règles ni le projet, et noter un court **bilan de conception** (lieux ou indices inutilisés, dilemmes effectivement joués, moments de bascule) pour améliorer les scénarios suivants.

## Concevoir une intrigue d’enquête

### Répartir les révélations

Pour chaque fait indispensable au verdict, noter l’élément qui l’étaye, sa source, où l’obtenir, qui peut y accéder et ce qui permet de le recouper. Prévoir un chemin principal et une autre voie praticable si un personnage retient une information. Répartir les éléments décisifs entre des sources différentes, par exemple un témoignage, un objet et une trace écrite.

- **Scinder le mobile.** Éviter qu’un seul personnage détienne dès le départ la clé qui révèle tout le mobile dès qu’il trouve un objet. Répartir la preuve du mobile entre au moins deux sources (ou deux personnages) afin d’encourager les échanges, les recoupements et les alliances.
- **À l’ouverture**, un témoin de secours livre une observation limitée qui donne une action à tenter, comme une voix entendue sans identification ou une porte vue entrouverte. Écrire séparément ce qu’il sait de plus et pourquoi il hésite ou se tait. Une question directe à ce stade reçoit la même observation partielle.
- **En cours d’enquête**, les éléments décisifs du chemin principal se débloquent par les actions des joueurs. Une preuve présentée au témoin ou une demande précise peut ouvrir une nouvelle piste si le dossier du maître du jeu la prévoit.
- **En cas d’impasse**, le maître du jeu active le secours lorsqu’un fait indispensable reste inaccessible après les recherches pertinentes ou la rétention d’une source. Écrire le déclencheur observable et le seul maillon que l’aide apporte. Le détail révélé est fixé à l’avance et laisse quelque chose à vérifier ou à recouper.

### Donner des intérêts à défendre

- **Chaque innocent** reçoit un petit secret lié à son parcours. Sa fiche précise ce qui lui coûte de le révéler, qui ou quoi peut le corroborer, et ce qui pourrait l’amener à en parler. Choisir au moins une situation où ce secret crée un choix entre protéger quelqu’un, garder la confiance du groupe et aider l’enquête. Le joueur choisit sa réaction.
- **La personne coupable** reçoit un contre-récit prêt à défendre et, si possible, un **objectif actif** en cours de partie (récupérer une pièce, influencer un témoin ou orienter les recherches vers une autre piste) plutôt qu’une posture purement défensive. Son contre-récit s’appuie sur un fait vrai, couvre une partie vérifiable de la chronologie et offre une autre interprétation d’un indice. Le dossier du maître du jeu précise où cette version tient, où elle se fissure et quelle preuve indépendante permet de la réfuter. Confronter la personne à cette preuve lui ouvre plusieurs réponses plausibles, dont le démenti, une concession ou l’aveu.
- **Une fausse piste active** part d’un vrai fait mal interprété et doit se manifester **dès les premiers tours** (par un indice visible ou une tension immédiate) afin de créer un vrai doute avant que les preuves matérielles ne convergent vers le coupable. Écrire pourquoi elle est crédible et comment les joueurs peuvent l’écarter en enquêtant. Si elle met un innocent en cause, lui laisser au moins un moyen de se disculper sans devoir faire accepter sa seule parole.

### Équilibre enquête / jeu relationnel *(principes en cours de test)*

Les principes ci-dessous sont **en cours de test** pour éviter que les parties ne deviennent purement factuelles ou « police scientifique », et pour donner autant de poids aux relations qu’à l’enquête :

- **Carte des relations avant les indices.** Avant de placer les preuves matérielles, donner à chaque personnage jouable au moins **un lien affectif ou moral fort** (loyauté, affection, dette de cœur, secret partagé à deux) et **une tension personnelle** (rancune, jalousie, trahison passée, promesse brisée) avec deux autres personnages jouables, afin que chaque accusation ait un coût humain.
- **Double objectif par personnage.** Donner à chaque fiche un **objectif relationnel actif** (protéger quelqu’un, obtenir une explication ou une promesse, sauver ou rompre une alliance) qui compte dans le bilan de fin de partie au même titre que l’enquête — et qui peut entrer en tension avec elle.
- **Moins d’indices techniques, plus d’indices humains.** Limiter les preuves purement matérielles à deux ou trois repères sobres, et faire passer le reste par des éléments chargés d’affect (lettre inachevée, objet sentimental, alibi dépendant d’un proche, mensonge sur une relation) qui obligent à confronter les autres plutôt qu’à fouiller des pièces vides.
- **Ouverture sociale avant le drame.** Tester un démarrage de **1 à 2 tours avant l’événement déclencheur** (réception, attente, toast) pour installer les liens, les apartés et les non-dits avant le basculement en enquête.
- **Découvertes graduelles.** Côté maître du jeu, éviter de livrer plusieurs preuves matérielles d’un coup dans une salle vide et décrire davantage les signaux humains (regards, hésitations, silences, solidarités).

### Essais avant la partie complète

| Situation à simuler | Résultat attendu |
| --- | --- |
| Le témoin de secours est interrogé dès l’ouverture. | Il donne une observation exploitable et la solution exige encore d’autres recherches. |
| Les joueurs explorent le chemin principal. | Ils peuvent recouper l’affaire sans activer le secours. |
| Un joueur manque ou garde un indice pour lui. | Une autre voie fournit le maillon qui manque. Le maître du jeu sait quand l’ouvrir et ce qu’il reste à établir. |
| Le contre-récit est cru au début. | Des éléments accessibles permettent de le contester. L’innocent peut faire vérifier une explication, et les secrets gardent un enjeu après le recoupement. |
| Quelqu’un accuse tôt ou avoue spontanément. | Le maître du jeu applique le seuil annoncé. Les autres peuvent encore enquêter, corroborer ou contester avant la clôture. |

Après l’essai ou la partie, repérer dans les journaux où un personnage a hésité, protégé quelqu’un, changé de version ou révisé un soupçon après une découverte. Ces moments donnent au récit une progression lisible pour quelqu’un qui découvre l’affaire.
