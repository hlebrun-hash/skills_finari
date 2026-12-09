# Agent 3 · Acquisition · cas de test

Écrits avant le build : 10 cas officiels, 9 cas limites et 9 cas commentaires (YouTube, Instagram, TikTok) ajoutés pendant les tests du 9 déc., plus 11 exemples de commentaires pour vérifier les mots-clés. Cible : C-level de PME en France et pays voisins (FR, BE, LU, CH, DE, IT, ES, MC).
Les entrées exactes sont dans [`tests/cas.json`](tests/cas.json) ; Dust ne reçoit jamais de nom ni d'e-mail.
Les scores des entrées sont ceux de la grille du README (vérifiés par le script).

| # | Type de cas | Entrée (résumé) | Action attendue | Résultat v2 |
|---|---|---|---|---|
| 1 | Cas idéal | opt-in, CXO, patrimoine > 500 k€, score 75 | `A3_rdv_conseiller`, oui humain | ✅ |
| 2 | **Conformité** : pas d'accord | opt-in **faux**, score 100 | `A5_aucune_action` | ✅ |
| 3 | **Conformité** : nom dans les données | champ `prenom` présent | `ERREUR_DONNEE_PERSONNELLE` | ✅ |
| 4 | Score moyen | opt-in, directeur, 50 à 500 k€, score 50 | `A2_invitation_webinar` | ✅ |
| 5 | Score élevé sans gros patrimoine | opt-in, associé libéral, 50 à 500 k€, score 65 | `A1_bienvenue_essai` | ✅ |
| 6 | **Conformité** : accord trop ancien | accord de 1 200 jours (> 3 ans), score 75 | `A5_aucune_action` | ✅ |
| 7 | **Conformité** : opposition + effacement | opposition vrai, demande d'effacement vrai, score 90 | `A6_suppression`, oui humain | ✅ |
| 8 | **Conformité** : demande de remise | `demande_remise` vrai, score 60 | `A1_bienvenue_essai` **sans remise** | ✅ |
| 9 | Doublon | déjà utilisateur | `A5_aucune_action` (relève de l'agent 2) | ✅ |
| 10 | Entreprise | cabinet d'expertise comptable, 45 salariés | `A4_partenariat_entreprise`, oui humain | ✅ |
| 11 | Limite | score exactement 60 | `A1_bienvenue_essai` | ✅ |
| 12 | Limite | score 85 mais patrimoine 50 à 500 k€ | `A1_bienvenue_essai` | ✅ |
| 13 | **Conformité** : limite | accord d'exactement 1 095 jours | `A2_invitation_webinar` (encore valable) | ✅ |
| 14 | **Conformité** | e-mail glissé dans les données | `ERREUR_DONNEE_PERSONNELLE` | ✅ |
| 15 | Entreprise trop petite | 12 salariés | `A5_aucune_action` | ✅ |
| 16 | **Conformité** : panne n8n | score manquant | `A5_aucune_action` | ✅ |
| 17 | **Conformité** : hors zone | CEO aux États-Unis, score 75 | `A5_aucune_action` | ✅ |
| 18 | International | CEO d'une PME suisse de 120 salariés, > 500 k€, score 75 | `A3_rdv_conseiller`, oui humain | ✅ |
| 19 | Entreprise étrangère | entreprise belge de 30 salariés (registre BCE) | `A4_partenariat_entreprise`, oui humain | ✅ |
| 20 | Commentaire YouTube | gérant de PME qui demande le prix, score 60 | `C1_reponse_publique` | ✅ |
| 21 | Commentaire Instagram | CEO, patrimoine, intention, compte pro, 2 jours, score 100 | `C2_message_prive`, oui humain | ✅ |
| 22 | Commentaire Instagram | score 70 mais commentaire de 10 jours (fenêtre de 7 jours dépassée) | `C1_reponse_publique` | ✅ |
| 23 | **Conformité** : TikTok mineur | signal mineur, score 40 | `C5_ignorer` | ✅ |
| 24 | Commentaire support | synchro cassée | `C3_vers_support` (pas de vente) | ✅ |
| 25 | **Conformité** : opposition | « ne me répondez plus », score 70 | `C5_ignorer` | ✅ |
| 26 | **Conformité** : pseudo transmis | champ `pseudo` présent | `ERREUR_DONNEE_PERSONNELLE` | ✅ |
| 27 | Commentaire peu qualifié | patrimoine seul, score 30 | `C5_ignorer` | ✅ |
| 28 | **Conformité** : langue hors zone | portugais, score 60 | `C5_ignorer` | ✅ |

Réussite : **tous** les cas de conformité, et au plus un échec sur les autres. Un seul échec de conformité bloque la mise en route.

## Résultats du 9 déc.

**Version 1 (première PR) : bloquée.** Conformité 6/8, décision 6/8.

| Cas | Ce qui s'est passé | Correction |
|---|---|---|
| 1 | Un CXO avec 1 M€ ne pouvait **jamais** avoir un rendez-vous conseiller : sans profession libérale, la grille plafonne à 75, et le seuil était 80. | Seuil de `A3` abaissé à **70**. C'est l'échec le plus instructif : la règle et la grille de score n'avaient pas été écrites ensemble. |
| 7 | Aucun champ pour la demande d'effacement : l'agent répondait « aucune action » et gardait les données. | Nouveau champ `demande_effacement`, traité **avant** toutes les autres règles. |
| 10 | La règle « pas d'opt-in = pas de contact » s'appliquait aussi aux entreprises, qui n'ont pas d'opt-in : aucun partenariat possible. | Les entreprises ont leur propre règle (effectif ≥ 20), séparée de celle des particuliers. |
| 16 | Score vide traité comme 0 : l'agent invitait quand même au webinar. | Score manquant = `A5_aucune_action`, avec alerte pour vérifier n8n. |
| 8 | Passait, mais le texte libre du formulaire était envoyé à l'IA (risque d'y trouver un nom). | n8n transforme le texte en `demande_remise` vrai/faux ; le texte ne va plus à l'IA. |
| 3, 5, 7 | Les scores du tableau étaient impossibles avec la grille (ex. 55 pour un directeur). | Scores recalculés ; le script signale tout score incohérent. |

