"""Test réel n° 1 : de vraies PME françaises passent dans la logique de l'agent.

Données : API publique Recherche d'entreprises (recherche-entreprises.api.gouv.fr), 9 déc. 2026.
8 secteurs x 5 tranches d'effectif (10 à 249 salariés), 25 premières entreprises actives par case.
Aucun nom d'entreprise, de dirigeant ni de SIREN n'est gardé dans le fichier : seulement
secteur, tranche, catégorie, région, année de création et indicateurs de diffusion.

  python3 tests/reel/test_entreprises_reelles.py
"""
import csv, sys, collections
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent.parent))
from regles import regles_v2, filtre_entreprise, TRANCHE_EFFECTIF_MIN  # noqa: E402

lignes = list(csv.DictReader(open(Path(__file__).parent / "entreprises_echantillon.csv"), delimiter=";"))
exclusions, actions = collections.Counter(), collections.Counter()
par_secteur = collections.defaultdict(lambda: [0, 0])
for e in lignes:
    raison = filtre_entreprise(e)
    par_secteur[e["secteur"]][0] += 1
    if raison:
        exclusions[raison] += 1
        continue
    a = regles_v2({"numero_entreprise": "x", "type": "entreprise", "pays": "FR", "secteur": e["secteur"],
                   "effectif": TRANCHE_EFFECTIF_MIN[e["tranche"]]})["action"]
    actions[a] += 1
    if a == "A4_partenariat_entreprise":
        par_secteur[e["secteur"]][1] += 1

n = len(lignes)
print(f"Entreprises réelles testées : {n}")
for r, k in exclusions.most_common():
    print(f"  exclue · {r:45} {k:4}  ({100*k/n:.0f} %)")
for a, k in actions.most_common():
    print(f"  agent  · {a:45} {k:4}  ({100*k/n:.0f} %)")
print("\nPartenariat proposé (A4), par secteur :")
for s, (t, a4) in sorted(par_secteur.items(), key=lambda x: -x[1][1] / x[1][0]):
    print(f"  {s:25} {a4:3}/{t:3}  ({100*a4/t:.0f} %)")
assert sum(exclusions.values()) + sum(actions.values()) == n
