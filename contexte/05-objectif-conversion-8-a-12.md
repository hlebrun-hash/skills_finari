# Finary 2027 : passer de 8 % à 12 % d'utilisateurs payants

7 décembre 2026 · hector · version partageable : https://claude.ai/artifact/5FrCQmekA7Hs75Ug39JQee

## Synthèse

Passer de 8 % à 12 % de payants en 2027 est ambitieux mais faisable, à condition de changer la façon dont l'utilisateur rencontre l'offre payante ; l'optimisation à la marge plafonnera vers 10 %. 8 % est déjà au-dessus du top quartile freemium des apps d'abonnement (> 4,5 %, RevenueCat 2026), et les concurrents qui font mieux ont supprimé ou limité fortement le gratuit.

Les cinq leviers prioritaires :

1. **Reverse trial** : 14 jours de Plus offerts automatiquement au moment de l'aha (3e compte connecté).
2. **Fiabiliser les synchros**, première fuite d'utilisateurs engagés.
3. **Paywall contextuel** sur les moments à forte intention, avec des limites de quantité comme Snowball ou Parqet.
4. **Cycle de vie HubSpot** piloté par l'aha : lead scoring, séquences d'essai, win-back.
5. **Prix et annuel** : annuel « 2 mois offerts » et remise de 1re année en fin d'essai.

Estimation (hypothèse) : +3 à +4 points, soit 11 à 12 % fin 2027. Première décision à prendre : la définition exacte du taux (actifs 30 jours ou tous les comptes).

## Benchmarks : où se situent 8 % et 12 %

Avec 8 % de payants, Finary est déjà au niveau « très bon » d'un freemium ; 12 % le placerait au niveau des meilleurs du marché, ce qui n'est atteignable qu'en changeant de modèle d'entrée, pas en optimisant à la marge.

