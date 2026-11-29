.class public Lj80;
.super Landroid/app/Fragment;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lj80$a;
    }
.end annotation


# static fields
.field public static final synthetic d:I


# instance fields
.field public c:Lx1;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lnv;)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, p1}, Lh80;->a(Landroid/app/Activity;Lnv;)V

    :cond_0
    return-void
.end method

.method public final onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    sget-object p1, Lnv;->ON_CREATE:Lnv;

    invoke-virtual {p0, p1}, Lj80;->a(Lnv;)V

    return-void
.end method

.method public final onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Fragment;->onDestroy()V

    sget-object v0, Lnv;->ON_DESTROY:Lnv;

    invoke-virtual {p0, v0}, Lj80;->a(Lnv;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lj80;->c:Lx1;

    return-void
.end method

.method public final onPause()V
    .locals 1

    invoke-super {p0}, Landroid/app/Fragment;->onPause()V

    sget-object v0, Lnv;->ON_PAUSE:Lnv;

    invoke-virtual {p0, v0}, Lj80;->a(Lnv;)V

    return-void
.end method

.method public final onResume()V
    .locals 1

    invoke-super {p0}, Landroid/app/Fragment;->onResume()V

    iget-object v0, p0, Lj80;->c:Lx1;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lx1;->d:Ljava/lang/Object;

    check-cast v0, Lz50;

    invoke-virtual {v0}, Lz50;->a()V

    :cond_0
    sget-object v0, Lnv;->ON_RESUME:Lnv;

    invoke-virtual {p0, v0}, Lj80;->a(Lnv;)V

    return-void
.end method

.method public final onStart()V
    .locals 3

    invoke-super {p0}, Landroid/app/Fragment;->onStart()V

    iget-object v0, p0, Lj80;->c:Lx1;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lx1;->d:Ljava/lang/Object;

    check-cast v0, Lz50;

    iget v1, v0, Lz50;->c:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v0, Lz50;->c:I

    if-ne v1, v2, :cond_0

    iget-boolean v1, v0, Lz50;->g:Z

    if-eqz v1, :cond_0

    iget-object v1, v0, Lz50;->j:Lxv;

    sget-object v2, Lnv;->ON_START:Lnv;

    invoke-virtual {v1, v2}, Lxv;->e(Lnv;)V

    const/4 v1, 0x0

    iput-boolean v1, v0, Lz50;->g:Z

    :cond_0
    sget-object v0, Lnv;->ON_START:Lnv;

    invoke-virtual {p0, v0}, Lj80;->a(Lnv;)V

    return-void
.end method

.method public final onStop()V
    .locals 1

    invoke-super {p0}, Landroid/app/Fragment;->onStop()V

    sget-object v0, Lnv;->ON_STOP:Lnv;

    invoke-virtual {p0, v0}, Lj80;->a(Lnv;)V

    return-void
.end method
