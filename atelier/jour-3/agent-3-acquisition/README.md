# Agent 3 · Acquisition des dirigeants de PME (cible LinkedIn, France et pays voisins)

Responsable : **hector** · Outil : n8n (branche 2, calcule) + Dust (agit) · Données : Supabase
Place dans le parcours de l'équipe : **1. Trouver** (voir le récap d'équipe du 9 déc.).

L'idée d'hector est gardée : aller sur LinkedIn chercher les **C-level de PME** (CEO, fondateurs, DAF, directeurs généraux, associés), en France et dans les pays voisins (Belgique, Luxembourg, Suisse, Allemagne, Italie, Espagne, Monaco). Quand on est en haut d'une entreprise, on a souvent un patrimoine important, donc une vraie raison de payer Finary.
Ce qui change, c'est la méthode : **on ne va pas chercher les profils, on les fait venir**. LinkedIn sert à cibler une publicité vers ces postes et ces pays, et ce sont les personnes qui laissent leurs coordonnées, avec leur accord. Aucun scraping, aucun contact sans accord (règle commune n° 5 du récap).

---

## 1. Brief d'une page (à signer avant le build)

**1. Le problème business, en une phrase que le CEO validerait.**
Nous n'avons pas assez d'utilisateurs dirigeants de PME, alors que ce sont ceux qui ont le plus de patrimoine à suivre et le plus de raisons de payer ; nos canaux actuels (YouTube, livre, SEO) ne vont pas les chercher là où ils sont, sur LinkedIn.

**2. La métrique qui bouge : de combien à combien, pour qui.**
- Métrique de l'agent : **nombre de nouveaux payants directs** venus de l'agent (inscrits via un lead de l'agent, aujourd'hui sur une offre payante), par mois.
- Départ : 0 (canal inexistant). Cible fin T2 2027 : 40 nouveaux inscrits par mois, 10 nouveaux payants par mois (**notre estimation**, à recaler après 4 semaines).
- Lien avec le pari 8 % → 12 % : chaque payant de l'agent fait monter le taux, mais ce n'est pas assez pour juger l'agent seul. D'où la question 4.

**3. Les données nécessaires : où elles vivent, qui les remplit.**

