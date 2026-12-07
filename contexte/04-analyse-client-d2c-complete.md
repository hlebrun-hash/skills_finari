# Finari — Analyse client D2C

> **Document source** : analyse complète préparée pendant l'atelier Speak & Launch (7 décembre 2026), [version en ligne](https://claude.ai/artifact/DmTkKd8YU5h4PSeaLEXAmN). Cette page en est la copie Markdown.
>
> **À savoir** : cette analyse a été écrite avant les choix finaux du skill. Elle retient un moment aha à **2 comptes** et la **collecte nette** comme queen metric. Le skill et la [fiche une page](01-fiche-aarrr.md) retiennent ensuite **≥ 3 comptes** et les **actifs hebdo avec portefeuille sain**, la collecte nette restant l'alternative à débattre. Les deux lectures sont défendables ; les données HubSpot trancheront.

## Finari en bref

Finari est un modèle D2C "freemium vers investissement" : une app gratuite de suivi de patrimoine attire le public, l'abonnement payant le monétise, puis les produits d'investissement (assurance-vie, crypto, PEA/CTO) et la gestion privée Finary One captent l'épargne. Cette analyse s'appuie sur les sources publiques de Finary (orthographe officielle de la marque), vérifiées le 7 décembre 2026.

| Brique | Ce que c'est | Prix / chiffre clé |
|---|---|---|
| App de suivi (agrégation) | Comptes bancaires, bourse, crypto, immobilier, épargne réglementée réunis dans un tableau de bord | Gratuit (2 synchros), Lite 54,99 €/an, Plus 149,99 €/an, Pro 349,99 €/an |
| Finary Life | Assurance-vie | 0,99 % de frais annuels (marché : 1,29 % selon Finary) |
| Crypto | Achat et plan d'épargne programmé, agrément MiCA | PSCA agréé AMF |
| PEA, CTO, gestion libre | Annoncés pour 2026 | Feuille de route |
| Finary One | Gestion privée humaine + plateforme | À partir de 500 000 € investis ; plus de 50 M€ d'encours |

**Chiffres clés publics** : 850 000 utilisateurs fin 2025 (x3 en un an), 10 M€ d'ARR (+50 %), 200 M€ d'encours investis, 725 000 abonnés YouTube, rentable depuis 2024, Série B de 25 M€ menée par PayPal Ventures (sept. 2025). En 2024, 50 000 abonnés payants sur 600 000 utilisateurs (environ 8 %) généraient 80 % du revenu.

**Concurrents** : sur le suivi, les agrégateurs et les apps bancaires (Boursorama, Moning) ; sur l'investissement, les robo-advisors (Yomoni, Nalo, Ramify, Goodvest), les courtiers low-cost (Trade Republic, Linxea) ; sur la gestion privée, les CGP indépendants et banques privées.

**Lecture des hypothèses** : les passages marqués *(hypothèse)* sont des inférences à valider avec les données internes HubSpot et produit.

## 1. Qui est le client

Le client type de Finari est un particulier français de 25 à 45 ans, actif et plutôt CSP+, qui veut reprendre la main sur son argent sans dépendre d'un banquier. Il se forme seul (YouTube, livres, forums), aime les chiffres et veut tout voir au même endroit. *(Hypothèse sur l'âge et la CSP, déduite de l'audience YouTube et des prix ; à confirmer avec les données HubSpot.)*

| Persona | Profil | Patrimoine suivi | Ce qu'il achète | Job-to-be-done |
|---|---|---|---|---|
| Le curieux qui démarre | 22-30 ans, premier CDI, découvre Finari par YouTube | Moins de 50 k€ | Gratuit ou Lite, premier ETF, plan crypto | "Comprendre où va mon argent et commencer à investir sans me tromper" |
| L'investisseur autonome (cœur de cible) | 28-45 ans, cadre ou indépendant, PEA + assurance-vie + crypto | 50 k€ à 500 k€ | Plus, Finary Life, crypto | "Piloter tout mon patrimoine, réduire mes frais, viser l'indépendance financière (FIRE)" |
| L'entrepreneur | Dirigeant, holding, revenus irréguliers | 200 k€ et plus | Pro (mode holding, comptes pro) | "Voir perso et pro ensemble, optimiser ma fiscalité" |
| Le patrimoine établi | 40-60 ans, cadre dirigeant, héritier, exit | Plus de 500 k€ investis | Finary One | "Être conseillé par un humain compétent, sans les frais d'une banque privée" |

