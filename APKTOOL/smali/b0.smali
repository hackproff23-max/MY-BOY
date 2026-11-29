.class public final Lb0;
.super Lch;
.source "MyBoy"


# virtual methods
.method public final J(Lc0;Lc0;)V
    .locals 0

    iput-object p2, p1, Lc0;->b:Lc0;

    return-void
.end method

.method public final K(Lc0;Ljava/lang/Thread;)V
    .locals 0

    iput-object p2, p1, Lc0;->a:Ljava/lang/Thread;

    return-void
.end method

.method public final d(Ld0;Lz;Lz;)Z
    .locals 0

    monitor-enter p1

    :try_start_0
    iget-object p0, p1, Ld0;->d:Lz;

    if-ne p0, p2, :cond_0

    iput-object p3, p1, Ld0;->d:Lz;

    const/4 p0, 0x1

    monitor-exit p1

    return p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    monitor-exit p1

    return p0

    :goto_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public final e(Ld0;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    monitor-enter p1

    :try_start_0
    iget-object p0, p1, Ld0;->c:Ljava/lang/Object;

    if-ne p0, p2, :cond_0

    iput-object p3, p1, Ld0;->c:Ljava/lang/Object;

    const/4 p0, 0x1

    monitor-exit p1

    return p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    monitor-exit p1

    return p0

    :goto_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public final f(Ld0;Lc0;Lc0;)Z
    .locals 0

    monitor-enter p1

    :try_start_0
    iget-object p0, p1, Ld0;->f:Lc0;

    if-ne p0, p2, :cond_0

    iput-object p3, p1, Ld0;->f:Lc0;

    const/4 p0, 0x1

    monitor-exit p1

    return p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    monitor-exit p1

    return p0

    :goto_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
