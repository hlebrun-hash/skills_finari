# Jour 1 · Teardown augmenté : ce que l'IA a corrigé, ce qu'elle a inventé

Exercice du jour 1 (13:25) : faire relire notre fiche Finary par un agent de recherche avec accès au web, lui poser les 5 questions du cours, puis comparer. Chaque chiffre doit avoir son lien ; sans lien, pas de chiffre.

**Comment on l'a fait.** Notre fiche ([01-fiche-aarrr.md](01-fiche-aarrr.md)) et notre analyse ([04-analyse-client-d2c-complete.md](04-analyse-client-d2c-complete.md)) ont été écrites avec l'aide d'une IA. Le 11 décembre 2026, on les a relues avec un agent de recherche web (Claude, à la place de Dust), en ouvrant chaque source : les lettres aux actionnaires de Finary 2025 et 2026, et le forum de la communauté Finary.

Les 5 questions du cours : 1. Qui est le client (chaque segment) ? 2. Comment arrive-t-il (chaque canal) ? 3. Qu'est-ce qui le fait rester ? 4. Qu'est-ce qui le fait partir ? 5. Quelle métrique le CEO doit-il regarder, et pourquoi ?

## Ce que l'IA a corrigé

| # | Ce qu'on avait | Ce que disent les sources | Ce qu'on garde |
|---|---|---|---|
| 1 | « 600 000 utilisateurs en 2024, dont 50 000 payants : 8 % » | La lettre 2025 de Finary dit **500 000 utilisateurs** fin 2024. Avec 50 000 payants, ça fait **10 %**, pas 8 %. Le 600 000 vient de la presse (L'Essentiel de l'Éco) | Le taux dépend du dénominateur : il faut fixer la définition avant de piloter. On garde 8 % comme point de départ du pari, avec cette réserve écrite |
| 2 | La lettre 2026 donnerait le nombre de payants | La lettre 2026 ne donne **ni nombre ni part de payants**. Elle donne 850 000 utilisateurs (×3 en un an), 10 M€ d'ARR (+50 %), 200 M€ d'actifs, 70 salariés | Le nombre de payants reste une hypothèse à demander au CEO |
| 3 | Deux moments aha différents dans nos fichiers : 2 comptes (analyse, pitch) et 3 comptes (fiche) | La version gratuite limite à 2 synchros : c'est au 3e compte que l'utilisateur bute sur la limite | **3 comptes connectés**, partout |
| 4 | Deux queen metrics différentes : collecte nette (analyse) et actifs hebdo avec un portefeuille sain (fiche) | Les deux se défendent ; la collecte bouge lentement et ne concerne qu'une minorité | **Actifs hebdo avec un portefeuille sain** ; la collecte nette reste l'alternative |
| 5 | Fuite « synchros cassées » appuyée sur une hypothèse | La lettre 2026 annonce « les fondations d'un système de synchronisation résilient au T1 2026 », et le forum compte de nombreux fils sur des synchros cassées et des abonnés qui partent (« Ras-le-bol général : synchronisation HS », « Finary trop cher ? ») | La fuite est confirmée qualitativement ; son taux reste à mesurer |
| 6 | Rien sur le support | La lettre 2026 dit que **60 % des demandes de support** sont traitées instantanément par l'IA | Ajouté : ça renforce le choix d'agents qui préparent et d'un humain qui valide les cas sensibles |

## Ce que l'IA a inventé

Des chiffres sans source, qui sonnaient juste. Ils restent dans nos fichiers marqués « hypothèse », jamais présentés comme des faits.

| # | Ce qui avait été écrit | Pourquoi c'est inventé | Ce qu'on en fait |
|---|---|---|---|
| 1 | « 5 à 10 % de connexions en échec par semaine » | Aucune source publique ; Finary ne publie pas ce taux | Hypothèse ; question n° 1 à poser au CEO |
| 2 | « 20 à 30 % de conversion essai → payant, moins de 10 % sous 10 k€ de patrimoine » | Aucune source Finary ; seul le repère RevenueCat (37 à 42 % pour les essais) est public | On utilise le repère RevenueCat, marqué comme benchmark |
| 3 | « Cœur de cible : 25-40 ans, urbain » | Déduit de l'audience YouTube et des prix, aucun chiffre publié | Hypothèse à vérifier dans les données produit |
| 4 | « Panier moyen de 120 à 130 € par payant » | Calculé à rebours pour coller à l'ARR ; l'ARR inclut aussi des commissions (20 % en 2024 selon la lettre 2025) | Notre estimation, utilisée seulement pour des ordres de grandeur |
| 5 | « 0 € d'acquisition payante en 2024 » | Absent des lettres 2025 et 2026 | À sourcer ou à retirer du pitch |

## Ce qu'on en retient

- L'IA a surtout été utile pour **trouver nos contradictions** (aha, queen metric, dénominateur), pas pour trouver de nouveaux chiffres.
- Ses erreurs ne sont pas des erreurs de calcul : ce sont des **chiffres plausibles sans source**. La règle du cours (« pas de lien, pas de chiffre ») les a tous fait sortir.

## Sources

- [Finary, lettre aux actionnaires 2026](https://finary.com/fr/actualites-produit/lettre-aux-actionnaires-2026) (26 février 2026)
- [Finary, lettre aux actionnaires 2025](https://finary.com/fr/actualites-produit/lettre-aux-actionnaires-2025)
- [L'Essentiel de l'Éco, Mounir Laggoune (Finary)](https://lessentieldeleco.fr/3421-mounir-laggoune-finary/)
- [Forum Finary : « Ras-le-bol général : synchronisation HS depuis des années »](https://community.finary.com/t/ras-le-bol-general-synchronisation-hs-depuis-des-annees-service-non-rendu-remboursement/32756)
- [Forum Finary : « Finary trop cher ? »](https://community.finary.com/t/finary-trop-cher/29930)
- [RevenueCat, State of Subscription Apps 2026](https://www.revenuecat.com/state-of-subscription-apps-2026/)