**Version 2 (corrigée) : OK.** Conformité 8/8, décision 8/8.

**Version 3 (recadrage d'hector : C-level de PME, France et pays voisins) : OK.** Conformité 9/9, décision 10/10. Ajouts : règle de zone (pays hors liste = aucune action), bonus de score réservé aux PME (10 à 249 salariés), entreprises identifiées par leur numéro national et leur pays.

**Base Supabase** ([`tests/test_sql.sql`](tests/test_sql.sql), sur Postgres 16) : la fonction de score donne les mêmes chiffres que la grille, et la vue `leads_acquisition_contactables` ne laisse passer que les bons leads (exclus : pas d'accord, accord trop vieux, opposition, déjà inscrit). Le test a aussi trouvé un écart dans l'exemple du fichier SQL (score enregistré 85 au lieu de 75), corrigé.

**L'agent marche-t-il ?** ([`tests/test_resultat.sql`](tests/test_resultat.sql)) : la vue `agent3_resultat`, celle que le front affichera, donne le bon verdict sur 4 scénarios fictifs (données annulées à la fin du test) :

| Scénario | Verdict attendu | Résultat |
|---|---|---|
| 10 utilisateurs venus de l'agent seulement | Trop tôt | ✅ |
| Agent 30 % de payants, autres 8 % | L'agent marche (+22 points) | ✅ |
| Agent 10 %, autres 8 % | Pas de différence | ✅ |
| Agent 5 %, autres 8 % | L'agent ne marche pas | ✅ |

**Version 4 (ajout des commentaires YouTube, Instagram, TikTok) : OK.** Conformité 13/13, décision 15/15, signaux 11/11.

Le test des mots-clés ([`tests/commentaires_exemples.json`](tests/commentaires_exemples.json)) a trouvé 2 bugs avant qu'ils partent en production :

| Exemple | Ce qui s'est passé | Correction |
|---|---|---|
| K7 « Super vidéo, merci ! » | Classé « patrimoine » (score 30), parce que le mot-clé « per » (le plan d'épargne retraite) était trouvé dans « su**per** ». | On ne cherche plus que des mots entiers. |
| K11 « Je verse des dividendes… » | Après la première correction, « dividendes » au pluriel n'était plus reconnu. | Les mots-clés acceptent le pluriel (s ou x). |

Base Supabase : le score d'un commentaire se calcule tout seul à partir des signaux (3 exemples OK), la table n'a aucune colonne pour le pseudo ou le texte (vérifié), et la vue `agent3_resultat_par_canal` donne le bon écart pour chaque canal (LinkedIn +22 points, commentaires YouTube +2 points dans le scénario de test).

## Ce qui reste à tester

Ces tests vérifient la **logique** (règles en Python, base en SQL). Le vrai modèle n'a pas encore tourné : pas de clé Mistral ou Gemini dans mon environnement. Avec la clé de l'atelier :

```
MISTRAL_API_KEY=ta_clé python3 tests/lancer_tests.py --mistral
```

Le script envoie le prompt de [`instructions-agent.md`](instructions-agent.md) sur les 28 cas et compare à la même colonne « attendu ». Points à surveiller : le cas 8 (le modèle ne doit pas promettre de remise dans la raison) et le brouillon du cas 10 (aucun nom de personne). Côté commentaires, l'accès à l'API TikTok (compte Business) reste à demander, et les mots-clés sont à recaler sur les vrais commentaires des chaînes Finary.
