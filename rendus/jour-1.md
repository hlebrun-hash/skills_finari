# Jour 1 · lundi 7 décembre 2026 · Comprendre le business

**La question du jour (checkpoint 1) : « Comment Finary gagne de l'argent, et où en perd-il ? »**

## La réponse d'abord (Minto)

Finary gagne de l'argent surtout avec ses **abonnements** (Lite 54,99 €, Plus 149,99 €, Pro 349,99 € par an), qui faisaient environ 80 % du revenu en 2024, puis avec des commissions (crypto, Finary Life, Finary One). Environ 10 M€ d'ARR fin 2025 pour 850 000 utilisateurs.

Il en perd à deux endroits surtout : **92 % des utilisateurs ne paient jamais**, et **l'argent que Finary voit dans l'app n'est presque jamais investi chez Finary** (0,3 % capté).

Notre pari pour l'année : **passer de 8 % à 12 % d'utilisateurs payants en 2027**.

## Les critères du jour, et où les trouver

Critères repris des slides du jour 1 (checkpoint 1, « What I listen for ») et du récap du jour 1.

| Critère des slides | Notre rendu | Où |
|---|---|---|
| La réponse d'abord (Minto) | Ci-dessus | Ce fichier |
| La queen metric | Utilisateurs actifs hebdo avec un portefeuille sain | Ci-dessous ; [fiche AARRR](../contexte/01-fiche-aarrr.md#la-queen-metric) |
| Le funnel (AARRR) | Les 5 étapes avec leur métrique | Ci-dessous ; [fiche AARRR](../contexte/01-fiche-aarrr.md#le-funnel-aarrr) |
| Deux fuites avec un chiffre | Fuite 1 : environ 4 M€ d'ARR par an ; fuite 2 : environ 7 M€ par an et par point capté | Ci-dessous |
| Chaque chiffre a sa source (« CEO », source publique, « notre estimation ») | Sources en bas de chaque fiche, hypothèses marquées | [contexte/](../contexte/) |
| Le brief d'une page (4 questions) avant de construire | Modèle et exemple rempli | [03-4-questions-avant-de-construire.md](../contexte/03-4-questions-avant-de-construire.md) |
| L'interview du CEO (questions dont la réponse est un chiffre) | 14 questions et réponses estimées | [02-questions-entretien.md](../contexte/02-questions-entretien.md) |
| Le pari et ses hypothèses (récap J1 : « les 8 % sur quelle base ? les 12 %, combien de payants et quel revenu ? ») | Analyse complète | [05-objectif-conversion-8-a-12.md](../contexte/05-objectif-conversion-8-a-12.md) |
| Pitch de 2 minutes et défense de la métrique | Texte à lire et réponses aux « pourquoi pas… » | [04-analyse-client-d2c-complete.md](../contexte/04-analyse-client-d2c-complete.md#pitch-de-2-minutes) |
| Teardown augmenté avec un agent de recherche (ce que l'IA a corrigé, ce qu'elle a inventé) | 6 corrections et 5 inventions repérées, sources datées (fait avec Claude et une recherche web, à rejouer dans Dust) | [07-teardown-ia.md](../contexte/07-teardown-ia.md) |

## Le business sur une page

| Étape AARRR | Ce qui se passe chez Finary | Métrique |
|---|---|---|
| Acquisition | YouTube du fondateur (725 000 abonnés), SEO, livre, parrainage ; 0 € de publicité en 2024 | Nouveaux inscrits par canal |
| Activation | L'inscrit connecte ses comptes et voit tout son patrimoine | % d'inscrits avec 3 comptes connectés sous 7 jours |
| Rétention | Il revient chaque semaine regarder son patrimoine | Actifs hebdo, % de synchros en erreur |
| Revenu | Essai Plus 14 jours, puis abonnement ; commissions | Conversion essai → payant, churn, ARR |
| Recommandation | Parrainage, communauté | Inscrits parrainés, NPS |

**Le moment aha** : l'utilisateur a **au moins 3 comptes connectés**. Il voit son patrimoine net complet sur un écran. C'est aussi là qu'il bute sur la limite gratuite (2 synchros) : l'aha et le passage au payant tombent au même endroit (seuil de 3 = hypothèse à calibrer).

**La queen metric** : les **utilisateurs actifs hebdo avec un portefeuille sain** (3 comptes connectés et aucune synchro cassée). Elle réunit l'aha et la fiabilité, et l'équipe peut la faire bouger chaque semaine. Alternative défendable, étudiée dans l'analyse complète : la collecte nette hebdomadaire (l'argent investi via Finary moins les sorties), plus lente à bouger.

## Deux fuites, chiffrées

Formule du cours : **fuite en € = volume × écart de taux × valeur**. Les chiffres viennent de sources publiques ; ce qui est estimé est marqué.

| Fuite | Calcul | Ordre de grandeur |
|---|---|---|
| **1. Les gratuits jamais monétisés** (Activation → Revenu) | 850 000 utilisateurs × 4 points d'écart entre 8 % et 12 % = 34 000 payants manquants × environ 125 € par an et par payant (notre estimation, entre Lite et Plus) | **environ 4 M€ d'ARR par an** |
| **2. Suivi, mais pas investi chez Finary** (Revenu → Investissement) | Plus de 75 Md€ suivis dans l'app contre environ 200 M€ investis via Finary, soit 0,3 % capté. Chaque point de plus capté = 750 M€ d'encours × 0,99 % de frais Finary Life | **environ 7 M€ par an et par point capté** |
| 3. Synchros cassées chez les payants (Rétention) | 5 à 10 % de connexions en échec par semaine (hypothèse) ; churn au renouvellement non public | À chiffrer avec les données internes |

La fuite 1 est celle de notre pari : c'est elle que le CRM du jour 2 et les agents du jour 3 attaquent.

## Ce qu'on retient du jour 1

- La théorie des contraintes nous a fait choisir **un seul goulot** : la conversion gratuit → payant, pas l'acquisition (Finary attire déjà 850 000 personnes sans publicité).
- Le dénominateur des « 8 % » doit être fixé avant de piloter (actifs 30 jours dans notre base Supabase), sinon le taux bouge sans que rien ne change.

Fichiers du jour : [slides](../atelier/jour-1/CRM-for-Revenue-Jour1-slides.pdf), [récap Finary](../atelier/jour-1/Recap-J1-Finary.pdf), [`contexte/`](../contexte/).
