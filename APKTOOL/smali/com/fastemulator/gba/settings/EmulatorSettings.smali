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
    .locals 1

    invoke-super {p0, p1}, Landroidx/fragment/app/t;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0090

    invoke-virtual {p0, p1}, Li4;->setContentView(I)V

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
