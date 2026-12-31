.class public Lcom/fastemulator/gba/settings/EmulatorSettings;
.super Li4;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fastemulator/gba/settings/EmulatorSettings$AboutDialog;,
        Lcom/fastemulator/gba/settings/EmulatorSettings$SyncSettingsFragment;,
        Lcom/fastemulator/gba/settings/EmulatorSettings$CartFeaturesFragment;,
        Lcom/fastemulator/gba/settings/EmulatorSettings$VKeypadFragment;,
        Lcom/fastemulator/gba/settings/EmulatorSettings$ConfirmSyncOnDialog;,
        Lcom/fastemulator/gba/settings/EmulatorSettings$AdvancedFragment;,
        Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;,
        Lcom/fastemulator/gba/settings/EmulatorSettings$InputFragment;,
        Lcom/fastemulator/gba/settings/EmulatorSettings$AudioFragment;,
        Lcom/fastemulator/gba/settings/EmulatorSettings$ShaderListPreferenceDialog;,
        Lcom/fastemulator/gba/settings/EmulatorSettings$VideoFragment;,
        Lcom/fastemulator/gba/settings/EmulatorSettings$HeaderFragment;,
        Lcom/fastemulator/gba/settings/EmulatorSettings$MainFragment;
    }
.end annotation


# static fields
.field public static mbRec:Z

.field public static final synthetic d:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Li4;-><init>()V

    return-void
.end method

.method public static h(Ljava/lang/String;)I
    .locals 1

    const-string v0, "sensor"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x4

    return p0

    :cond_0
    const-string v0, "landscape"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    const-string v0, "portrait"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    const-string v0, "reverse_landscape"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 p0, 0x8

    return p0

    :cond_3
    const/4 p0, -0x1

    return p0
.end method

.method public static i()Z
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Sony Ericsson - R800"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 3

    invoke-super {p0, p1}, Landroidx/fragment/app/t;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0090

    invoke-virtual {p0, p1}, Li4;->setContentView(I)V

    const p1, 0x7f090118

    invoke-virtual {p0, p1}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "initialPage"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :mb_pagina

    const-string v0, "mb_frag"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :mb_fim

    :mb_pagina
    const-string v2, "Configurações"

    const-string v1, "com.fastemulator.gba.settings.EmulatorSettings$VideoFragment"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :mb_n0

    const-string v2, "Vídeo"

    :mb_n0

    const-string v1, "com.fastemulator.gba.settings.EmulatorSettings$AudioFragment"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :mb_n1

    const-string v2, "Áudio"

    :mb_n1

    const-string v1, "com.fastemulator.gba.settings.EmulatorSettings$InputFragment"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :mb_n2

    const-string v2, "Entrada"

    :mb_n2

    const-string v1, "com.fastemulator.gba.settings.EmulatorSettings$VKeypadFragment"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :mb_n3

    const-string v2, "Teclado virtual"

    :mb_n3

    const-string v1, "com.fastemulator.gba.settings.EmulatorSettings$MiscFragment"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :mb_n4

    const-string v2, "Diversos"

    :mb_n4

    const-string v1, "com.fastemulator.gba.settings.EmulatorSettings$AdvancedFragment"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :mb_n5

    const-string v2, "Avançado"

    :mb_n5

    const-string v1, "mb_titulo"

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "mb_voltar"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const-string v0, "mb_logo"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const-string v0, "mb_grade"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const-string v0, "mb_nav"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :mb_fim
    const p1, 0x7f090118

    invoke-virtual {p0, p1}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object p0

    new-instance p1, Lq;

    const/16 v0, 0x12

    invoke-direct {p1, v0}, Lq;-><init>(I)V

    sget-object v0, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-static {p0, p1}, Lgm0;->c(Landroid/view/View;Ln20;)V

    return-void
.end method


.method public mbBack(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method


.method public mbGo(Landroid/view/View;)V
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "sobre"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :mb_outro

    new-instance v0, Lcom/fastemulator/gba/settings/EmulatorSettings$AboutDialog;

    invoke-direct {v0}, Lcom/fastemulator/gba/settings/EmulatorSettings$AboutDialog;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    return-void

    :mb_outro
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/fastemulator/gba/settings/EmulatorSettings;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "layouts"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :mb_pag

    const-class v2, Lcom/fastemulator/gba/settings/LayoutsActivity;

    invoke-virtual {v1, p0, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    goto :mb_abrir

    :mb_pag
    const-string v2, "initialPage"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :mb_abrir
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public mbRecentes(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/fastemulator/gba/settings/EmulatorSettings;->mbRec:Z

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method
