#!/usr/bin/env python3
"""Nova tela de Configuracoes em grade + botao de adicionar ROM no topo. Rode na raiz do MY-BOY."""
import re, sys, xml.dom.minidom
from pathlib import Path

A = Path("APKTOOL"); RES = A / "res"
java = A / "smali/com/fastemulator/gba/RomListActivity.smali"
if not java.exists():
    sys.exit("ERRO: rode dentro da pasta MY-BOY")
for p in A.glob("smali*/**/*.smali"):
    t = p.read_text(encoding="utf-8")
    if "0x7f0900fa" in t and "FloatingActionButton" in t:
        sys.exit(f"ERRO: {p} usa o botao antigo; nada foi alterado")
novos = {}
NS = 'xmlns:android="http://schemas.android.com/apk/res/android"'
W, M = "wrap_content", "match_parent"

# 1) botao + sai do canto e vai para o topo (o menu dele abre dentro da tela)
p = RES / "layout/rom_list.xml"
s = p.read_text(encoding="utf-8")
if "FloatingActionButton" in s:
    fab = re.search(r'<com\.google\.android\.material\.floatingactionbutton\.FloatingActionButton [^>]*@id/import_rom[^>]*/>', s)
    mais = re.search(r'<ImageView [^>]*android:onClick="mbMenu"[^>]*/>', s)
    if not fab or not mais:
        sys.exit("ERRO: rom_list.xml diferente do esperado; nada foi alterado")
    novo = ('<ImageView android:id="@id/import_rom" android:layout_width="38dp" android:layout_height="38dp" '
            'android:layout_marginRight="8dp" android:padding="7dp" android:background="@drawable/mb_p_logo" '
            'android:src="@drawable/ic_baseline_add_24" android:tint="#ffffffff" android:clickable="true" '
            'android:contentDescription="Adicionar ROM"/>\n')
    s = s.replace(fab.group(0), "").replace(mais.group(0), novo + mais.group(0))
    novos[p] = s.replace('android:paddingBottom="96dp"', 'android:paddingBottom="12dp"')

# 2) tela de configuracoes em grade
F = "com.fastemulator.gba.settings.EmulatorSettings$"
cards = [
 ("Vídeo", "Tela, shaders e brilho", F+"VideoFragment", "#ff8d5cf6", "M3 5h18v11H3zM8 20h8M12 16v4"),
 ("Áudio", "Som e volume", F+"AudioFragment", "#ff3b9df5", "M4 9v6h4l5 4V5L8 9zM16 9a4 4 0 0 1 0 6"),
 ("Entrada", "Teclas e sensores", F+"InputFragment", "#ff2fbfae", "M6 9h4M8 7v4M15 10h.01M18 12h.01M7 5h10a5 5 0 0 1 0 12H7A5 5 0 0 1 7 5z"),
 ("Layouts", "Botões na tela", "layouts", "#ff5cc94a", "M4 4h6v6H4zM14 4h6v6h-6zM4 14h6v6H4zM14 14h6v6h-6z"),
 ("Teclado virtual", "Controle na tela", F+"VKeypadFragment", "#ffe8a33d", "M3 6h18v12H3zM7 10h.01M11 10h.01M15 10h.01M8 14h8"),
 ("Diversos", "Outras opções", F+"MiscFragment", "#ffe0607e", "M5 12h.01M12 12h.01M19 12h.01"),
 ("Avançado", "Opções do emulador", F+"AdvancedFragment", "#ff7a7f9a", "M4 7h16M4 12h16M4 17h16M9 5v4M15 10v4M8 15v4"),
 ("Todas", "Menu completo", "todas", "#ff5a55d6", "M8 6h12M8 12h12M8 18h12M4 6h.01M4 12h.01M4 18h.01"),
]
html = []
for i, (nome, sub, tag, cor, d) in enumerate(cards):
    novos[RES / f"drawable/mb_s_bg{i}.xml"] = (f'<shape {NS}><solid android:color="{cor}"/><corners android:radius="14dp"/></shape>')
    novos[RES / f"drawable/mb_s_ic{i}.xml"] = (f'<vector {NS} android:width="24dp" android:height="24dp" android:viewportWidth="24" android:viewportHeight="24">'
        f'<path android:strokeColor="#ffffffff" android:strokeWidth="2" android:strokeLineCap="round" android:strokeLineJoin="round" android:pathData="{d}"/></vector>')
    html.append(f'<LinearLayout android:orientation="vertical" android:layout_width="0dp" android:layout_height="{M}" android:layout_weight="1" '
        f'android:layout_margin="6dp" android:padding="16dp" android:background="@drawable/mb_p_card" android:clickable="true" android:onClick="mbGo" android:tag="{tag}">'
        f'<ImageView android:layout_width="48dp" android:layout_height="48dp" android:padding="12dp" android:background="@drawable/mb_s_bg{i}" android:src="@drawable/mb_s_ic{i}"/>'
        f'<TextView android:layout_width="{W}" android:layout_height="{W}" android:layout_marginTop="16dp" android:text="{nome}" android:textSize="15sp" android:textStyle="bold" android:textColor="#fff3f1fb"/>'
        f'<TextView android:layout_width="{W}" android:layout_height="{W}" android:layout_marginTop="4dp" android:text="{sub}" android:textSize="12sp" android:textColor="#ffa29ec2"/>'
        '</LinearLayout>')
