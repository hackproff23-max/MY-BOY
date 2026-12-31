#!/usr/bin/env python3
"""Menu do jogo em grade, como no prototipo. Rode na raiz do MY-BOY."""
import sys, xml.dom.minidom
from pathlib import Path

A = Path("APKTOOL")
java = A / "smali/hz.smali"
if not java.exists():
    sys.exit("ERRO: rode dentro da pasta MY-BOY")
s = java.read_text(encoding="utf-8")
trocas = [("check-cast v5, Landroid/widget/ListView;", "check-cast v5, Landroid/widget/GridView;"),
          ("Landroid/widget/ListView;->setAdapter(", "Landroid/widget/GridView;->setAdapter(")]
if "Landroid/widget/GridView;" not in s:
    for velho, novo in trocas:
        if s.count(velho) != 1:
            sys.exit("ERRO: hz.smali diferente do esperado, nada foi alterado")
        s = s.replace(velho, novo)

NS = 'xmlns:android="http://schemas.android.com/apk/res/android"'
menu = f'''<?xml version="1.0" encoding="utf-8"?>
<LinearLayout {NS} android:orientation="vertical" android:background="@drawable/mb_menu_panel"
    android:padding="14dp" android:layout_width="match_parent" android:layout_height="wrap_content">
    <TextView android:text="MENU DO JOGO" android:textColor="#fff3f1fb" android:textSize="15sp" android:textStyle="bold"
        android:letterSpacing="0.12" android:gravity="center" android:layout_width="match_parent" android:layout_height="wrap_content"/>
    <TextView android:text="Toque em uma opção para continuar" android:textColor="#ffa29ec2" android:textSize="11sp"
        android:gravity="center" android:paddingTop="3dp" android:paddingBottom="14dp"
        android:layout_width="match_parent" android:layout_height="wrap_content"/>
    <GridView android:numColumns="auto_fit" android:columnWidth="90dp" android:stretchMode="columnWidth"
        android:horizontalSpacing="10dp" android:verticalSpacing="10dp" android:scrollbars="none"
        android:listSelector="@android:color/transparent"
        android:layout_width="match_parent" android:layout_height="wrap_content"/>
</LinearLayout>
'''
item = f'''<?xml version="1.0" encoding="utf-8"?>
<LinearLayout {NS} android:orientation="vertical" android:gravity="center_horizontal"
    android:background="@drawable/mb_menu_item" android:paddingTop="14dp" android:paddingBottom="10dp"
    android:paddingLeft="6dp" android:paddingRight="6dp"
    android:layout_width="match_parent" android:layout_height="wrap_content">
    <ImageView android:layout_width="44dp" android:layout_height="44dp" android:scaleType="fitCenter"/>
    <TextView android:textColor="#fff3f1fb" android:textSize="12sp" android:textStyle="bold" android:gravity="center"
        android:lines="2" android:ellipsize="end" android:layout_marginTop="8dp"
        android:layout_width="match_parent" android:layout_height="wrap_content"/>
</LinearLayout>
'''
for x in (menu, item):
    xml.dom.minidom.parseString(x.encode("utf-8"))
java.write_text(s, encoding="utf-8")
(A / "res/layout/mb_menu.xml").write_text(menu, encoding="utf-8")
(A / "res/layout/mb_menu_row.xml").write_text(item, encoding="utf-8")
print("OK: menu em grade aplicado")

# icones do prototipo: fundo em degrade + desenho branco
def circ(x, y, r):
    return f"M{x-r},{y}a{r},{r} 0 1,0 {2*r},0a{r},{r} 0 1,0 {-2*r},0z"

ICONES = {
    "load": ("7c5cff", "4f8cff", "M3.5,6.5A1.5,1.5 0,0 1,5 5h4l2,2.5h8A1.5,1.5 0,0 1,20.5 9v8.5a1.5,1.5 0,0 1,-1.5 1.5H5a1.5,1.5 0,0 1,-1.5 -1.5z"),
    "save": ("4f8cff", "38c6f4", "M5,3.5h11L19.5,7v13H5zM8,3.5V8h8V3.5M8,20v-6h8v6"),
    "speed": ("43d68a", "b8e64a", "M4,14a8,8 0,1 1,16 0M12,14l4.5,-4.5" + circ(12, 14, 1.4)),
    "star": ("f0a83a", "f0633a", "M12,3.5l2.6,5.3 5.9,0.9 -4.3,4.1 1,5.8L12,17.9l-5.2,2.7 1,-5.8L3.5,9.7l5.9,-0.9z"),
    "joy": ("7c5cff", "4f8cff", "M7.5,7h9a5,5 0,0 1,0 10h-9a5,5 0,0 1,0 -10zM7,10.5v3M5.5,12h3M15.5,10.8h0.01M18,13.2h0.01"),
    "link": ("38c6f4", "4f8cff", "M10,14a4,4 0,0 0,5.7 0l3,-3a4,4 0,0 0,-5.7 -5.7l-1,1M14,10a4,4 0,0 0,-5.7 0l-3,3a4,4 0,0 0,5.7 5.7l1,-1"),
    "globe": ("4f8cff", "7c5cff", circ(12, 12, 8.5) + "M3.5,12h17M12,3.5c5,5 5,12 0,17c-5,-5 -5,-12 0,-17"),
    "shot": ("38c6f4", "43d68a", "M6,7.5h12a2.5,2.5 0,0 1,2.5 2.5v7a2.5,2.5 0,0 1,-2.5 2.5H6a2.5,2.5 0,0 1,-2.5 -2.5v-7a2.5,2.5 0,0 1,2.5 -2.5zM8.5,7.5L10,4.5h4l1.5,3" + circ(12, 13.5, 3.2)),
    "reset": ("8a93b8", "6c7492", "M20,11a8,8 0,0 0,-14.9 -3M4,13a8,8 0,0 0,14.9 3M19,3.5V8h-4.5M5,20.5V16h4.5"),
    "close": ("6c7492", "4a5068", "M14,4h4a1.5,1.5 0,0 1,1.5 1.5v13A1.5,1.5 0,0 1,18 20h-4M10,8l4,4 -4,4M14,12H5"),
    "gen": ("f0633a", "e5396b", "M13,2.5L4.5,13.5H11l-1,8 8.5,-11H12z"),
}
pend = {}
for nome, (c1, c2, d) in ICONES.items():
    xml_txt = f'''<?xml version="1.0" encoding="utf-8"?>
<layer-list {NS}>
    <item android:width="54dp" android:height="54dp">
        <shape android:shape="rectangle"><gradient android:startColor="#ff{c1}" android:endColor="#ff{c2}" android:angle="315"/><corners android:radius="14dp"/></shape>
    </item>
    <item android:width="28dp" android:height="28dp" android:gravity="center">
        <vector android:width="28dp" android:height="28dp" android:viewportWidth="24" android:viewportHeight="24">
            <path android:strokeColor="#ffffffff" android:strokeWidth="1.8" android:strokeLineCap="round" android:strokeLineJoin="round" android:pathData="{d}"/>
        </vector>
    </item>
</layer-list>
'''
    xml.dom.minidom.parseString(xml_txt.encode("utf-8"))
    pend[nome] = xml_txt
dest = A / "res/drawable"
dest.mkdir(parents=True, exist_ok=True)
for nome, txt in pend.items():
    for velho in (A / "res").glob(f"drawable*/mb_m_{nome}.*"):
        velho.unlink()
    (dest / f"mb_m_{nome}.xml").write_text(txt, encoding="utf-8")
print("OK:", len(pend), "icones novos")
