#!/usr/bin/env python3
"""Configuracoes em cartoes (igual ao prototipo). Rode na raiz do MY-BOY."""
import re, sys, xml.dom.minidom
from pathlib import Path

A = Path("APKTOOL"); RES = A / "res"; SM = A / "smali/com/fastemulator/gba"
act = SM / "settings/EmulatorSettings.smali"
phf = SM / "settings/PreferenceHeaderFragmentCompat.smali"
rom = SM / "RomListActivity.smali"
if not act.exists():
    sys.exit("ERRO: rode dentro da pasta MY-BOY")
if "mbGo(" in act.read_text(encoding="utf-8"):
    sys.exit("Ja aplicado; nada a fazer")
novos = {}
NS = 'xmlns:android="http://schemas.android.com/apk/res/android"'
M, W = "match_parent", "wrap_content"
def sz(w, h): return f'android:layout_width="{w}" android:layout_height="{h}"'
def vetor(d, cor="#ffffffff"):
    return (f'<vector {NS} android:width="24dp" android:height="24dp" android:viewportWidth="24" android:viewportHeight="24">'
            f'<path android:strokeColor="{cor}" android:strokeWidth="1.8" android:strokeLineCap="round" android:strokeLineJoin="round" android:pathData="{d}"/></vector>')
def grad(a, b, r=14):
    return f'<shape {NS}><gradient android:startColor="{a}" android:endColor="{b}" android:angle="315"/><corners android:radius="{r}dp"/></shape>'
def texto(t, tam, cor, extra="", bold=False):
    st = 'android:textStyle="bold" ' if bold else ""
    return f'<TextView {sz(W,W)} android:text="{t}" android:textSize="{tam}" android:textColor="{cor}" {st}{extra}/>'

BRANCO, CINZA, ROXO = "#fff3f1fb", "#ff9a9cb8", "#ff7c5cff"
P = "com.fastemulator.gba.settings.EmulatorSettings$"
cards = [
 ("video","Vídeo","Tela, OpenGL, shaders e brilho",P+"VideoFragment","#ff7c5cff","#ff4f8dfd",
  "M4 4h16a1 1 0 0 1 1 1v10a1 1 0 0 1 -1 1H4a1 1 0 0 1 -1 -1V5a1 1 0 0 1 1 -1zM8 20h8M12 16v4"),
 ("audio","Áudio","Som, volume e frequência",P+"AudioFragment","#ff4f8dfd","#ff34c6f4",
  "M11 5L6 9H3v6h3l5 4zM15 9a4 4 0 0 1 0 6M18 6.5a8 8 0 0 1 0 11"),
 ("entrada","Entrada","Teclas, sensores e teclado virtual",P+"InputFragment","#ff34c6f4","#ff3fd68f",
  "M8 7h8a5 5 0 0 1 0 10H8A5 5 0 0 1 8 7zM6.5 12h4M8.5 10v4M15 13h.01M17 11h.01"),
 ("layouts","Layouts","Perfis de botões na tela","layouts","#ff3fd68f","#ffb4e84a",
  "M4 4h6v6H4zM14 4h6v6h-6zM4 14h6v6H4zM14 14h6v6h-6z"),
 ("vkey","Teclado virtual","Vibração, tamanho e transparência",P+"VKeypadFragment","#ffffb13d","#ffff7a45",
  "M3 6h18v12H3zM7 10h.01M11 10h.01M15 10h.01M17 14h.01M7 14h7"),
 ("diversos","Diversos","Saves, cheats e velocidade",P+"MiscFragment","#ffff6b8b","#ffc85cff",
  "M12 3a9 9 0 0 0 0 18c1.5 0 2 -1 1.500 -2c-.5 -1.3 .3 -2.500 1.700 -2.500H18a3 3 0 0 0 3 -3c0 -5.800 -4 -10.500 -9 -10.500zM7.500 12h.01M9.500 7.500h.01M14.500 7.500h.01M17 11h.01"),
 ("avancado","Avançado","BIOS, núcleo e compatibilidade",P+"AdvancedFragment","#ff8890b5","#ff525a80",
  "M4 7h9M17 7h3M13 5h4v4h-4zM4 17h3M11 17h9M7 15h4v4H7z"),
 ("sobre","Sobre","Versão e informações","sobre","#ff5a55d6","#ff7c5cff",
  "M12 3a9 9 0 1 0 0 18a9 9 0 0 0 0 -18zM12 11v6M12 7.500h.01"),
]
caixas = []
for k, nome, sub, tag, a, b, d in cards:
    novos[RES/f"drawable/mb_c_bg_{k}.xml"] = grad(a, b)
    novos[RES/f"drawable/mb_c_ic_{k}.xml"] = vetor(d)
    caixas.append(
     f'<LinearLayout android:orientation="vertical" {sz("0dp",M)} android:layout_weight="1" android:layout_margin="7dp" '
     f'android:minHeight="166dp" android:padding="15dp" android:background="@drawable/mb_c_card" android:clickable="true" android:focusable="true" android:onClick="mbGo" android:tag="{tag}">'
     f'<ImageView {sz("46dp","46dp")} android:padding="11dp" android:background="@drawable/mb_c_bg_{k}" android:src="@drawable/mb_c_ic_{k}"/>'
     + texto(nome, "15sp", BRANCO, 'android:layout_marginTop="14dp" ', True)
     + texto(sub, "12sp", CINZA, 'android:layout_marginTop="3dp" ')
     + f'<View {sz("1dp","0dp")} android:layout_weight="1"/>'
     f'<ImageView {sz("16dp","16dp")} android:layout_gravity="end" android:layout_marginTop="8dp" android:src="@drawable/mb_c_seta"/></LinearLayout>')