Deux remarques pour l'atelier :

- **L'utilisateur n'est pas encore un client.** En 2024, environ 8 % des utilisateurs payaient et généraient 80 % du revenu. Le vrai client est l'utilisateur qui paie ou qui investit via Finari.
- **Le client achète de la confiance et du contrôle, pas un produit financier.** La transparence sur les frais (scanner de frais, assurance-vie à 0,99 %) est le fil rouge de toutes les personas.

## 2. Comment ils arrivent

Les clients arrivent presque tous par le contenu gratuit du fondateur, pas par la publicité : Finari déclarait 0 € d'acquisition payante en 2024. YouTube (725 000 abonnés, 20 millions de vues en janvier 2026) est le moteur principal, soutenu par le livre de Mounir Laggoune (75 000 exemplaires) et une émission hebdomadaire sur BFM Business.

**Canaux, du plus au moins important**

1. **YouTube et contenu du fondateur** : vidéos pédagogiques, deux par semaine, qui renvoient vers l'app.
2. **Livre et médias** : livre *Investir pour être libre*, BFM Business, LinkedIn du fondateur.
3. **SEO** : blog éducatif très fourni ("conseil en investissement", "gestion de patrimoine", etc.).
4. **Bouche-à-oreille, forum et parrainage** : communauté d'investisseurs. *(Hypothèse : poids du parrainage à mesurer.)*
5. **Stores (App Store, Google Play)** : recherche "patrimoine", "budget".

**Le funnel D2C**

1. **Audience** : regarde une vidéo, lit un article.
2. **Inscription** : crée un compte gratuit.
3. **Activation** : connecte au moins 2 comptes et voit son patrimoine net. C'est le moment "aha".
4. **Monétisation** : passe en Lite, Plus ou Pro (essai de 14 jours sur Plus), souvent quand la limite de 2 synchros bloque.
5. **Investissement** : ouvre Finary Life, un plan crypto ou un PEA dans l'app.
6. **Montée en gamme** : dépasse 500 000 € investis et rejoint Finary One.

Le point fort de ce funnel : l'agrégation montre à Finari tout le patrimoine du client, donc l'entreprise sait exactement qui est prêt pour un produit d'investissement ou pour Finary One. C'est un avantage CRM énorme si ces données remontent dans HubSpot.

## Le funnel AARRR sur une page

*Funnel AARRR de Finari · 5 étapes*

| Étape | Ce qui se passe | Suivi |
|---|---|---|
| Acquisition | YouTube (725 k abonnés), livre, BFM, SEO · 0 € de pub en 2024 | Nouveaux inscrits par semaine et par canal |
| **Activation (pivot)** | **Moment aha : voir son patrimoine net complet, tous comptes réunis** | % d'inscrits avec 2 comptes ou plus synchronisés sous 7 jours |
| Rétention | Revenir chaque semaine voir son patrimoine, rapport mensuel | Actifs hebdo, synchros en erreur, versements programmés actifs |
| Revenu | Abonnement (Lite, Plus, Pro), puis frais sur les encours investis | ARR 10 M€ et encours 200 M€ fin 2025 (chiffres publics) |
| Recommandation | Parrainage, forum, partage de son tableau de bord, avis | Inscrits parrainés, NPS (à mesurer) |

**Le moment « aha »** : le nouvel inscrit connecte au moins deux comptes et voit, pour la première fois, son patrimoine net complet sur un seul écran. Tant qu'il n'a pas vu ce chiffre, Finari n'est qu'une app de plus ; une fois vu, il revient le regarder chaque semaine. *(Hypothèse sur le seuil de 2 comptes, qui reprend la limite de la version gratuite ; à calibrer sur les données.)*

## 3. Ce qui les fait rester

Les clients restent parce que Finari devient l'endroit où ils regardent leur argent, et parce qu'une fois l'épargne investie dans l'app, partir coûte cher. La rétention repose donc sur deux moteurs : l'habitude (l'app) et l'encours (les produits).

