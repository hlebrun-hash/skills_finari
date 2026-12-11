# Forecast au 31 décembre 2026 · deux nombres qu'on défend

Exercice du jour 2 (15:15) : « Combien on signe d'ici le 31 décembre ? ». Pour Finary, « signer » veut dire **un gratuit qui passe payant**, et le montant est le prix annuel de l'offre.

**Les données sont fictives** : 30 passages en cours (`upgrades_raw.csv`), générés pour l'exercice avec les vraies offres et les vrais prix de Finary (Lite 54,99 €, Plus 149,99 €, Pro 349,99 € par an). Le prix de Finary One n'est pas public : la proposition à 2 500 € par an est une hypothèse.

## Les deux nombres

| | Passages comptés | Forecast (€ d'ARR) |
|---|---|---|
| Pipeline total (somme des montants, ce qu'on ne doit pas annoncer) | 16 | 4 079,87 € |
| **Forecast brut** (montant × probabilité de l'étape) | 16 | **1 907,98 €** |
| **Forecast nettoyé** (sans les drapeaux rouges) | 11 | **1 889,48 €** |

**Ce qu'on a retiré, et pourquoi** (requête 5 de `forecast.sql`) :

| Passage | Étape | Raison |
|---|---|---|
| up02 | inscrit | Date de passage déjà dépassée (26 nov.) |
| up13 | 3 comptes connectés | Date de passage déjà dépassée (3 déc.) |
| up05 | inscrit | 60 jours sans activité (plus de 45) |
| up27, up29 | proposition Finary One | Pas de montant : le prix n'est pas fixé |

**Le vrai risque : la baleine.** Une seule proposition Finary One (up28, 2 500 € par an) fait **61 % du pipeline** et **1 500 € sur les 1 889 € du forecast nettoyé**. Sans elle, le forecast tombe à **389 €**. C'est le drapeau rouge « un deal qui porte un tiers du pipeline » : on la vérifie à la main avant d'annoncer quoi que ce soit (le conseiller a-t-il eu un oui ? le prix est-il validé ?).

## Les probabilités par étape

Une étape est un fait sur l'utilisateur, pas une impression.

| Étape | Critère de sortie (l'utilisateur a…) | Probabilité | D'où elle vient |
|---|---|---|---|
| `signed_up` | créé un compte, moins de 3 comptes connectés | 5 % | 8 % des utilisateurs paient, beaucoup moins en 3 semaines (hypothèse) |
| `accounts_connected` | connecté 3 comptes (moment aha) | 15 % | Hypothèse |
| `trial` | démarré l'essai Plus de 14 jours | 40 % | Médiane RevenueCat 2026 des essais : 37 à 42 % |
| `quote` | reçu une proposition Pro ou Finary One d'un conseiller | 60 % | Hypothèse |

Elles sont à recaler sur l'historique 2026 : sur 10 essais démarrés, combien ont payé ?

## Rejouer

1. Supabase > SQL Editor : lancer le bloc 1 de [`forecast.sql`](forecast.sql) (création de la table).
2. Table Editor > `upgrades_raw` > Import data from CSV : `upgrades_raw.csv`.
3. Lancer les requêtes 3 à 6 : forecast brut, forecast nettoyé, ce qui a été retiré, la baleine.

Résultats vérifiés sur PostgreSQL 16 le 11 décembre 2026.
