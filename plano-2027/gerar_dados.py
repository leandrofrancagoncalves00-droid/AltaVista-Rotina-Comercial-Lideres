"""Gera plano-2027/data.js (window.PLANO_2027) para a página do Plano Comercial 2027 na Rotina Comercial.
Fontes:
- scripts/base_2027_seed.json  (números do Louro por assessor: NET, ROA, captação, mix, SoW, FP, MSV, Saúde, Fee Fixo, Wealth)
- Planejamento 2027/diag-2026.json (diagnóstico mês a mês de 2026 para o PDI do líder)
Uso, da pasta Claude:  python rotina-comercial-site/plano-2027/gerar_dados.py ."""
import json, os, sys
root = sys.argv[1] if len(sys.argv) > 1 else "."
base = json.load(open(os.path.join(root, "scripts", "base_2027_seed.json"), encoding="utf-8"))
diag = json.load(open(os.path.join(root, "Planejamento 2027", "diag-2026.json"), encoding="utf-8"))
out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "data.js")
s = "window.PLANO_2027=" + json.dumps({"base": base, "diag": diag}, ensure_ascii=False, separators=(",", ":")) + ";\n"
open(out, "w", encoding="utf-8").write(s)
print(len(base["advisors"]), "assessores;", len(diag["advisors"]), "no diagnóstico;", len(s), "bytes")