| Levier | Pourquoi ça retient | Signal à suivre |
|---|---|---|
| Vue patrimoniale unique | Tous les comptes au même endroit : aucune autre app ne fait aussi complet (avis Trustpilot) | Nombre de comptes synchronisés, synchros en erreur |
| Habitude hebdomadaire | Le client regarde son patrimoine net comme un score, le rapport mensuel le fait revenir | Sessions par semaine, ouverture du rapport mensuel |
| Économies visibles | Le scanner de frais montre l'argent gagné, l'assurance-vie à 0,99 % le concrétise | Frais détectés, montants transférés vers Finary Life |
| Argent investi chez Finari | Un contrat d'assurance-vie ou un plan crypto programmé ne se déplace pas en un clic | Encours, versements programmés actifs |
| Contenu et communauté | YouTube, livre, forum : le client continue d'apprendre avec la marque | Vues, participation au forum, ouverture des newsletters |
| Fondateur incarné | Confiance dans Mounir Laggoune comme figure indépendante | Mentions, NPS *(hypothèse)* |
| Humain pour les gros patrimoines | Finary One apporte un gestionnaire dédié | Rendez-vous, satisfaction Finary One |

Le client qui a à la fois l'abonnement et un produit d'investissement est le plus fidèle. *(Hypothèse forte : à vérifier en comparant le churn des abonnés avec et sans encours.)*

## 4. Ce qui les fait partir

Les clients partent surtout quand l'app cesse d'être fiable (synchros cassées) ou quand ils ne voient plus la valeur de l'abonnement par rapport à la version gratuite. Le support et la résiliation aggravent le départ : 25 % des 614 avis Trustpilot sont à 1 ou 2 étoiles, souvent sur la difficulté à résilier et l'absence d'humain.

| Cause de départ | Ce qui se passe | Source |
|---|---|---|
| Synchros qui cassent | Une banque se déconnecte, le patrimoine affiché devient faux, le client perd confiance | Cité par les tests d'app ; Finari a racheté Affluent pour régler ce problème |
| Valeur perçue trop faible | 149,99 €/an pour "voir" son argent : une fois le patrimoine compris, le client se demande ce qu'il paie | *(Hypothèse)* à mesurer : churn au renouvellement annuel |
| Paiement surprise et résiliation difficile | Renouvellement non anticipé, client qui n'arrive pas à annuler | Avis Trustpilot |
| Support trop automatisé | 60 % des demandes traitées par IA, pas de téléphone | Lettre aux actionnaires, avis Trustpilot |
| Concurrence sur les produits | Trade Republic, Boursorama ou un robo-advisor proposent moins cher ou déjà utilisé | *(Hypothèse)* |
| Événement de marché | Krach ou baisse crypto : l'app affiche une perte, le client se désengage | *(Hypothèse)* |
| Fin de la phase d'apprentissage | Le curieux a appris, il n'a plus besoin d'un outil quotidien | *(Hypothèse)* |

Le départ est rarement soudain : il est précédé par une baisse des connexions et des synchros en erreur. Ce sont les deux signaux d'alerte à suivre dans HubSpot.

## 5. La queen metric : la collecte nette investie via Finari

La métrique que le CEO regarde le lundi matin est la **collecte nette de la semaine** : l'argent nouveau investi via Finari (Finary Life, crypto, PEA/CTO, Finary One) moins les retraits et transferts sortants. Elle fait grandir l'**encours total** (200 M€ fin 2025, objectif annoncé de plus de 5 Md€ en trois ans).

**Pourquoi celle-là** :

- **Elle mesure la confiance, pas la curiosité.** Regarder son patrimoine est gratuit ; confier son argent prouve qu'on croit en Finari. C'est la promesse de la marque.
- **Elle prédit le revenu de demain.** L'encours rapporte chaque année tant qu'il reste, alors que l'abonnement se rejoue à chaque renouvellement.
- **Elle protège contre le churn.** Un client investi part beaucoup moins qu'un simple abonné (voir section 3).
- **Elle oblige tout le funnel à bien marcher** : il faut acquérir, faire vivre le moment aha, retenir et convertir pour qu'elle monte.

**Les métriques d'appui (le tableau du lundi)**

