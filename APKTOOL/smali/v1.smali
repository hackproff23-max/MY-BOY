.class public final Lv1;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public d:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lv1;->c:I

    iput-object p2, p0, Lv1;->f:Ljava/lang/Object;

    iput-object p3, p0, Lv1;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;Z)V
    .locals 0

    iput p2, p0, Lv1;->c:I

    iput-object p1, p0, Lv1;->d:Ljava/lang/Object;

    iput-object p3, p0, Lv1;->f:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget v0, p0, Lv1;->c:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lv1;->d:Ljava/lang/Object;

    check-cast v0, Luo;

    iget-object p0, p0, Lv1;->f:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Luo;->accept(Ljava/lang/Object;)V

    return-void

    :pswitch_0
    iget-object v0, p0, Lv1;->f:Ljava/lang/Object;

    check-cast v0, Le8;

    iget-object p0, p0, Lv1;->d:Ljava/lang/Object;

    iget-object v2, v0, Le8;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    iget-object v3, v0, Le8;->j:Lf8;

    if-eqz v2, :cond_0

    invoke-virtual {v3, v0, p0}, Lf8;->dispatchOnCancelled(Le8;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v3, v0, p0}, Lf8;->dispatchOnLoadComplete(Le8;Ljava/lang/Object;)V

    :goto_0
    iput v1, v0, Le8;->d:I

    return-void

    :pswitch_1
    iget-object v0, p0, Lv1;->f:Ljava/lang/Object;

    check-cast v0, Lzv;

    iget-object v1, v0, Lzv;->g:Lgg;

    :cond_1
    :try_start_0
    iget-object v4, p0, Lv1;->d:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Runnable;

    invoke-interface {v4}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v4

    sget-object v5, Lol;->c:Lol;

    invoke-static {v5, v4}, Lch;->y(Ldg;Ljava/lang/Throwable;)V

    :goto_1
    invoke-virtual {v0}, Lzv;->w()Ljava/lang/Runnable;

    move-result-object v4

    if-nez v4, :cond_2

    goto :goto_2

    :cond_2
    iput-object v4, p0, Lv1;->d:Ljava/lang/Object;

    add-int/2addr v3, v2

    const/16 v4, 0x10

    if-lt v3, v4, :cond_1

    invoke-virtual {v1, v0}, Lgg;->u(Ldg;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v1, v0, p0}, Lgg;->t(Ldg;Ljava/lang/Runnable;)V

    :goto_2
    return-void

    :pswitch_2
    iget-object v0, p0, Lv1;->d:Ljava/lang/Object;

    check-cast v0, Lgg0;

    iget-object p0, p0, Lv1;->f:Ljava/lang/Object;

    check-cast p0, Landroid/graphics/Typeface;

    iget-object v0, v0, Lgg0;->c:Ljava/lang/Object;

    check-cast v0, Lu80;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p0}, Lu80;->onFontRetrieved(Landroid/graphics/Typeface;)V

    :cond_3
    return-void

    :pswitch_3
    iget-object v0, p0, Lv1;->f:Ljava/lang/Object;

    iget-object p0, p0, Lv1;->d:Ljava/lang/Object;

    :try_start_1
    sget-object v4, Lj2;->d:Ljava/lang/reflect/Method;

    const/4 v5, 0x2

    if-eqz v4, :cond_4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v3

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v0, v1, v2

    const-string v0, "AppCompat recreation"

    aput-object v0, v1, v5

    invoke-virtual {v4, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_4
    sget-object v1, Lj2;->e:Ljava/lang/reflect/Method;

    new-array v4, v5, [Ljava/lang/Object;

    aput-object v0, v4, v3

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v0, v4, v2

    invoke-virtual {v1, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p0

    const-string v0, "ActivityRecreator"

    const-string v1, "Exception while invoking performStopActivity"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/RuntimeException;

    if-ne v0, v1, :cond_6

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Unable to stop"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_3

    :cond_5
    throw p0

    :cond_6
    :goto_3
    return-void

    :pswitch_4
    iget-object v0, p0, Lv1;->d:Ljava/lang/Object;

    check-cast v0, Landroid/app/Application;

    iget-object p0, p0, Lv1;->f:Ljava/lang/Object;

    check-cast p0, Li2;

    invoke-virtual {v0, p0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void

    :pswitch_5
    iget-object v0, p0, Lv1;->d:Ljava/lang/Object;

    check-cast v0, Li2;

    iget-object p0, p0, Lv1;->f:Ljava/lang/Object;

    iput-object p0, v0, Li2;->c:Ljava/lang/Object;

    return-void

    :pswitch_6
    iget-object v0, p0, Lv1;->d:Ljava/lang/Object;

    check-cast v0, Lt1;

    iget-object p0, p0, Lv1;->f:Ljava/lang/Object;

    check-cast p0, La2;

    iget-object v1, p0, La2;->f:Lfz;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lfz;->changeMenuMode()V

    :cond_7
    iget-object v1, p0, La2;->j:Lf00;

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual {v0}, Lwz;->b()Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_4

    :cond_8
    iget-object v1, v0, Lwz;->f:Landroid/view/View;

    if-nez v1, :cond_9

    goto :goto_5

    :cond_9
    invoke-virtual {v0, v3, v3, v3, v3}, Lwz;->d(IIZZ)V

    :goto_4
    iput-object v0, p0, La2;->Q:Lt1;

    :cond_a
    :goto_5
    const/4 v0, 0x0

    iput-object v0, p0, La2;->S:Lv1;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
