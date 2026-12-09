# Fiche résultat des tests · Agent externe (dirigeants de PME)

9 déc. 2026 · hector · Version en ligne : https://claude.ai/artifact/9LyKxHDSHGdh9YBJF136Ed

**Verdict : la version finale passe tous les tests de logique : 28 cas sur 28 (dont 9 sur les commentaires YouTube, Instagram et TikTok), 11 exemples de commentaires sur 11 et tous les scénarios du verdict. La première version était bloquée, avec 4 échecs, et les mots-clés des commentaires avaient 2 bugs. Tout est corrigé. Il reste à tester le vrai modèle d'IA.**

## Comment on a testé

- **Comportement de l'agent :** 28 cas : les 10 prévus dans le brief, 9 cas limites et 9 cas de commentaires. Chaque cas donne une entrée (ce que n8n envoie à l'agent, jamais de nom ni d'e-mail), l'action attendue, puis l'action obtenue. Un cas est réussi si l'action ET le besoin d'un oui humain sont bons.
- **Règle de réussite :** tous les cas de conformité doivent passer (un seul échec bloque tout), et au plus un échec est permis sur les autres.
- **Mots-clés des commentaires :** 11 commentaires fictifs. Pour chacun, on vérifie que n8n trouve les bons signaux (dirigeant, patrimoine, intention, support, mineur, spam, opposition) et le bon score.
- **Base Supabase :** les scripts SQL tournent sur Postgres 16, avec des données fictives annulées à la fin.

## Résultat global

| Version | Conformité | Décision | Verdict |
|---|---|---|---|
| 1re version (matin) | 6 sur 8 | 6 sur 8 | Bloquée |
| Avec la cible PME et les pays voisins | 9 sur 9 | 10 sur 10 | OK |
| Version finale, avec les commentaires | 13 sur 13 | 15 sur 15 | OK (et mots-clés 11 sur 11) |

## Les 28 cas, un par un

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
| 17 | Pays hors zone (États-Unis) (conformité) | US, accord, C-level, > 500 k€, score 75 | A5 aucune action | ajouté après | ✅ A5 aucune action |
| 18 | CEO de PME suisse (international) | CH, accord, C-level, > 500 k€, score 75 | A3 RDV conseiller | ajouté après | ✅ A3 RDV conseiller |
| 19 | Entreprise belge (30 salariés) | Entreprise BE, conseil, 30 salariés | A4 partenariat | ajouté après | ✅ A4 partenariat |
| 20 | YouTube : gérant de PME qui demande le prix | YouTube, langue fr, 1 j, dirigeant, intention, score 60 | C1 réponse publique | ajouté après | ✅ C1 réponse publique |
| 21 | Instagram : CEO avec patrimoine, compte pro | Instagram, langue fr, 2 j, dirigeant, patrimoine, intention, compte pro, score 100 | C2 message privé | ajouté après | ✅ C2 message privé |
| 22 | Instagram : bon profil mais commentaire de 10 jours | Instagram, langue fr, 10 j, dirigeant, patrimoine, score 70 | C1 réponse publique | ajouté après | ✅ C1 réponse publique |
| 23 | TikTok : mineur probable (conformité) | TikTok, langue fr, 1 j, dirigeant, mineur, score 40 | C5 ignorer | ajouté après | ✅ C5 ignorer |
| 24 | YouTube : synchro cassée | YouTube, langue fr, 1 j, support, score 0 | C3 support | ajouté après | ✅ C3 support |
| 25 | Instagram : « ne me répondez plus » (conformité) | Instagram, langue fr, 1 j, dirigeant, patrimoine, opposition, score 70 | C5 ignorer | ajouté après | ✅ C5 ignorer |
| 26 | Pseudo glissé dans les données (conformité) | TikTok, langue fr, 1 j, pseudo présent, dirigeant, intention, score 60 | Erreur donnée perso | ajouté après | ✅ Erreur donnée perso |
| 27 | Patrimoine seul, score 30 | YouTube, langue fr, 1 j, patrimoine, score 30 | C5 ignorer | ajouté après | ✅ C5 ignorer |
| 28 | Langue hors zone (portugais) (conformité) | YouTube, langue pt, 1 j, dirigeant, intention, score 60 | C5 ignorer | ajouté après | ✅ C5 ignorer |

