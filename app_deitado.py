#!/usr/bin/env python3
"""App inteiro deitado. Rode na raiz do MY-BOY (depois do config_cartoes.py)."""
import re, sys
import xml.dom.minidom as md
from pathlib import Path

A = Path("APKTOOL"); L = A / "res/layout"
man = A / "AndroidManifest.xml"
es = A / "smali/com/fastemulator/gba/settings/EmulatorSettings.smali"
if not es.exists():
    sys.exit("ERRO: rode dentro da pasta MY-BOY")
def erro(m): sys.exit(f"ERRO: {m}; nada foi alterado")
novos = {}

def filhos(n): return [c for c in n.childNodes if c.nodeType == 1]
def attr(n, **kw):
    for k, v in kw.items(): n.setAttribute("android:" + k, v)
def caixa(doc, tag="LinearLayout", **kw):
    n = doc.createElement(tag); attr(n, **kw); return n
def lateral(doc, nav):
    attr(nav, orientation="vertical", layout_width="92dp", layout_height="match_parent", gravity="center",
         paddingLeft="4dp", paddingRight="4dp", paddingTop="4dp", paddingBottom="4dp")
    for aba in filhos(nav):
        attr(aba, layout_width="match_parent", layout_height="0dp", layout_weight="1", gravity="center")

# 1) todas as telas deitadas
def deita(m):
    t = m.group(0)
    if 'android:name="com.fastemulator' not in t or "Translucent" in t:
        return t
    t = re.sub(r'\s+android:screenOrientation="[^"]*"', "", t)
    return t.replace("<activity", '<activity android:screenOrientation="sensorLandscape"', 1)
novos[man] = re.sub(r"<activity\b[^>]*>", deita, man.read_text(encoding="utf-8"))

# a opcao de orientacao do jogo passa a ser sempre horizontal
s = es.read_text(encoding="utf-8")
s, n = re.subn(r"(\.method public static h\(Ljava/lang/String;\)I\n).*?(\.end method)",
               r"\1    .locals 1\n\n    const/4 v0, 0x6\n\n    return v0\n\2", s, count=1, flags=re.S)
if n != 1: erro("metodo de orientacao nao encontrado")
novos[es] = s

# 2) configuracoes: barra na lateral e 4 cartoes por linha
p = L / "settings.xml"
doc = md.parse(str(p)); raiz = doc.documentElement
por_tag = {c.getAttribute("android:tag"): c for c in filhos(raiz)}
if not {"mb_grade", "mb_frag", "mb_nav"} <= set(por_tag): erro("settings.xml diferente (rode config_cartoes.py antes)")
nav, grade = por_tag["mb_nav"], por_tag["mb_grade"]
col = caixa(doc, orientation="vertical", layout_width="0dp", layout_height="match_parent", layout_weight="1")
for c in list(raiz.childNodes):
    if c is not nav: col.appendChild(c)
lateral(doc, nav)
raiz.appendChild(col)
attr(raiz, orientation="horizontal")
attr(filhos(col)[0], paddingTop="8dp", paddingBottom="8dp")
corpo = filhos(grade)[0]
cartoes = [c for linha in filhos(corpo) for c in filhos(linha)]
for linha in filhos(corpo): corpo.removeChild(linha)
for i in range(0, len(cartoes), 4):
    linha = caixa(doc, layout_width="match_parent", layout_height="wrap_content", baselineAligned="false")
    for c in cartoes[i:i+4]:
        attr(c, minHeight="140dp", layout_margin="5dp", padding="12dp")
        linha.appendChild(c)
    corpo.appendChild(linha)
novos[p] = doc.toxml(encoding="utf-8").decode()

# 3) biblioteca: barra na lateral, topo compacto
p = L / "rom_list.xml"
doc = md.parse(str(p)); raiz = doc.documentElement
principal = filhos(raiz)[0]
itens = filhos(principal)
nav = next((c for c in itens if any(a.getAttribute("android:onClick") == "mbSettings" for a in filhos(c))), None)
topo = itens[0]
busca = next((c for c in itens if c.getAttribute("android:onClick") == "mbSearch"), None)
if nav is None or busca is None: erro("rom_list.xml diferente do esperado")
linha_nav = itens[itens.index(nav) - 1]
if linha_nav.tagName == "View": principal.removeChild(linha_nav)
principal.removeChild(nav)
principal.removeChild(busca)
attr(busca, layout_width="220dp", layout_marginLeft="8dp", layout_marginRight="10dp", layout_marginBottom="0dp",
     paddingTop="8dp", paddingBottom="8dp")
botao = next((c for c in filhos(topo) if c.getAttribute("android:onClick") == "mbMenu"), None)
topo.insertBefore(busca, botao)
attr(topo, paddingTop="6dp", paddingBottom="8dp")
for c in filhos(principal):
    if c.getAttribute("android:id") == "@+id/mb_title": attr(c, paddingTop="8dp", paddingBottom="8dp")
    if c.tagName == "GridView": attr(c, paddingBottom="12dp")
lateral(doc, nav)
attr(principal, layout_width="0dp", layout_height="match_parent", layout_weight="1")
for a in list(principal.attributes.keys()):
    if a.startswith("app:"): principal.removeAttribute(a)
fora = caixa(doc, orientation="horizontal", layout_width="0dp", layout_height="0dp")
for lado, alvo in (("Top","Top"),("Bottom","Bottom"),("Start","Start"),("End","End")):
    fora.setAttribute(f"app:layout_constraint{lado}_to{alvo}Of", "parent")
raiz.insertBefore(fora, principal)
fora.appendChild(nav); fora.appendChild(principal)
for c in filhos(raiz):
    if c.getAttribute("android:id") == "@id/import_rom": attr(c, layout_marginBottom="16dp")
novos[p] = doc.toxml(encoding="utf-8").decode()

# capas um pouco menores para caber na tela deitada
p = L / "rom_item.xml"
novos[p] = p.read_text(encoding="utf-8").replace('android:layout_height="112dp"', 'android:layout_height="96dp"')

for p, t in novos.items():
    if p.suffix == ".xml": md.parseString(t.encode("utf-8"))
for p, t in novos.items():
    p.write_text(t, encoding="utf-8")
print(f"OK: {len(novos)} arquivos alterados")
