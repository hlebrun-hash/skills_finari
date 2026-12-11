# Jour 3 · mercredi 9 décembre 2026 · Des agents qui agissent sur le CRM

**La question du jour : notre CRM se souvient ; comment le faire agir, sans jamais rien envoyer sans un humain ?**

## La réponse d'abord

On a construit **un flow de scoring et quatre agents**, un par étape du parcours : trouver, noter, faire adhérer, convertir, retenir. Tous suivent la même règle : **n8n calcule, Dust choisit, un humain valide**. L'agent revenue du cours est notre agent **Conversion**, l'agent ops est notre agent **Rétention**. hector est responsable de l'agent **Acquisition**, le plus avancé : 30 cas de test sur 30 et un test sur 869 vraies entreprises.

Chaque agent est présenté sous une seule forme (problématique, prompt, résultat) dans [`agents/`](../agents/README.md).

## Les critères du jour, et où les trouver

Critères repris des slides du jour 3 (« No brief, no build », Build 1 et 2, « Ten cases, written before you run », « Measure your agent », les trois questions de jeudi).

| Critère des slides | Notre rendu | Où | État |
|---|---|---|---|
| Un brief d'une page par agent, 4 questions, avant le build | Un brief par agent | [Acquisition](../atelier/jour-3/agent-3-acquisition/README.md) ; [Adhésion, Conversion, Rétention](../atelier/jour-3/agents-equipe/README.md) | ✅ |
| Un propriétaire nommé (un prénom) par agent | hector pour l'Acquisition ; une case à remplir dans chaque brief des agents 2 à 4 | [agents-equipe/](../atelier/jour-3/agents-equipe/README.md) | ✅ Acquisition ; ⏳ prénoms des autres responsables à écrire par l'équipe |
| Le prompt en 4 blocs (instruction, contexte, entrée, format) | Un prompt par agent | [agents/](../agents/README.md) | ✅ |
| Pas de nom, e-mail ni téléphone envoyés au modèle | Seulement un identifiant et des signaux ; l'agent Acquisition rejette toute entrée qui en contient | Prompts | ✅ |
| Un contrôle entre l'IA et la base (loi de Lusser : IA → contrôle → écriture) | Liste fermée d'actions, contrainte `check` en SQL, vue de conformité | [acquisition.sql](../atelier/jour-3/agent-3-acquisition/acquisition.sql) | ✅ |
| 10 cas de test écrits avant le run (6 normaux, 2 limites, 2 pièges) | 30 cas pour l'Acquisition ; 10 cas pour chacun des agents 2, 3 et 4 | [Acquisition](../atelier/jour-3/agent-3-acquisition/cas-de-test.md) ; [agents 2 à 4](../atelier/jour-3/agents-equipe/cas-de-test.md) | ✅ |
| Un taux de réussite sur 10 et le pire échec | Acquisition : 30 sur 30 après correction (4 échecs en 1re version). Adhésion 10/10, Conversion 10/10, Rétention 7/10 puis 10/10 (le pire échec : un client à 7 jours de l'échéance laissé sans action) | [Acquisition](../atelier/jour-3/agent-3-acquisition/fiche-resultat-tests.md) ; [agents 2 à 4](../atelier/jour-3/agents-equipe/README.md) | ✅ (logique ; vrai modèle à tester) |
| Agent ops : quelles actions demandent un oui humain, et où c'est écrit (prompt, nœud, règle) | Tableau ci-dessous | Ce fichier | ✅ |
| Alerte quand le système échoue (échec silencieux) | Une ligne bloquée si une donnée personnelle arrive ; score manquant signalé ; vue de résultat | Prompt Acquisition | ✅ en partie |
| Business case : ce que les agents apportent au pari, hypothèses écrites | Chiffres visés fin 2027 | Ci-dessous ; [fiche KPI](../atelier/jour-3/agent-3-acquisition/fiche-tests-reels-kpi.md) | ✅ |

## Les agents en une ligne

| Étape | Agent | Ce qu'il fait |
|---|---|---|
| Trouver | [1 · Acquisition](../agents/1-acquisition.md) (hector) | Fait venir des dirigeants de PME avec leur accord, et choisit ce qu'on a le droit de faire pour chacun |
| Noter | [Flow de scoring](../agents/0-flow-scoring.md) | Note chaque lead sur 100 chaque lundi ; Gemini explique le top 10 |
| Faire adhérer | [2 · Adhésion](../agents/2-adhesion.md) | Offre un mois de Plus aux leads sans compte, deux mails au plus |
| Convertir | [3 · Conversion](../agents/3-conversion.md) | Propose la bonne offre au top 10 des gratuits |
| Retenir | [4 · Rétention](../agents/4-retention.md) | Repère les abonnés à risque et prépare un message sans remise |

## Les actions qui demandent un oui humain (portes à sens unique)

| Action | Agent | Pourquoi un humain | Où c'est écrit |
|---|---|---|---|
| Envoyer un e-mail ou un message | Tous | Un message parti ne se reprend pas | Prompt (« tu n'envoies rien ») et bouton Valider de la console |
| Rendez-vous conseiller (plus de 500 k€) | Acquisition, Conversion | Contact à forte valeur, image de marque | Prompt (`oui_humain: true`), colonne `oui_humain_requis` |
| Proposer un partenariat à une entreprise | Acquisition | Un seul message par entreprise, envoyé par un humain | Prompt, colonne `oui_humain_requis` |
| Supprimer les données d'un lead | Acquisition | Irréversible | Prompt (`A6_suppression`), colonne `valide_par` |
| Remise, remboursement, résiliation, changement de prix | Rétention | Irréversible ; jamais de remise seule | Prompt (« tu ne fais jamais… »), brouillons en statut `pending` |

## Le business case : ce que les agents apportent au pari

Les impacts viennent du plan 2027 ([contexte/05](../contexte/05-objectif-conversion-8-a-12.md#plan-priorisé-pour-finary)) : ce sont des **hypothèses à valider contre le groupe témoin**, et elles ne s'additionnent pas parfaitement.

| Agent | Levier du plan qu'il porte | Impact estimé sur le taux de payants |
|---|---|---|
| 2 · Adhésion | Faire vivre Plus avant de demander de payer (levier 1) | +1 à +1,5 point |
| 3 · Conversion | Offre au moment d'intention et séquences de cycle de vie (leviers 3 et 4) | +0,9 à +1,4 point |
| 4 · Rétention | Synchros fiables et churn des payants (leviers 2 et 6) | +0,8 à +1,3 point |
| 1 · Acquisition | Nouveaux payants directs à fort patrimoine | 10 payants par mois visés fin T2 2027 (notre estimation) |

Après recouvrement : **+3 à +4 points, soit 11 à 12 % fin 2027**. Le détail des chiffres visés est dans le [README](../README.md#les-chiffres-visés-fin-2027).

## Ce qu'il reste à faire avant vendredi

- Tester le vrai modèle (clé Mistral ou Gemini) sur les cas de test des quatre agents.
- Écrire le prénom du responsable dans les briefs des agents 2, 3 et 4.
- Si les prompts collés dans Dust diffèrent de ceux du dépôt, les remplacer et relancer les cas de test.

Fichiers du jour : [`agents/`](../agents/README.md), [`atelier/jour-3/`](../atelier/jour-3/), [démo interactive de l'équipe](https://claude.ai/artifact/QBhGEvYwi7WbsLZnoMxCHK).
