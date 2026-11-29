.class public Ly9;
.super Lxi;
.source "MyBoy"

# interfaces
.implements Lw9;
.implements Log;
.implements Lfo0;


# static fields
.field public static final synthetic j:J

.field public static final synthetic o:J

.field public static final synthetic p:J


# instance fields
.field private volatile synthetic _decisionAndIndex$volatile:I

.field private volatile synthetic _parentHandle$volatile:Ljava/lang/Object;

.field private volatile synthetic _state$volatile:Ljava/lang/Object;

.field public final g:Lqf;

.field public final i:Ldg;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    const-class v1, Ly9;

    const-string v2, "_decisionAndIndex$volatile"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v0, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    sput-wide v2, Ly9;->j:J

    const-string v2, "_state$volatile"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v0, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    sput-wide v2, Ly9;->p:J

    const-string v2, "_parentHandle$volatile"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v0

    sput-wide v0, Ly9;->o:J

    return-void
.end method

.method public constructor <init>(ILqf;)V
    .locals 0

    invoke-direct {p0, p1}, Lxi;-><init>(I)V

    iput-object p2, p0, Ly9;->g:Lqf;

    invoke-interface {p2}, Lqf;->d()Ldg;

    move-result-object p1

    iput-object p1, p0, Ly9;->i:Ldg;

    const p1, 0x1fffffff

    iput p1, p0, Ly9;->_decisionAndIndex$volatile:I

    sget-object p1, Lg2;->a:Lg2;

    iput-object p1, p0, Ly9;->_state$volatile:Ljava/lang/Object;

    return-void
.end method

.method public static D(Lb20;Ljava/lang/Object;ILxr;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p1, Lxc;

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    const/4 v0, 0x1

    if-eq p2, v0, :cond_2

    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    goto :goto_0

    :cond_1
    return-object p1

    :cond_2
    :goto_0
    if-nez p3, :cond_3

    instance-of p2, p0, Lfj;

    if-nez p2, :cond_3

    return-object p1

    :cond_3
    new-instance v0, Lvc;

    instance-of p2, p0, Lfj;

    if-eqz p2, :cond_4

    check-cast p0, Lfj;

    :goto_1
    move-object v2, p0

    goto :goto_2

    :cond_4
    const/4 p0, 0x0

    goto :goto_1

    :goto_2
    const/4 v4, 0x0

    const/16 v5, 0x10

    move-object v1, p1

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lvc;-><init>(Ljava/lang/Object;Lfj;Lxr;Ljava/util/concurrent/CancellationException;I)V

    return-object v0
.end method

.method public static z(Lb20;Ljava/lang/Object;)V
    .locals 3

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "It\'s prohibited to register multiple handlers, tried to register "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ", already has "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public A()Ljava/lang/String;
    .locals 0

    const-string p0, "CancellableContinuation"

    return-object p0
.end method

.method public final B()V
    .locals 10

    iget-object v0, p0, Ly9;->g:Lqf;

    instance-of v1, v0, Lvi;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lvi;

    move-object v4, v0

    goto :goto_0

    :cond_0
    move-object v4, v2

    :goto_0
    if-eqz v4, :cond_8

    sget-wide v0, Lvi;->p:J

    :goto_1
    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v3, v4, v0, v1}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    move-object v3, v7

    sget-object v7, Lch;->d:Lio;

    if-ne v3, v7, :cond_3

    :goto_2
    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v5, Lvi;->p:J

    move-object v8, p0

    invoke-virtual/range {v3 .. v8}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    move-object v9, v8

    if-eqz p0, :cond_1

    goto :goto_4

    :cond_1
    invoke-virtual {v3, v4, v0, v1}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v7, :cond_2

    move-object p0, v9

    goto :goto_1

    :cond_2
    move-object p0, v9

    goto :goto_2

    :cond_3
    move-object v9, p0

    instance-of p0, v3, Ljava/lang/Throwable;

    if-eqz p0, :cond_7

    move-object v7, v3

    :goto_3
    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v5, Lvi;->p:J

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    move-object v2, v7

    check-cast v2, Ljava/lang/Throwable;

    :goto_4
    if-nez v2, :cond_4

    goto :goto_5

    :cond_4
    invoke-virtual {v9}, Ly9;->r()V

    invoke-virtual {v9, v2}, Ly9;->q(Ljava/lang/Throwable;)Z

    return-void

    :cond_5
    invoke-virtual {v3, v4, v0, v1}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v7, :cond_6

    goto :goto_3

    :cond_6
    const-string p0, "Failed requirement."

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-void

    :cond_7
    move-object v7, v3

    const-string p0, "Inconsistent state "

    invoke-static {v7, p0}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_8
    :goto_5
    return-void
