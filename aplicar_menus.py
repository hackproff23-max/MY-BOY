#!/usr/bin/env python3
"""Menus do MY BOY no visual do prototipo + remove o aviso de atualizacao.
Uso: cd ~/MY-BOY && python aplicar_menus.py   (pode rodar mais de uma vez)"""
import glob, os, re, sys
import xml.dom.minidom

A = "APKTOOL"
R = A + "/res"
if not os.path.isdir(R):
    sys.exit("ERRO: rode dentro da pasta MY-BOY")

pend = {}   # tudo em memoria; so grava se todas as etapas derem certo

def ler(p):
    if p not in pend:
        pend[p] = open(p, encoding="utf-8", newline="").read()
    return pend[p]

# 1) remove o "MOD Update Available"
p = A + "/smali/com/fastemulator/gba/RomListActivity.smali"
pend[p], n = re.subn(r"(\.method public injectEvent\(\)V).*?(\.end method)",
    lambda m: m[1] + "\n    .locals 0\n\n    return-void\n" + m[2], ler(p), flags=re.S)
if n != 1:
    sys.exit("ERRO: injectEvent nao encontrado")

# 2) "143 jogos jogos"
p = R + "/layout/rom_list.xml"
pend[p] = ler(p).replace('android:text=" jogos · sua coleção', 'android:text=" · sua coleção')

# 3) paleta do prototipo
paleta = {"mn_bg": "#ff0d0c15", "mn_panel": "#ff1d1c2b", "mn_panel2": "#ff292840",
          "mn_purple": "#ff8d78f5", "mn_neon": "#ff8d78f5", "mn_border": "#14ffffff",
          "mn_lilac": "#ffa29ec2", "mn_white": "#fff3f1fb",
          "mb_bg": "#ff0d0c15", "mb_primary": "#ff8d78f5",
          "mb_text": "#fff3f1fb", "mb_text2": "#ffa29ec2"}
for p in glob.glob(R + "/values/*.xml"):
    if p.endswith("public.xml"):
        continue
    s = novo = ler(p)
    for nome, cor in paleta.items():
        novo = re.sub(r'(<color name="%s">)[^<]*(</color>)' % nome,
                      lambda m: m[1] + cor + m[2], novo)
    if novo == s:
        del pend[p]
    else:
        pend[p] = novo

# 4) roxos antigos fixos nos menus
troca = {"6b2cf5": "8d78f5", "7a19ec": "8d78f5", "813bff": "8d78f5", "9b4dff": "8d78f5",
         "8b4dff": "8d78f5", "8a35f5": "8d78f5", "6b16e8": "8d78f5", "2788ff": "5a55d6",
         "35a8ff": "5a55d6", "111117": "15141f", "16161e": "1d1c2b", "0d0d12": "15141f",
         "5a3acc": "332f4a", "3a2a70": "2c2b3d", "4a2fa0": "2c2b3d"}
alvos = [p for p in glob.glob(R + "/drawable/mb_*.xml") + glob.glob(R + "/layout/mb_*.xml")
         if not os.path.basename(p).startswith(("mb_dk_", "mb_p_"))]
for p in alvos:
    s = ler(p)
    for a, b in troca.items():
        s = re.sub(r"(#[0-9a-fA-F]{2})%s\b" % a, lambda m: m[1] + b, s, flags=re.I)
    pend[p] = s

# 5) cartoes, menu dos 3 pontos e dialogos
NS = 'xmlns:android="http://schemas.android.com/apk/res/android"'
def caixa(cor, raio, borda="#14ffffff"):
    return ('<?xml version="1.0" encoding="utf-8"?>\n<shape %s android:shape="rectangle">'
            '<solid android:color="%s"/><corners android:radius="%s"/>'
            '<stroke android:width="1dp" android:color="%s"/></shape>\n') % (NS, cor, raio, borda)
pend[R + "/drawable/mb_pref_bg_off.xml"] = caixa("#ff1d1c2b", "20dp")
pend[R + "/drawable/mb_pref_bg_on.xml"] = caixa("#ff292840", "20dp", "#ff8d78f5")
pend[R + "/drawable/mb_menu_panel.xml"] = caixa("#ff15141f", "26dp")
pend[R + "/drawable/mb_dialog_bg.xml"] = caixa("#ff15141f", "26dp")
pend[R + "/drawable/mb_menu_item.xml"] = (
    '<?xml version="1.0" encoding="utf-8"?>\n<selector %s>\n'
    '    <item android:state_pressed="true" android:drawable="@drawable/mb_pref_bg_on"/>\n'
    '    <item android:state_focused="true" android:drawable="@drawable/mb_pref_bg_on"/>\n'
    '    <item android:drawable="@drawable/mb_pref_bg_off"/>\n</selector>\n') % NS