linhas = "".join(f'<LinearLayout {sz(M,W)} android:baselineAligned="false">{caixas[i]}{caixas[i+1]}</LinearLayout>' for i in range(0, 8, 2))

def forma(cor, r, borda=True):
    s = '<stroke android:width="1dp" android:color="#1fffffff"/>' if borda else ""
    return f'<shape {NS}><solid android:color="{cor}"/><corners android:radius="{r}dp"/>{s}</shape>'
novos[RES/"drawable/mb_c_card.xml"] = (f'<selector {NS}><item android:state_pressed="true"><shape><solid android:color="#ff222840"/><corners android:radius="20dp"/></shape></item>'
    f'<item><shape><solid android:color="#ff161a29"/><corners android:radius="20dp"/><stroke android:width="1dp" android:color="#1fffffff"/></shape></item></selector>')
novos[RES/"drawable/mb_c_btn.xml"] = forma("#ff1b1f30", 14)
novos[RES/"drawable/mb_c_logo.xml"] = grad("#ff7c5cff", "#ff4f8dfd")
novos[RES/"drawable/mb_c_seta.xml"] = vetor("M9 6l6 6l-6 6", CINZA)
novos[RES/"drawable/mb_c_voltar.xml"] = vetor("M15 6l-6 6l6 6", BRANCO)
novos[RES/"drawable/mb_c_topo.xml"] = vetor("M7 4h10a1 1 0 0 1 1 1v15a1 1 0 0 1 -1 1H7a1 1 0 0 1 -1 -1V5a1 1 0 0 1 1 -1zM9 3h6v3H9zM9 11h6M9 15h4")
novos[RES/"drawable/mb_c_home.xml"] = vetor("M3 11l9 -7l9 7M5 10v10h14V10M10 20v-5h4v5", CINZA)
novos[RES/"drawable/mb_c_clock.xml"] = vetor("M12 3a9 9 0 1 0 0 18a9 9 0 0 0 0 -18zM12 7v5l3 2", CINZA)
novos[RES/"drawable/mb_c_gear.xml"] = vetor("M12 9a3 3 0 1 0 0 6a3 3 0 0 0 0 -6zM10.500 3h3l.5 2.500l2 1l2.300 -1l1.500 2.600l-1.900 1.700v2.400l1.900 1.700l-1.500 2.600l-2.300 -1l-2 1l-.5 2.500h-3l-.5 -2.500l-2 -1l-2.300 1l-1.500 -2.600l1.900 -1.700V9.800L4.200 8.100l1.500 -2.600l2.300 1l2 -1z", ROXO)

