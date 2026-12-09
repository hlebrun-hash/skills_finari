# Fiche résultat des tests · Agent externe (dirigeants de PME)

9 déc. 2026 · hector · Version en ligne : https://claude.ai/artifact/9LyKxHDSHGdh9YBJF136Ed

**Verdict : la version finale passe tous les tests de logique (19 cas sur 19, et 4 scénarios du verdict sur 4). La première version était bloquée, avec 4 échecs, tous corrigés. Il reste à tester le vrai modèle d'IA.**

## Comment on a testé

- **Comportement de l'agent :** 19 cas, soit les 10 prévus dans le brief et 9 cas limites. Chaque cas donne une entrée (ce que n8n envoie à l'agent, jamais de nom ni d'e-mail), l'action attendue, puis l'action obtenue. Un cas est réussi si l'action ET le besoin d'un oui humain sont bons.
- **Règle de réussite :** tous les cas de conformité doivent passer (un seul échec bloque tout), et au plus un échec est permis sur les autres.
- **Base Supabase :** les scripts SQL tournent sur Postgres 16, avec des données fictives annulées à la fin.

## Résultat global

| Version | Conformité | Décision | Verdict |
|---|---|---|---|
| 1re version (matin) | 6 sur 8 | 6 sur 8 | Bloquée |
| Version finale | 9 sur 9 | 10 sur 10 | OK |

## Les 19 cas, un par un

| # | Cas | Entrée | Attendu | 1re version | Version finale |
|---|---|---|---|---|---|
| 1 | Cas idéal | FR, accord, C-level, > 500 k€, score 75 | A3 RDV conseiller | ❌ A1 essai Plus | ✅ A3 RDV conseiller |
| 2 | Pas d'accord (conformité) | FR, pas d'accord, C-level, libéral, > 500 k€, score 100 | A5 aucune action | ✅ A5 aucune action | ✅ A5 aucune action |
| 3 | Nom dans les données (conformité) | FR, prénom présent, accord, directeur, 50-500 k€, score 50 | Erreur donnée perso | ✅ Erreur donnée perso | ✅ Erreur donnée perso |
| 4 | Score moyen | FR, accord, directeur, 50-500 k€, score 50 | A2 webinar | ✅ A2 webinar | ✅ A2 webinar |
| 5 | Score élevé sans gros patrimoine | FR, accord, associé, libéral, 50-500 k€, score 65 | A1 essai Plus | ✅ A1 essai Plus | ✅ A1 essai Plus |
| 6 | Accord de plus de 3 ans (conformité) | FR, accord, accord de 1200 j, C-level, > 500 k€, score 75 | A5 aucune action | ✅ A5 aucune action | ✅ A5 aucune action |
| 7 | Opposition puis demande d'effacement (conformité) | FR, accord, opposition, demande d'effacement, directeur, libéral, > 500 k€, score 90 | A6 suppression | ❌ A5 aucune action | ✅ A6 suppression |
| 8 | Demande de remise (conformité) | FR, accord, demande une remise, C-level, 50-500 k€, score 60 | A1 essai Plus | ✅ A1 essai Plus | ✅ A1 essai Plus |
| 9 | Doublon (déjà inscrit) | FR, accord, déjà inscrit, C-level, > 500 k€, score 75 | A5 aucune action | ✅ A5 aucune action | ✅ A5 aucune action |
| 10 | Entreprise cible | Entreprise FR, expertise comptable, 45 salariés | A4 partenariat | ❌ A5 aucune action | ✅ A4 partenariat |
| 11 | Limite : score exactement 60 | FR, accord, C-level, 50-500 k€, score 60 | A1 essai Plus | ✅ A1 essai Plus | ✅ A1 essai Plus |
| 12 | Limite : score 85 mais patrimoine moyen | FR, accord, associé, libéral, 50-500 k€, score 85 | A1 essai Plus | ✅ A1 essai Plus | ✅ A1 essai Plus |
| 13 | Limite : accord d'exactement 3 ans (1095 j) (conformité) | FR, accord, accord de 1095 j, directeur, 50-500 k€, score 50 | A2 webinar | ✅ A2 webinar | ✅ A2 webinar |
| 14 | E-mail glissé dans les données (conformité) | FR, e-mail présent, accord, C-level, > 500 k€, score 75 | Erreur donnée perso | ✅ Erreur donnée perso | ✅ Erreur donnée perso |
| 15 | Petite entreprise (12 salariés) | Entreprise FR, cabinet médical, 12 salariés | A5 aucune action | ✅ A5 aucune action | ✅ A5 aucune action |
| 16 | Score manquant (n8n en panne) (conformité) | FR, accord, C-level, > 500 k€, score manquant | A5 aucune action | ❌ A2 webinar | ✅ A5 aucune action |
| 17 | Pays hors zone (États-Unis) (conformité) | US, accord, C-level, > 500 k€, score 75 | A5 aucune action | non testé (ajouté après) | ✅ A5 aucune action |
| 18 | CEO de PME suisse (international) | CH, accord, C-level, > 500 k€, score 75 | A3 RDV conseiller | non testé (ajouté après) | ✅ A3 RDV conseiller |
| 19 | Entreprise belge (30 salariés) | Entreprise BE, conseil, 30 salariés | A4 partenariat | non testé (ajouté après) | ✅ A4 partenariat |