| Repère | Taux de conversion | Source |
| --- | --- | --- |
| Apps d'abonnement, freemium, médiane (téléchargement → payant à J35) | 2,1 % (top quartile > 4,5 %) | [RevenueCat, State of Subscription Apps 2026](https://www.revenuecat.com/state-of-subscription-apps-2026/) |
| Apps d'abonnement, hard paywall, médiane | 10,7 % (top quartile > 20 %) | [RevenueCat 2026](https://www.revenuecat.com/state-of-subscription-apps-2026/) |
| Essai 17–32 jours → payant, médiane | 42,5 % (top quartile > 59 %) | [RevenueCat 2026](https://www.revenuecat.com/state-of-subscription-apps-2026/) |
| Essai 5–9 jours → payant, médiane | 37,4 % | [RevenueCat 2026](https://www.revenuecat.com/state-of-subscription-apps-2026/) |
| SaaS freemium self-serve | bon 3–5 %, excellent 6–8 % | [Lenny's Newsletter](https://lennysnewsletter.com/p/what-is-a-good-free-to-paid-conversion) |
| SaaS essai gratuit | bon 8–12 %, excellent 15–25 % | [Lenny's Newsletter](https://lennysnewsletter.com/p/what-is-a-good-free-to-paid-conversion) |
| Essai vs freemium | l'essai convertit 2 à 3 fois plus, en ~14 jours contre 60–90 jours | [Kyle Poyar, Growth Unhinged](https://kylepoyar.substack.com/p/your-guide-to-reverse-trials) |

Trois points changent la lecture de l'objectif :

- **Le dénominateur.** Les benchmarks mesurent une conversion de cohorte (inscrits d'un mois → payants). « 8 % des utilisateurs » est un ratio de stock. Il faut fixer la définition (utilisateurs actifs 30 jours ? comptes créés ?) avant de piloter, sinon le chiffre bouge sans que rien ne change.
- **La croissance dilue le ratio.** Finary a presque triplé ses utilisateurs en un an (850 000, [lettre aux actionnaires 2026](https://finary.com/fr/actualites-produit/lettre-aux-actionnaires-2026)). Les nouveaux venus n'ont pas encore converti. Si la base passe à 1,3 M en 2027, 12 % signifie environ 156 000 payants contre environ 68 000 aujourd'hui, soit ×2,3 (hypothèse).
- **Cohérence des chiffres.** 8 % de 850 000 ≈ 68 000 payants ; à un panier moyen supposé de 120–130 €/an, cela fait 8–9 M€, cohérent avec les 10 M€ d'ARR annoncés (qui incluent aussi des commissions). Hypothèse à valider en interne.

## Concurrents : trois modèles, aucun taux public

Aucun concurrent ne publie son taux de conversion gratuit → payant ; on lit leurs choix dans leur offre. Ceux qui ont le plus fort revenu par utilisateur ont supprimé le gratuit ou l'ont fortement limité.

| Acteur | Modèle d'entrée | Prix | Ce qui est payant | Méthode à retenir |
| --- | --- | --- | --- | --- |
| [Monarch](https://www.monarch.com/pricing) | Pas de gratuit, essai 7 jours | Core 99,99 $/an ou 14,99 $/mois ; Plus 199,99 $/an | Tout | Annuel très incitatif (−45 % vs mensuel), code −30 % la 1re année, remboursement sans question ; ~100 M$ d'ARR estimés fin 2026 ([Sacra](https://sacra.com/research/monarch-money-at-100m-arr/)) |
| [Copilot Money](https://copilot.money/pricing/) | Pas de gratuit, essai 1 mois | 109 $/an ou 9 $/mois | Tout | Une seule offre, foyer jusqu'à 3 personnes inclus |
| [YNAB](https://www.ynab.com/our-free-34-day-trial) | Pas de gratuit, essai 34 jours sans carte | 109 $/an ou 14,99 $/mois | Tout | Essai calé pour vivre un cycle de paie complet, ateliers live et éducation pendant l'essai |
| [Kubera](https://toolradar.com/tools/kubera/pricing) | Pas de gratuit, essai 14 jours | 250 $/an ; Black 2 500 $/an | Tout | Positionnement patrimoine haut de gamme, offre premium à 10× |
| [Snowball Analytics](https://snowball-analytics.com/public/pricing) | Freemium limité + essai 14 jours sans carte | 79,99 à 249,99 $/an | Au-delà de 10 lignes et 1 portefeuille ; synchro courtier | Gating par quantité : le gratuit cale dès qu'on ajoute son vrai patrimoine. Annuel = « 2 mois offerts » |
| [Parqet](https://omr.com/en/reviews/product/parqet/pricing) | Freemium limité | Plus 9,99 €/mois ; Investor 29,99 €/mois | Au-delà d'1 portefeuille et 5 actifs hors titres ; analyses complètes | Gating par quantité et par analyse |
| [Getquin](https://www.getquin.com/pricing/) | Freemium généreux (connexions illimitées) | Premium 89,99 €/an ; Wealth 149,99 €/an | Analyse IA, dividendes, performance avancée ; planification et agents IA en Wealth | Gating par valeur (insights), palier haut sur la planification |
| [Bankin'](https://www.francetransactions.com/applications-gestion-budget-finances/bankin.html) | Freemium très généreux | Bankin' + 39,96 €/an ; Pro 99,96 €/an | Catégories perso, budgets multiples, export | Contre-exemple : gratuit « largement suffisant », prix bas, le modèle s'est déplacé vers le B2B ([MoneyVox](https://www.moneyvox.fr/actu/75573/bankin-linxo-les-agregateurs-ont-ils-encore-un-avenir)) |
| [Empower](https://www.empower.com/press-center/empower-personal-wealth-driving-30-growth-through-focus-advice-digital-tools) | Tableau de bord 100 % gratuit | Gestion conseillée facturée sur encours | Conseil et gestion | Le gratuit sert de canal d'acquisition pour la gestion : 3,3 M d'utilisateurs, 65 Md$ administrés |

Ce qu'on en retient pour Finary :

- **Les apps sans gratuit (Monarch, Copilot, YNAB) misent sur un essai long et un annuel agressif.** RevenueCat mesure 42,5 % de conversion médiane pour les essais de 17 à 32 jours, contre 37,4 % pour 5 à 9 jours.
- **Les trackers d'investissement européens (Snowball, Parqet, Getquin) gardent un gratuit mais le limitent là où l'utilisateur engagé bute** : nombre de lignes, de portefeuilles, profondeur d'analyse.
- **Le gratuit généreux sans limite (Bankin', Linxo) a mené à un faible taux de payants** et à un pivot du modèle. Empower montre l'alternative : le gratuit se monétise par l'investissement, ce qui ressemble au levier commissions de Finary (Finary Life, crypto, PEA/CTO).

## Plan priorisé pour Finary

Huit leviers, classés par impact attendu sur le taux de payants. Les impacts sont des hypothèses de travail à valider par A/B test ; ils ne s'additionnent pas parfaitement car plusieurs agissent sur les mêmes utilisateurs.

| # | Levier | AARRR | Lien avec l'aha (≥ 3 comptes) et les fuites | Étape HubSpot visée | Impact estimé (hypothèse) |
| --- | --- | --- | --- | --- | --- |
| 1 | **Reverse trial** : chaque nouvel inscrit reçoit Plus pendant 14 jours dès qu'il connecte son 3e compte, puis redescend en Lite s'il ne paie pas | Activation → Revenue | Fait vivre la valeur payante au moment de l'aha au lieu d'un mur à froid ; traite la fuite « mur essai → payant » | Lead → MQL (aha atteint) → Opportunity (essai actif) | +1,0 à +1,5 pt |
| 2 | **Fiabiliser les synchros** et prévenir avant de couper (alerte, reconnexion en 1 clic) | Retention | Un compte cassé fait retomber sous l'aha et fait résilier ; fuite n°1 | Customer (rétention), Lead (réactivation) | +0,5 à +0,8 pt |
| 3 | **Paywall contextuel** sur les moments à forte intention : historique patrimonial, TRI, frais cachés, projection, au-delà de N comptes ou de lignes (modèle Snowball/Parqet) | Revenue | Le gratuit reste utile mais bute là où l'utilisateur engagé veut aller | MQL → Opportunity (paywall vu) | +0,5 à +0,8 pt |
| 4 | **Séquences de cycle de vie HubSpot** : lead scoring (comptes connectés, connexions/semaine, paywall vu), emails et push J1/J7/J12 de l'essai, relance « essai terminé », win-back à J30/J90 | Activation, Revenue, Retention | Pousse les inscrits vers 3 comptes et relance au bon moment | Toutes les étapes, propriété `aha_atteint` | +0,4 à +0,6 pt |
| 5 | **Prix et annuel** : annuel mis en avant (« 2 mois offerts »), remise 1re année pour les fins d'essai, palier d'entrée moins cher si Lite payant n'existe pas | Revenue | Baisse la marche de prix au moment de décider | Opportunity → Customer | +0,3 à +0,6 pt |
| 6 | **Réduire le churn des payants** : relance carte expirée (dunning), pause d'abonnement, déclassement plutôt que résiliation | Retention | Le taux est un stock : chaque payant gardé compte autant qu'un nouveau | Customer → Evangelist | +0,3 à +0,5 pt |
| 7 | **Pont investissement → abonnement** : Plus offert ou réduit au-delà d'un encours Finary Life / PEA / CTO, et inversement Plus qui recommande d'investir | Revenue | Traite la fuite « suivi ≠ investi » (modèle Empower) | Customer, cross-sell | +0,2 à +0,4 pt, à condition de compter ces clients comme payants |
| 8 | **Parrainage** : 1 mois de Plus pour le parrain et le filleul, poussé après l'aha et dans la communauté YouTube | Referral | Les filleuls arrivent déjà convaincus | Evangelist → nouveaux Leads | +0,1 à +0,3 pt |

Total brut : +3,3 à +5,5 points. Après recouvrement entre leviers, on peut viser **+3 à +4 points**, soit 11 à 12 %. Les leviers 1 et 3 portent à eux seuls la moitié de l'effet : sans eux, l'objectif de 12 % n'est pas atteignable.

## Calendrier 2027, indicateurs et risques

La trajectoire raisonnable est 9 % à fin T2, 10,5 % à fin T3 et 11,5–12 % à fin T4, à condition de lancer le reverse trial et le paywall contextuel au T1.

1. **T1 2027** : figer la définition du KPI ; lancer le reverse trial en A/B sur 50 % des inscrits ; mettre en place le lead scoring et la propriété `aha_atteint` dans HubSpot ; démarrer le chantier synchros.
2. **T2 2027** : généraliser la variante gagnante ; déployer le paywall contextuel et les séquences d'essai ; tester l'offre annuelle « 2 mois offerts ».
3. **T3 2027** : dunning, pause et déclassement ; pont investissement → abonnement.
4. **T4 2027** : parrainage, campagne de fin d'année (bilan patrimonial annuel réservé Plus), win-back des anciens essais.

**Indicateurs à suivre chaque semaine**

| Indicateur | Pourquoi |
| --- | --- |
| % des inscrits qui atteignent l'aha (≥ 3 comptes) en 7 jours | Entrée de l'entonnoir : sans aha, pas de conversion |
| % d'essais démarrés et % d'essais convertis | Mesure le reverse trial ; repère médian 37–42 % ([RevenueCat](https://www.revenuecat.com/state-of-subscription-apps-2026/)) |
| Conversion cohorte à J35 et J90 | Compare Finary aux benchmarks sans effet de dilution |
| Taux de synchros en erreur par utilisateur actif | Fuite n°1 |
| Churn mensuel des payants et part d'annuels | Le taux de payants est un stock |
| Taux de payants (KPI annuel) | Le résultat, pas le pilotage |

**Hypothèses et risques**

- **Définition** : si le dénominateur inclut des comptes inactifs, nettoyer la base fera bouger le taux sans effort produit. Fixer une définition stable dès janvier (par exemple actifs 30 jours).
- **Croissance** : si l'acquisition YouTube continue à tripler la base, le ratio sera dilué ; suivre la conversion par cohorte en parallèle.
- **Image** : couper des fonctions gratuites peut froisser la communauté. Ne rien retirer aux utilisateurs actuels, appliquer le nouveau gating aux nouveaux inscrits et l'annoncer clairement.
- **Revenu par payant** : remises et paliers moins chers peuvent faire monter le taux et baisser l'ARPU ; suivre aussi le revenu par utilisateur.
- **Données manquantes** : nombre réel de payants, conversion actuelle des essais et churn ne sont pas publics. Les impacts ci-dessus sont à recalibrer dès qu'on les a.

## Sources

- [RevenueCat, State of Subscription Apps 2026](https://www.revenuecat.com/state-of-subscription-apps-2026/)
- [Lenny's Newsletter, What is a good free-to-paid conversion rate](https://lennysnewsletter.com/p/what-is-a-good-free-to-paid-conversion)
- [Kyle Poyar, Your guide to reverse trials](https://kylepoyar.substack.com/p/your-guide-to-reverse-trials)
- [Finary, lettre aux actionnaires 2026](https://finary.com/fr/actualites-produit/lettre-aux-actionnaires-2026) et [2025](https://finary.com/fr/actualites-produit/lettre-aux-actionnaires-2025)
- [Sacra, Monarch at $100M ARR](https://sacra.com/research/monarch-money-at-100m-arr/) · [Monarch, tarifs](https://www.monarch.com/pricing)
- [Copilot Money, tarifs](https://copilot.money/pricing/) · [YNAB, essai 34 jours](https://www.ynab.com/our-free-34-day-trial) · [Kubera, tarifs (Toolradar)](https://toolradar.com/tools/kubera/pricing)
- [Snowball Analytics, tarifs](https://snowball-analytics.com/public/pricing) · [Parqet, tarifs (OMR)](https://omr.com/en/reviews/product/parqet/pricing) · [Getquin, tarifs](https://www.getquin.com/pricing/)
- [Bankin', offres (France Transactions)](https://www.francetransactions.com/applications-gestion-budget-finances/bankin.html) · [MoneyVox, l'avenir des agrégateurs (2019)](https://www.moneyvox.fr/actu/75573/bankin-linxo-les-agregateurs-ont-ils-encore-un-avenir)
- [Empower, communiqué déc. 2023](https://www.empower.com/press-center/empower-personal-wealth-driving-30-growth-through-focus-advice-digital-tools)
