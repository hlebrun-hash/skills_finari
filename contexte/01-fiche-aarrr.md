# Finary sur une page : AARRR, moment aha, queen metric, fuites

Chiffres publics vérifiés le 7 décembre 2026. Tout ce qui est marqué **(hypothèse)** est une inférence à valider avec les données HubSpot et produit.

## Le business en bref

Finary est une app française de gestion de patrimoine, vendue en direct au client (D2C), sur un modèle « freemium vers investissement » : l'app gratuite de suivi attire, l'abonnement monétise, les produits d'investissement captent l'épargne.

| Brique | Ce que c'est | Prix / chiffre clé |
|---|---|---|
| App de suivi | Banque, bourse, crypto, immobilier réunis dans un tableau de bord | Gratuit (2 synchros), Lite 54,99 €/an, Plus 149,99 €/an (essai 14 j), Pro 349,99 €/an |
| Finary Life | Assurance-vie | 0,99 % de frais annuels |
| Crypto | Achat et plan d'épargne programmé | PSCA agréé AMF (MiCA) |
| PEA, CTO, gestion libre | Annoncés pour 2026 | Feuille de route |
| Finary One | Gestion privée humaine | Dès 500 000 € investis ; plus de 50 M€ d'encours |

Chiffres clés : ~850 000 utilisateurs fin 2025, 10 M€ d'ARR (+50 %), ~200 M€ d'encours investis, 0 € d'acquisition payante en 2024, rentable depuis 2024, Série B de 25 M€ (sept. 2025). En 2024, ~8 % des utilisateurs payaient (50 000 sur 600 000) et généraient 80 % du revenu.

## Le client

Cœur de cible : **25-40 ans, urbain, investisseur autonome**, qui se forme seul (YouTube, livres, forums), se méfie du conseiller bancaire et veut tout voir au même endroit. **(hypothèse sur l'âge et la CSP, déduite de l'audience YouTube et des prix)**

| Persona | Patrimoine suivi | Ce qu'il achète |
|---|---|---|
| Le curieux qui démarre | < 50 k€ | Gratuit ou Lite, premier ETF, plan crypto |
| L'investisseur autonome (cœur) | 50 à 500 k€ | Plus, Finary Life, crypto |
| L'entrepreneur | 200 k€ et plus | Pro (mode holding) |
| Le patrimoine établi | > 500 k€ investis | Finary One |

Le client achète de la **confiance et du contrôle**, pas un produit financier.

## Le funnel AARRR

| Étape | Ce qui se passe chez Finary | Métrique d'appui |
|---|---|---|
| **Acquisition** | YouTube du fondateur (725 000 abonnés), SEO et simulateurs, livre, communauté, parrainage, affiliés | Nouveaux inscrits par canal |
| **Activation** | L'inscrit connecte ses comptes et voit son patrimoine net complet | % d'inscrits avec ≥ 3 comptes connectés sous 7 jours |
| **Rétention** | Il revient chaque semaine regarder son patrimoine ; son épargne investie le retient | Actifs hebdo, % de synchros en erreur |
| **Revenu** | Abonnement (essai 14 j de Plus), puis commissions Finary Life, crypto, PEA/CTO, Finary One | Conversion essai → payant, churn au renouvellement, ARR |
| **Recommandation** | Parrainage, bouche-à-oreille, communauté | Inscrits parrainés, NPS |

## Le moment aha

**L'utilisateur a au moins 3 comptes connectés** : son patrimoine net complet et les frais qu'il paie apparaissent sur un seul écran. Avant, Finary est une app de plus ; après, c'est un réflexe hebdomadaire. **(hypothèse sur le seuil de 3 ; la version gratuite limite à 2 synchros, donc le 3e compte coïncide avec le passage à l'abonnement. À calibrer sur les données de rétention.)**

## La queen metric

**Retenue : utilisateurs actifs hebdomadaires avec un portefeuille sain** (au moins 3 comptes connectés et aucune synchro cassée).

Pourquoi : elle combine le moment aha (3 comptes) et la fiabilité (synchro OK), les deux conditions pour que le client reste, paie, puis investisse. L'équipe peut la faire bouger chaque semaine.

**Alternative à débattre : la collecte nette hebdomadaire**, l'argent nouveau investi via Finary moins les sorties. Elle mesure la confiance prouvée par l'argent et prédit le revenu futur, mais elle réagit plus lentement et ne concerne encore qu'une minorité d'utilisateurs.

Pourquoi pas les autres : le nombre d'utilisateurs est une métrique de vanité (92 % ne paient pas) ; l'ARR arrive trop tard pour agir le lundi ; l'encours total bouge avec la bourse.

Contre-poids : toujours lire la queen metric à côté du churn et des réclamations (Finary est un acteur régulé, la confiance est l'actif).

## Les 3 fuites de revenu

| # | Fuite | Où ça fuit | Indice | Ce qu'on ferait |
|---|---|---|---|---|
| 1 | **Synchros cassées chez les abonnés payants** | Rétention → Revenu : le patrimoine affiché devient faux, le client paie pour un chiffre faux et part au renouvellement | Rachat d'Affluent pour régler la synchro ; 5 à 10 % de connexions en échec par semaine **(hypothèse)** | Alerte HubSpot synchro cassée > 7 jours vers le support |
| 2 | **Le mur essai → payant** | Activation → Revenu : l'essai de 14 j finit avant que l'utilisateur atteigne 3 comptes | 20 à 30 % de conversion, < 10 % sous 10 k€ de patrimoine **(hypothèse)** | Séquence J1-J14 orientée « 3e compte », essai déclenché quand la limite bloque |
| 3 | **Suivi ≠ investi** | Revenu → Investissement : Finary voit l'argent chez les concurrents sans le capter | Plus de 75 Md€ suivis contre ~200 M€ d'encours, soit **~0,3 % capté** (lettre aux actionnaires 2026 ; Profession CGP) | Score « suivi → investi » dans HubSpot, séquence de transfert vers Finary Life |

La fuite 3 est la seule appuyée par un chiffre public fort, et probablement la plus grosse en euros.

## Propriétés HubSpot utiles

Lifecycle stage, nombre de comptes connectés, date de dernière synchro OK, nombre de synchros en erreur, plan (gratuit, Lite, Plus, Pro), date de fin d'essai, date de renouvellement, encours investi via Finary, canal d'acquisition (et vidéo d'origine), code parrain, persona. La plupart des données produit (synchros, encours) **ne remontent probablement pas encore** dans HubSpot **(hypothèse)**.

## Sources

- Lettre aux actionnaires 2026 de Finary : utilisateurs, ARR, encours, YouTube, feuille de route, support
- finary.com : Finary One, agréments ACPR, ORIAS, MiCA
- Primebanque, tarifs Finary (8 octobre 2026)
- L'Essentiel de l'éco, entretien Mounir Laggoune : 0 € d'acquisition payante, 50 000 payants en 2024
- FrenchWeb : Série B de 25 M€, objectif de 5 Md€ d'encours
- Profession CGP : Finary One, patrimoine suivi
- Trustpilot : 3,9/5 sur 614 avis, 25 % à 1-2 étoiles
