.class public final Landroidx/fragment/app/k;
.super Ljp;
.source "MyBoy"


# instance fields
.field public final synthetic a:Landroidx/fragment/app/o;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/o;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/k;->a:Landroidx/fragment/app/o;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object p0, p0, Landroidx/fragment/app/k;->a:Landroidx/fragment/app/o;

    iget-object v0, p0, Landroidx/fragment/app/o;->mSavedStateRegistryController:Lib0;

    iget-object v0, v0, Lib0;->a:Lkb0;

    invoke-virtual {v0}, Lkb0;->a()V

    invoke-static {p0}, Llq0;->m(Llb0;)V

    iget-object v0, p0, Landroidx/fragment/app/o;->mSavedFragmentState:Landroid/os/Bundle;

    if-eqz v0, :cond_0

    const-string v1, "registryState"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object p0, p0, Landroidx/fragment/app/o;->mSavedStateRegistryController:Lib0;

    invoke-virtual {p0, v0}, Lib0;->a(Landroid/os/Bundle;)V

    return-void
.end method
