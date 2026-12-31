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
