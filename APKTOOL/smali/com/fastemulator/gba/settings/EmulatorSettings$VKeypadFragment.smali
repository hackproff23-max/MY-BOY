.class public Lcom/fastemulator/gba/settings/EmulatorSettings$VKeypadFragment;
.super Ll50;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fastemulator/gba/settings/EmulatorSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VKeypadFragment"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ll50;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 1

    const p2, 0x7f13000f

    invoke-virtual {p0, p2, p1}, Ll50;->k(ILjava/lang/String;)V

    const-string p1, "controlsLayout"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    new-instance p2, Le9;

    const/4 v0, 0x4

    invoke-direct {p2, p0, v0}, Le9;-><init>(Ljava/lang/Object;I)V

    iput-object p2, p1, Landroidx/preference/Preference;->j:Lf50;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "vibrator"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Vibrator;

    invoke-virtual {p1}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "enableVibrator"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->x(Z)V

    :cond_0
    return-void
.end method
