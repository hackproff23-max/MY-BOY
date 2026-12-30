#!/usr/bin/env python3
"""Novo design da biblioteca do MY-BOY. Rode na raiz do projeto."""
import re
import xml.etree.ElementTree as ET
from pathlib import Path

RES = Path("APKTOOL/res")
NS = 'xmlns:android="http://schemas.android.com/apk/res/android"'
out = {}


def troca(texto, velho, novo):
    if velho not in texto:
        raise SystemExit(f"Não achei: {velho}\nNada foi alterado.")
    return texto.replace(velho, novo)


def forma(cor, raio, estado=""):
    estado = f' android:{estado}="true"' if estado else ""
    return (f'<item{estado}><shape android:shape="rectangle">'
            f'<solid android:color="{cor}"/>'
            f'<corners android:radius="{raio}"/></shape></item>')


def seletor(*itens):
    return (f'<?xml version="1.0" encoding="utf-8"?>\n'
            f'<selector {NS}>{"".join(itens)}</selector>\n')


# Pílulas de categoria e cartões
out["drawable/mb_dk_chip.xml"] = seletor(
    forma("#ff8b5cf6", "22dp", "state_selected"),
    forma("#ff332d4a", "22dp", "state_pressed"),
    forma("#ff211e30", "22dp"))
out["drawable/mb_dk_card.xml"] = seletor(
    forma("#ff382a63", "22dp", "state_activated"),
    forma("#ff2b2740", "22dp", "state_pressed"),
    forma("#ff1c1a29", "22dp"))

# Tela principal
t = (RES / "layout/rom_list.xml").read_text(encoding="utf-8")
if "Buscar jogo" in t:
    raise SystemExit("O novo design já foi aplicado.")
t = troca(t, '#ff08080c', '#ff121019')
t = troca(t, 'android:src="@drawable/mb_logo_app"',
          'android:visibility="gone" android:src="@drawable/mb_logo_app"')
t = troca(t, 'android:text="My Boy"', 'android:text="Biblioteca"')
t = troca(t, 'android:text="GBA"', 'android:visibility="gone" android:text="GBA"')
t = troca(t, 'android:src="@drawable/mb_dk_search"',
          'android:visibility="gone" android:src="@drawable/mb_dk_search"')

busca = ('<TextView android:layout_width="match_parent" android:layout_height="50dp" '
         'android:layout_marginLeft="14dp" android:layout_marginRight="14dp" '
         'android:paddingLeft="18dp" android:gravity="center_vertical" '
         'android:background="@drawable/mb_dk_chip" android:textSize="16sp" '
         'android:textColor="#ff9d99b5" android:text="Buscar jogo" '
         'android:clickable="true" android:focusable="true" android:onClick="mbSearch" />\n        ')
t = troca(t, '<View android:background="@drawable/mb_dk_line"',
          busca + '<View android:visibility="gone" android:background="@drawable/mb_dk_line"')

# Categorias: sem ícones, altura menor
t = re.sub(r'(<ImageView android:layout_width="32dp" android:layout_height="32dp")',
           r'\1 android:visibility="gone"', t)
t = troca(t, 'android:layout_height="80dp"', 'android:layout_height="40dp"')
t = t.replace('android:layout_marginTop="4dp" android:maxLines="1"',
              'android:maxLines="1"')
t = troca(t, 'android:text="Meus Jogos"', 'android:text="Todos os jogos"')
t = troca(t, '<View android:background="@drawable/mb_dk_bar" android:layout_width="5dp"',
          '<View android:visibility="gone" android:background="@drawable/mb_dk_bar" android:layout_width="5dp"')
out["layout/rom_list.xml"] = t

# Cartão do jogo com capa grande (mesmos IDs de antes)
out["layout/rom_item.xml"] = f'''<?xml version="1.0" encoding="utf-8"?>
<FrameLayout {NS} android:layout_width="match_parent" android:layout_height="wrap_content" android:paddingLeft="4dp" android:paddingRight="4dp" android:paddingTop="7dp" android:paddingBottom="7dp">
    <LinearLayout android:orientation="vertical" android:background="@drawable/mb_dk_card" android:padding="12dp" android:duplicateParentState="true" android:layout_width="match_parent" android:layout_height="wrap_content">
        <ImageView android:id="@+id/mb_thumb" android:layout_width="match_parent" android:layout_height="180dp" android:src="@drawable/mb_row_pad" android:scaleType="fitCenter" android:importantForAccessibility="no" />
        <TextView android:id="@android:id/text1" android:layout_width="match_parent" android:layout_height="wrap_content" android:layout_marginTop="10dp" android:textSize="18sp" android:textStyle="bold" android:textColor="#ffffffff" android:maxLines="2" android:ellipsize="end" android:duplicateParentState="true" />
        <TextView android:id="@+id/mb_sub" android:layout_width="match_parent" android:layout_height="wrap_content" android:layout_marginTop="2dp" android:textSize="13sp" android:textColor="#ffa9a4c2" android:maxLines="2" />
        <ImageView android:id="@+id/mb_shot" android:visibility="gone" android:layout_width="match_parent" android:layout_height="120dp" android:layout_marginTop="8dp" android:scaleType="centerCrop" android:importantForAccessibility="no" />
    </LinearLayout>
</FrameLayout>
'''

# Valida tudo antes de gravar
for nome, texto in out.items():
    ET.fromstring(texto.encode("utf-8"))
for nome, texto in out.items():
    (RES / nome).write_text(texto, encoding="utf-8")
    print("ok:", nome)