def aba(ic, nome, cor, click):
    c = f'android:onClick="{click}" android:clickable="true" ' if click else ""
    return (f'<LinearLayout android:orientation="vertical" android:gravity="center" {sz("0dp",W)} android:layout_weight="1" android:padding="8dp" {c}>'
            f'<ImageView {sz("23dp","23dp")} android:src="@drawable/{ic}"/>' + texto(nome, "11sp", cor, 'android:layout_marginTop="4dp" ', True) + '</LinearLayout>')

novos[RES/"layout/settings.xml"] = (
 f'<LinearLayout {NS} android:id="@id/main" android:orientation="vertical" android:background="#ff0f111b" {sz(M,M)}>'
 f'<LinearLayout android:gravity="center_vertical" {sz(M,W)} android:padding="16dp">'
 f'<ImageView android:tag="mb_logo" {sz("46dp","46dp")} android:padding="11dp" android:background="@drawable/mb_c_logo" android:src="@drawable/mb_c_topo"/>'
 f'<ImageView android:tag="mb_voltar" android:visibility="gone" {sz("46dp","46dp")} android:padding="11dp" android:background="@drawable/mb_c_btn" android:src="@drawable/mb_c_voltar" android:onClick="mbBack" android:clickable="true" android:contentDescription="Voltar"/>'
 f'<LinearLayout android:orientation="vertical" android:layout_marginLeft="14dp" {sz("0dp",W)} android:layout_weight="1">'
 + texto("Configurações", "22sp", BRANCO, 'android:tag="mb_titulo" ', True)
 + texto("personalize o emulador", "13sp", CINZA) + '</LinearLayout></LinearLayout>'
 f'<View {sz(M,"1dp")} android:background="#1fffffff"/>'
 f'<ScrollView android:tag="mb_grade" {sz(M,"0dp")} android:layout_weight="1"><LinearLayout android:orientation="vertical" android:padding="9dp" {sz(M,W)}>{linhas}</LinearLayout></ScrollView>'
 f'<androidx.fragment.app.FragmentContainerView android:name="com.fastemulator.gba.settings.EmulatorSettings$MainFragment" android:id="@+id/mb_frag" android:tag="mb_frag" {sz(M,"0dp")} android:layout_weight="1"/>'
 f'<LinearLayout android:tag="mb_nav" android:background="#ff151826" {sz(M,W)} android:padding="6dp">'
 + aba("mb_c_home", "Início", CINZA, "mbBack") + aba("mb_c_clock", "Recentes", CINZA, "mbRecentes") + aba("mb_c_gear", "Configurações", ROXO, None)
 + '</LinearLayout></LinearLayout>')

# subpaginas: mesmos cartoes
for nome, cor in (("mb_pref_bg_off", "#ff161a29"), ("mb_pref_bg_on", "#ff222840")):
    novos[RES/f"drawable/{nome}.xml"] = forma(cor, 20)

# --- smali ---
def troca(s, velho, novo, onde):
    if velho not in s:
        sys.exit(f"ERRO: trecho nao encontrado em {onde}; nada foi alterado")
    return s.replace(velho, novo, 1)

def vis(tag, label):
    return f'''    const-string v0, "{tag}"

    invoke-virtual {{p1, v0}}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {{v0, v1}}, Landroid/view/View;->setVisibility(I)V
'''
E = "Lcom/fastemulator/gba/settings/EmulatorSettings;"
titulos = [("VideoFragment","Vídeo"),("AudioFragment","Áudio"),("InputFragment","Entrada"),("VKeypadFragment","Teclado virtual"),
           ("MiscFragment","Diversos"),("AdvancedFragment","Avançado")]
casos = "".join(f'''
    const-string v1, "{P}{f}"

    invoke-virtual {{v1, v0}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :mb_n{i}

    const-string v2, "{t}"

    :mb_n{i}
''' for i, (f, t) in enumerate(titulos))

montar = f'''    const p1, 0x7f090118

    invoke-virtual {{p0, p1}}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {{p0}}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "initialPage"

    invoke-virtual {{v0, v1}}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :mb_pagina

{vis("mb_frag", "a")}
    goto :mb_fim

    :mb_pagina
    const-string v2, "Configurações"
{casos}
    const-string v1, "mb_titulo"

    invoke-virtual {{p1, v1}}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {{v1, v2}}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "mb_voltar"

    invoke-virtual {{p1, v0}}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {{v0, v1}}, Landroid/view/View;->setVisibility(I)V

{vis("mb_logo", "b")}
{vis("mb_grade", "c")}
{vis("mb_nav", "d")}
    :mb_fim
    const p1, 0x7f090118
'''