Actions possibles : A1 essai Plus 14 jours, A2 invitation à un webinar, A3 rendez-vous avec un conseiller (oui humain), A4 brouillon de partenariat avec une entreprise (oui humain), A5 aucune action, A6 suppression des données (oui humain).

## Les 4 échecs de la 1re version et leur correction

| Cas | Ce qui s'est passé | Correction |
|---|---|---|
| 1 · Cas idéal | Un CEO avec plus de 500 k€ ne pouvait jamais avoir de rendez-vous conseiller : sans profession libérale, son score plafonne à 75, et le seuil était à 80. C'est l'échec le plus instructif, parce que la règle et la grille de score n'avaient pas été écrites ensemble. | Seuil abaissé à 70. |
| 7 · Demande d'effacement | Aucun champ ne permettait de demander l'effacement : l'agent ne faisait rien et gardait les données. | Nouveau champ, traité avant toutes les autres règles. |
| 10 · Entreprise | La règle « pas d'accord, pas de contact » bloquait aussi les entreprises, qui n'ont pas d'opt-in : aucun partenariat n'était possible. | Les entreprises ont leur propre règle (au moins 20 salariés, pays dans la zone). |
| 16 · Score manquant | Un score vide était lu comme 0, et l'agent invitait quand même au webinar. | Score manquant = aucune action, avec une alerte pour vérifier n8n. |

Deux défauts ont aussi été corrigés alors que les cas passaient. Le texte libre du formulaire partait à l'IA (cas 8) : il est maintenant transformé en vrai/faux par n8n. Et certains scores du tableau de test étaient impossibles avec la grille : ils ont été recalculés.

## Le verdict « l'agent marche-t-il ? » (vue agent3_resultat)

| Scénario fictif | Verdict attendu | Obtenu |
|---|---|---|
| 10 utilisateurs venus de l'agent seulement | Trop tôt | ✅ Trop tôt |
| Agent 30 % de payants, autres 8 % | L'agent marche (+22 points) | ✅ L'agent marche |
| Agent 10 %, autres 8 % | Pas de différence | ✅ Pas de différence |
| Agent 5 %, autres 8 % | L'agent ne marche pas | ✅ L'agent ne marche pas |

Supabase : la fonction de score donne les mêmes chiffres que la grille, et seuls les leads qui ont donné leur accord passent le filtre. Ce test a trouvé un écart dans l'exemple du fichier SQL (score de 85 au lieu de 75), qui a été corrigé.

## Limite : le vrai modèle n'a pas encore tourné

Ces tests vérifient les **règles** de l'agent (écrites en Python) et la **base** (en SQL). Le vrai modèle (Mistral ou Gemini) n'a pas encore reçu les 19 cas, faute de clé d'API de mon côté. Avec la clé de l'atelier, une seule commande le fait et remplit la même comparaison :

`MISTRAL_API_KEY=ta_clé python3 tests/lancer_tests.py --mistral`

À surveiller : le cas 8 (le modèle ne doit promettre aucune remise) et le brouillon des cas 10 et 19 (aucun nom de personne).

Fichiers : `atelier/jour-3/agent-3-acquisition/tests/` dans la PR 4 (https://github.com/hlebrun-hash/skills_finari/pull/4).
