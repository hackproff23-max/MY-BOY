.class public Lcom/fastemulator/gba/settings/EmulatorSettings$MainFragment;
.super Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fastemulator/gba/settings/EmulatorSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MainFragment"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;-><init>()V

    return-void
.end method


# virtual methods
.method public final h()Landroidx/fragment/app/o;
    .locals 2

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireActivity()Landroidx/fragment/app/t;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "initialPage"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->g()Ltd0;

    move-result-object v1

    invoke-virtual {v1}, Ltd0;->e()V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/y;->I()Lsp;

    move-result-object v1

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    invoke-virtual {v1, v0}, Lsp;->a(Ljava/lang/String;)Landroidx/fragment/app/o;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-super {p0}, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->h()Landroidx/fragment/app/o;

    move-result-object p0

    return-object p0
.end method

.method public final i()Lcom/fastemulator/gba/settings/EmulatorSettings$HeaderFragment;
    .locals 0

    new-instance p0, Lcom/fastemulator/gba/settings/EmulatorSettings$HeaderFragment;

    invoke-direct {p0}, Lcom/fastemulator/gba/settings/EmulatorSettings$HeaderFragment;-><init>()V

    return-object p0
.end method
