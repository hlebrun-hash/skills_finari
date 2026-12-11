# Les agents de l'équipe

Un flow de scoring et quatre agents, un par étape du parcours d'un utilisateur. Chaque fiche suit la même forme, et seulement celle-là : **la problématique, le prompt de l'agent, le résultat qui résout la problématique**.

| Étape | Agent | La problématique | Le prompt | Le résultat |
|---|---|---|---|---|
| Trouver | [1 · Acquisition](1-acquisition.md) (hector) | Finary n'attire presque pas de dirigeants de PME, les profils qui ont le plus de raisons de payer, et on n'a pas le droit de les démarcher sans accord. | [Prompt Dust](1-acquisition.md#le-prompt-de-lagent-cest-ça) | 30 cas sur 30 réussis ; sur 869 vraies PME, 133 partenariats proposés (15 %) ; une vue Supabase dit si l'agent fait plus de payants que les autres canaux. |
| Noter | [Flow de scoring](0-flow-scoring.md) | Personne ne peut trier des centaines de gratuits à la main chaque semaine. | [Prompt Gemini](0-flow-scoring.md#le-prompt-de-lagent-cest-ça) | Chaque lead a un score sur 100, un palier et une offre ; le top 10 a une raison écrite ; un lead sur cinq en groupe témoin. |
| Faire adhérer | [2 · Adhésion](2-adhesion.md) | Un lead sans compte ne voit jamais la valeur de Finary et se perd. | [Prompt Dust](2-adhesion.md#le-prompt-de-lagent-cest-ça) | Un mois de Plus offert ou un appel, deux mails au plus, 4 actions à valider sur 7 leads de démo. |
| Convertir | [3 · Conversion](3-conversion.md) (agent revenue du cours) | Les gratuits les plus engagés butent sur la limite de 2 synchros sans recevoir la bonne offre. | [Prompt Dust](3-conversion.md#le-prompt-de-lagent-cest-ça) | Le top 10 reçoit la bonne offre (Lite, Plus, One ou Pro) et un message validé par un humain. |
| Retenir | [4 · Rétention](4-retention.md) (agent ops du cours) | Les abonnés partent à l'échéance après des semaines sans ouvrir l'app, et la remise n'est pas une solution. | [Prompt Dust](4-retention.md#le-prompt-de-lagent-cest-ça) | Les abonnés à risque sont repérés avant l'échéance et reçoivent un brouillon sans remise, validé par un humain. |

## Les règles communes

- **n8n calcule, Dust agit.** Aucun agent ne recalcule un score.
- **Ni nom ni e-mail envoyés à l'IA**, seulement un identifiant et des signaux chiffrés. E-mail seulement avec accord, sinon message dans l'app.
- **Groupe témoin** : un lead sur cinq ne reçoit rien, pour mesurer l'effet réel.
- **Anti-relance** : deux mails au plus ; 14 jours entre deux messages.
- **Jamais de remise seule** : on fait revenir ou on rappelle la valeur.
- **Un humain valide chaque action** avant l'envoi.

## Où est le reste

- Démo interactive de l'équipe (données fictives) : https://claude.ai/artifact/QBhGEvYwi7WbsLZnoMxCHK
- Fichiers de construction de l'agent Acquisition (brief signé, 30 cas de test, SQL, guide Dust, test réel) : [`atelier/jour-3/agent-3-acquisition/`](../atelier/jour-3/agent-3-acquisition/). Dans le récap d'équipe du 9 décembre, cet agent portait le numéro 3.
- Tables et vues Supabase lues et écrites par les agents : [`docs/02-supabase.md`](../docs/02-supabase.md).