.end method

.method public final C(Ljava/lang/Object;ILxr;)V
    .locals 9

    :goto_0
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Ly9;->p:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    instance-of v3, v7, Lb20;

    if-eqz v3, :cond_3

    move-object v0, v7

    check-cast v0, Lb20;

    invoke-static {v0, p1, p2, p3}, Ly9;->D(Lb20;Ljava/lang/Object;ILxr;)Ljava/lang/Object;

    move-result-object v8

    :goto_1
    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v5, Ly9;->p:J

    move-object v4, p0

    invoke-virtual/range {v3 .. v8}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    move-object v6, v4

    if-eqz p0, :cond_1

    invoke-virtual {v6}, Ly9;->y()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v6}, Ly9;->r()V

    :cond_0
    invoke-virtual {v6, p2}, Ly9;->s(I)V

    return-void

    :cond_1
    invoke-virtual {v3, v6, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v7, :cond_2

    move-object p0, v6

    goto :goto_0

    :cond_2
    move-object p0, v6

    goto :goto_1

    :cond_3
    move-object v6, p0

    instance-of p0, v7, Laa;

    if-eqz p0, :cond_5

    move-object v1, v7

    check-cast v1, Laa;

    const/4 v5, 0x1

    sget-wide v2, Laa;->c:J

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapInt(Ljava/lang/Object;JII)Z

    move-result p0

    if-eqz p0, :cond_5

    if-eqz p3, :cond_4

    iget-object p0, v1, Lxc;->a:Ljava/lang/Throwable;

    invoke-virtual {v6, p3, p0, p1}, Ly9;->o(Lxr;Ljava/lang/Throwable;Ljava/lang/Object;)V

    :cond_4
    return-void

    :cond_5
    const-string p0, "Already resumed, but proposed with update "

    invoke-static {p1, p0}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lfc0;I)V
    .locals 6

    :goto_0
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Ly9;->j:J

    invoke-virtual {v0, p0, v2, v3}, Lsun/misc/Unsafe;->getIntVolatile(Ljava/lang/Object;J)I

    move-result v4

    const v1, 0x1fffffff

    and-int v5, v4, v1

    if-ne v5, v1, :cond_1

    shr-int/lit8 v1, v4, 0x1d

    shl-int/lit8 v1, v1, 0x1d

    add-int v5, v1, p2

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapInt(Ljava/lang/Object;JII)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v1, p1}, Ly9;->x(Lb20;)V

    return-void

    :cond_0
    move-object p0, v1

    goto :goto_0

    :cond_1
    const-string p0, "invokeOnCancellation should be called at most once"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void
.end method