for nome, pares in {
    "mb_menu.xml": [('android:textSize="27sp"', 'android:textSize="16sp"')],
    "mb_menu_row.xml": [('"66dp"', '"56dp"'), ('"20sp"', '"15sp"'), ('"34sp"', '"24sp"'),
                        ('"42dp"', '"36dp"')],
    "mb_pref_header.xml": [('"19.0sp"', '"15.0sp"'), ('"68.0dp"', '"66.0dp"')],
    "preference_material.xml": [('"16.0sp"', '"14.5sp"'), ('"13.0sp"', '"12.0sp"')],
}.items():
    p = R + "/layout/" + nome
    s = ler(p)
    for a, b in pares:
        s = s.replace(a, b)
    pend[p] = s

# 6) tela de Configuracoes: cabecalho igual ao da Biblioteca
pend[R + "/layout/settings.xml"] = '''<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android" android:id="@id/main"
    android:orientation="vertical" android:background="@color/mn_bg"
    android:layout_width="match_parent" android:layout_height="match_parent">
    <LinearLayout android:orientation="horizontal" android:gravity="center_vertical"
        android:layout_width="match_parent" android:layout_height="wrap_content"
        android:paddingLeft="20dp" android:paddingRight="20dp" android:paddingTop="10dp" android:paddingBottom="12dp">
        <ImageView android:layout_width="42dp" android:layout_height="42dp" android:padding="11dp"
            android:src="@drawable/mb_chev_l" android:background="@drawable/mb_p_btn"
            android:clickable="true" android:focusable="true" android:onClick="mbBack"
            android:contentDescription="Voltar"/>
        <LinearLayout android:orientation="vertical" android:layout_marginLeft="12dp"
            android:layout_width="0dp" android:layout_weight="1" android:layout_height="wrap_content">
            <TextView android:text="Configurações" android:textSize="21sp" android:textStyle="bold"
                android:textColor="@color/mn_white" android:layout_width="wrap_content" android:layout_height="wrap_content"/>
            <TextView android:text="My Boy! GBA" android:textSize="12.5sp" android:textColor="@color/mn_lilac"
                android:layout_width="wrap_content" android:layout_height="wrap_content"/>
        </LinearLayout>
    </LinearLayout>
    <androidx.fragment.app.FragmentContainerView android:name="com.fastemulator.gba.settings.EmulatorSettings$MainFragment"
        android:id="@+id/mb_frag" android:layout_width="match_parent" android:layout_height="0dp" android:layout_weight="1"/>
</LinearLayout>
'''

# 7) perfis de mapeamento: titulo no topo
p = R + "/layout/profiles.xml"
if "mb_prof_title" not in ler(p):
    s = ler(p).replace('android:background="@color/mn_bg" ', '')
    s = s.replace('android:id="@id/content" ', 'android:id="@id/content" android:background="#ff0d0c15" ', 1)
    s = s.replace('<ListView ', '<TextView android:id="@+id/mb_prof_title" android:text="Perfis de teclas" '
        'android:textSize="21sp" android:textStyle="bold" android:textColor="#fff3f1fb" '
        'android:padding="20dp" android:layout_width="0dp" android:layout_height="wrap_content" '
        'app:layout_constraintTop_toTopOf="parent" app:layout_constraintStart_toStartOf="parent" '
        'app:layout_constraintEnd_toEndOf="parent"/>\n    <ListView ', 1)
    s = s.replace('app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />',
        'app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/mb_prof_title" />')
    s = s.replace('android:id="@id/new_profile" ', 'android:id="@id/new_profile" app:backgroundTint="#ff8d78f5" app:tint="#ffffffff" ')
    pend[p] = s

for p, s in pend.items():
    if p.endswith(".xml"):
        xml.dom.minidom.parseString(s.encode("utf-8"))
for p, s in pend.items():
    open(p, "w", encoding="utf-8", newline="").write(s)
print("OK: %d arquivos processados" % len(pend))
