.class public final Ly50;
.super Lnl;
.source "MyBoy"


# instance fields
.field final synthetic this$0:Lz50;


# direct methods
.method public constructor <init>(Lz50;)V
    .locals 0

    iput-object p1, p0, Ly50;->this$0:Lz50;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-ge p2, v0, :cond_0

    sget p2, Lj80;->d:I

    invoke-virtual {p1}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p1

    const-string p2, "androidx.lifecycle.LifecycleDispatcher.report_fragment_tag"

    invoke-virtual {p1, p2}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lj80;

    iget-object p0, p0, Ly50;->this$0:Lz50;

    iget-object p0, p0, Lz50;->p:Lx1;

    iput-object p0, p1, Lj80;->c:Lx1;

    :cond_0
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Ly50;->this$0:Lz50;

    iget p1, p0, Lz50;->d:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lz50;->d:I

    if-nez p1, :cond_0

    iget-object p1, p0, Lz50;->i:Landroid/os/Handler;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lz50;->o:Lh2;

    const-wide/16 v0, 0x2bc

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public onActivityPreCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Ly50$a;

    iget-object p0, p0, Ly50;->this$0:Lz50;

    invoke-direct {p2, p0}, Ly50$a;-><init>(Lz50;)V

    invoke-static {p1, p2}, Ln7;->f(Landroid/app/Activity;Ly50$a;)V

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Ly50;->this$0:Lz50;

    iget p1, p0, Lz50;->c:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lz50;->c:I

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lz50;->f:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lz50;->j:Lxv;

    sget-object v0, Lnv;->ON_STOP:Lnv;

    invoke-virtual {p1, v0}, Lxv;->e(Lnv;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lz50;->g:Z

    :cond_0
    return-void
.end method
