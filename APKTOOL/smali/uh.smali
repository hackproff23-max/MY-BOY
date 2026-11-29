.class public final synthetic Luh;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;

.field public final synthetic g:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p2, p0, Luh;->c:I

    iput-object p1, p0, Luh;->d:Ljava/lang/Object;

    iput-object p3, p0, Luh;->f:Ljava/lang/Object;

    iput-object p4, p0, Luh;->g:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget v0, p0, Luh;->c:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Luh;->d:Ljava/lang/Object;

    check-cast v0, Lx1;

    iget-object v1, p0, Luh;->f:Ljava/lang/Object;

    check-cast v1, Llq0;

    iget-object p0, p0, Luh;->g:Ljava/lang/Object;

    check-cast p0, Ljava/util/concurrent/ThreadPoolExecutor;

    :try_start_0
    iget-object v0, v0, Lx1;->d:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lmk0;->p(Landroid/content/Context;)Lso;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v2, v0, Lsk;->b:Ljava/lang/Object;

    check-cast v2, Luk;

    check-cast v2, Lro;

    iget-object v3, v2, Lro;->f:Ljava/lang/Object;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iput-object p0, v2, Lro;->i:Ljava/util/concurrent/ThreadPoolExecutor;

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v0, v0, Lsk;->b:Ljava/lang/Object;

    check-cast v0, Luk;

    new-instance v2, Lxk;

    invoke-direct {v2, v1, p0}, Lxk;-><init>(Llq0;Ljava/util/concurrent/ThreadPoolExecutor;)V

    invoke-interface {v0, v2}, Luk;->e(Llq0;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v0

    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "EmojiCompat font provider not available on this device."

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_0
    invoke-virtual {v1, v0}, Llq0;->E(Ljava/lang/Throwable;)V

    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    :goto_1
    return-void

    :pswitch_0
    iget-object v0, p0, Luh;->d:Ljava/lang/Object;

    check-cast v0, Landroidx/fragment/app/f0;

    iget-object v1, p0, Luh;->f:Ljava/lang/Object;

    check-cast v1, Landroidx/fragment/app/f0;

    iget-object p0, p0, Luh;->g:Ljava/lang/Object;

    check-cast p0, Landroidx/fragment/app/g;

    iget-object v0, v0, Landroidx/fragment/app/f0;->c:Landroidx/fragment/app/o;

    iget-object v1, v1, Landroidx/fragment/app/f0;->c:Landroidx/fragment/app/o;

    iget-boolean p0, p0, Landroidx/fragment/app/g;->o:Z

    sget-object v2, Lfq;->a:Lkq;

    if-eqz p0, :cond_1

    invoke-virtual {v1}, Landroidx/fragment/app/o;->getEnterTransitionCallback()Ltc0;

    goto :goto_2

    :cond_1
    invoke-virtual {v0}, Landroidx/fragment/app/o;->getEnterTransitionCallback()Ltc0;

    :goto_2
    return-void

    :pswitch_1
    iget-object v0, p0, Luh;->d:Ljava/lang/Object;

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Luh;->f:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    iget-object p0, p0, Luh;->g:Ljava/lang/Object;

    check-cast p0, Landroidx/fragment/app/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->endViewTransition(Landroid/view/View;)V

    iget-object v0, p0, Landroidx/fragment/app/c;->c:Landroidx/fragment/app/d;

    iget-object v0, v0, Landroidx/fragment/app/f;->a:Landroidx/fragment/app/f0;

    invoke-virtual {v0, p0}, Landroidx/fragment/app/f0;->c(Lje0;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
