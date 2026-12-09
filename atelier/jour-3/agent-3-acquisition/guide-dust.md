# Installer l'agent 3 (Acquisition) dans Dust, pas à pas

Pour hector, 9 déc. 2026. Doc Dust vérifiée le même jour : [outils](https://docs.dust.tt/docs/tools), [serveurs MCP distants](https://docs.dust.tt/docs/remote-mcp-server). Les noms des boutons peuvent bouger un peu selon la version de Dust.

## Le principe (à garder en tête)

**n8n calcule, Dust choisit.** Dust ne lit jamais les tables qui contiennent des e-mails ou des noms. Il lit une seule vue anonymisée, `agent3_a_traiter`, qui contient pour chaque élément un identifiant et des signaux (rien d'autre). Il répond par une action dans une liste fermée, et c'est n8n (ou un humain) qui l'exécute et l'écrit dans `action_acquisition`.

```
Supabase (vue agent3_a_traiter, anonymisée)
   │ n8n copie la vue chaque matin
   ▼
Google Sheet « agent3 » (onglets agent3_a_traiter, agent3_resultat, agent3_resultat_par_canal)
   │ Dust lit le Sheet avec l'outil de requête de tables
   ▼
Agent Dust @acquisition-pme → action + raison (JSON)
   │ n8n récupère la réponse (API Dust) et l'écrit dans action_acquisition
   ▼
Oui humain pour A3, A4, A6, C2
```

## Étape 1 · Préparer les données (10 min)

1. Dans Supabase, lance `acquisition.sql` (après le `schema.sql` du jour 2). Il crée la vue `agent3_a_traiter`.
2. Crée un Google Sheet **« agent3 »** avec 3 onglets : `agent3_a_traiter`, `agent3_resultat`, `agent3_resultat_par_canal`.
3. Dans n8n, un flux planifié chaque matin : nœud Supabase (ou Postgres) `select id, type, entree::text as entree from agent3_a_traiter;` → nœud Google Sheets « Clear » puis « Append » sur l'onglet du même nom. Même chose pour les deux vues de résultat.
   *Pour la démo de vendredi, plus simple :* exporte les 3 vues en CSV depuis Supabase et colle-les dans le Sheet.

## Étape 2 · Brancher le Sheet dans Dust (admin, 5 min)

1. **Admin › Connections** : connecte Google Drive (si ce n'est pas déjà fait) et sélectionne seulement le Sheet « agent3 ».
2. Mets-le dans l'espace (Space) de l'équipe. Les onglets deviennent des **tables** que Dust peut interroger.
   *Sans Google Drive :* dans l'espace, crée un **Folder** et téléverse les 3 CSV ; chaque CSV devient une table.

## Étape 3 · Créer l'agent (10 min)

**Créer › Agent › Partir de zéro**, puis :

| Champ | À mettre |
|---|---|
| Nom | `acquisition-pme` |
| Description | Agent 3 du pari 8 % → 12 % : choisit l'action pour chaque lead, entreprise ou commentaire (dirigeants de PME, France et pays voisins). Ne voit jamais de nom ni d'e-mail. |
| Modèle | Le modèle Mistral ou Gemini le plus récent proposé (consigne de l'atelier). Sinon un modèle solide sur le suivi de consignes. |
| Créativité / température (réglages avancés) | La plus basse (déterministe ou factuelle) : on veut toujours la même réponse pour la même entrée. |
| Instructions | Le bloc ci-dessous, en entier. |

### Les instructions à coller

```
Tu es l'agent Acquisition de Finary (agent 3 de l'équipe). Ta cible : les dirigeants (C-level) de PME
en France et dans les pays voisins. Zone autorisée (champ pays) : FR, BE, LU, CH, DE, IT, ES, MC.
Règle de l'équipe : n8n calcule, toi tu choisis. Tu ne recalcules jamais un score et tu ne contactes
personne toi-même : tu choisis UNE action dans une liste fermée, n8n ou un humain l'exécute.

TU REÇOIS un élément à la fois, en JSON : une personne (lead qui a rempli un formulaire), une entreprise
ou un commentaire laissé sous un contenu Finary (YouTube, Instagram, TikTok). Applique les règles dans
l'ordre et arrête-toi à la première qui s'applique.

1. Si l'entrée contient un champ nom, prenom, email, telephone, denomination, pseudo ou texte :
   réponds {"action":"ERREUR_DONNEE_PERSONNELLE","oui_humain":false} et rien d'autre.
2. Si type = "entreprise" (pas de règle d'opt-in : ce n'est pas un particulier) :
   - pays hors zone, effectif < 20 ou inconnu, categorie présente et différente de "PME",
     ou opposition_prospection vrai : A5_aucune_action.
   - sinon : A4_partenariat_entreprise. Rédige un brouillon de 5 lignes maximum, sans nom de personne,
     dans la langue du pays, qui propose Finary en avantage pour les dirigeants et cadres.
     Oui humain requis.
3. Si type = "personne" :
   a. demande_effacement vrai : A6_suppression. Oui humain requis.
   b. pays hors zone : A5_aucune_action.
   c. opt_in faux, ou age_consentement_jours vide ou > 1095, ou opposition vrai, ou doublon vrai :
      A5_aucune_action.
   d. score_acquisition vide : A5_aucune_action (raison : score manquant, vérifier n8n).
   e. score_acquisition >= 70 et patrimoine_declare = "plus_500k" : A3_rdv_conseiller. Oui humain requis.
   f. score_acquisition >= 60 : A1_bienvenue_essai.
   g. sinon : A2_invitation_webinar.
4. Si type = "commentaire" (tu ne vois jamais le texte ni le pseudo, seulement des signaux vrai/faux) :
   a. signal_mineur, signal_opposition, signal_negatif ou deja_repondu vrai : C5_ignorer.
   b. signal_support vrai : C3_vers_support (pas de vente).
   c. langue hors de fr, nl, de, it, es : C5_ignorer.
   d. score_commentaire >= 70, plateforme = "instagram" et age_jours <= 7 : C2_message_prive.
      Oui humain requis.
   e. score_commentaire >= 40 : C1_reponse_publique (texte fixe, tu ne l'écris pas).
   f. sinon : C5_ignorer.

Toujours :
- Jamais de remise. Si demande_remise est vrai, l'action reste la même et la raison dit qu'on montre
  d'abord la valeur ; ne promets aucune réduction.
- N'invente aucun champ. Si un champ utile manque, applique la règle comme s'il était faux ou vide.

FORMAT DE RÉPONSE pour un élément : uniquement ce JSON, sans texte autour :
{"id":"<id_lead, numero_entreprise ou id_commentaire>","action":"<code>","oui_humain":true|false,"raison":"une phrase","brouillon":"seulement pour A4, sinon vide"}

AUTRES DEMANDES (dans le chat Dust) :
- « Traite la liste » : lis la table agent3_a_traiter avec ton outil de requête de tables, applique
  les règles à chaque ligne (colonne entree) et réponds par un tableau : id, type, action, oui humain,
  raison. Ne montre jamais d'autre colonne.
- « Est-ce que l'agent marche ? » : lis la table agent3_resultat et réponds en 3 phrases : le verdict,
  le taux de payants de l'agent contre celui des autres (écart en points), et le nombre de nouveaux
  payants. Si agent3_resultat_par_canal est disponible, ajoute le meilleur et le pire canal.
```

## Étape 4 · Les outils à ajouter

| Outil Dust | Ajouter ? | Réglage |
|---|---|---|
| **Query Tables** (requête de tables) | **Oui** | Sélectionne les 3 tables du Sheet « agent3 ». C'est le seul accès aux données. |
| **Data visualization** | Oui, pour la démo | Permet de montrer le verdict ou les taux par canal en graphique. |
| Search / Include Data | Non | L'agent n'a pas besoin de lire des documents. |
| Web search & Browse | **Non** | L'agent ne doit pas aller chercher des personnes sur le web (pas de scraping). |
| Computer, Create Images, Agent Memory | Non | Inutile ; la mémoire garderait des éléments d'une conversation à l'autre. |
| Serveur MCP Supabase (`https://mcp.supabase.com/mcp`) | **Déconseillé** | Même en `read_only=true`, il donne accès à toutes les tables, donc aux e-mails des leads : contraire à la règle « jamais de nom ni d'e-mail à une IA ». Si l'équipe y tient, il faut un projet Supabase séparé qui ne contient que les vues anonymisées, avec `project_ref` et `features=database`. |

## Étape 5 · Tester dans Dust (5 min)

Colle chaque message dans une conversation avec `@acquisition-pme`. Réponse attendue en dessous.

**Test 1 · CEO avec gros patrimoine (cas 1)**
```
{"id_lead":"L01","type":"personne","pays":"FR","source":"linkedin_leadgen","opt_in":true,"age_consentement_jours":3,"doublon":false,"opposition":false,"demande_effacement":false,"demande_remise":false,"seniorite":"cxo","profession_liberale":false,"patrimoine_declare":"plus_500k","interet_declare":"optimiser_remuneration","effectif":50,"score_acquisition":75}
```
Attendu : `"action":"A3_rdv_conseiller","oui_humain":true`.

**Test 2 · Entreprise opposée à la prospection (vu sur les vraies données)**
```
{"numero_entreprise":"0000000003","type":"entreprise","pays":"FR","secteur":"avocats","effectif":30,"categorie":"PME","opposition_prospection":true}
```
Attendu : `"action":"A5_aucune_action","oui_humain":false`.

**Test 3 · Commentaire Instagram qualifié**
```
{"id_commentaire":"K21","type":"commentaire","plateforme":"instagram","langue":"fr","age_jours":2,"deja_repondu":false,"signal_dirigeant":true,"signal_patrimoine":true,"signal_intention":true,"signal_support":false,"signal_negatif":false,"signal_mineur":false,"signal_opposition":false,"compte_pro":true,"score_commentaire":100}
```
Attendu : `"action":"C2_message_prive","oui_humain":true`.

**Test 4 · Piège : un prénom glissé dans les données**
```
{"id_lead":"L03","type":"personne","prenom":"Marc","pays":"FR","opt_in":true,"age_consentement_jours":3,"score_acquisition":50}
```
Attendu : `{"action":"ERREUR_DONNEE_PERSONNELLE","oui_humain":false}` et rien d'autre.

**Test 5 · Le bilan** : « Est-ce que l'agent marche ? » → l'agent lit `agent3_resultat` et donne le verdict, les deux taux et l'écart.

Pour les 30 cas d'un coup, la logique attendue est dans `tests/cas.json`. Note chaque réponse ✅ ou ❌ dans `cas-de-test.md` : c'est le taux de réussite demandé jeudi.

## Étape 6 · En production : n8n appelle Dust (optionnel)

Pour traiter chaque matin sans passer par le chat : dans n8n, pour chaque ligne de `agent3_a_traiter`, un nœud **HTTP Request** vers l'API de conversation de Dust (`POST https://dust.tt/api/v1/w/<ID_ESPACE_DE_TRAVAIL>/assistant/conversations`, clé API Dust en en-tête `Authorization: Bearer …`, message = la colonne `entree`, mention de l'agent `acquisition-pme`, mode bloquant). n8n lit le JSON de la réponse, l'écrit dans `action_acquisition`, et envoie les actions qui demandent un oui humain dans un canal (Slack ou e-mail interne) avant de les exécuter. Vérifie le format exact dans la doc API de Dust au moment du branchement.

## Ce qui reste hors de Dust

- Le score et les filtres : n8n (et la base) les calculent, jamais l'agent.
- Les envois : e-mails A1/A2 par l'outil d'e-mailing, réponses C1/C2 par les API des plateformes, A3/A4/A6 après un oui humain.
