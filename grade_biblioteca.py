#!/usr/bin/env python3
"""Biblioteca em grade (2 colunas). Rode na raiz do MY-BOY."""
import re, sys, xml.dom.minidom
from pathlib import Path

A = Path("APKTOOL")
RES = A / "res"
if not (RES / "layout/rom_list.xml").exists():
    sys.exit("ERRO: rode dentro da pasta MY-BOY")
novos = {}

# 1) Java (smali): ListView -> GridView na tela de jogos
OK = {"setSelection", "setAdapter"}  # metodos que o GridView tambem tem
for p in A.glob("smali*/**/*.smali"):
    s = p.read_text(encoding="utf-8")
    if "Landroid/widget/ListView;" not in s:
        continue
    if not any(m in s for m in ("RomListActivity;->f:", "0x7f0901ca", '"rom_list"')):
        continue
    extra = set(re.findall(r"Landroid/widget/ListView;->(\w+)\(", s)) - OK
    if extra:
        sys.exit(f"ERRO: {p} usa {extra}; nada foi alterado. Mande esta mensagem no chat.")
    novos[p] = s.replace("Landroid/widget/ListView;", "Landroid/widget/GridView;")

# 2) Telas
grid = ('<GridView android:numColumns="auto_fit" android:columnWidth="150dp" '
        'android:stretchMode="columnWidth" android:horizontalSpacing="12dp" android:verticalSpacing="12dp" ')
for p in RES.glob("layout*/rom_list.xml"):
    s = p.read_text(encoding="utf-8")
    m = re.search(r'<ListView [^>]*?android:id="@id/rom_list"[^>]*/>', s)
    if not m:
        if "<GridView" in s:
            continue
        sys.exit(f"ERRO: lista nao encontrada em {p}; nada foi alterado")
    tag = re.sub(r'\s+android:divider(Height)?="[^"]*"', "", m.group(0))
    novos[p] = s.replace(m.group(0), tag.replace("<ListView ", grid))

NS = 'xmlns:android="http://schemas.android.com/apk/res/android"'
item = f'''<?xml version="1.0" encoding="utf-8"?>
<LinearLayout {NS} android:orientation="vertical" android:background="@drawable/mb_p_card"
    android:padding="8dp" android:layout_width="match_parent" android:layout_height="wrap_content">
    <ImageView android:id="@+id/mb_thumb" android:layout_width="match_parent" android:layout_height="112dp"
        android:scaleType="centerCrop" android:background="@drawable/mb_p_cover" android:clipToOutline="true"
        android:src="@drawable/mb_row_pad"/>
    <TextView android:id="@android:id/text1" android:layout_width="match_parent" android:layout_height="wrap_content"
        android:textSize="14sp" android:textStyle="bold" android:textColor="#fff3f1fb" android:singleLine="true"
        android:ellipsize="end" android:paddingLeft="4dp" android:paddingTop="10dp"/>
    <TextView android:id="@+id/mb_sub" android:layout_width="match_parent" android:layout_height="wrap_content"
        android:textSize="11.5sp" android:textColor="#ffa29ec2" android:lines="3" android:paddingLeft="4dp"
        android:paddingTop="4dp"/>
    <FrameLayout android:layout_width="0dp" android:layout_height="0dp" android:visibility="gone">
        <ImageView android:id="@+id/mb_shot" android:layout_width="0dp" android:layout_height="0dp"/>
    </FrameLayout>
</LinearLayout>
'''
novos[RES / "layout/rom_item.xml"] = item

for p, t in novos.items():
    if p.suffix == ".xml":
        xml.dom.minidom.parseString(t.encode("utf-8"))
if not any(p.name == "RomListActivity.smali" for p in novos) and "Landroid/widget/GridView;" not in (A / "smali/com/fastemulator/gba/RomListActivity.smali").read_text():
    sys.exit("ERRO: RomListActivity nao encontrado; nada foi alterado")
for p, t in novos.items():
    p.write_text(t, encoding="utf-8")
    print("alterado:", p)
print("OK: biblioteca em grade aplicada")
