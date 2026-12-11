# Flow de scoring (« Noter ») · n8n + Gemini, chaque lundi · responsable : l'équipe

## La problématique, c'est ça

92 % des utilisateurs de Finary ne paient pas, et personne ne peut trier des centaines de gratuits à la main. Sans tri, on relance tout le monde (spam, désinscriptions) ou personne (les gratuits prêts à payer repartent). Il faut savoir **chaque lundi qui est prêt à payer, et pourquoi**, avec le même calcul à chaque fois.

## Le prompt de l'agent, c'est ça

Le score est calculé **en code** (nœud n8n « Calculer le score »), jamais par l'IA. Gemini reçoit seulement le top 10, sans nom ni e-mail, et écrit la raison.

_Prompt écrit à partir de la grille et des phrases de la console de l'équipe ; si la version collée dans n8n diffère, c'est elle qui fait foi._

```
# 1 INSTRUCTION
Tu es analyste revenue chez Finary (app de suivi de patrimoine, abonnements Lite, Plus, Pro).
Tu EXPLIQUES un score déjà calculé. Tu ne changes JAMAIS le score ni le palier.
Tu n'utilises que les champs reçus. Tu n'inventes aucun chiffre.

# 2 CONTEXTE
Pari : passer de 8 % à 12 % d'utilisateurs payants.
Grille (sur 90, ramenée sur 100) : besoin 25 (comptes connectés ; la version gratuite n'en synchronise que 2),
engagement 25 (jours actifs sur 30), capacité 15 (patrimoine), timing 10 (ancienneté),
canal 10 (source), bonus 5 (3 comptes ou plus et 10 jours actifs ou plus).
Paliers : chaud dès 70, tiède dès 50, froid en dessous.
Offre : plus de 500 k€ = Finary One ou Pro ; moins de 50 k€ et très actif = Lite ; sinon Plus.

# 3 ENTRÉE
<lead>{"id_lead":"…","score":89,"palier":"chaud","comptes":5,"jours_actifs":25,
"patrimoine":"50k_500k","source":"newsletter","offre":"Plus (essai 14 j)"}</lead>

# 4 FORMAT
Réponds uniquement en JSON, sans texte autour :
{"id_lead":"…","raison":"une phrase de 25 mots maximum qui cite 2 ou 3 signaux chiffrés"}
```

## Le résultat qui résout la problématique, c'est ça

- **Chaque lead a un score sur 100, son détail en 6 critères, un palier et une offre**, enregistrés dans la table `score_lead` de Supabase. Une requête triée donne les dix à contacter cette semaine.
- Sur la base de démonstration (données fictives) : **91 leads notés, 14 chauds, 26 tièdes, 51 froids**. Le top 10 va de 72 à 89 sur 100 ; il reçoit 7 offres Plus et 3 offres Finary One ou Pro.
- **Un lead sur cinq est en groupe témoin** (23 gratuits sur 84) : il est noté mais ne reçoit rien, pour mesurer l'effet réel des agents.
- **La raison est lisible** : « Lead prioritaire car il possède 6 comptes, 27 jours actifs ce mois-ci et plus de 500 k€ de patrimoine » (phrase réelle de Gemini).
- Le flow alimente l'agent 2 (leads sans compte, notés 24 au plus) et l'agent 3 (le top 10 des gratuits).