linhas = "".join(f'<LinearLayout android:layout_width="{M}" android:layout_height="{W}">{html[i]}{html[i+1]}</LinearLayout>' for i in range(0, len(html), 2))
novos[RES / "layout/mb_settings.xml"] = (f'<ScrollView {NS} android:layout_width="{M}" android:layout_height="{M}" android:background="#ff0d0c15" android:fitsSystemWindows="true">'
    f'<LinearLayout android:orientation="vertical" android:layout_width="{M}" android:layout_height="{W}" android:padding="14dp">'
    f'<TextView android:layout_width="{W}" android:layout_height="{W}" android:paddingLeft="6dp" android:paddingTop="8dp" android:text="Configurações" android:textSize="22sp" android:textStyle="bold" android:textColor="#fff3f1fb"/>'
    f'<TextView android:layout_width="{W}" android:layout_height="{W}" android:paddingLeft="6dp" android:paddingBottom="12dp" android:text="personalize o emulador" android:textSize="13sp" android:textColor="#ffa29ec2"/>'
    f'{linhas}</LinearLayout></ScrollView>')

# 3) Java (smali)
j = java.read_text(encoding="utf-8")
if "mbGo(" not in j:
    m = re.search(r'\.method public mbSettings\(Landroid/view/View;\)V.*?\.end method', j, re.S)
    if not m:
        sys.exit("ERRO: mbSettings nao encontrado; nada foi alterado")
    R = "Lcom/fastemulator/gba/RomListActivity;"
    codigo = f'''.method public mbSettings(Landroid/view/View;)V
    .locals 3

    new-instance v0, Landroid/app/Dialog;

    const v1, 0x1030009

    invoke-direct {{v0, p0, v1}}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const-string v1, "mb_settings"

    const-string v2, "layout"

    invoke-static {{p0, v1, v2}}, Lcom/fastemulator/gba/Cat;->rid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {{v0, v1}}, Landroid/app/Dialog;->setContentView(I)V

    invoke-virtual {{v0}}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public mbGo(Landroid/view/View;)V
    .locals 4

    invoke-virtual {{p1}}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {{v0}}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/fastemulator/gba/settings/EmulatorSettings;

    invoke-direct {{v1, p0, v2}}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "todas"

    invoke-virtual {{v2, v0}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :go

    const-string v2, "layouts"

    invoke-virtual {{v2, v0}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :page

    const-class v2, Lcom/fastemulator/gba/settings/LayoutsActivity;

    invoke-virtual {{v1, p0, v2}}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    goto :go

    :page
    const-string v2, "initialPage"

    invoke-virtual {{v1, v2, v0}}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :go
    invoke-virtual {{p0, v1}}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method'''
    novos[java] = j.replace(m.group(0), codigo)

for p, t in novos.items():
    if p.suffix == ".xml":
        xml.dom.minidom.parseString(t.encode("utf-8"))
for p, t in novos.items():
    p.parent.mkdir(exist_ok=True)
    p.write_text(t, encoding="utf-8")
print(f"OK: {len(novos)} arquivos alterados")
