.class public Lcom/fastemulator/gba/settings/EmulatorSettings$VideoFragment;
.super Ll50;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fastemulator/gba/settings/EmulatorSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VideoFragment"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ll50;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 0

    const p2, 0x7f13000e

    invoke-virtual {p0, p2, p1}, Ll50;->k(ILjava/lang/String;)V

    const-string p1, "screenSize"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p0

    const/4 p2, 0x0

    invoke-static {p0, p2}, Lcom/fastemulator/gba/settings/LayoutsActivity;->n(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    iput-object p0, p1, Landroidx/preference/Preference;->L:Landroid/content/Intent;

    return-void
.end method

.method public final i(Landroidx/preference/DialogPreference;)V
    .locals 5

    const-string v0, "shader"

    iget-object v1, p1, Landroidx/preference/Preference;->K:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p1, Landroidx/preference/Preference;->K:Ljava/lang/String;

    new-instance v2, Lcom/fastemulator/gba/settings/EmulatorSettings$ShaderListPreferenceDialog;

    invoke-direct {v2}, Lcom/fastemulator/gba/settings/EmulatorSettings$ShaderListPreferenceDialog;-><init>()V

    new-instance v3, Landroid/os/Bundle;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/os/Bundle;-><init>(I)V

    const-string v4, "key"

    invoke-virtual {v3, v4, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroidx/fragment/app/o;->setArguments(Landroid/os/Bundle;)V

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    if-nez v2, :cond_1

    invoke-super {p0, p1}, Ll50;->i(Landroidx/preference/DialogPreference;)V

    return-void

    :cond_1
    const/4 p1, 0x0

    invoke-virtual {v2, p0, p1}, Landroidx/fragment/app/o;->setTargetFragment(Landroidx/fragment/app/o;I)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getParentFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    invoke-virtual {v2, p0, v1}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    return-void
.end method
