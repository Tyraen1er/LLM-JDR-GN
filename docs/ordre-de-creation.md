# Ordre de création d’un jeu

Créer une branche dédiée au jeu à partir de `main`. Dans Trieste, prévoir un nid Organisateur pour le jeu, un nid par lieu et un nid par personnage.

1. **Poser le cadre.** Choisir le type de jeu, le cadre commun, le ton et le rôle du maître du jeu. Rassembler les décisions du jeu dans le nid Organisateur.
2. **Créer les lieux.** Décrire ce qu’un personnage y voit ou entend, ce qu’il peut y faire et les accès qui relient chaque lieu aux autres. Vérifier que les déplacements et les apartés sont compréhensibles à partir de ces descriptions.
3. **Créer les personnages.** Donner à chacun un rôle dans ce monde, une motivation, des liens, une voix reconnaissable et des exemples de décisions. Prévoir ce qu’il connaît en raison de son parcours.
4. **Attribuer les statistiques et les compétences.** Noter Corps, Esprit, Nerfs et Présence, puis préciser ce que chaque score change dans son comportement. Ajouter quelques compétences secondaires liées à son parcours et indiquer les situations où elles peuvent servir.
5. **Fixer les règles de scène.** Décider comment les agents ouvrent une conversation, se déplacent, examinent un lieu ou manipulent un objet. Régler la longueur des répliques, la visibilité des informations, les actions simultanées et la pause. Inscrire explicitement dans les `## Working rules` du `intent.md` de chaque nid (personnage et lieu) ses permissions de lecture, d’écriture et ses accès interdits. Pour les actions incertaines, préciser comment le maître du jeu utilise les caractéristiques et compétences. [Règles générales du jeu](regles-generales.md)
6. **Essayer une scène courte.** Tester d’abord un échange à deux, puis à plusieurs. Vérifier que chaque LLM joue avec sa voix et ses seules informations, que les apartés atteignent les bonnes personnes et que la scène avance quand une réponse tarde.
7. **Écrire l’intrigue.** Fixer la vérité et les faits à établir. Répartir les informations initiales, les secrets, le contre-récit et les indices dans les dossiers concernés. Définir les conditions de révélation et la fin. [Concevoir une intrigue d’enquête](#concevoir-une-intrigue-denquête)
8. **Tester le parcours complet.** Vérifier l’ouverture, les voies de découverte indépendantes et la clôture. Mettre à l’épreuve la révélation précoce, la rétention d’un indice, le contre-récit et une accusation précipitée.

## Concevoir une intrigue d’enquête

### Répartir les révélations

Pour chaque fait indispensable au verdict, noter l’élément qui l’étaye, sa source, où l’obtenir, qui peut y accéder et ce qui permet de le recouper. Prévoir un chemin principal et une autre voie praticable si un personnage retient une information. Répartir les éléments décisifs entre des sources différentes, par exemple un témoignage, un objet et une trace écrite.

- **À l’ouverture**, un témoin de secours livre une observation limitée qui donne une action à tenter, comme une voix entendue sans identification ou une porte vue entrouverte. Écrire séparément ce qu’il sait de plus et pourquoi il hésite ou se tait. Une question directe à ce stade reçoit la même observation partielle.
- **En cours d’enquête**, les éléments décisifs du chemin principal se débloquent par les actions des joueurs. Une preuve présentée au témoin ou une demande précise peut ouvrir une nouvelle piste si le dossier du maître du jeu la prévoit.
- **En cas d’impasse**, le maître du jeu active le secours lorsqu’un fait indispensable reste inaccessible après les recherches pertinentes ou la rétention d’une source. Écrire le déclencheur observable et le seul maillon que l’aide apporte. Le détail révélé est fixé à l’avance et laisse quelque chose à vérifier ou à recouper.

### Donner des intérêts à défendre

- **Chaque innocent** reçoit un petit secret lié à son parcours. Sa fiche précise ce qui lui coûte de le révéler, qui ou quoi peut le corroborer, et ce qui pourrait l’amener à en parler. Choisir au moins une situation où ce secret crée un choix entre protéger quelqu’un, garder la confiance du groupe et aider l’enquête. Le joueur choisit sa réaction.
- **La personne coupable** reçoit un contre-récit prêt à défendre. Il s’appuie sur un fait vrai, couvre une partie vérifiable de la chronologie et offre une autre interprétation d’un indice. Le dossier du maître du jeu précise où cette version tient, où elle se fissure et quelle preuve indépendante permet de la réfuter. Confronter la personne à cette preuve lui ouvre plusieurs réponses plausibles, dont le démenti, une concession ou l’aveu.
- **Une fausse piste** part d’un vrai fait mal interprété. Écrire pourquoi elle est crédible et comment les joueurs peuvent l’écarter en enquêtant. Si elle met un innocent en cause, lui laisser au moins un moyen de se disculper sans devoir faire accepter sa seule parole.

### Essais avant la partie complète

| Situation à simuler | Résultat attendu |
| --- | --- |
| Le témoin de secours est interrogé dès l’ouverture. | Il donne une observation exploitable et la solution exige encore d’autres recherches. |
| Les joueurs explorent le chemin principal. | Ils peuvent recouper l’affaire sans activer le secours. |
| Un joueur manque ou garde un indice pour lui. | Une autre voie fournit le maillon qui manque. Le maître du jeu sait quand l’ouvrir et ce qu’il reste à établir. |
| Le contre-récit est cru au début. | Des éléments accessibles permettent de le contester. L’innocent peut faire vérifier une explication, et les secrets gardent un enjeu après le recoupement. |
| Quelqu’un accuse tôt ou avoue spontanément. | Le maître du jeu applique le seuil annoncé. Les autres peuvent encore enquêter, corroborer ou contester avant la clôture. |

Après l’essai, repérer dans les journaux où un personnage a hésité, protégé quelqu’un, changé de version ou révisé un soupçon après une découverte. Ces moments donnent au récit une progression lisible pour quelqu’un qui découvre l’affaire.