| Étape | Métrique d'appui | Pourquoi |
|---|---|---|
| Acquisition | Nouveaux inscrits par canal | Vérifier que YouTube reste le moteur |
| Activation | % d'inscrits ayant vu leur patrimoine net sous 7 jours | Le moment aha, premier levier de tout le reste |
| Rétention | Utilisateurs actifs hebdo, taux de synchros en erreur | Le signal d'alerte avant le churn |
| Revenu | Conversion gratuit vers payant, churn au renouvellement, ARR | Le revenu d'aujourd'hui (80 % abonnements en 2024) |
| Investissement | % d'abonnés avec un produit Finari, encours moyen par client | Le pont vers la queen metric |
| Recommandation | Inscrits parrainés, NPS | Le carburant gratuit de l'acquisition |

**Le contre-poids** : la collecte nette ne doit pas être poussée au détriment du conseil. On la regarde toujours à côté du churn des investisseurs et des réclamations, pour rester un conseiller crédible et conforme (Finari est une entreprise d'investissement agréée ACPR).

## Trois fuites de revenu probables

Ces trois fuites sont des hypothèses à tester dans HubSpot et les données produit ; chacune vient d'un signal public.

| Fuite | Où ça fuit | Indice public | Ce qu'on ferait |
|---|---|---|---|
| 1. Les utilisateurs gratuits jamais monétisés | Entre Activation et Revenu : environ 92 % des utilisateurs ne paient pas (8 % payants en 2024) et une partie ne voit jamais le moment aha | 50 000 payants sur 600 000 utilisateurs en 2024 | Onboarding qui pousse à la 2e synchro, essai Plus déclenché au bon moment (quand la limite bloque), relances HubSpot par persona |
| 2. Les abonnés qui ne deviennent jamais investisseurs | Entre Revenu et Investissement : Finari voit le patrimoine du client chez les concurrents (assurance-vie à frais élevés, livrets dormants) sans le capter | Le scanner de frais détecte ces frais ; 200 M€ d'encours face à plus de 120 Md€ suivis dans l'app (chiffre 2024) | Score "argent transférable" dans HubSpot, séquences de transfert vers Finary Life, bascule vers Finary One au-delà de 500 k€ |
| 3. Le churn évitable au renouvellement | À l'échéance annuelle : paiement surprise, demandes de résiliation, synchros cassées non résolues | 25 % d'avis à 1-2 étoiles sur Trustpilot, souvent sur la résiliation et le support | Rappel avant renouvellement avec la valeur obtenue (frais économisés), alerte synchro en erreur vers le support, offre de downgrade Lite plutôt que départ |

La fuite 2 est probablement la plus grosse en euros : chaque point d'encours capté sur le patrimoine déjà visible dans l'app vaut bien plus qu'un abonnement.

## Dans HubSpot

Pour piloter tout cela, HubSpot doit recevoir les données produit (synchros, connexions, encours), pas seulement les emails et les ventes.

**Lifecycle stages proposés**

| Stage HubSpot | Définition Finari | Déclencheur |
|---|---|---|
| Subscriber | Abonné newsletter ou YouTube identifié | Inscription newsletter |
| Lead | Compte gratuit créé | Inscription app |
| Marketing Qualified Lead | Moment aha atteint | 2 comptes ou plus synchronisés |
| Opportunity | Essai Plus en cours ou transfert d'épargne initié | Début d'essai, début de souscription |
| Customer | Abonné payant ou client investi | Paiement, premier versement |
| Evangelist | Client qui parraine | Premier filleul inscrit |
| Other (Finary One) | Patrimoine de plus de 500 k€, suivi par un gestionnaire | Seuil d'encours ou demande de RDV |

**Propriétés de contact à créer**

- Persona (curieux, autonome, entrepreneur, patrimoine établi)
- Canal d'acquisition et vidéo d'origine
- Date du moment aha, nombre de comptes synchronisés, synchros en erreur
- Plan (gratuit, Lite, Plus, Pro) et date de renouvellement
- Patrimoine net suivi (tranche), encours chez Finari, frais détectés chez les concurrents
- Dernière connexion, sessions des 30 derniers jours
- NPS, nombre de filleuls

**Workflows prioritaires**

1. **Activation** : J+1, J+3, J+7 sans 2e synchro, envoyer un guide de connexion.
2. **Upsell** : limite de synchros atteinte, proposer l'essai Plus.
3. **Transfert** : frais élevés détectés, proposer Finary Life avec le calcul de l'économie.
4. **Anti-churn** : 30 jours avant renouvellement, récapitulatif de la valeur ; synchro en erreur depuis 7 jours, ticket support.
5. **Montée en gamme** : patrimoine supérieur à 500 k€, tâche pour un gestionnaire Finary One.

## Pitch de 2 minutes

Environ 280 mots, à lire à voix haute en 2 minutes.

> **[0:00 – Le client]** Le client de Finari, c'est un Français de 25 à 45 ans qui veut reprendre la main sur son argent sans dépendre de son banquier. Il apprend seul, sur YouTube, et il veut tout voir au même endroit.
>
> **[0:20 – Comment il arrive]** Il arrive par le contenu : 725 000 abonnés YouTube, un livre à 75 000 exemplaires, zéro euro de publicité en 2024. Il télécharge l'app gratuite.
>
> **[0:35 – Le moment aha]** Le déclic arrive quand il connecte deux comptes et voit pour la première fois son patrimoine net complet. À partir de là, il revient chaque semaine.
>
> **[0:50 – Pourquoi il reste, pourquoi il part]** Il reste parce que Finari devient son tableau de bord, puis parce que son argent y est investi. Il part quand les synchros cassent, quand l'abonnement lui semble cher pour "regarder", ou quand la résiliation se passe mal.
>
> **[1:10 – Les fuites]** On voit trois fuites : 92 % d'utilisateurs qui ne paient pas, des abonnés dont l'épargne reste chez les concurrents alors qu'on la voit, et un churn évitable au renouvellement.
>
> **[1:30 – La queen metric]** Le lundi matin, le CEO regarde une seule chose : la collecte nette de la semaine, l'argent nouveau confié à Finari moins les sorties. Parce que regarder son patrimoine ne coûte rien, mais confier son argent, c'est la preuve de la confiance. C'est elle qui fait passer Finari de 200 millions à 5 milliards d'encours.

## Le challenge : pourquoi cette métrique et pas une autre

| "Pourquoi pas…" | Réponse |
|---|---|
| … le nombre d'utilisateurs (850 000) ? | C'est une métrique de vanité : 92 % ne paient pas. Elle monte avec YouTube même si le produit ne crée pas de valeur. |
| … les utilisateurs actifs (WAU/MAU) ? | Elle mesure l'habitude, pas la confiance. Un client peut regarder son patrimoine chaque jour sans jamais rien confier. On la garde comme métrique d'appui de rétention. |
| … l'ARR (10 M€) ? | C'est un résultat, il arrive trop tard pour agir le lundi. Et il est porté à 80 % par l'abonnement, qui plafonne : l'abonnement se rejoue chaque année, l'encours rapporte tant qu'il reste. |
| … le nombre d'abonnés payants ? | Bonne métrique de monétisation, mais elle ignore Finary Life, la crypto et Finary One, où est la croissance annoncée. |
| … l'encours total ? | Il bouge avec la bourse : un krach le fait baisser sans que l'équipe ait rien fait de mal. La collecte nette isole ce que l'équipe contrôle. |
| … le NPS ? | Utile mais déclaratif et lent. La collecte nette, c'est la satisfaction prouvée par l'argent. |
| Et si on pousse la collecte au détriment du client ? | On la lit toujours avec le churn des investisseurs et les réclamations. Finari est un conseiller agréé : la confiance est l'actif. |

## Guide d'entretien : des questions qui reviennent en chiffres

Chaque question appelle un chiffre et sert à confirmer ou tuer une hypothèse de la fiche une page. Méthode : demander le chiffre, puis **« depuis quand ? »**, puis une seule relance **« pourquoi ? »** pour descendre d'un niveau sous l'iceberg. Noter chaque réponse avec sa source, par exemple « CEO ; lundi ».

Les réponses ci-dessous sont **estimées** à partir des chiffres publics de Finary, en attendant les vraies réponses en entretien. Une réponse marquée « hypothèse » n'a pas de chiffre public derrière : c'est une estimation à faire confirmer ou corriger par la personne interviewée.

| # | Thème | Question chiffrée | Hypothèse testée | Réponse estimée (chiffre · depuis quand · pourquoi) | Source (qui ; quand) |
|---|---|---|---|---|---|
| 1 | Argent | Quelle part du revenu vient des clients qui rapportent le plus, et quelle part est abonnement vs commissions ? | Deux moteurs de revenu | **80 % du revenu vient des ~8 % d'utilisateurs payants** (50 000 sur 600 000). Abonnement environ 80 %, commissions environ 20 %. Depuis : 2024. Pourquoi : jusqu'en 2025, l'abonnement était le seul produit payant ; la part des commissions monte avec Finary Life. | L'Essentiel de l'éco ; 2024 |
| 2 | Argent | Combien rapporte sur 12 mois un abonné Plus seul, et un abonné Plus qui a aussi Finary Life ? | L'encours vaut plus que l'abonnement | **Plus seul : 150 €/an. Plus + Finary Life : environ 250 €/an** (150 € + environ 100 € de marge sur un contrat de 20 k€). Depuis : lancement de Finary Life en 2025. Pourquoi : l'encours rapporte chaque année en plus de l'abonnement. | Tarifs Primebanque, oct. 2026 ; hypothèse pour le contrat moyen et la marge |
| 3 | Argent | Sur les 200 M€ d'encours, quel pourcentage appartient à des abonnés payants ? | Le payeur est l'investisseur | **Environ 70 %** (hypothèse). Depuis : 2025. Pourquoi : les payants sont les plus engagés et ont les plus gros patrimoines ; Finary One (50 M€) vise les patrimoines de plus de 500 k€. | Lettre aux actionnaires 2026 pour les 200 M€ et 50 M€ ; hypothèse pour le %. |
| 4 | Douleur | Quel chiffre regardez-vous en premier le lundi, et quelle était sa valeur ce matin ? | Queen metric | **L'ARR (10 M€, +50 % en un an) et les utilisateurs (850 000)** sont les chiffres que Finary met en avant. Depuis : fin 2025. Pourquoi : ce sont les chiffres des investisseurs de la Série B ; l'objectif de 5 Md€ d'encours suggère que l'encours devient prioritaire. | Lettre aux actionnaires 2026 ; FrenchWeb, sept. 2025 |
| 5 | Douleur | Quel chiffre vous a inquiété le mois dernier, et de combien a-t-il bougé ? | Fuite non prévue | **Le taux de synchros en erreur** (hypothèse). Depuis : 2025. Pourquoi : Finary a racheté Affluent spécifiquement pour régler la synchronisation, et prévoit une base patrimoniale indépendante des synchros en 2026. | Lettre aux actionnaires 2026 |
| 6 | Douleur | Quel pourcentage de synchros échoue chaque semaine, et combien de tickets support cela génère ? | Fuite 1 : abonnés au cœur cassé | **5 à 10 % des connexions par semaine** (hypothèse). Le support a triplé et **60 % des demandes sont traitées par l'IA**. Depuis : 2025. Pourquoi : certaines banques coupent leurs flux, ce qui oblige des mises à jour manuelles. | Lettre aux actionnaires 2026 ; Primebanque ; hypothèse pour le % |
| 7 | Clients | Quel pourcentage des abonnés annuels ne renouvelle pas, et à quel mois de vie part le plus de monde ? | Churn au renouvellement | **30 à 40 % ne renouvellent pas, avec un pic au mois 12** (hypothèse). Depuis : passage aux formules annuelles. Pourquoi : paiement annuel d'avance perçu comme une surprise ; 25 % des avis Trustpilot sont à 1-2 étoiles, souvent sur la résiliation. | Trustpilot, 614 avis ; hypothèse pour le % |
| 8 | Clients | Quel pourcentage des essais de 14 jours devient payant, par taille de portefeuille ? | Fuite 2 : le mur essai vers payant | **20 à 30 % au global, moins de 10 % sous 10 k€ de patrimoine** (hypothèse). Depuis : hausse de Plus à 149,99 €. Pourquoi : pour un petit portefeuille, 150 €/an pèse lourd face aux frais économisés. | Tarifs Primebanque ; hypothèse pour les % |
| 9 | Clients | Combien de jours entre l'inscription et 3 comptes connectés, et quel pourcentage y arrive en 7 jours ? | Moment aha | **Environ 40 % y arrivent en 7 jours, la plupart dès le premier jour** (hypothèse). Depuis : toujours. Pourquoi : la version gratuite limite à 2 synchros, ce qui freine le 3e compte. | Tarifs Primebanque pour la limite ; hypothèse pour le % |
| 10 | Clients | Quelle est la rétention à 4 semaines des inscrits avec 3 comptes ou plus, comparée aux autres ? | Le moment aha prédit la rétention | **Environ 2 fois plus élevée** (hypothèse, courante pour les apps d'agrégation). Pourquoi : avec 3 comptes, le patrimoine affiché est assez complet pour devenir un réflexe. | Hypothèse |
| 11 | Clients | Combien de jours entre la première visite et le premier euro investi via Finary ? | Fuite 3 : suivi n'est pas investi | **Plusieurs mois, environ 6** (hypothèse). Depuis : 2025, avec les premiers produits d'investissement. Pourquoi : il faut d'abord faire confiance à l'outil de suivi avant de lui confier son argent. | Hypothèse |
| 12 | Croissance | Parmi les clients avec le plus d'encours, quel pourcentage vient de YouTube, du parrainage, du SEO ? | Canaux d'acquisition | **YouTube en tête, probablement plus de 50 %** (hypothèse). Depuis : 2024. Pourquoi : YouTube est le « principal moteur de croissance », 725 000 abonnés, 0 € d'acquisition payante. | L'Essentiel de l'éco ; lettre aux actionnaires 2026 |
| 13 | Croissance | Sur le patrimoine suivi dans l'app, quel montant appartient à des utilisateurs qui n'ont rien investi chez Finary ? | Fuite 3 : suivi n'est pas investi | **Plus de 99 %.** Plus de 75 Md€ suivis contre 200 M€ d'encours, soit environ 0,3 % capté. Depuis : 2024. Pourquoi : les utilisateurs voient leur argent dans Finary mais le laissent à leur banque ou leur courtier. | Lettre aux actionnaires 2026 ; Profession CGP |
| 14 | Croissance | Si vous embauchiez une personne demain, dans quelle équipe, et quel chiffre devrait-elle faire bouger ? | Priorité réelle | **Produit investissement** (PEA, CTO, gestion libre, agent IA annoncés pour 2026), pour faire monter l'encours. Depuis : Série B, sept. 2025. Pourquoi : l'équipe est passée de 45 à 70 personnes et l'objectif est 5 Md€ d'encours en trois ans. | Lettre aux actionnaires 2026 ; FrenchWeb |

**Ce que les réponses disent déjà** : la fuite 3 (suivi n'est pas investi) est la seule appuyée par un chiffre public fort, environ 0,3 % du patrimoine suivi est capté. C'est l'argument principal pour faire de l'encours la queen metric.

**Questions à ne pas poser, et leur version chiffrée**

| Question perdue | Pourquoi elle est perdue | Version chiffrée |
|---|---|---|
| « Quel CRM utilisez-vous ? » | Parle d'outil, pas du business | « Combien de jours entre l'inscription et le premier paiement ? » |
| « Le churn est-il un problème ? » | Oui ou non | « Quel pourcentage d'abonnés part chaque mois, et depuis quand ? » |
| « L'IA pourrait-elle vous aider ? » | Question qui oriente la réponse | « Combien de tickets support par semaine, et combien de temps pour en traiter un ? » |

## Sources

- [Lettre aux actionnaires 2026 de Finary](https://finary.com/fr/actualites-produit/lettre-aux-actionnaires-2026) : utilisateurs, ARR, encours, YouTube, feuille de route
- [Finary.com (présentation, agréments)](https://finary.com/llms.txt) : Finary One, statut ACPR, ORIAS, MiCA
- [Primebanque, tarifs Finary](https://www.primebanque.fr/finary/) : prix des plans au 8 octobre 2026
- [L'Essentiel de l'éco, Mounir Laggoune](https://lessentieldeleco.fr/3421-mounir-laggoune-finary/) : 0 € d'acquisition payante, 50 000 payants en 2024
- [FrenchWeb, Série B de 25 M€](https://www.frenchweb.fr/finary-leve-25-millions-deuros-pour-accelerer-sur-lia-appliquee-a-la-gestion-de-patrimoine/457143) : investisseurs, objectif de 5 Md€
- [Profession CGP, Finary One](https://www.professioncgp.com/article/les-acteurs/actu/cette-fintech-qui-veut-disrupter-la-gestion-privee.html) : modèle de gestion privée, 120 Md€ suivis
- [Trustpilot, avis Finary](https://ca.trustpilot.com/review/finary.com) : note 3,9/5 sur 614 avis
