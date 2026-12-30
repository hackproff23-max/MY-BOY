#!/usr/bin/env python3
"""Tela Início igual ao protótipo (tema escuro). Rode na raiz do MY-BOY."""
import xml.etree.ElementTree as ET
from pathlib import Path

RES = Path("APKTOOL/res")
if not (RES / "layout/rom_list.xml").exists():
    raise SystemExit("Rode dentro da pasta MY-BOY.")
NS = 'xmlns:android="http://schemas.android.com/apk/res/android"'
APP = 'xmlns:app="http://schemas.android.com/apk/res-auto"'
BG, SURF, CARD, TXT = "#ff0d0c15", "#ff15141f", "#ff1d1c2b", "#fff3f1fb"
MUT, ACC, SOFT, LINE = "#ffa29ec2", "#ff8d78f5", "#298d78f5", "#14ffffff"
out = {}
W, M = "wrap_content", "match_parent"

def a(w, h, **k):
    s = f'android:layout_width="{w}" android:layout_height="{h}"'
    return s + "".join(f' android:{n}="{v}"' for n, v in k.items())

def shape(cor, r, borda=True, extra=""):
    b = f'<stroke android:width="1dp" android:color="{LINE}"/>' if borda else ""
    return (f'<shape {NS} android:shape="rectangle"><solid android:color="{cor}"/>'
            f'<corners android:radius="{r}"/>{b}{extra}</shape>')

out["drawable/mb_p_box.xml"] = shape(CARD, "16dp")
out["drawable/mb_p_btn.xml"] = shape(CARD, "13dp")
out["drawable/mb_p_card.xml"] = shape(CARD, "22dp")
out["drawable/mb_p_cover.xml"] = shape("#ff292840", "17dp")
out["drawable/mb_p_shot.xml"] = shape("#ff050508", "13dp")
out["drawable/mb_p_logo.xml"] = (f'<shape {NS}><gradient android:startColor="{ACC}" '
    'android:endColor="#ff5a55d6" android:angle="315"/><corners android:radius="14dp"/></shape>')
chip = lambda cor, b: shape(cor, "99dp", b).replace(f" {NS}", "")
out["drawable/mb_p_chip.xml"] = (f'<selector {NS}><item android:state_selected="true">'
    f'{chip(ACC, False)}</item><item>{chip(CARD, True)}</item></selector>')
out["color/mb_p_chip_text.xml"] = (f'<selector {NS}><item android:state_selected="true" '
    f'android:color="#ffffffff"/><item android:color="{MUT}"/></selector>')

def icon(nome, d, cor=MUT, fill=False, largura=2):
    st = (f'android:fillColor="{cor}"' if fill else
          f'android:strokeColor="{cor}" android:strokeWidth="{largura}" '
          'android:strokeLineCap="round" android:strokeLineJoin="round"')
    out[f"drawable/mb_p_{nome}.xml"] = (f'<vector {NS} android:width="24dp" android:height="24dp" '
        f'android:viewportWidth="24" android:viewportHeight="24"><path {st} android:pathData="{d}"/></vector>')

