.class public abstract Lpm;
.super Llm;
.source "MyBoy"

# interfaces
.implements Lfi;


# static fields
.field public static final synthetic I:I

.field public static final synthetic o:J

.field public static final synthetic p:J

.field public static final synthetic q:J


# instance fields
.field private volatile synthetic _delayed$volatile:Ljava/lang/Object;

.field private volatile synthetic _isCompleted$volatile:I

.field private volatile synthetic _queue$volatile:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    const-class v1, Lpm;

    const-string v2, "_queue$volatile"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v0, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    sput-wide v2, Lpm;->q:J

    const-string v2, "_delayed$volatile"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v0, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    sput-wide v2, Lpm;->o:J

    const-string v2, "_isCompleted$volatile"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v0

    sput-wide v0, Lpm;->p:J

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lgg;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lpm;->_isCompleted$volatile:I

    return-void
.end method


# virtual methods
.method public A(Ljava/lang/Runnable;)V
    .locals 1

    invoke-virtual {p0}, Lpm;->B()V

    invoke-virtual {p0, p1}, Lpm;->C(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lpm;->D()Ljava/lang/Thread;

    move-result-object p0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    if-eq p1, p0, :cond_0

    invoke-static {p0}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    :cond_0
    return-void

    :cond_1
    sget-object p0, Lfh;->J:Lfh;

    invoke-virtual {p0, p1}, Lfh;->A(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final B()V
    .locals 10

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Lpm;->o:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lom;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lth0;->b()I

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    :cond_1
    monitor-enter v0

    :try_start_0
    iget-object v3, v0, Lth0;->a:[Lnm;

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    aget-object v3, v3, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_2
    move-object v3, v4

    :goto_0
    if-nez v3, :cond_3

    monitor-exit v0

    goto :goto_2

    :cond_3
    :try_start_1
    iget-wide v6, v3, Lnm;->c:J

    sub-long v6, v1, v6

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-ltz v6, :cond_4

    invoke-virtual {p0, v3}, Lpm;->C(Ljava/lang/Runnable;)Z

    move-result v3

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_3

    :cond_4
    move v3, v5

    :goto_1
    if-eqz v3, :cond_5

    invoke-virtual {v0, v5}, Lth0;->d(I)Lnm;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_5
    monitor-exit v0

    :goto_2
    if-nez v4, :cond_1

    goto :goto_4

    :goto_3
    monitor-exit v0

    throw p0

    :cond_6
    :goto_4
    return-void
.end method

.method public final C(Ljava/lang/Runnable;)Z
    .locals 14

    :goto_0
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Lpm;->q:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    sget-wide v3, Lpm;->p:J

    invoke-virtual {v0, p0, v3, v4}, Lsun/misc/Unsafe;->getIntVolatile(Ljava/lang/Object;J)I

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    return v3

    :cond_0
    const/4 v0, 0x1

    if-nez v7, :cond_3

    :goto_1
    sget-object v8, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v10, Lpm;->q:J

    const/4 v12, 0x0

    move-object v9, p0

    move-object v13, p1

    invoke-virtual/range {v8 .. v13}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    move-object v4, v9

    if-eqz p0, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v8, v4, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    goto :goto_3

    :cond_2
    move-object p0, v4

    move-object p1, v13

    goto :goto_1

    :cond_3
    move-object v4, p0

    move-object v13, p1

    instance-of p0, v7, Lxx;

    if-eqz p0, :cond_7

    move-object p0, v7

    check-cast p0, Lxx;

    invoke-virtual {p0, v13}, Lxx;->a(Ljava/lang/Object;)I

    move-result p1

    if-eqz p1, :cond_b

    if-eq p1, v0, :cond_4

    const/4 p0, 0x2

    if-eq p1, p0, :cond_8

    goto :goto_3

    :cond_4
    invoke-virtual {p0}, Lxx;->c()Lxx;

    move-result-object v8

    :cond_5
    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v5, Lpm;->q:J

    invoke-virtual/range {v3 .. v8}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {v3, v4, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v7, :cond_5

    goto :goto_3

    :cond_7
    sget-object p0, Lmk0;->h:Lio;

    if-ne v7, p0, :cond_9

    :cond_8
    return v3

    :cond_9
    new-instance v8, Lxx;

    const/16 p0, 0x8

    invoke-direct {v8, p0, v0}, Lxx;-><init>(IZ)V

    move-object p0, v7

    check-cast p0, Ljava/lang/Runnable;

    invoke-virtual {v8, p0}, Lxx;->a(Ljava/lang/Object;)I

    invoke-virtual {v8, v13}, Lxx;->a(Ljava/lang/Object;)I

    :cond_a
    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v5, Lpm;->q:J

    invoke-virtual/range {v3 .. v8}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    :cond_b
    :goto_2
    return v0

    :cond_c
    invoke-virtual {v3, v4, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v7, :cond_a

    :goto_3
    move-object p0, v4

    move-object p1, v13

    goto/16 :goto_0
.end method

.method public abstract D()Ljava/lang/Thread;
.end method

.method public final E()Z
    .locals 7

    iget-object v0, p0, Llm;->i:Ls7;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ls7;->isEmpty()Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    const/4 v2, 0x0

    if-nez v0, :cond_1

    goto :goto_3

    :cond_1
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v3, Lpm;->o:J

    invoke-virtual {v0, p0, v3, v4}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lom;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lth0;->b()I

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    return v2

    :cond_3
    :goto_1
    sget-wide v3, Lpm;->q:J

    invoke-virtual {v0, p0, v3, v4}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_4

    goto :goto_2

    :cond_4
    instance-of v3, p0, Lxx;

    if-eqz v3, :cond_6

    check-cast p0, Lxx;

    sget-wide v3, Lxx;->g:J

    invoke-virtual {v0, p0, v3, v4}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v3

    const-wide/32 v5, 0x3fffffff

    and-long/2addr v5, v3

    long-to-int p0, v5

    const-wide v5, 0xfffffffc0000000L

    and-long/2addr v3, v5

    const/16 v0, 0x1e

    shr-long/2addr v3, v0

    long-to-int v0, v3

    if-ne p0, v0, :cond_5

    return v1

    :cond_5
    return v2

    :cond_6
    sget-object v0, Lmk0;->h:Lio;

    if-ne p0, v0, :cond_7

    :goto_2
    return v1

    :cond_7
    :goto_3
    return v2
.end method

.method public F(JLnm;)V
    .locals 0

    sget-object p0, Lfh;->J:Lfh;

    invoke-virtual {p0, p1, p2, p3}, Lpm;->G(JLnm;)V

    return-void
.end method

.method public final G(JLnm;)V
    .locals 11

    sget-wide v0, Lpm;->o:J

    sget-object v2, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v3, Lpm;->p:J

    invoke-virtual {v2, p0, v3, v4}, Lsun/misc/Unsafe;->getIntVolatile(Ljava/lang/Object;J)I

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    move-object v6, p0

    move p0, v4

    goto :goto_3

    :cond_0
    invoke-virtual {v2, p0, v0, v1}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lom;

    if-nez v3, :cond_3

    new-instance v10, Lom;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    iput-wide p1, v10, Lom;->c:J

    :goto_0
    sget-object v5, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v7, Lpm;->o:J

    const/4 v9, 0x0

    move-object v6, p0

    invoke-virtual/range {v5 .. v10}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v5, v6, v0, v1}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    :goto_1
    invoke-virtual {v5, v6, v0, v1}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object v3, p0

    check-cast v3, Lom;

    move-object v2, v5

    goto :goto_2

    :cond_2
    move-object p0, v6

    goto :goto_0

    :cond_3
    move-object v6, p0

    :goto_2
    invoke-virtual {p3, p1, p2, v3, v6}, Lnm;->d(JLom;Lpm;)I

    move-result p0

    :goto_3
    if-eqz p0, :cond_6

    if-eq p0, v4, :cond_5

    const/4 p1, 0x2

    if-ne p0, p1, :cond_4

    goto :goto_7

    :cond_4
    const-string p0, "unexpected result"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void

    :cond_5
    invoke-virtual {v6, p1, p2, p3}, Lpm;->F(JLnm;)V

    return-void

    :cond_6
    invoke-virtual {v2, v6, v0, v1}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lom;

    const/4 p1, 0x0

    if-eqz p0, :cond_8

    monitor-enter p0

    :try_start_0
    iget-object p2, p0, Lth0;->a:[Lnm;

    if-eqz p2, :cond_7

    const/4 p1, 0x0

    aget-object p1, p2, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_5

    :cond_7
    :goto_4
    monitor-exit p0

    goto :goto_6

    :goto_5
    monitor-exit p0

    throw p1

    :cond_8
    :goto_6
    if-ne p1, p3, :cond_9

    invoke-virtual {v6}, Lpm;->D()Ljava/lang/Thread;

    move-result-object p0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    if-eq p1, p0, :cond_9

    invoke-static {p0}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    :cond_9
    :goto_7
    return-void
.end method

.method public d(JLxh0;Ldg;)Lej;
    .locals 0

    sget-object p0, Lgh;->a:Lfi;

    invoke-interface {p0, p1, p2, p3, p4}, Lfi;->d(JLxh0;Ldg;)Lej;

    move-result-object p0

    return-object p0
.end method

.method public shutdown()V
    .locals 11

    sget-object v0, Lrh0;->a:Ljava/lang/ThreadLocal;

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Lpm;->p:J

    const/4 v7, 0x1

    invoke-virtual {v0, p0, v2, v3, v7}, Lsun/misc/Unsafe;->putIntVolatile(Ljava/lang/Object;JI)V

    sget-object v5, Lmk0;->h:Lio;

    sget-wide v8, Lpm;->q:J

    :goto_0
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v0, p0, v8, v9}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_2

    :goto_1
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Lpm;->q:J

    const/4 v4, 0x0

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    move-object v10, v5

    if-eqz v2, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v0, p0, v8, v9}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    goto/16 :goto_7

    :cond_1
    move-object v5, v10

    goto :goto_1

    :cond_2
    move-object v10, v5

    instance-of v0, v4, Lxx;

    if-eqz v0, :cond_3

    check-cast v4, Lxx;

    invoke-virtual {v4}, Lxx;->b()Z

    goto :goto_2

    :cond_3
    if-ne v4, v10, :cond_4

    goto :goto_2

    :cond_4
    new-instance v5, Lxx;

    const/16 v0, 0x8

    invoke-direct {v5, v0, v7}, Lxx;-><init>(IZ)V

    move-object v0, v4

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {v5, v0}, Lxx;->a(Ljava/lang/Object;)I

    :cond_5
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Lpm;->q:J

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    :cond_6
    :goto_2
    invoke-virtual {p0}, Lpm;->y()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_6

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    :goto_3
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v4, Lpm;->o:J

    invoke-virtual {v0, p0, v4, v5}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lom;

    if-eqz v4, :cond_9

    monitor-enter v4

    :try_start_0
    invoke-virtual {v4}, Lth0;->b()I

    move-result v0

    if-lez v0, :cond_7

    const/4 v0, 0x0

    invoke-virtual {v4, v0}, Lth0;->d(I)Lnm;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_5

    :cond_7
    move-object v0, v6

    :goto_4
    monitor-exit v4

    if-nez v0, :cond_8

    goto :goto_6

    :cond_8
    invoke-virtual {p0, v2, v3, v0}, Lpm;->F(JLnm;)V

    goto :goto_3

    :goto_5
    monitor-exit v4

    throw v0

    :cond_9
    :goto_6
    return-void

    :cond_a
    invoke-virtual {v0, p0, v8, v9}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, v4, :cond_5

    :goto_7
    move-object v5, v10

    goto/16 :goto_0
.end method

.method public final t(Ldg;Ljava/lang/Runnable;)V
    .locals 0

    invoke-virtual {p0, p2}, Lpm;->A(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final y()J
    .locals 13

    sget-object v0, Lmk0;->h:Lio;

    sget-wide v1, Lpm;->q:J

    invoke-virtual {p0}, Llm;->z()Z

    move-result v3

    const-wide/16 v4, 0x0

    if-eqz v3, :cond_0

    goto/16 :goto_8

    :cond_0
    invoke-virtual {p0}, Lpm;->B()V

    :goto_0
    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v3, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v10

    const/4 v12, 0x0

    if-nez v10, :cond_1

    move-object v7, p0

    :goto_1
    move-object v6, v3

    move-object p0, v12

    goto :goto_3

    :cond_1
    instance-of v6, v10, Lxx;

    if-eqz v6, :cond_5

    move-object v6, v10

    check-cast v6, Lxx;

    invoke-virtual {v6}, Lxx;->d()Ljava/lang/Object;

    move-result-object v7

    sget-object v8, Lxx;->e:Lio;

    if-eq v7, v8, :cond_2

    check-cast v7, Ljava/lang/Runnable;

    move-object v6, v7

    move-object v7, p0

    move-object p0, v6

    move-object v6, v3

    goto :goto_3

    :cond_2
    invoke-virtual {v6}, Lxx;->c()Lxx;

    move-result-object v11

    :goto_2
    sget-object v6, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v8, Lpm;->q:J

    move-object v7, p0

    invoke-virtual/range {v6 .. v11}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto/16 :goto_b

    :cond_3
    invoke-virtual {v6, v7, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v10, :cond_4

    goto/16 :goto_b

    :cond_4
    move-object p0, v7

    goto :goto_2

    :cond_5
    move-object v7, p0

    if-ne v10, v0, :cond_6

    goto :goto_1

    :cond_6
    sget-object v6, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v8, Lpm;->q:J

    const/4 v11, 0x0

    invoke-virtual/range {v6 .. v11}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_13

    move-object p0, v10

    check-cast p0, Ljava/lang/Runnable;

    move-object v3, v6

    :goto_3
    if-eqz p0, :cond_7

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-wide v4

    :cond_7
    iget-object p0, v7, Llm;->i:Ls7;

    const-wide v8, 0x7fffffffffffffffL

    if-nez p0, :cond_8

    :goto_4
    move-wide v10, v8

    goto :goto_5

    :cond_8
    invoke-virtual {p0}, Ls7;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_4

    :cond_9
    move-wide v10, v4

    :goto_5
    cmp-long p0, v10, v4

    if-nez p0, :cond_a

    goto :goto_8

    :cond_a
    invoke-virtual {v3, v7, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_d

    instance-of v1, p0, Lxx;

    if-eqz v1, :cond_c

    check-cast p0, Lxx;

    sget-wide v0, Lxx;->g:J

    invoke-virtual {v6, p0, v0, v1}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v0

    const-wide/32 v10, 0x3fffffff

    and-long/2addr v10, v0

    long-to-int p0, v10

    const-wide v10, 0xfffffffc0000000L

    and-long/2addr v0, v10

    const/16 v2, 0x1e

    shr-long/2addr v0, v2

    long-to-int v0, v0

    if-ne p0, v0, :cond_b

    goto :goto_6

    :cond_b
    return-wide v4

    :cond_c
    if-ne p0, v0, :cond_10

    goto :goto_a

    :cond_d
    :goto_6
    sget-wide v0, Lpm;->o:J

    invoke-virtual {v3, v7, v0, v1}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lom;

    if-eqz p0, :cond_12

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lth0;->a:[Lnm;

    if-eqz v0, :cond_e

    const/4 v1, 0x0

    aget-object v12, v0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    goto :goto_9

    :cond_e
    :goto_7
    monitor-exit p0

    if-nez v12, :cond_f

    goto :goto_a

    :cond_f
    iget-wide v0, v12, Lnm;->c:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    cmp-long p0, v0, v4

    if-gez p0, :cond_11

    :cond_10
    :goto_8
    return-wide v4

    :cond_11
    return-wide v0

    :goto_9
    monitor-exit p0

    throw v0

    :cond_12
    :goto_a
    return-wide v8

    :cond_13
    invoke-virtual {v6, v7, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v10, :cond_6

    :goto_b
    move-object p0, v7

    goto/16 :goto_0
.end method