.method public final b(Ljava/util/concurrent/CancellationException;)V
    .locals 10

    :goto_0
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Ly9;->p:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    instance-of v0, v7, Lb20;

    if-nez v0, :cond_9

    instance-of v0, v7, Lxc;

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    instance-of v0, v7, Lvc;

    if-eqz v0, :cond_5

    move-object v0, v7

    check-cast v0, Lvc;

    iget-object v3, v0, Lvc;->e:Ljava/lang/Throwable;

    if-nez v3, :cond_4

    const/4 v3, 0x0

    const/16 v4, 0xf

    invoke-static {v0, v3, p1, v4}, Lvc;->a(Lvc;Lfj;Ljava/util/concurrent/CancellationException;I)Lvc;

    move-result-object v8

    :goto_1
    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v5, Ly9;->p:J

    move-object v4, p0

    invoke-virtual/range {v3 .. v8}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    move-object v9, v4

    if-eqz p0, :cond_2

    iget-object p0, v0, Lvc;->b:Lfj;

    if-eqz p0, :cond_1

    invoke-virtual {v9, p0, p1}, Ly9;->n(Lfj;Ljava/lang/Throwable;)V

    :cond_1
    iget-object p0, v0, Lvc;->c:Lxr;

    if-eqz p0, :cond_6

    iget-object v0, v0, Lvc;->a:Ljava/lang/Object;

    invoke-virtual {v9, p0, p1, v0}, Ly9;->o(Lxr;Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-void

    :cond_2
    invoke-virtual {v3, v9, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v7, :cond_3

    move-object p0, p1

    move-object v4, v9

    goto :goto_4

    :cond_3
    move-object p0, v9

    goto :goto_1

    :cond_4
    const-string p0, "Must be called at most once"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void

    :cond_5
    move-object v9, p0

    new-instance v3, Lvc;

    const/4 v6, 0x0

    const/16 v8, 0xe

    const/4 v5, 0x0

    move-object v4, v7

    move-object v7, p1

    invoke-direct/range {v3 .. v8}, Lvc;-><init>(Ljava/lang/Object;Lfj;Lxr;Ljava/util/concurrent/CancellationException;I)V

    move-object p0, v7

    move-object v7, v4

    :goto_2
    move-object v8, v3

    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v5, Ly9;->p:J

    move-object v4, v9

    invoke-virtual/range {v3 .. v8}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    move-object v0, v3

    move-object v3, v8

    if-eqz p1, :cond_7

    :cond_6
    :goto_3
    return-void

    :cond_7
    invoke-virtual {v0, v4, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-eq p1, v7, :cond_8

    :goto_4
    move-object p1, p0

    move-object p0, v4

    goto :goto_0

    :cond_8
    move-object v9, v4

    goto :goto_2

    :cond_9
    const-string p0, "Not completed"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void
.end method

.method public final c()Log;
    .locals 1

    iget-object p0, p0, Ly9;->g:Lqf;

    instance-of v0, p0, Log;

    if-eqz v0, :cond_0

    check-cast p0, Log;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final d()Ldg;
    .locals 0

    iget-object p0, p0, Ly9;->i:Ldg;

    return-object p0
.end method

.method public final e(Ljava/lang/Object;)V
    .locals 2

    invoke-static {p1}, Ly80;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Lxc;

    const/4 v1, 0x0

    invoke-direct {p1, v1, v0}, Lxc;-><init>(ZLjava/lang/Throwable;)V

    :goto_0
    iget v0, p0, Lxi;->f:I

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Ly9;->C(Ljava/lang/Object;ILxr;)V

    return-void
.end method

.method public final f()Lqf;
    .locals 0

    iget-object p0, p0, Ly9;->g:Lqf;

    return-object p0
.end method

.method public final g(Ljava/lang/Object;)Ljava/lang/Throwable;
    .locals 0

    invoke-super {p0, p1}, Lxi;->g(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    instance-of p0, p1, Lvc;

    if-eqz p0, :cond_0

    check-cast p1, Lvc;

    iget-object p0, p1, Lvc;->a:Ljava/lang/Object;

    return-object p0

    :cond_0
    return-object p1
.end method

.method public final i(Ljava/lang/Object;Lxr;)V
    .locals 1

    iget v0, p0, Lxi;->f:I

    invoke-virtual {p0, p1, v0, p2}, Ly9;->C(Ljava/lang/Object;ILxr;)V

    return-void
.end method

.method public final j(Ljava/lang/Object;Lxr;)Lio;
    .locals 10

    sget-object v0, Llq0;->a:Lio;

    :goto_0
    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Ly9;->p:J

    invoke-virtual {v1, p0, v2, v3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    instance-of v1, v8, Lb20;

    if-eqz v1, :cond_3

    move-object v1, v8

    check-cast v1, Lb20;

    iget v4, p0, Lxi;->f:I

    invoke-static {v1, p1, v4, p2}, Ly9;->D(Lb20;Ljava/lang/Object;ILxr;)Ljava/lang/Object;

    move-result-object v9

    :goto_1
    sget-object v4, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v6, Ly9;->p:J

    move-object v5, p0

    invoke-virtual/range {v4 .. v9}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v5}, Ly9;->y()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v5}, Ly9;->r()V

    :cond_0
    return-object v0

    :cond_1
    invoke-virtual {v4, v5, v2, v3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v8, :cond_2

    move-object p0, v5

    goto :goto_0

    :cond_2
    move-object p0, v5

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public final l(Ljava/lang/Object;)V
    .locals 0

    iget p1, p0, Lxi;->f:I

    invoke-virtual {p0, p1}, Ly9;->s(I)V

    return-void
.end method

.method public final m()Ljava/lang/Object;
    .locals 3

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Ly9;->p:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final n(Lfj;Ljava/lang/Throwable;)V
    .locals 2

    :try_start_0
    iget-object p1, p1, Lfj;->a:Lej;

    invoke-interface {p1}, Lej;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    new-instance p2, Lyc;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Exception in invokeOnCancellation handler for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object p0, p0, Ly9;->i:Ldg;

    invoke-static {p0, p2}, Lch;->y(Ldg;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final o(Lxr;Ljava/lang/Throwable;Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Ly9;->i:Ldg;

    :try_start_0
    invoke-interface {p1, p2, p3, v0}, Lxr;->f(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    new-instance p2, Lyc;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "Exception in resume onCancellation handler for "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v0, p2}, Lch;->y(Ldg;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final p(Lfc0;Ljava/lang/Throwable;)V
    .locals 3

    iget-object p2, p0, Ly9;->i:Ldg;

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Ly9;->j:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getIntVolatile(Ljava/lang/Object;J)I

    move-result v0

    const v1, 0x1fffffff

    and-int/2addr v0, v1

    if-eq v0, v1, :cond_0

    :try_start_0
    invoke-virtual {p1, v0, p2}, Lfc0;->g(ILdg;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    new-instance v0, Lyc;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Exception in invokeOnCancellation handler for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p2, v0}, Lch;->y(Ldg;Ljava/lang/Throwable;)V

    return-void

    :cond_0
    const-string p0, "The index for Segment.onCancellation(..) is broken"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void
.end method

.method public final q(Ljava/lang/Throwable;)Z
    .locals 10

    :goto_0
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Ly9;->p:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    instance-of v0, v7, Lb20;

    const/4 v3, 0x0

    if-nez v0, :cond_0

    return v3

    :cond_0
    new-instance v8, Laa;

    instance-of v0, v7, Lfj;

    const/4 v9, 0x1

    if-nez v0, :cond_1

    instance-of v0, v7, Lfc0;

    if-eqz v0, :cond_2

    :cond_1
    move v3, v9

    :cond_2
    invoke-direct {v8, p0, p1, v3}, Laa;-><init>(Ly9;Ljava/lang/Throwable;Z)V

    :goto_1
    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v5, Ly9;->p:J

    move-object v4, p0

    invoke-virtual/range {v3 .. v8}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    move-object p0, v7

    check-cast p0, Lb20;

    instance-of v0, p0, Lfj;

    if-eqz v0, :cond_3

    check-cast v7, Lfj;

    invoke-virtual {v4, v7, p1}, Ly9;->n(Lfj;Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_3
    instance-of p0, p0, Lfc0;

    if-eqz p0, :cond_4

    check-cast v7, Lfc0;

    invoke-virtual {v4, v7, p1}, Ly9;->p(Lfc0;Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    invoke-virtual {v4}, Ly9;->y()Z

    move-result p0

    if-nez p0, :cond_5

    invoke-virtual {v4}, Ly9;->r()V

    :cond_5
    iget p0, v4, Lxi;->f:I

    invoke-virtual {v4, p0}, Ly9;->s(I)V

    return v9

    :cond_6
    invoke-virtual {v3, v4, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v7, :cond_7

    move-object p0, v4

    goto :goto_0

    :cond_7
    move-object p0, v4

    goto :goto_1
.end method

.method public final r()V
    .locals 4

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Ly9;->o:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lej;

    if-nez v3, :cond_0

    return-void

    :cond_0
    invoke-interface {v3}, Lej;->a()V

    sget-object v3, La20;->c:La20;

    invoke-virtual {v0, p0, v1, v2, v3}, Lsun/misc/Unsafe;->putObjectVolatile(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void
.end method

.method public final s(I)V
    .locals 6

    :goto_0
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Ly9;->j:J

    invoke-virtual {v0, p0, v2, v3}, Lsun/misc/Unsafe;->getIntVolatile(Ljava/lang/Object;J)I

    move-result v4

    shr-int/lit8 v1, v4, 0x1d

    if-eqz v1, :cond_b

    const/4 v2, 0x1

    if-ne v1, v2, :cond_a

    const/4 v0, 0x4

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    move v0, v2

    goto :goto_1

    :cond_0
    move v0, v1

    :goto_1
    iget-object v3, p0, Ly9;->g:Lqf;

    if-nez v0, :cond_9

    instance-of v4, v3, Lvi;

    if-eqz v4, :cond_9

    const/4 v4, 0x2

    if-eq p1, v2, :cond_2

    if-ne p1, v4, :cond_1

    goto :goto_2

    :cond_1
    move p1, v1

    goto :goto_3

    :cond_2
    :goto_2
    move p1, v2

    :goto_3
    iget v5, p0, Lxi;->f:I

    if-eq v5, v2, :cond_3

    if-ne v5, v4, :cond_4

    :cond_3
    move v1, v2

    :cond_4
    if-ne p1, v1, :cond_9

    move-object p1, v3

    check-cast p1, Lvi;

    iget-object v0, p1, Lvi;->g:Lgg;

    iget-object p1, p1, Lvi;->i:Lrf;

    invoke-interface {p1}, Lqf;->d()Ldg;

    move-result-object p1

    invoke-virtual {v0, p1}, Lgg;->u(Ldg;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v0, p1, p0}, Lgg;->t(Ldg;Ljava/lang/Runnable;)V

    return-void

    :cond_5
    invoke-static {}, Lrh0;->a()Llm;

    move-result-object p1

    iget-wide v0, p1, Llm;->f:J

    const-wide v4, 0x100000000L

    cmp-long v0, v0, v4

    if-ltz v0, :cond_7

    iget-object v0, p1, Llm;->i:Ls7;

    if-nez v0, :cond_6

    new-instance v0, Ls7;

    invoke-direct {v0}, Ls7;-><init>()V

    iput-object v0, p1, Llm;->i:Ls7;

    :cond_6
    invoke-virtual {v0, p0}, Ls7;->addLast(Ljava/lang/Object;)V

    return-void

    :cond_7
    invoke-virtual {p1, v2}, Llm;->x(Z)V

    :try_start_0
    invoke-static {p0, v3, v2}, Lch;->M(Ly9;Lqf;Z)V

    :cond_8
    invoke-virtual {p1}, Llm;->z()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_8

    :goto_4
    invoke-virtual {p1, v2}, Llm;->w(Z)V

    goto :goto_5

    :catchall_0
    move-exception v0

    :try_start_1
    invoke-virtual {p0, v0}, Lxi;->k(Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object p0, v0

    invoke-virtual {p1, v2}, Llm;->w(Z)V

    throw p0

    :cond_9
    invoke-static {p0, v3, v0}, Lch;->M(Ly9;Lqf;Z)V

    return-void

    :cond_a
    const-string p0, "Already resumed"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void

    :cond_b
    const v1, 0x1fffffff

    and-int/2addr v1, v4

    const/high16 v5, 0x40000000    # 2.0f

    add-int/2addr v5, v1

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapInt(Ljava/lang/Object;JII)Z

    move-result p0

    if-eqz p0, :cond_c

    :goto_5
    return-void

    :cond_c
    move-object p0, v1

    goto/16 :goto_0
.end method

.method public t(Luu;)Ljava/lang/Throwable;
    .locals 0

    invoke-virtual {p1}, Luu;->u()Ljava/util/concurrent/CancellationException;

    move-result-object p0

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ly9;->A()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ly9;->g:Lqf;

    invoke-static {v1}, Lch;->U(Lqf;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "){"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Ly9;->p:J

    invoke-virtual {v1, p0, v2, v3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lb20;

    if-eqz v2, :cond_0

    const-string v1, "Active"

    goto :goto_0

    :cond_0
    instance-of v1, v1, Laa;

    if-eqz v1, :cond_1

    const-string v1, "Cancelled"

    goto :goto_0

    :cond_1
    const-string v1, "Completed"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lch;->r(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final u()Ljava/lang/Object;
    .locals 7

    invoke-virtual {p0}, Ly9;->y()Z

    move-result v0

    :goto_0
    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v3, Ly9;->j:J

    invoke-virtual {v1, p0, v3, v4}, Lsun/misc/Unsafe;->getIntVolatile(Ljava/lang/Object;J)I

    move-result v5

    shr-int/lit8 v2, v5, 0x1d

    if-eqz v2, :cond_6

    const/4 v3, 0x2

    if-ne v2, v3, :cond_5

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ly9;->B()V

    :cond_0
    sget-wide v4, Ly9;->p:J

    invoke-virtual {v1, p0, v4, v5}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lxc;

    if-nez v1, :cond_4

    iget v1, p0, Lxi;->f:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    if-ne v1, v3, :cond_3

    :cond_1
    iget-object v1, p0, Ly9;->i:Ldg;

    sget-object v2, Lk3;->j:Lk3;

    invoke-interface {v1, v2}, Ldg;->k(Lcg;)Lbg;

    move-result-object v1

    check-cast v1, Luu;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Luu;->E()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Luu;->u()Ljava/util/concurrent/CancellationException;

    move-result-object v0

    invoke-virtual {p0, v0}, Ly9;->b(Ljava/util/concurrent/CancellationException;)V

    throw v0

    :cond_3
    :goto_1
    invoke-virtual {p0, v0}, Ly9;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_4
    check-cast v0, Lxc;

    iget-object p0, v0, Lxc;->a:Ljava/lang/Throwable;

    throw p0

    :cond_5
    const-string p0, "Already suspended"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_6
    const v2, 0x1fffffff

    and-int/2addr v2, v5

    const/high16 v6, 0x20000000

    add-int/2addr v6, v2

    move-object v2, p0

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->compareAndSwapInt(Ljava/lang/Object;JII)Z

    move-result p0

    if-eqz p0, :cond_9

    sget-wide v3, Ly9;->o:J

    invoke-virtual {v1, v2, v3, v4}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lej;

    if-nez p0, :cond_7

    invoke-virtual {v2}, Ly9;->w()Lej;

    :cond_7
    if-eqz v0, :cond_8

    invoke-virtual {v2}, Ly9;->B()V

    :cond_8
    sget-object p0, Lng;->c:Lng;

    return-object p0

    :cond_9
    move-object p0, v2

    goto :goto_0
.end method

.method public final v()V
    .locals 4

    invoke-virtual {p0}, Ly9;->w()Lej;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Ly9;->p:J

    invoke-virtual {v1, p0, v2, v3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lb20;

    if-nez v2, :cond_1

    invoke-interface {v0}, Lej;->a()V

    sget-object v0, La20;->c:La20;

    sget-wide v2, Ly9;->o:J

    invoke-virtual {v1, p0, v2, v3, v0}, Lsun/misc/Unsafe;->putObjectVolatile(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final w()Lej;
    .locals 9

    iget-object v0, p0, Ly9;->i:Ldg;

    sget-object v1, Lk3;->j:Lk3;

    invoke-interface {v0, v1}, Ldg;->k(Lcg;)Lbg;

    move-result-object v0

    check-cast v0, Luu;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v1, Lhb;

    invoke-direct {v1, p0}, Lhb;-><init>(Ly9;)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1}, Llq0;->x(Luu;ZLqu;)Lej;

    move-result-object v8

    :goto_0
    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v5, Ly9;->o:J

    const/4 v7, 0x0

    move-object v4, p0

    invoke-virtual/range {v3 .. v8}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3, v4, v5, v6}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    :goto_1
    return-object v8

    :cond_2
    move-object p0, v4

    goto :goto_0
.end method

.method public final x(Lb20;)V
    .locals 10

    :goto_0
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Ly9;->p:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    instance-of v3, v7, Lg2;

    if-eqz v3, :cond_2

    :goto_1
    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v5, Ly9;->p:J

    move-object v4, p0

    move-object v8, p1

    invoke-virtual/range {v3 .. v8}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    move-object p1, v4

    move-object v9, v8

    if-eqz p0, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual {v3, p1, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v7, :cond_1

    :goto_2
    move-object v4, p1

    goto/16 :goto_5

    :cond_1
    move-object p0, p1

    move-object p1, v9

    goto :goto_1

    :cond_2
    move-object v9, p1

    move-object p1, p0

    instance-of p0, v7, Lfj;

    const/4 v6, 0x0

    if-nez p0, :cond_10

    instance-of p0, v7, Lfc0;

    if-nez p0, :cond_10

    instance-of p0, v7, Lxc;

    if-eqz p0, :cond_5

    move-object v1, v7

    check-cast v1, Lxc;

    const/4 v5, 0x1

    sget-wide v2, Lxc;->b:J

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapInt(Ljava/lang/Object;JII)Z

    move-result p0

    if-eqz p0, :cond_4

    instance-of p0, v7, Laa;

    if-eqz p0, :cond_d

    iget-object p0, v1, Lxc;->a:Ljava/lang/Throwable;

    instance-of v0, v9, Lfj;

    if-eqz v0, :cond_3

    move-object v0, v9

    check-cast v0, Lfj;

    invoke-virtual {p1, v0, p0}, Ly9;->n(Lfj;Ljava/lang/Throwable;)V

    return-void

    :cond_3
    move-object v0, v9

    check-cast v0, Lfc0;

    invoke-virtual {p1, v0, p0}, Ly9;->p(Lfc0;Ljava/lang/Throwable;)V

    return-void

    :cond_4
    invoke-static {v9, v7}, Ly9;->z(Lb20;Ljava/lang/Object;)V

    throw v6

    :cond_5
    instance-of p0, v7, Lvc;

    if-eqz p0, :cond_b

    move-object p0, v7

    check-cast p0, Lvc;

    iget-object v0, p0, Lvc;->b:Lfj;

    if-nez v0, :cond_a

    instance-of v0, v9, Lfc0;

    if-eqz v0, :cond_6

    goto :goto_4

    :cond_6
    move-object v0, v9

    check-cast v0, Lfj;

    iget-object v3, p0, Lvc;->e:Ljava/lang/Throwable;

    if-eqz v3, :cond_7

    invoke-virtual {p1, v0, v3}, Ly9;->n(Lfj;Ljava/lang/Throwable;)V

    return-void

    :cond_7
    const/16 v3, 0x1d

    invoke-static {p0, v0, v6, v3}, Lvc;->a(Lvc;Lfj;Ljava/util/concurrent/CancellationException;I)Lvc;

    move-result-object v8

    :cond_8
    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v5, Ly9;->p:J

    move-object v4, p1

    invoke-virtual/range {v3 .. v8}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_4

    :cond_9
    invoke-virtual {v3, p1, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v7, :cond_8

    goto :goto_2

    :cond_a
    invoke-static {v9, v7}, Ly9;->z(Lb20;Ljava/lang/Object;)V

    throw v6

    :cond_b
    instance-of p0, v9, Lfc0;

    if-eqz p0, :cond_c

    goto :goto_4

    :cond_c
    move-object v5, v9

    check-cast v5, Lfj;

    new-instance v3, Lvc;

    move-object v4, v7

    const/4 v7, 0x0

    const/16 v8, 0x1c

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Lvc;-><init>(Ljava/lang/Object;Lfj;Lxr;Ljava/util/concurrent/CancellationException;I)V

    move-object v7, v4

    :goto_3
    move-object v8, v3

    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v5, Ly9;->p:J

    move-object v4, p1

    invoke-virtual/range {v3 .. v8}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    move-object p1, v3

    move-object v3, v8

    if-eqz p0, :cond_e

    :cond_d
    :goto_4
    return-void

    :cond_e
    invoke-virtual {p1, v4, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v7, :cond_f

    :goto_5
    move-object p0, v4

    move-object p1, v9

    goto/16 :goto_0

    :cond_f
    move-object p1, v4

    goto :goto_3

    :cond_10
    invoke-static {v9, v7}, Ly9;->z(Lb20;Ljava/lang/Object;)V

    throw v6
.end method

.method public final y()Z
    .locals 3

    iget v0, p0, Lxi;->f:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Ly9;->g:Lqf;

    check-cast p0, Lvi;

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Lvi;->p:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
