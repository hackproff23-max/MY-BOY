#!/usr/bin/env python3
"""Capas voltam a funcionar na biblioteca em grade. Rode na raiz do MY-BOY."""
import re, sys
from pathlib import Path

p = Path("java/com/fastemulator/gba/MbCover.java")
if not p.exists():
    sys.exit("ERRO: rode dentro da pasta MY-BOY")
s = p.read_text(encoding="utf-8")
if "AbsListView" in s:
    sys.exit("Ja aplicado; nada a fazer")
velho = ("ListView list = (ListView) img.getRootView().findViewById(\n"
         "                c.getResources().getIdentifier(\"rom_list\", \"id\", c.getPackageName()));")
novo = ("Activity act = activity(c);\n"
        "        if (act == null) return;\n"
        "        AbsListView list = (AbsListView) act.findViewById(\n"
        "                c.getResources().getIdentifier(\"rom_list\", \"id\", c.getPackageName()));")
if velho not in s:
    sys.exit("ERRO: MbCover.java diferente do esperado; nada foi alterado")
s = s.replace(velho, novo)
s = re.sub(r"\bListView\b", "AbsListView", s)

p.write_text(s, encoding="utf-8")
print("OK: capas consertadas")
