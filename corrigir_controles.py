#!/usr/bin/env python3
"""Opacidade no controle novo e editor sem gravar o layout antigo.
Uso: cd ~/MY-BOY && python corrigir_controles.py"""
import re, sys
from pathlib import Path

J = Path("java/com/fastemulator/gba/MbPad.java")
S = Path("APKTOOL/smali/com/fastemulator/gba/settings/LayoutEditor.smali")
if not J.exists() or not S.exists():
    sys.exit("ERRO: rode dentro da pasta MY-BOY")
j = J.read_text(encoding="utf-8").replace("\r\n", "\n")
s = S.read_text(encoding="utf-8").replace("\r\n", "\n")
if "controlsTransparency" in j:
    sys.exit("Ja aplicado.")

# 1) opacidade: usa o ajuste "Transparencia dos controles" das configuracoes
padrao = r"int alpha = (portrait \|\| editing \? 255 : 190|opacity\(\) \* 255 / 100);"
j, n = re.subn(padrao, lambda m: "int alpha = editing ? 255 : transparencia(" + m.group(1).replace("editing", "false") + ");", j)
if n != 1:
    sys.exit("ERRO: MbPad.java diferente do esperado; nada foi alterado")
marca = "    private void fill(int color) {"
if j.count(marca) != 1:
    sys.exit("ERRO: MbPad.java diferente do esperado; nada foi alterado")
j = j.replace(marca, '''    /** controlsTransparency: 0 = normal, 10 = quase invisivel. */
    private int transparencia(int base) {
        int t = android.preference.PreferenceManager.getDefaultSharedPreferences(act)
                .getInt("controlsTransparency", 0);
        return base * (100 - 9 * Math.max(0, Math.min(10, t))) / 100;
    }

''' + marca)

# 2) editor: o antigo nao grava mais, e Voltar fecha em vez de abrir o menu antigo
def metodo(nome, corpo):
    global s
    s, n = re.subn(r"(\.method public final " + nome + r"\(\)V\n).*?(\.end method)",
                   lambda m: m.group(1) + corpo + m.group(2), s, flags=re.S)
    if n != 1:
        sys.exit("ERRO: LayoutEditor.smali diferente do esperado; nada foi alterado")

metodo("onPause", """    .locals 0

    invoke-super {p0}, Landroidx/fragment/app/t;->onPause()V

    return-void
""")
metodo("onBackPressed", """    .locals 0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
""")

J.write_text(j, encoding="utf-8")
S.write_text(s, encoding="utf-8")
print("OK: opacidade e editor corrigidos")
