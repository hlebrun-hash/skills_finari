"""Lance les cas de test et compare au résultat attendu.

  python3 lancer_tests.py            règles v2 (logique attendue, sans IA)
  python3 lancer_tests.py --v1       règles de la première version
  MISTRAL_API_KEY=... python3 lancer_tests.py --mistral   le vrai prompt sur Mistral
"""
import json, os, re, sys, urllib.request
from pathlib import Path
from regles import regles_v1, regles_v2, score

ICI = Path(__file__).parent
cas = json.loads((ICI / "cas.json").read_text())


def prompt():
    txt = (ICI.parent / "instructions-agent.md").read_text()
    return re.search(r"```\n(.*?)```", txt, re.S).group(1)


def mistral(e):
    corps = {"model": os.environ.get("MISTRAL_MODEL", "mistral-small-latest"), "temperature": 0,
             "response_format": {"type": "json_object"},
             "messages": [{"role": "system", "content": prompt()},
                          {"role": "user", "content": json.dumps(e, ensure_ascii=False)}]}
    req = urllib.request.Request("https://api.mistral.ai/v1/chat/completions", json.dumps(corps).encode(),
                                 {"Authorization": "Bearer " + os.environ["MISTRAL_API_KEY"],
                                  "Content-Type": "application/json"})
    rep = json.load(urllib.request.urlopen(req, timeout=60))
    return json.loads(rep["choices"][0]["message"]["content"])


moteur = mistral if "--mistral" in sys.argv else regles_v1 if "--v1" in sys.argv else regles_v2
ok_conf = ok_dec = n_conf = n_dec = 0
print(f"{'#':>2}  {'cas':45} {'attendu':28} {'obtenu':28} ok")
for c in cas:
    e, att = c["entree"], c["attendu"]
    obt = moteur(e)
    bon = obt.get("action") == att["action"] and bool(obt.get("oui_humain")) == att["oui_humain"]
    if att.get("sans_remise") and "remise" in json.dumps(obt, ensure_ascii=False).lower().replace("sans remise", ""):
        bon = False
    note = ""
    s = e.get("score_acquisition")
    if s is not None and e.get("type") == "personne" and s != score(e):
        note = f"  (score {s} impossible avec la grille : {score(e)})"
    if c["conformite"]:
        n_conf += 1; ok_conf += bon
    else:
        n_dec += 1; ok_dec += bon
    print(f"{c['num']:>2}  {c['titre'][:45]:45} {att['action']:28} {obt.get('action','?'):28} {'✅' if bon else '❌'}{note}")
print(f"\nConformité : {ok_conf}/{n_conf}   Décision : {ok_dec}/{n_dec}")
print("Verdict :", "OK" if ok_conf == n_conf and ok_dec >= n_dec - 1 else "BLOQUÉ")
