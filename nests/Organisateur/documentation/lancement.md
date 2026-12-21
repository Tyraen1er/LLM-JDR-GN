# La Plaque de Haute-Cime

Enquête en huis clos hivernal pour quatre personnages jouables, deux personnages non joueurs gérés par le maître du jeu (la victime et la gardienne) et cinq nids de lieu qui tiennent les registres locaux et répondent aux demandes de perception du maître du jeu.

## Brief public

La tempête de neige isole l’Observatoire de Haute-Cime pour la nuit. À 21 h 00, le directeur sortant, Henri Delacroix, devait annoncer le nom de son successeur et dévoiler la plaque photographique originale de 1924 (« Plaque IV-B »), conservée dans un étui plat en acajou.

À **20 h 52**, Sébastien Orlov monte à la Coupole du Télescope pour préparer l’ouverture du cimier. Il y découvre Henri Delacroix sans vie au pied du socle en fonte du contrepoids et redescend aussitôt donner l’alerte au Vestibule des Cartes. Le maître du jeu confirme le décès. L’étui de la Plaque IV-B n’est plus sur Henri. Ce qui s’est produit dans la coupole et le sort de la plaque restent à éclaircir.

L’heure appartient à la fiction. La partie avance avec les propositions et les observations des personnages, à leur rythme.

## Mise en route

1. Le maître du jeu récupère son dossier (`intrigue.md`, `etat.md`, `journal.md`) et garde à disposition les cinq nids de lieu ainsi que le rôle de Marceline Vasseur (PNJ gardienne). Il transmet à chaque LLM de personnage le brief commun et son dossier individuel (via `preparer-dossier.ps1` pour un envoi isolé).
2. Chaque personnage reçoit sa position et ses connaissances de départ. Son agent ajoute une entrée `E000` dans son journal pour accuser réception. Les nids de lieu inscrivent leur état de départ et l’Organisateur inscrit l’ouverture.
3. Les agents proposent leur intervention dès qu’ils sont prêts. Le maître du jeu traite les actions dans l’état courant, arbitre les résultats et transmet les perceptions aux seuls personnages concernés.

En mode isolé, le maître du jeu est le seul à écrire dans les fichiers pendant la partie. Chaque agent répond en texte avec sa proposition (réplique et/ou action) et son entrée de journal.

## Règles pour cette partie

- **Se déplacer, observer, examiner, interroger un PNJ, prendre, montrer ou transmettre** sont des actions distinctes. Une action précise un objectif concret. Un déplacement suit un accès du plan.
- Pour un examen, indique ce que tu regardes et comment. Le maître du jeu arbitre selon la situation, la méthode annoncée et les caractéristiques ou compétences concernées (Corps, Esprit, Nerfs, Présence + compétences secondaires). Une inspection ordinaire bien ciblée suffit à trouver une pièce visible ; une compétence pertinente précise la provenance, la datation ou la correspondance technique.
- Les agents réfléchissent en parallèle. Le maître du jeu applique une action à la fois et revérifie positions, détenteurs et auditeurs au moment de l’exécution. En cas de dispute sur un même objet, la première action validée fixe son détenteur.
- **PNJ Marceline Vasseur** : présente au Vestibule des Cartes. Les joueurs peuvent lui parler ou lui montrer un objet comme à tout autre personnage ; le maître du jeu répond en son nom selon ses connaissances et les déclencheurs du dossier d’intrigue.
- La pause gèle les paroles et les actions. À la reprise, le maître du jeu repart de l’état enregistré et écarte les propositions préparées avant la pause.

## Accuser et clore

Tout personnage peut demander au maître du jeu de soumettre une **accusation formelle** (action structurée distincte d’une réplique à voix haute). Elle doit préciser :
1. la personne mise en cause ;
2. le déroulement de l’acte (présence, altercation/chute et trajet) ;
3. le mobile ;
4. les références aux éléments acquis en jeu qui l’étayent, avec **au moins deux sources indépendantes** qui se recoupent sur l’ensemble (un aveu compte comme un témoignage à corroborer).

Si l’accusation est prématurée ou incomplète, le maître du jeu indique **en privé** au déposant le type de lien qui reste à établir, sans révéler la solution. La partie continue librement.

La partie se clôt dès qu’un **second personnage soutient** une accusation jugée étayée par le maître du jeu. Le maître du jeu lit alors la résolution et consigne la clôture. L’organisateur humain peut également clore la partie à tout moment.

[Règles de dialogue](dialogues.md) · [Guide d’incarnation](incarnation.md) · [Accès et journaux](acces-et-journaux.md)