s = act.read_text(encoding="utf-8")
ini = s.index(".method public final onCreate(")
fim = s.index(".end method", ini)
m = s[ini:fim]
m = troca(m, ".locals 1", ".locals 3", "onCreate")
m = troca(m, "    const p1, 0x7f090118\n", montar, "onCreate")
s = s[:ini] + m + s[fim:]
s = troca(s, "# static fields\n", "# static fields\n.field public static mbRec:Z\n\n", "campos")
DLG = "Lcom/fastemulator/gba/settings/EmulatorSettings$AboutDialog;"
s += f'''

.method public mbGo(Landroid/view/View;)V
    .locals 3

    invoke-virtual {{p1}}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "sobre"

    invoke-virtual {{v1, v0}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :mb_outro

    new-instance v0, {DLG}

    invoke-direct {{v0}}, {DLG}-><init>()V

    invoke-virtual {{p0}}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {{v0, v1, v2}}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    return-void

    :mb_outro
    new-instance v1, Landroid/content/Intent;

    const-class v2, {E}

    invoke-direct {{v1, p0, v2}}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "layouts"

    invoke-virtual {{v2, v0}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :mb_pag

    const-class v2, Lcom/fastemulator/gba/settings/LayoutsActivity;

    invoke-virtual {{v1, p0, v2}}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    goto :mb_abrir

    :mb_pag
    const-string v2, "initialPage"

    invoke-virtual {{v1, v2, v0}}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :mb_abrir
    invoke-virtual {{p0, v1}}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public mbRecentes(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, {E}->mbRec:Z

    invoke-virtual {{p0}}, Landroid/app/Activity;->finish()V

    return-void
.end method
'''
novos[act] = s

# voltar numa secao fecha a tela (sem cair na lista antiga)
novos[phf] = troca(phf.read_text(encoding="utf-8"), "    invoke-virtual {p1, p2, p0}, Lx20;->a(Luv;Lo20;)V\n", "", "PreferenceHeader")

# Recentes: a biblioteca aplica o filtro ao voltar
R = "Lcom/fastemulator/gba/RomListActivity;"
check = f'''
    sget-boolean v0, {E}->mbRec:Z

    if-eqz v0, :mb_semrec

    const/4 v0, 0x0

    sput-boolean v0, {E}->mbRec:Z

    sget v0, Lcom/fastemulator/gba/Cat;->cur:I

    const/16 v1, 0x63

    if-eq v0, v1, :mb_semrec

    invoke-static {{p0}}, Lcom/fastemulator/gba/MbCover;->showAll(Landroid/app/Activity;)V

    invoke-static {{p0, v1}}, Lcom/fastemulator/gba/Cat;->select({R}I)V

    :mb_semrec
'''
s = rom.read_text(encoding="utf-8")
g = re.search(r"\.method (?:public |protected )?(?:final )?onResume\(\)V.*?\.end method", s, re.S)
if g:
    m = g.group(0)
    n = int(re.search(r"\.locals (\d+)", m).group(1))
    m2 = re.sub(r"\.locals \d+", f".locals {max(n,2)}", m, 1)
    sup = re.search(r"invoke-super \{p0\}, [^\n]*->onResume\(\)V\n", m2)
    if not sup:
        sys.exit("ERRO: onResume diferente; nada foi alterado")
    m2 = m2[:sup.end()] + check + m2[sup.end():]
    s = s.replace(m, m2)
else:
    sup = re.search(r"^\.super (\S+)", s, re.M).group(1)
    s += f"\n.method public onResume()V\n    .locals 2\n\n    invoke-super {{p0}}, {sup}->onResume()V\n{check}\n    return-void\n.end method\n"
novos[rom] = s

for p, t in novos.items():
    if p.suffix == ".xml":
        xml.dom.minidom.parseString(t.encode("utf-8"))
for p, t in novos.items():
    p.write_text(t, encoding="utf-8")
print(f"OK: {len(novos)} arquivos alterados")