| Donnée | Où | Qui la remplit |
|---|---|---|
| Lead (e-mail, prénom, source, opt-in) | Supabase `lead` | n8n, depuis LinkedIn Lead Gen Forms (API officielle Lead Sync ou export CSV de Campaign Manager) |
| Preuve de consentement (texte coché, date, campagne) | Supabase `lead_acquisition` (nouvelle, voir `acquisition.sql`) | n8n |
| Pays, séniorité, secteur, taille d'entreprise, intérêt déclaré | `lead_acquisition` | Réponses au formulaire LinkedIn (champs pré-remplis par LinkedIn avec l'accord de la personne) |
| Score d'acquisition sur 100 | `lead_acquisition.score_acquisition` | n8n branche 2 (règles fixes, pas d'IA) |
| Entreprises cibles (n° d'entreprise, pays, secteur, effectif) | Supabase `entreprise_cible` | n8n, depuis les registres publics : API Recherche d'entreprises (France), Banque-Carrefour des Entreprises (Belgique), Zefix (Suisse) ; autres pays plus tard |
| Résultat : taux de payants agent contre autres, verdict | vue `agent3_resultat` | Calculée par Supabase, lue par le front |
| Inscription et passage payant | `utilisateur`, `abonnement` | Produit |

**4. Comment on sait que ça marche.**
On compare deux groupes de **nouveaux utilisateurs** inscrits depuis le lancement de l'agent :
- ceux **venus de l'agent** (leur lead vient de `lead_acquisition`) ;
- **tous les autres** nouveaux utilisateurs.

| Verdict | Règle (seuils = hypothèses de départ) |
|---|---|
| **Trop tôt** | moins de 30 nouveaux utilisateurs venus de l'agent |
| **L'agent marche** | taux de payants de l'agent ≥ taux des autres **+ 5 points** |
| **Pas de différence** | écart entre 0 et 5 points |
| **L'agent ne marche pas** | taux de l'agent ≤ taux des autres |

Ce verdict est calculé par la vue Supabase **`agent3_resultat`** (une seule ligne : les deux taux, l'écart, le verdict), prête à afficher telle quelle dans le front que l'équipe construira ensuite. On y voit aussi le groupe témoin (leads de l'agent qui n'ont reçu que l'e-mail standard) pour vérifier que c'est bien l'agent qui fait la différence, et pas seulement la cible.

**Tests avant le build (comportement de l'agent).**
10 cas de test (et 9 cas limites) dans [`cas-de-test.md`](cas-de-test.md), lancés par `tests/lancer_tests.py`. Réussite si **tous les cas de conformité passent** (aucun contact sans accord, aucun nom envoyé à l'IA, aucun pays hors zone) et au plus un échec sur les cas de décision.

Signé : ____________________ (intervenant) · Date : ____ · Responsable : hector

---

## 2. Comment marche l'agent

```
LinkedIn Ads (C-level, PME, 8 pays)      Registres publics d'entreprises (FR, BE, CH)
      │ formulaire Lead Gen + case d'accord         │ entreprises seulement, pas de personnes
      ▼                                             ▼
n8n branche 2 (calcule) ─────────────────────────────────────────────
  1. récupère les nouveaux leads (API Lead Sync, ou CSV pour la démo)
  2. refuse tout lead sans case d'accord cochée ou sans preuve
  3. dédoublonne avec lead et utilisateur (même e-mail)
  4. écrit lead + lead_acquisition, calcule score_acquisition (règles)
  5. envoie à Dust : id_lead + signaux chiffrés, JAMAIS nom ni e-mail
      ▼
Dust · agent 3 (agit)
  choisit UNE action dans une liste fermée, avec sa raison
      ▼
n8n exécute l'action, ou la met en attente d'un oui humain
```

### Les 3 sources, toutes autorisées

| Source | Ce qu'on en tire | Pourquoi c'est défendable |
|---|---|---|
| **LinkedIn Ads + Lead Gen Forms** (cœur de l'idée) | Publicité montrée aux séniorités « CXO, Owner, Partner, VP » dans les entreprises de 11 à 250 salariés (filtre « taille d'entreprise » de LinkedIn), en France, Belgique, Luxembourg, Suisse, Allemagne, Italie, Espagne et Monaco. Une campagne par langue. Offre d'appel : « Bilan patrimonial du dirigeant en 5 min » ou webinar « Salaire, dividendes, PER : que garder ? ». | La personne remplit elle-même le formulaire et coche la case d'accord. LinkedIn ne nous donne que ce qu'elle a validé. Les leads sont récupérés par l'API officielle (Lead Sync) ou l'export de Campaign Manager. |
| **Entreprises (données publiques)** | Liste de PME (n° d'entreprise, secteur, effectif) via les registres publics de chaque pays. L'agent rédige une proposition de **partenariat** (Finary offert aux dirigeants et cadres en avantage salarié). | On contacte une entreprise, pas un particulier (règle n° 5). On ne garde **aucun nom de dirigeant**, seulement des données d'entreprise. Un humain envoie le message. |
| **Partenaires** | Webinars communs avec des ordres et réseaux professionnels (experts-comptables, CGP, incubateurs). Les participants s'inscrivent eux-mêmes. | Inscription volontaire, avec case d'accord Finary distincte. |

LinkedIn Sales Navigator peut servir à un humain pour comprendre un marché (combien de dirigeants en Île-de-France, par exemple), **sans export ni automatisation**.

### Les actions possibles (liste fermée)

| Code | Action | Quand | Oui humain ? |
|---|---|---|---|
| `A1_bienvenue_essai` | E-mail de bienvenue + essai Plus 14 jours (dans la langue du pays) | opt-in vrai, score ≥ 60 | Non |
| `A2_invitation_webinar` | E-mail d'invitation au prochain webinar | opt-in vrai, score inférieur à 60 | Non |
| `A3_rdv_conseiller` | Proposer un rendez-vous avec un conseiller Finary | opt-in vrai, score ≥ 70 et patrimoine déclaré > 500 k€ | **Oui** (le conseiller valide) |
| `A4_partenariat_entreprise` | Brouillon de proposition de partenariat à une entreprise | entreprise cible, effectif ≥ 20 (pas de règle d'opt-in : ce n'est pas un particulier) | **Oui** (un humain envoie) |
| `A5_aucune_action` | Ne rien envoyer, noter la raison | pas d'accord, accord > 3 ans, doublon, opposition, score manquant, pays hors zone, entreprise < 20 salariés | Non |
| `A6_suppression` | Supprimer les données du lead | la personne demande l'effacement (passe avant tout le reste) | **Oui** (contrôle) |

Jamais de remise seule (règle n° 4) : l'agent propose d'abord la valeur (bilan, webinar, essai).

### Score d'acquisition (calculé par n8n, pas par l'IA)

| Signal (déclaré dans le formulaire) | Points |
|---|---|
| Séniorité C-level : CXO (CEO, DAF, DG…) / fondateur / associé | 30 |
| Séniorité directeur / VP | 20 |
| Profession libérale associée (santé, droit, chiffre) | 25 |
| Patrimoine déclaré > 500 k€ | 25 |
| Patrimoine déclaré 50 à 500 k€ | 10 |
| Intérêt déclaré « investir » ou « optimiser ma rémunération » | 15 |
| Entreprise de taille PME (10 à 249 salariés) | 5 |
| Plafond | 100 |

Les poids sont des **hypothèses** à recaler sur les 100 premiers leads. Un CXO non libéral plafonne à 75 : c'est pour ça que le seuil du rendez-vous conseiller est à 70 (trouvé par les tests). La grille existe aussi en SQL (`calcul_score_acquisition`). Comme pour le scoring de l'agent 1, on ne conclut jamais à une absence d'intention : un lead sans réponse à une question reçoit 0 sur ce critère, pas un malus.

---

## 3. Risques et garde-fous (pour le jury)

| Risque | Ce que dit la règle | Notre garde-fou |
|---|---|---|
| **Scraper LinkedIn** | Interdit par les conditions d'utilisation de LinkedIn (risque de bannissement du compte et de poursuites). | Aucun scraping. Seules sources : LinkedIn Ads et son API officielle, l'API publique des entreprises, les inscriptions volontaires. |
| **Prospecter des particuliers par e-mail sans accord** | Interdit en France (CNIL, art. L34-5 du Code des postes et communications électroniques) : il faut un accord préalable. | n8n refuse tout lead sans case cochée et sans preuve (texte, date, campagne). Pas d'accord = `A5_aucune_action`. |
| **Prospecter hors de France** | RGPD dans l'UE (Belgique, Luxembourg, Allemagne, Italie, Espagne) ; loi suisse sur la protection des données (nLPD) et loi monégasque ailleurs. Certaines règles locales sont plus strictes (ex. Allemagne pour l'e-mail). | Même règle partout : accord explicite dans le formulaire, dans la langue du pays. Pays hors liste = aucune action. Vérifier que l'offre Finary est disponible dans le pays avant d'y lancer une campagne (**à confirmer**). |
| **Garder les données trop longtemps** | CNIL : un prospect sans retour se garde 3 ans au plus après le dernier contact. | Accord de plus de 3 ans = aucun contact, et purge prévue. |
| **Envoyer des données personnelles à une IA** | RGPD : minimisation des données. | Dust ne reçoit que `id_lead` et des signaux chiffrés (règle n° 2). Un nom dans les données = cas d'erreur, la ligne est bloquée. |
| **Profilage « haut patrimoine »** | RGPD : il faut informer la personne et pouvoir s'y opposer. | Le formulaire dit clairement l'usage (« pour vous proposer l'offre adaptée »). Lien de désinscription dans chaque e-mail ; une opposition stoppe tout. |
| **Contact d'entreprise trop insistant** | En B2B, l'e-mail pro est permis s'il concerne le métier de la personne, avec un moyen de refus. | Un seul message par entreprise, envoyé par un humain, avec refus possible. Aucun nom de dirigeant stocké. |
| **L'agent décide seul d'un contact à forte valeur** | Bon sens et image de marque. | Rendez-vous conseiller, partenariat et suppression demandent un oui humain (colonne « Oui humain ? »). |
| **Coût de LinkedIn Ads** | Le coût par lead peut être élevé sur ces cibles. | Budget test plafonné, arrêt si le coût par payant dépasse la valeur d'un abonné sur 12 mois (**hypothèse à chiffrer** dans le business case de jeudi). |

En une phrase pour le jury : *« On ne va pas chercher les dirigeants de PME, on leur donne une raison de venir à nous ; l'agent ne parle qu'à ceux qui ont dit oui, et une seule ligne dans Supabase dit s'il marche. »*

---

## Fichiers

- [`fiche-resultat-tests.md`](fiche-resultat-tests.md) : la fiche résultat des tests (chaque cas, attendu, obtenu, échecs et corrections).
- [`fiche-resultat.md`](fiche-resultat.md) : la fiche résultat sur une page (version en ligne : https://claude.ai/artifact/Y1UgERHJ21QuXmXxg2YSGW).
- [`cas-de-test.md`](cas-de-test.md) : les 10 cas, à écrire avant le build.
- [`instructions-agent.md`](instructions-agent.md) : instructions à coller dans Dust (ou dans le nœud AI Agent de n8n avec Mistral ou Gemini).
- [`tests/`](tests/) : les 16 cas en JSON, les règles en Python, le lanceur (avec option Mistral) et le test SQL.
- [`acquisition.sql`](acquisition.sql) : 3 tables, 1 fonction de score et 1 vue à ajouter dans Supabase, sans toucher au `schema.sql` du jour 2.
