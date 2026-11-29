.class public abstract Lnm;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;
.implements Ljava/lang/Comparable;
.implements Lej;


# instance fields
.field private volatile _heap:Ljava/lang/Object;

.field public c:J

.field public d:I


# virtual methods
.method public final a()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lnm;->_heap:Ljava/lang/Object;

    sget-object v1, Lmk0;->g:Lio;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    instance-of v2, v0, Lom;

    if-eqz v2, :cond_1

    check-cast v0, Lom;

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0, p0}, Lth0;->c(Lnm;)V

    :cond_2
    iput-object v1, p0, Lnm;->_heap:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    throw v0
.end method

.method public final c()Lth0;
    .locals 1

    iget-object p0, p0, Lnm;->_heap:Ljava/lang/Object;

    instance-of v0, p0, Lth0;

    if-eqz v0, :cond_0

    check-cast p0, Lth0;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .locals 2

    check-cast p1, Lnm;

    iget-wide v0, p0, Lnm;->c:J

    iget-wide p0, p1, Lnm;->c:J

    sub-long/2addr v0, p0

    const-wide/16 p0, 0x0

    cmp-long p0, v0, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-gez p0, :cond_1

    const/4 p0, -0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public final d(JLom;Lpm;)I
    .locals 8

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lnm;->_heap:Ljava/lang/Object;

    sget-object v1, Lmk0;->g:Lio;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v1, :cond_0

    monitor-exit p0

    const/4 p0, 0x2

    return p0

    :cond_0
    :try_start_1
    monitor-enter p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v0, p3, Lth0;->a:[Lnm;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    aget-object v0, v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    sget v2, Lpm;->I:I

    sget-object v2, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v3, Lpm;->p:J

    invoke-virtual {v2, p4, v3, v4}, Lsun/misc/Unsafe;->getIntVolatile(Ljava/lang/Object;J)I

    move-result p4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/4 v2, 0x1

    if-eqz p4, :cond_2

    move p4, v2

    goto :goto_1

    :cond_2
    move p4, v1

    :goto_1
    if-eqz p4, :cond_3

    :try_start_3
    monitor-exit p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return v2

    :catchall_0
    move-exception p1

    goto :goto_5

    :cond_3
    const-wide/16 v2, 0x0

    if-nez v0, :cond_4

    :try_start_4
    iput-wide p1, p3, Lom;->c:J

    goto :goto_3

    :catchall_1
    move-exception p1

    goto :goto_4

    :cond_4
    iget-wide v4, v0, Lnm;->c:J

    sub-long v6, v4, p1

    cmp-long p4, v6, v2

    if-ltz p4, :cond_5

    goto :goto_2

    :cond_5
    move-wide p1, v4

    :goto_2
    iget-wide v4, p3, Lom;->c:J

    sub-long v6, p1, v4

    cmp-long p4, v6, v2

    if-lez p4, :cond_6

    iput-wide p1, p3, Lom;->c:J

    goto :goto_3

    :cond_6
    move-wide p1, v4

    :goto_3
    iget-wide v4, p0, Lnm;->c:J

    sub-long/2addr v4, p1

    cmp-long p4, v4, v2

    if-gez p4, :cond_7

    iput-wide p1, p0, Lnm;->c:J

    :cond_7
    invoke-virtual {p3, p0}, Lth0;->a(Lnm;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    monitor-exit p3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return v1

    :goto_4
    :try_start_6
    monitor-exit p3

    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :goto_5
    monitor-exit p0

    throw p1
.end method

.method public final e(Lom;)V
    .locals 2

    iget-object v0, p0, Lnm;->_heap:Ljava/lang/Object;

    sget-object v1, Lmk0;->g:Lio;

    if-eq v0, v1, :cond_0

    iput-object p1, p0, Lnm;->_heap:Ljava/lang/Object;

    return-void

    :cond_0
    const-string p0, "Failed requirement."

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Delayed[nanos="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lnm;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