icon("pad", "M6 9h4M8 7v4M15 9.5h.01M18 12h.01M17.3 5H6.7a4.7 4.7 0 0 0-4.6 4.8c0 2.4 1.8 4.2 3.9 4.2.9 0 1.7-.3 2.3-.9l1.2-1.1h4.4l1.2 1.1c.6.6 1.4.9 2.3.9 2.1 0 3.9-1.8 3.9-4.2A4.7 4.7 0 0 0 17.3 5z", "#ffffffff")
icon("more", "M12 3.2a1.8 1.8 0 1 0 .01 0zM12 10.2a1.8 1.8 0 1 0 .01 0zM12 17.2a1.8 1.8 0 1 0 .01 0z", fill=True)
icon("search", "M11 4a7 7 0 1 0 .01 0zM20 20l-3.5-3.5", largura=2.2)
icon("chev", "M9 6l6 6-6 6")
icon("home", "M3 10.5L12 3l9 7.5M5 9.5V20a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1V9.5", ACC)
icon("clock", "M12 3a9 9 0 1 0 .01 0zM12 7v5l3.5 2")
icon("gear", "M12 8.8a3.2 3.2 0 1 0 .01 0zM19.4 15a1.7 1.7 0 0 0 .34 1.87l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06a1.7 1.7 0 0 0-1.87-.34 1.7 1.7 0 0 0-1 1.55V21a2 2 0 1 1-4 0v-.09a1.7 1.7 0 0 0-1-1.55 1.7 1.7 0 0 0-1.87.34l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06a1.7 1.7 0 0 0 .34-1.87 1.7 1.7 0 0 0-1.55-1H3a2 2 0 1 1 0-4h.09a1.7 1.7 0 0 0 1.55-1 1.7 1.7 0 0 0-.34-1.87l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06a1.7 1.7 0 0 0 1.87.34h0a1.7 1.7 0 0 0 1-1.55V3a2 2 0 1 1 4 0v.09a1.7 1.7 0 0 0 1 1.55 1.7 1.7 0 0 0 1.87-.34l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06a1.7 1.7 0 0 0-.34 1.87v0a1.7 1.7 0 0 0 1.55 1H21a2 2 0 1 1 0 4h-.09a1.7 1.7 0 0 0-1.55 1z")

def tv(txt, size, cor, extra="", w=W, h=W):
    return (f'<TextView {a(w, h, textSize=size, textColor=cor)} '
            f'android:text="{txt}" {extra}/>')

def img(nome, w, h, extra=""):
    return f'<ImageView {a(w, h)} android:src="@drawable/mb_p_{nome}" {extra}/>'

cats = [(0,"Todos"),(11,"Pokémon"),(2,"Ação"),(1,"RPG"),(7,"Plataforma"),(8,"Estratégia"),
        (3,"Corrida"),(5,"Esportes"),(6,"Luta"),(4,"Puzzle"),(9,"Tiro"),(10,"Outros")]
chips = "".join(
    f'<LinearLayout android:id="@+id/mb_cat_item_{i}" {a(W, W, layout_marginRight="8dp", paddingLeft="15dp", paddingRight="15dp", paddingTop="8dp", paddingBottom="8dp", tag=i, onClick="mbCat", clickable="true", background="@drawable/mb_p_chip")}>'
    + tv(n, "13sp", "@color/mb_p_chip_text", 'android:textStyle="bold" android:duplicateParentState="true"')
    + "</LinearLayout>" for i, n in cats)

def aba(nome, rotulo, click, cor=MUT):
    c = f'android:onClick="{click}" android:clickable="true"' if click else ""
    return (f'<LinearLayout {a("0dp", W, layout_weight="1", orientation="vertical", gravity="center", paddingTop="6dp", paddingBottom="6dp")} {c}>'
            + img(nome, "21dp", "21dp") + tv(rotulo, "10.5sp", cor, 'android:textStyle="bold" android:layout_marginTop="4dp"') + "</LinearLayout>")

