.class public final Lcom/fastemulator/gba/settings/a;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ld00;


# instance fields
.field public final synthetic a:Lcom/fastemulator/gba/settings/KeyMappingsFragment;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/settings/KeyMappingsFragment;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fastemulator/gba/settings/a;->a:Lcom/fastemulator/gba/settings/KeyMappingsFragment;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/MenuItem;)Z
    .locals 1

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v0, 0x7f090145

    if-ne p1, v0, :cond_0

    new-instance p1, Lcom/fastemulator/gba/settings/KeyMappingsFragment$ResetMappingsDialog;

    invoke-direct {p1}, Lcom/fastemulator/gba/settings/KeyMappingsFragment$ResetMappingsDialog;-><init>()V

    iget-object p0, p0, Lcom/fastemulator/gba/settings/a;->a:Lcom/fastemulator/gba/settings/KeyMappingsFragment;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final b(Landroid/view/Menu;)V
    .locals 0

    return-void
.end method

.method public final c(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 0

    const p0, 0x7f0e0002

    invoke-virtual {p2, p0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    return-void
.end method

.method public final d(Landroid/view/Menu;)V
    .locals 0

    return-void
.end method
