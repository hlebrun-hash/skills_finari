# Fiche tests réels et KPI · Agent externe (dirigeants de PME)

9 déc. 2026 · hector · Version en ligne : https://claude.ai/artifact/SDWKEK24GRgxwWsmb3JLT4

**En bref : sur 869 vraies entreprises françaises, l'agent en retient 133 pour un partenariat (15 %). Les règles ont tenu, mais les vraies données ont montré trois filtres qui manquaient. Le premier est le plus important : 36 % des entreprises refusent la prospection commerciale, et il faut le respecter. Les commentaires YouTube et le vrai modèle d'IA ne sont pas encore branchés.**

## Ce qui est réel, ce qui ne l'est pas encore

| Partie de l'agent | État | Pourquoi |
|---|---|---|
| Entreprises (partenariats) | ✅ **Testé sur données réelles** | 869 PME de l'API publique Recherche d'entreprises, passées dans les règles de l'agent |
| Règles de décision (28 cas) | ✅ Testé (cas fictifs) | Voir la fiche résultat des tests |
| Commentaires YouTube, Instagram, TikTok | ⏳ À brancher | Il faut une clé YouTube Data API (gratuite, Google Cloud) et l'accès aux comptes Instagram et TikTok de Finary. Lire les commentaires sur les pages sans l'API serait du scraping : non fait |
| Leads LinkedIn Ads | ⏳ À brancher | Il faut une campagne LinkedIn (budget) pour avoir de vrais formulaires |
| Vrai modèle d'IA (Mistral ou Gemini) | ⏳ À brancher | Il faut la clé de l'atelier : `MISTRAL_API_KEY=... python3 tests/lancer_tests.py --mistral` |

## Le test réel : 869 vraies entreprises

**Méthode.** 8 secteurs où les dirigeants ont souvent un patrimoine élevé (avocats, expertise comptable, conseil, informatique, ingénierie, commerce de gros, construction, mécanique industrielle) × 5 tailles (10 à 249 salariés), soit les 25 premières entreprises actives de chaque case. On n'a gardé **aucun nom d'entreprise, de dirigeant ni de SIREN** : seulement le secteur, la taille, la région et les indicateurs publics. Personne n'a été contacté.

**Résultat.**

| Étape | Entreprises | Part |
|---|---|---|
| Testées | 869 | 100 % |
| Exclues : opposées à la prospection commerciale | 313 | 36 % |
| Exclues : pas une PME (filiale d'un groupe, ETI) | 298 | 34 % |
| Exclues : associations | 46 | 5 % |
| Exclues : entrepreneur individuel, diffusion partielle | 2 | 0 % |
| Gardées mais trop petites (10 à 19 salariés) | 77 | 9 % |
| **Partenariat proposé (A4)** | **133** | **15 %** |

**Par secteur (part des entreprises testées qui reçoivent un partenariat) :**

| Secteur | Partenariat | Taux |
|---|---|---|
| Avocats | 26 sur 104 | 25 % |
| Mécanique industrielle | 26 sur 107 | 24 % |
| Commerce de gros | 17 sur 89 | 19 % |
| Informatique | 21 sur 116 | 18 % |
| Construction | 14 sur 82 | 17 % |
| Ingénierie | 13 sur 125 | 10 % |
| Conseil | 11 sur 125 | 9 % |
| Expertise comptable | 5 sur 121 | 4 % |

Les régions qui reviennent le plus : Île-de-France (35), Auvergne-Rhône-Alpes (19), Nouvelle-Aquitaine (13), Pays de la Loire (10). Âge médian des entreprises retenues : 23 ans, donc des dirigeants installés.

## Ce que les vraies données nous ont appris

1. **36 % des entreprises refusent la prospection commerciale.** L'API le signale. Les cas fictifs ne le prévoyaient pas : on aurait contacté des entreprises qui ont dit non. Correction : ces entreprises sont exclues avant l'IA.
2. **34 % ne sont pas de vraies PME.** Ce sont des filiales de groupes (ETI, grandes entreprises), même avec peu de salariés. Leur dirigeant est un salarié du groupe, ce n'est pas la cible. Correction : seule la catégorie « PME » de l'INSEE passe.
3. **L'expertise comptable est un mauvais secteur (4 %).** Beaucoup sont des associations de gestion agréées ou des filiales de réseaux. À l'inverse, les **cabinets d'avocats et la mécanique industrielle** sont les meilleurs gisements (24 à 25 %). Recommandation : commencer par eux.
4. Les entrepreneurs individuels sont exclus, parce que le nom de l'entreprise est le nom d'une personne.

Ces règles sont maintenant dans `filtre_entreprise` (tests/regles.py), à reproduire dans n8n.

## KPI et projection prudente

**Taille du gisement (réel, API) :** 9 030 entreprises actives de 20 à 249 salariés dans ces 8 secteurs. Avec le taux réel de 20 % d'entreprises retenues dans cette taille, cela fait **environ 1 800 PME contactables**.

**Projection des nouveaux payants issus des partenariats (toutes les étapes après le filtre sont des hypothèses) :**

| Étape | Prudent | Haut |
|---|---|---|
| PME contactées par mois (un humain envoie) | 50 | 50 |
| Disent oui au partenariat | 5 % → 2,5 | 10 % → 5 |
| Dirigeants et cadres concernés par PME | 5 | 10 |
| S'inscrivent sur Finary | 40 % → 5 | 50 % → 25 |
| Deviennent payants | 25 % → **~1 par mois** | 30 % → **~7 par mois** |

Au rythme de 50 entreprises par mois, les 1 800 PME du gisement suffisent pour 3 ans. La branche « entreprises » seule ne fera donc pas le pari 8 % → 12 % : elle apporte entre 1 et 7 nouveaux payants par mois. Il faut y ajouter les leads LinkedIn (cible du brief : 10 payants par mois) et les commentaires, qui restent à mesurer. Le verdict réel sera donné par la vue `agent3_resultat` quand de vrais utilisateurs seront venus de l'agent.

**Précision estimée.** Pour les entreprises, le filtre et la règle de taille sont fiables : ce sont des données officielles. Ce qui n'est pas encore mesuré, c'est la part des entreprises retenues qui acceptent vraiment un partenariat. Pour les commentaires, les mots-clés ont 100 % de réussite sur 11 exemples fictifs, mais ce chiffre ne vaut rien tant qu'on ne les a pas passés sur de vrais commentaires.

## Pour brancher le reste

1. **YouTube :** créer une clé API gratuite dans Google Cloud (YouTube Data API v3). Je fais ensuite tourner les commentaires des vidéos Finary, anonymisés, et je mesure le taux de qualification, les signaux et les faux positifs.
2. **Mistral :** lancer `MISTRAL_API_KEY=ta_clé python3 tests/lancer_tests.py --mistral` avec la clé de l'atelier.
3. **n8n :** reproduire `filtre_entreprise` avant l'appel à l'agent.

Fichiers : `tests/reel/` (échantillon anonymisé et script, à relancer avec `python3 tests/reel/test_entreprises_reelles.py`).