sub = 'android:layout_marginTop="2dp"'
out["layout/rom_list.xml"] = f'''<androidx.constraintlayout.widget.ConstraintLayout {NS} {APP} android:id="@id/content" {a(M, M, background=BG)}>
<LinearLayout {a("0dp", "0dp", orientation="vertical")} app:layout_constraintTop_toTopOf="parent" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintEnd_toEndOf="parent">
<LinearLayout {a(M, W, gravity="center_vertical", paddingLeft="20dp", paddingRight="20dp", paddingTop="10dp", paddingBottom="14dp")}>
{img("pad", "42dp", "42dp", 'android:background="@drawable/mb_p_logo" android:padding="10dp"')}
<LinearLayout {a("0dp", W, layout_weight="1", orientation="vertical", layout_marginLeft="12dp")}>
{tv("Biblioteca", "21sp", TXT, 'android:textStyle="bold"')}
<LinearLayout {a(W, W)}><TextView android:id="@+id/mb_count" {a(W, W, textSize="12.5sp", textColor=MUT)}/>{tv(" jogos · sua coleção de GBA", "12.5sp", MUT)}</LinearLayout>
</LinearLayout>
{img("more", "38dp", "38dp", 'android:background="@drawable/mb_p_btn" android:padding="10dp" android:clickable="true" android:onClick="mbMenu" android:contentDescription="Mais opções"')}
</LinearLayout>
<LinearLayout {a(M, W, gravity="center_vertical", layout_marginLeft="20dp", layout_marginRight="20dp", layout_marginBottom="14dp", paddingLeft="14dp", paddingRight="14dp", paddingTop="11dp", paddingBottom="11dp", background="@drawable/mb_p_box", clickable="true", onClick="mbSearch")}>
{img("search", "16dp", "16dp")}{tv("Buscar jogo…", "14sp", MUT, 'android:layout_marginLeft="10dp"')}
</LinearLayout>
<HorizontalScrollView {a(M, W, scrollbars="none")}><LinearLayout android:id="@+id/mb_cats" {a(W, W, paddingLeft="20dp", paddingRight="12dp")}>{chips}</LinearLayout></HorizontalScrollView>
<ProgressBar android:id="@id/progress" style="@android:style/Widget.ProgressBar.Horizontal" {a(M, "3dp", visibility="gone")}/>
<TextView android:id="@+id/mb_title" {a(M, W, paddingLeft="20dp", paddingTop="18dp", paddingBottom="14dp", textSize="15sp", textStyle="bold", textColor=TXT, text="Meus Jogos")}/>
<ListView android:id="@id/rom_list" {a(M, "0dp", layout_weight="1", paddingLeft="20dp", paddingRight="20dp", paddingBottom="96dp", clipToPadding="false", divider="@null", dividerHeight="0dp", listSelector="@android:color/transparent", scrollbars="none")}/>
<View {a(M, "1dp", background=LINE)}/>
<LinearLayout {a(M, W, background=SURF, paddingLeft="10dp", paddingRight="10dp", paddingTop="8dp", paddingBottom="10dp")}>
{aba("home", "Início", None, ACC)}{aba("clock", "Recentes", "mbFav")}{aba("gear", "Configurações", "mbSettings")}
</LinearLayout>
</LinearLayout>
<com.google.android.material.floatingactionbutton.FloatingActionButton android:id="@id/import_rom" {a(W, W, layout_marginBottom="92dp", layout_marginEnd="18dp", clickable="true")} app:fabCustomSize="56dp" app:backgroundTint="{ACC}" app:tint="#ffffffff" app:borderWidth="0dp" app:srcCompat="@drawable/ic_baseline_add_24" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toEndOf="parent"/>
</androidx.constraintlayout.widget.ConstraintLayout>'''

dup = 'android:duplicateParentState="true"'
out["layout/rom_item.xml"] = f'''<FrameLayout {NS} {a(M, W, paddingBottom="14dp")}>
<LinearLayout {a(M, W, orientation="vertical", padding="14dp", background="@drawable/mb_p_card")}>
<LinearLayout {a(M, W, gravity="center_vertical")}>
<ImageView android:id="@+id/mb_thumb" {a("64dp", "64dp", scaleType="centerCrop", background="@drawable/mb_p_cover", clipToOutline="true", src="@drawable/mb_row_pad")}/>
<LinearLayout {a("0dp", W, layout_weight="1", orientation="vertical", layout_marginLeft="13dp", layout_marginRight="8dp")}>
<TextView android:id="@android:id/text1" {a(M, W, textSize="14.5sp", textStyle="bold", textColor=TXT, maxLines="1", ellipsize="end")} {dup}/>
<TextView android:id="@+id/mb_sub" {a(W, W, textSize="12sp", textColor=MUT, maxLines="3", layout_marginTop="5dp")}/>
</LinearLayout>
{img("chev", "18dp", "18dp")}
</LinearLayout>
<ImageView android:id="@+id/mb_shot" {a(M, "54dp", visibility="gone", layout_marginTop="12dp", scaleType="centerCrop", background="@drawable/mb_p_shot", clipToOutline="true")}/>
</LinearLayout></FrameLayout>'''

for n, t in out.items():
    ET.fromstring(t)
for n, t in out.items():
    p = RES / n
    p.parent.mkdir(exist_ok=True)
    p.write_text('<?xml version="1.0" encoding="utf-8"?>\n' + t, encoding="utf-8")
print(len(out), "arquivos gravados")