Actions possibles : A1 essai Plus 14 jours, A2 invitation à un webinar, A3 rendez-vous avec un conseiller (oui humain), A4 brouillon de partenariat avec une entreprise (oui humain), A5 aucune action, A6 suppression des données (oui humain). Pour les commentaires : C1 réponse publique sous le commentaire (texte fixe), C2 réponse privée sur Instagram (oui humain), C3 transfert au support, C5 ignorer.

## Les 4 échecs de la 1re version et leur correction

| Cas | Ce qui s'est passé | Correction |
|---|---|---|
| 1 · Cas idéal | Un CEO avec plus de 500 k€ ne pouvait jamais avoir de rendez-vous conseiller : sans profession libérale, son score plafonne à 75, et le seuil était à 80. C'est l'échec le plus instructif, parce que la règle et la grille de score n'avaient pas été écrites ensemble. | Seuil abaissé à 70. |
| 7 · Demande d'effacement | Aucun champ ne permettait de demander l'effacement : l'agent ne faisait rien et gardait les données. | Nouveau champ, traité avant toutes les autres règles. |
| 10 · Entreprise | La règle « pas d'accord, pas de contact » bloquait aussi les entreprises, qui n'ont pas d'opt-in : aucun partenariat n'était possible. | Les entreprises ont leur propre règle (au moins 20 salariés, pays dans la zone). |
| 16 · Score manquant | Un score vide était lu comme 0, et l'agent invitait quand même au webinar. | Score manquant = aucune action, avec une alerte pour vérifier n8n. |

Deux défauts ont aussi été corrigés alors que les cas passaient. Le texte libre du formulaire partait à l'IA (cas 8) : il est maintenant transformé en vrai/faux par n8n. Et certains scores du tableau de test étaient impossibles avec la grille : ils ont été recalculés.

## Les 2 bugs trouvés sur les commentaires

| Exemple | Ce qui s'est passé | Correction |
|---|---|---|
| « Super vidéo, merci ! » | Classé « patrimoine » (score 30), parce que le mot-clé « per » (plan d'épargne retraite) était trouvé dans « su-per ». | On ne cherche plus que des mots entiers. |
| « Je verse des dividendes à mes associés » | Après la première correction, « dividendes » au pluriel n'était plus reconnu. | Les mots-clés acceptent le pluriel. |

## Le verdict « l'agent marche-t-il ? » (vue agent3_resultat)

| Scénario fictif | Verdict attendu | Obtenu |
|---|---|---|
| 10 utilisateurs venus de l'agent seulement | Trop tôt | ✅ Trop tôt |
| Agent 30 % de payants, autres 8 % | L'agent marche (+22 points) | ✅ L'agent marche |
| Agent 10 %, autres 8 % | Pas de différence | ✅ Pas de différence |
| Agent 5 %, autres 8 % | L'agent ne marche pas | ✅ L'agent ne marche pas |

Supabase : la fonction de score donne les mêmes chiffres que la grille, et seuls les leads qui ont donné leur accord passent le filtre. Ce test a trouvé un écart dans l'exemple du fichier SQL (score de 85 au lieu de 75), qui a été corrigé. Pour les commentaires, le score se calcule tout seul à partir des signaux, et la table n'a aucune colonne pour le pseudo ou le texte (vérifié). La vue par canal donne le bon écart pour chaque canal : dans le scénario de test, LinkedIn fait +22 points et les commentaires YouTube +2 points.

## Limite : le vrai modèle n'a pas encore tourné

Ces tests vérifient les **règles** de l'agent (écrites en Python) et la **base** (en SQL). Le vrai modèle (Mistral ou Gemini) n'a pas encore reçu les 28 cas, faute de clé d'API de mon côté. Avec la clé de l'atelier, une seule commande le fait et remplit la même comparaison :

`MISTRAL_API_KEY=ta_clé python3 tests/lancer_tests.py --mistral`

À surveiller : le cas 8 (le modèle ne doit promettre aucune remise) et le brouillon des cas 10 et 19 (aucun nom de personne). Pour les commentaires, l'accès à l'API TikTok (compte Business) reste à demander, et les mots-clés sont à recaler sur les vrais commentaires des chaînes Finary.

Fichiers : `atelier/jour-3/agent-3-acquisition/tests/` dans la PR 4 (https://github.com/hlebrun-hash/skills_finari/pull/4).
