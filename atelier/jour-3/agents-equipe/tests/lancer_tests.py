"""Lance les 10 cas de chaque agent (2 Adhésion, 3 Conversion, 4 Rétention).

  python3 lancer_tests.py          règles actuelles
  python3 lancer_tests.py --v1     règles de la 1re version (démo de l'équipe)
"""
import json, sys
from pathlib import Path
from regles import adhesion, conversion, retention

v1 = "--v1" in sys.argv
cas = json.loads((Path(__file__).parent / "cas.json").read_text())
fn = {"adhesion": adhesion, "conversion": conversion,
      "retention": (lambda e: retention(e, version=1 if v1 else 2))}

total_ok = 0
for agent, liste in cas.items():
    ok = 0
    print(f"\n== {agent} ==")
    for c in liste:
        obtenu = fn[agent](c["entree"])
        bon = all(obtenu.get(k) == v for k, v in c["attendu"].items())
        ok += bon
        print(f"  {c['id']:4} {'✅' if bon else '❌'} {c['type']:7} {c['titre']}"
              + ("" if bon else f"\n         attendu {c['attendu']}\n         obtenu  {obtenu}"))
    print(f"  Taux de réussite : {ok}/10")
    total_ok += ok
print(f"\nTotal : {total_ok}/30")
