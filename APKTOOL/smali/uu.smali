.class public abstract Luu;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lbg;


# static fields
.field public static final synthetic c:J

.field public static final synthetic d:J


# instance fields
.field private volatile synthetic _parentHandle$volatile:Ljava/lang/Object;

.field private volatile synthetic _state$volatile:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    const-class v1, Luu;

    const-string v2, "_state$volatile"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v0, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    sput-wide v2, Luu;->d:J

    const-string v2, "_parentHandle$volatile"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v0

    sput-wide v0, Luu;->c:J

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    sget-object p1, Llq0;->i:Lml;

    goto :goto_0

    :cond_0
    sget-object p1, Llq0;->h:Lml;

    :goto_0
    iput-object p1, p0, Luu;->_state$volatile:Ljava/lang/Object;

    return-void
.end method

.method public static I(Lux;)Ljb;
    .locals 1

    :goto_0
    invoke-virtual {p0}, Lux;->j()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lux;->i()Lux;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lux;->h()Lux;

    move-result-object p0

    invoke-virtual {p0}, Lux;->j()Z

    move-result v0

    if-nez v0, :cond_0

    instance-of v0, p0, Ljb;

    if-eqz v0, :cond_1

    check-cast p0, Ljb;

    return-object p0

    :cond_1
    instance-of v0, p0, Lz10;

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static P(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    instance-of v0, p0, Ltu;

    if-eqz v0, :cond_1

    check-cast p0, Ltu;

    invoke-virtual {p0}, Ltu;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Cancelling"

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ltu;->e()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "Completing"

    return-object p0

    :cond_1
    instance-of v0, p0, Lut;

    if-eqz v0, :cond_4

    check-cast p0, Lut;

    invoke-interface {p0}, Lut;->isActive()Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const-string p0, "Active"

    return-object p0

    :cond_3
    const-string p0, "New"

    return-object p0

    :cond_4
    instance-of p0, p0, Lxc;

    if-eqz p0, :cond_5

    const-string p0, "Cancelled"

    return-object p0

    :cond_5
    const-string p0, "Completed"

    return-object p0
.end method


# virtual methods
.method public A(Ljava/lang/Throwable;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public B(Lyc;)V
    .locals 0

    throw p1
.end method

.method public final C(Luu;)V
    .locals 11

    sget-wide v0, Luu;->c:J

    sget-object v2, La20;->c:La20;

    if-nez p1, :cond_0

    sget-object p1, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {p1, p0, v0, v1, v2}, Lsun/misc/Unsafe;->putObjectVolatile(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void

    :cond_0
    :goto_0
    invoke-virtual {p1}, Luu;->z()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Luu;->O(Ljava/lang/Object;)I

    move-result v3

    if-eqz v3, :cond_1

    const/4 v4, 0x1

    if-eq v3, v4, :cond_1

    goto :goto_0

    :cond_1
    new-instance v10, Ljb;

    invoke-direct {v10, p0}, Ljb;-><init>(Luu;)V

    iput-object p1, v10, Lqu;->g:Luu;

    :goto_1
    invoke-virtual {p1}, Luu;->z()Ljava/lang/Object;

    move-result-object v9

    instance-of v3, v9, Lml;

    if-eqz v3, :cond_5

    move-object v3, v9

    check-cast v3, Lml;

    iget-boolean v4, v3, Lml;->c:Z

    if-eqz v4, :cond_4

    :goto_2
    sget-object v5, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v7, Luu;->d:J

    move-object v6, p1

    invoke-virtual/range {v5 .. v10}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto/16 :goto_8

    :cond_2
    invoke-virtual {v5, v6, v7, v8}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-eq p1, v9, :cond_3

    goto :goto_3

    :cond_3
    move-object p1, v6

    goto :goto_2

    :cond_4
    move-object v6, p1

    invoke-virtual {v6, v3}, Luu;->M(Lml;)V

    goto :goto_3

    :cond_5
    move-object v6, p1

    instance-of p1, v9, Lut;

    const/4 v3, 0x0

    if-eqz p1, :cond_c

    move-object p1, v9

    check-cast p1, Lut;

    invoke-interface {p1}, Lut;->c()Lz10;

    move-result-object p1

    if-nez p1, :cond_6

    check-cast v9, Lqu;

    invoke-virtual {v6, v9}, Luu;->N(Lqu;)V

    :goto_3
    move-object p1, v6

    goto :goto_1

    :cond_6
    const/4 v4, 0x7

    invoke-virtual {p1, v10, v4}, Lux;->d(Lux;I)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_8

    :cond_7
    const/4 v4, 0x3

    invoke-virtual {p1, v10, v4}, Lux;->d(Lux;I)Z

    move-result p1

    invoke-virtual {v6}, Luu;->z()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Ltu;

    if-eqz v5, :cond_8

    check-cast v4, Ltu;

    invoke-virtual {v4}, Ltu;->b()Ljava/lang/Throwable;

    move-result-object v3

    goto :goto_5

    :cond_8
    instance-of v5, v4, Lxc;

    if-eqz v5, :cond_9

    check-cast v4, Lxc;

    goto :goto_4

    :cond_9
    move-object v4, v3

    :goto_4
    if-eqz v4, :cond_a

    iget-object v3, v4, Lxc;->a:Ljava/lang/Throwable;

    :cond_a
    :goto_5
    invoke-virtual {v10, v3}, Ljb;->m(Ljava/lang/Throwable;)V

    if-eqz p1, :cond_b

    goto :goto_8

    :cond_b
    :goto_6
    move-object v10, v2

    goto :goto_8

    :cond_c
    invoke-virtual {v6}, Luu;->z()Ljava/lang/Object;

    move-result-object p1

    instance-of v4, p1, Lxc;

    if-eqz v4, :cond_d

    check-cast p1, Lxc;

    goto :goto_7

    :cond_d
    move-object p1, v3

    :goto_7
    if-eqz p1, :cond_e

    iget-object v3, p1, Lxc;->a:Ljava/lang/Throwable;

    :cond_e
    invoke-virtual {v10, v3}, Ljb;->m(Ljava/lang/Throwable;)V

    goto :goto_6

    :goto_8
    sget-object p1, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {p1, p0, v0, v1, v10}, Lsun/misc/Unsafe;->putObjectVolatile(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {p0}, Luu;->z()Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Lut;

    if-nez v3, :cond_f

    invoke-interface {v10}, Lej;->a()V

    invoke-virtual {p1, p0, v0, v1, v2}, Lsun/misc/Unsafe;->putObjectVolatile(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_f
    return-void
.end method

.method public final D(ZLqu;)Lej;
    .locals 6

    iput-object p0, p2, Lqu;->g:Luu;

    :goto_0
    invoke-virtual {p0}, Luu;->z()Ljava/lang/Object;

    move-result-object v4

    instance-of v0, v4, Lml;

    if-eqz v0, :cond_3

    move-object v0, v4

    check-cast v0, Lml;

    iget-boolean v1, v0, Lml;->c:Z

    if-eqz v1, :cond_2

    :goto_1
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Luu;->d:J

    move-object v1, p0

    move-object v5, p2

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_4

    :cond_0
    invoke-virtual {v0, v1, v2, v3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v4, :cond_1

    goto :goto_5

    :cond_1
    move-object p0, v1

    move-object p2, v5

    goto :goto_1

    :cond_2
    move-object v1, p0

    move-object v5, p2

    invoke-virtual {v1, v0}, Luu;->M(Lml;)V

    goto :goto_5

    :cond_3
    move-object v1, p0

    move-object v5, p2

    instance-of p0, v4, Lut;

    sget-object p2, La20;->c:La20;

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    move-object p0, v4

    check-cast p0, Lut;

    invoke-interface {p0}, Lut;->c()Lz10;

    move-result-object v2

    if-nez v2, :cond_4

    check-cast v4, Lqu;

    invoke-virtual {v1, v4}, Luu;->N(Lqu;)V

    goto :goto_5

    :cond_4
    invoke-virtual {v5}, Lqu;->l()Z

    move-result v3

    if-eqz v3, :cond_8

    instance-of v3, p0, Ltu;

    if-eqz v3, :cond_5

    check-cast p0, Ltu;

    goto :goto_2

    :cond_5
    move-object p0, v0

    :goto_2
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ltu;->b()Ljava/lang/Throwable;

    move-result-object v0

    :cond_6
    if-nez v0, :cond_7

    const/4 p0, 0x5

    invoke-virtual {v2, v5, p0}, Lux;->d(Lux;I)Z

    move-result p0

    goto :goto_3

    :cond_7
    if-eqz p1, :cond_d

    invoke-virtual {v5, v0}, Lqu;->m(Ljava/lang/Throwable;)V

    return-object p2

    :cond_8
    const/4 p0, 0x1

    invoke-virtual {v2, v5, p0}, Lux;->d(Lux;I)Z

    move-result p0

    :goto_3
    if-eqz p0, :cond_9

    :goto_4
    return-object v5

    :cond_9
    :goto_5
    move-object p0, v1

    move-object p2, v5

    goto :goto_0

    :cond_a
    if-eqz p1, :cond_d

    invoke-virtual {v1}, Luu;->z()Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Lxc;

    if-eqz p1, :cond_b

    check-cast p0, Lxc;

    goto :goto_6

    :cond_b
    move-object p0, v0

    :goto_6
    if-eqz p0, :cond_c

    iget-object v0, p0, Lxc;->a:Ljava/lang/Throwable;

    :cond_c
    invoke-virtual {v5, v0}, Lqu;->m(Ljava/lang/Throwable;)V

    :cond_d
    return-object p2
.end method

.method public E()Z
    .locals 1

    invoke-virtual {p0}, Luu;->z()Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Lut;

    if-eqz v0, :cond_0

    check-cast p0, Lut;

    invoke-interface {p0}, Lut;->isActive()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public F()Z
    .locals 0

    instance-of p0, p0, Lx8;

    return p0
.end method

.method public final G(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    :cond_0
    invoke-virtual {p0}, Luu;->z()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Luu;->Q(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Llq0;->c:Lio;

    if-ne v0, v1, :cond_3

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Job "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " is already complete or completing, but is being completed with "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    instance-of v1, p1, Lxc;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast p1, Lxc;

    goto :goto_0

    :cond_1
    move-object p1, v2

    :goto_0
    if-eqz p1, :cond_2

    iget-object v2, p1, Lxc;->a:Ljava/lang/Throwable;

    :cond_2
    invoke-direct {v0, p0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_3
    sget-object v1, Llq0;->e:Lio;

    if-eq v0, v1, :cond_0

    return-object v0
.end method

.method public H()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final J(Lz10;Ljava/lang/Throwable;)V
    .locals 5

    new-instance v0, Lmw;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lmw;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Lux;->d(Lux;I)Z

    invoke-virtual {p1}, Lux;->g()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lux;

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    instance-of v2, v0, Lqu;

    if-eqz v2, :cond_1

    move-object v2, v0

    check-cast v2, Lqu;

    invoke-virtual {v2}, Lqu;->l()Z

    move-result v2

    if-eqz v2, :cond_1

    :try_start_0
    move-object v2, v0

    check-cast v2, Lqu;

    invoke-virtual {v2, p2}, Lqu;->m(Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    if-eqz v1, :cond_0

    invoke-static {v1, v2}, Llq0;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    new-instance v1, Lyc;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Exception in completion handler "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    invoke-virtual {v0}, Lux;->h()Lux;

    move-result-object v0

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {p0, v1}, Luu;->B(Lyc;)V

    :cond_3
    invoke-virtual {p0, p2}, Luu;->n(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public K(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public L()V
    .locals 0

    return-void
.end method

.method public final M(Lml;)V
    .locals 8

    new-instance v0, Lz10;

    invoke-direct {v0}, Lux;-><init>()V

    iget-boolean v1, p1, Lml;->c:Z

    if-eqz v1, :cond_0

    move-object v7, v0

    goto :goto_0

    :cond_0
    new-instance v1, Ltt;

    invoke-direct {v1, v0}, Ltt;-><init>(Lz10;)V

    move-object v7, v1

    :goto_0
    sget-object v2, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v4, Luu;->d:J

    move-object v3, p0

    move-object v6, p1

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2, v3, v4, v5}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v6, :cond_2

    :goto_1
    return-void

    :cond_2
    move-object p0, v3

    move-object p1, v6

    goto :goto_0
.end method

.method public final N(Lqu;)V
    .locals 14

    new-instance v5, Lz10;

    invoke-direct {v5}, Lux;-><init>()V

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Lux;->d:J

    invoke-virtual {v0, v5, v1, v2, p1}, Lsun/misc/Unsafe;->putObjectVolatile(Ljava/lang/Object;JLjava/lang/Object;)V

    sget-wide v6, Lux;->c:J

    invoke-virtual {v0, v5, v6, v7, p1}, Lsun/misc/Unsafe;->putObjectVolatile(Ljava/lang/Object;JLjava/lang/Object;)V

    :goto_0
    invoke-virtual {p1}, Lux;->g()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_0

    move-object v1, p1

    goto :goto_2

    :cond_0
    :goto_1
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Lux;->c:J

    move-object v4, p1

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v5, v1}, Lux;->f(Lux;)V

    :goto_2
    invoke-virtual {v1}, Lux;->h()Lux;

    move-result-object v13

    :goto_3
    sget-object v8, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v10, Luu;->d:J

    move-object v9, p0

    move-object v12, v1

    invoke-virtual/range {v8 .. v13}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_4

    :cond_1
    invoke-virtual {v8, v9, v10, v11}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v1, :cond_2

    :goto_4
    return-void

    :cond_2
    move-object p0, v9

    goto :goto_3

    :cond_3
    move-object v9, p0

    invoke-virtual {v0, v1, v6, v7}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    move-object p1, v1

    if-eq p0, v1, :cond_4

    move-object p0, v9

    goto :goto_0

    :cond_4
    move-object p0, v9

    goto :goto_1
.end method

.method public final O(Ljava/lang/Object;)I
    .locals 9

    instance-of v0, p1, Lml;

    sget-wide v6, Luu;->d:J

    const/4 v8, 0x1

    if-eqz v0, :cond_3

    move-object v0, p1

    check-cast v0, Lml;

    iget-boolean v0, v0, Lml;->c:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v5, Llq0;->i:Lml;

    :cond_1
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Luu;->d:J

    move-object v1, p0

    move-object v4, p1

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Luu;->L()V

    return v8

    :cond_2
    invoke-virtual {v0, p0, v6, v7}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_1

    goto :goto_0

    :cond_3
    instance-of v0, p1, Ltt;

    if-eqz v0, :cond_6

    move-object v0, p1

    check-cast v0, Ltt;

    iget-object v5, v0, Ltt;->c:Lz10;

    :cond_4
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Luu;->d:J

    move-object v1, p0

    move-object v4, p1

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {p0}, Luu;->L()V

    return v8

    :cond_5
    invoke-virtual {v0, p0, v6, v7}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_4

    :goto_0
    const/4 v0, -0x1

    return v0

    :cond_6
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method public final Q(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    instance-of v0, p1, Lut;

    if-nez v0, :cond_0

    sget-object p0, Llq0;->c:Lio;

    return-object p0

    :cond_0
    instance-of v0, p1, Lml;

    if-nez v0, :cond_2

    instance-of v0, p1, Lqu;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move-object v2, p0

    goto :goto_2

    :cond_2
    :goto_0
    instance-of v0, p1, Ljb;

    if-nez v0, :cond_1

    instance-of v0, p2, Lxc;

    if-nez v0, :cond_1

    move-object v5, p1

    check-cast v5, Lut;

    instance-of p1, p2, Lut;

    if-eqz p1, :cond_3

    new-instance p1, Lvt;

    move-object v0, p2

    check-cast v0, Lut;

    invoke-direct {p1, v0}, Lvt;-><init>(Lut;)V

    move-object v6, p1

    goto :goto_1

    :cond_3
    move-object v6, p2

    :goto_1
    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v3, Luu;->d:J

    move-object v2, p0

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {v2, p2}, Luu;->K(Ljava/lang/Object;)V

    invoke-virtual {v2, v5, p2}, Luu;->r(Lut;Ljava/lang/Object;)V

    return-object p2

    :cond_4
    invoke-virtual {v1, v2, v3, v4}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v5, :cond_5

    sget-object p0, Llq0;->e:Lio;

    return-object p0

    :cond_5
    move-object p0, v2

    goto :goto_1

    :goto_2
    move-object v11, p1

    check-cast v11, Lut;

    invoke-virtual {v2, v11}, Luu;->y(Lut;)Lz10;

    move-result-object p0

    if-nez p0, :cond_6

    sget-object p0, Llq0;->e:Lio;

    return-object p0

    :cond_6
    instance-of p1, v11, Ltu;

    const/4 v0, 0x0

    if-eqz p1, :cond_7

    move-object p1, v11

    check-cast p1, Ltu;

    goto :goto_3

    :cond_7
    move-object p1, v0

    :goto_3
    if-nez p1, :cond_8

    new-instance p1, Ltu;

    invoke-direct {p1, p0, v0}, Ltu;-><init>(Lz10;Ljava/lang/Throwable;)V

    :cond_8
    move-object v12, p1

    monitor-enter v12

    :try_start_0
    invoke-virtual {v12}, Ltu;->e()Z

    move-result p1

    if-eqz p1, :cond_9

    sget-object p0, Llq0;->c:Lio;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v12

    return-object p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto/16 :goto_6

    :cond_9
    :try_start_1
    sget-object p1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v3, Ltu;->f:J

    const/4 v1, 0x1

    invoke-virtual {p1, v12, v3, v4, v1}, Lsun/misc/Unsafe;->putIntVolatile(Ljava/lang/Object;JI)V

    if-eq v12, v11, :cond_c

    :cond_a
    sget-object v7, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v9, Luu;->d:J

    move-object v8, v2

    invoke-virtual/range {v7 .. v12}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    move-object v2, v8

    if-eqz p1, :cond_b

    goto :goto_4

    :cond_b
    invoke-virtual {v7, v2, v9, v10}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-eq p1, v11, :cond_a

    sget-object p0, Llq0;->e:Lio;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v12

    return-object p0

    :cond_c
    :goto_4
    :try_start_2
    invoke-virtual {v12}, Ltu;->d()Z

    move-result p1

    instance-of v1, p2, Lxc;

    if-eqz v1, :cond_d

    move-object v1, p2

    check-cast v1, Lxc;

    goto :goto_5

    :cond_d
    move-object v1, v0

    :goto_5
    if-eqz v1, :cond_e

    iget-object v1, v1, Lxc;->a:Ljava/lang/Throwable;

    invoke-virtual {v12, v1}, Ltu;->a(Ljava/lang/Throwable;)V

    :cond_e
    invoke-virtual {v12}, Ltu;->b()Ljava/lang/Throwable;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez p1, :cond_f

    move-object v0, v1

    :cond_f
    monitor-exit v12

    if-eqz v0, :cond_10

    invoke-virtual {v2, p0, v0}, Luu;->J(Lz10;Ljava/lang/Throwable;)V

    :cond_10
    invoke-static {p0}, Luu;->I(Lux;)Ljb;

    move-result-object p1

    if-eqz p1, :cond_11

    invoke-virtual {v2, v12, p1, p2}, Luu;->R(Ltu;Ljb;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    sget-object p0, Llq0;->d:Lio;

    return-object p0

    :cond_11
    new-instance p1, Lmw;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Lmw;-><init>(I)V

    invoke-virtual {p0, p1, v0}, Lux;->d(Lux;I)Z

    invoke-static {p0}, Luu;->I(Lux;)Ljb;

    move-result-object p0

    if-eqz p0, :cond_12

    invoke-virtual {v2, v12, p0, p2}, Luu;->R(Ltu;Ljb;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12

    sget-object p0, Llq0;->d:Lio;

    return-object p0

    :cond_12
    invoke-virtual {v2, v12, p2}, Luu;->t(Ltu;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :goto_6
    monitor-exit v12

    throw p0
.end method

.method public final R(Ltu;Ljb;Ljava/lang/Object;)Z
    .locals 3

    :cond_0
    iget-object v0, p2, Ljb;->i:Luu;

    new-instance v1, Lsu;

    invoke-direct {v1, p0, p1, p2, p3}, Lsu;-><init>(Luu;Ltu;Ljb;Ljava/lang/Object;)V

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Llq0;->x(Luu;ZLqu;)Lej;

    move-result-object v0

    sget-object v1, La20;->c:La20;

    if-eq v0, v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    invoke-static {p2}, Luu;->I(Lux;)Ljb;

    move-result-object p2

    if-nez p2, :cond_0

    return v2
.end method

.method public b(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public final f(Ljava/lang/Object;Lwr;)Ljava/lang/Object;
    .locals 0

    invoke-interface {p2, p1, p0}, Lwr;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public g(Ljava/lang/Object;)V
    .locals 0

    invoke-virtual {p0, p1}, Luu;->b(Ljava/lang/Object;)V

    return-void
.end method

.method public final getKey()Lcg;
    .locals 0

    sget-object p0, Lk3;->j:Lk3;

    return-object p0
.end method

.method public final h(Ldg;)Ldg;
    .locals 0

    invoke-static {p0, p1}, Lv90;->J(Lbg;Ldg;)Ldg;

    move-result-object p0

    return-object p0
.end method

.method public final k(Lcg;)Lbg;
    .locals 0

    invoke-static {p0, p1}, Lv90;->p(Lbg;Lcg;)Lbg;

    move-result-object p0

    return-object p0
.end method

.method public final m(Ljava/lang/Object;)Z
    .locals 12

    sget-object v0, Llq0;->c:Lio;

    invoke-virtual {p0}, Luu;->x()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_3

    :cond_0
    invoke-virtual {p0}, Luu;->z()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lut;

    if-eqz v1, :cond_2

    instance-of v1, v0, Ltu;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Ltu;

    invoke-virtual {v1}, Ltu;->e()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v1, Lxc;

    invoke-virtual {p0, p1}, Luu;->s(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v4

    invoke-direct {v1, v2, v4}, Lxc;-><init>(ZLjava/lang/Throwable;)V

    invoke-virtual {p0, v0, v1}, Luu;->Q(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Llq0;->e:Lio;

    if-eq v0, v1, :cond_0

    goto :goto_1

    :cond_2
    :goto_0
    sget-object v0, Llq0;->c:Lio;

    :goto_1
    sget-object v1, Llq0;->d:Lio;

    if-ne v0, v1, :cond_3

    goto/16 :goto_9

    :cond_3
    sget-object v1, Llq0;->c:Lio;

    if-ne v0, v1, :cond_11

    const/4 v0, 0x0

    move-object v1, v0

    :goto_2
    invoke-virtual {p0}, Luu;->z()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Ltu;

    if-eqz v5, :cond_8

    monitor-enter v4

    :try_start_0
    move-object v5, v4

    check-cast v5, Ltu;

    sget-object v6, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v7, Ltu;->d:J

    invoke-virtual {v6, v5, v7, v8}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    sget-object v6, Llq0;->g:Lio;

    if-ne v5, v6, :cond_4

    sget-object p1, Llq0;->f:Lio;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v4

    :goto_3
    move-object v6, p0

    move-object v0, p1

    goto/16 :goto_8

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_4

    :cond_4
    :try_start_1
    move-object v5, v4

    check-cast v5, Ltu;

    invoke-virtual {v5}, Ltu;->d()Z

    move-result v5

    if-nez v1, :cond_5

    invoke-virtual {p0, p1}, Luu;->s(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    :cond_5
    move-object p1, v4

    check-cast p1, Ltu;

    invoke-virtual {p1, v1}, Ltu;->a(Ljava/lang/Throwable;)V

    move-object p1, v4

    check-cast p1, Ltu;

    invoke-virtual {p1}, Ltu;->b()Ljava/lang/Throwable;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v5, :cond_6

    move-object v0, p1

    :cond_6
    monitor-exit v4

    if-eqz v0, :cond_7

    check-cast v4, Ltu;

    iget-object p1, v4, Ltu;->c:Lz10;

    invoke-virtual {p0, p1, v0}, Luu;->J(Lz10;Ljava/lang/Throwable;)V

    :cond_7
    sget-object p1, Llq0;->c:Lio;

    goto :goto_3

    :goto_4
    monitor-exit v4

    throw p0

    :cond_8
    instance-of v5, v4, Lut;

    if-eqz v5, :cond_10

    if-nez v1, :cond_9

    invoke-virtual {p0, p1}, Luu;->s(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    :cond_9
    move-object v9, v4

    check-cast v9, Lut;

    invoke-interface {v9}, Lut;->isActive()Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-virtual {p0, v9}, Luu;->y(Lut;)Lz10;

    move-result-object v11

    if-nez v11, :cond_a

    move-object v6, p0

    goto :goto_7

    :cond_a
    new-instance v10, Ltu;

    invoke-direct {v10, v11, v1}, Ltu;-><init>(Lz10;Ljava/lang/Throwable;)V

    :goto_5
    sget-object v5, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v7, Luu;->d:J

    move-object v6, p0

    invoke-virtual/range {v5 .. v10}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    invoke-virtual {v6, v11, v1}, Luu;->J(Lz10;Ljava/lang/Throwable;)V

    sget-object p0, Llq0;->c:Lio;

    :goto_6
    move-object v0, p0

    goto :goto_8

    :cond_b
    invoke-virtual {v5, v6, v7, v8}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v9, :cond_c

    goto :goto_7

    :cond_c
    move-object p0, v6

    goto :goto_5

    :cond_d
    move-object v6, p0

    new-instance p0, Lxc;

    invoke-direct {p0, v2, v1}, Lxc;-><init>(ZLjava/lang/Throwable;)V

    invoke-virtual {v6, v4, p0}, Luu;->Q(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    sget-object v5, Llq0;->c:Lio;

    if-eq p0, v5, :cond_f

    sget-object v4, Llq0;->e:Lio;

    if-eq p0, v4, :cond_e

    goto :goto_6

    :cond_e
    :goto_7
    move-object p0, v6

    goto/16 :goto_2

    :cond_f
    const-string p0, "Cannot happen in "

    invoke-static {v4, p0}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    return v2

    :cond_10
    move-object v6, p0

    sget-object p0, Llq0;->f:Lio;

    goto :goto_6

    :cond_11
    move-object v6, p0

    :goto_8
    sget-object p0, Llq0;->c:Lio;

    if-ne v0, p0, :cond_12

    goto :goto_9

    :cond_12
    sget-object p0, Llq0;->d:Lio;

    if-ne v0, p0, :cond_13

    :goto_9
    return v3

    :cond_13
    sget-object p0, Llq0;->f:Lio;

    if-ne v0, p0, :cond_14

    return v2

    :cond_14
    invoke-virtual {v6, v0}, Luu;->b(Ljava/lang/Object;)V

    return v3
.end method

.method public final n(Ljava/lang/Throwable;)Z
    .locals 4

    invoke-virtual {p0}, Luu;->F()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Luu;->c:J

    invoke-virtual {v1, p0, v2, v3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lib;

    if-eqz p0, :cond_4

    sget-object v1, La20;->c:La20;

    if-ne p0, v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {p0, p1}, Lib;->b(Ljava/lang/Throwable;)Z

    move-result p0

    if-nez p0, :cond_3

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return p0

    :cond_3
    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_1
    return v0
.end method

.method public final o(Lcg;)Ldg;
    .locals 0

    invoke-static {p0, p1}, Lv90;->E(Lbg;Lcg;)Ldg;

    move-result-object p0

    return-object p0
.end method

.method public p()Ljava/lang/String;
    .locals 0

    const-string p0, "Job was cancelled"

    return-object p0
.end method

.method public q(Ljava/lang/Throwable;)Z
    .locals 1

    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Luu;->m(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Luu;->w()Z

    move-result p0

    if-eqz p0, :cond_1

    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public final r(Lut;Ljava/lang/Object;)V
    .locals 6

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Luu;->c:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lib;

    if-eqz v3, :cond_0

    invoke-interface {v3}, Lej;->a()V

    sget-object v3, La20;->c:La20;

    invoke-virtual {v0, p0, v1, v2, v3}, Lsun/misc/Unsafe;->putObjectVolatile(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_0
    instance-of v0, p2, Lxc;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    check-cast p2, Lxc;

    goto :goto_0

    :cond_1
    move-object p2, v1

    :goto_0
    if-eqz p2, :cond_2

    iget-object p2, p2, Lxc;->a:Ljava/lang/Throwable;

    goto :goto_1

    :cond_2
    move-object p2, v1

    :goto_1
    instance-of v0, p1, Lqu;

    const-string v2, " for "

    const-string v3, "Exception in completion handler "

    if-eqz v0, :cond_3

    :try_start_0
    move-object v0, p1

    check-cast v0, Lqu;

    invoke-virtual {v0, p2}, Lqu;->m(Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p2

    new-instance v0, Lyc;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v0}, Luu;->B(Lyc;)V

    goto :goto_4

    :cond_3
    invoke-interface {p1}, Lut;->c()Lz10;

    move-result-object p1

    if-eqz p1, :cond_7

    new-instance v0, Lmw;

    const/4 v4, 0x1

    invoke-direct {v0, v4}, Lmw;-><init>(I)V

    invoke-virtual {p1, v0, v4}, Lux;->d(Lux;I)Z

    invoke-virtual {p1}, Lux;->g()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lux;

    :goto_2
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    instance-of v4, v0, Lqu;

    if-eqz v4, :cond_5

    :try_start_1
    move-object v4, v0

    check-cast v4, Lqu;

    invoke-virtual {v4, p2}, Lqu;->m(Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v4

    if-eqz v1, :cond_4

    invoke-static {v1, v4}, Llq0;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_4
    new-instance v1, Lyc;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    invoke-virtual {v0}, Lux;->h()Lux;

    move-result-object v0

    goto :goto_2

    :cond_6
    if-eqz v1, :cond_7

    invoke-virtual {p0, v1}, Luu;->B(Lyc;)V

    :cond_7
    :goto_4
    return-void
.end method

.method public final s(Ljava/lang/Object;)Ljava/lang/Throwable;
    .locals 3

    instance-of p0, p1, Ljava/lang/Throwable;

    if-eqz p0, :cond_0

    check-cast p1, Ljava/lang/Throwable;

    return-object p1

    :cond_0
    check-cast p1, Luu;

    invoke-virtual {p1}, Luu;->z()Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ltu;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Ltu;

    invoke-virtual {v0}, Ltu;->b()Ljava/lang/Throwable;

    move-result-object v0

    goto :goto_0

    :cond_1
    instance-of v0, p0, Lxc;

    if-eqz v0, :cond_2

    move-object v0, p0

    check-cast v0, Lxc;

    iget-object v0, v0, Lxc;->a:Ljava/lang/Throwable;

    goto :goto_0

    :cond_2
    instance-of v0, p0, Lut;

    if-nez v0, :cond_5

    move-object v0, v1

    :goto_0
    instance-of v2, v0, Ljava/util/concurrent/CancellationException;

    if-eqz v2, :cond_3

    move-object v1, v0

    check-cast v1, Ljava/util/concurrent/CancellationException;

    :cond_3
    if-nez v1, :cond_4

    new-instance v1, Lou;

    invoke-static {p0}, Luu;->P(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "Parent job is "

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0, p1}, Lou;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Luu;)V

    :cond_4
    return-object v1

    :cond_5
    const-string p1, "Cannot be cancelling child in this state: "

    invoke-static {p0, p1}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1
.end method

.method public final t(Ltu;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    instance-of v0, p2, Lxc;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lxc;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    iget-object v1, v0, Lxc;->a:Ljava/lang/Throwable;

    :cond_1
    monitor-enter p1

    :try_start_0
    invoke-virtual {p1}, Ltu;->d()Z

    invoke-virtual {p1, v1}, Ltu;->f(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Luu;->v(Ltu;Ljava/util/ArrayList;)Ljava/lang/Throwable;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    :try_start_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-gt v4, v5, :cond_2

    goto :goto_2

    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Ljava/util/IdentityHashMap;

    invoke-direct {v5, v4}, Ljava/util/IdentityHashMap;-><init>(I)V

    invoke-static {v5}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v6, v3

    :cond_3
    :goto_1
    if-ge v6, v5, :cond_4

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Ljava/lang/Throwable;

    if-eq v7, v2, :cond_3

    if-eq v7, v2, :cond_3

    instance-of v8, v7, Ljava/util/concurrent/CancellationException;

    if-nez v8, :cond_3

    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-static {v2, v7}, Llq0;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p0, v0

    move-object v6, p1

    goto :goto_6

    :cond_4
    :goto_2
    monitor-exit p1

    if-nez v2, :cond_5

    goto :goto_3

    :cond_5
    if-ne v2, v1, :cond_6

    goto :goto_3

    :cond_6
    new-instance p2, Lxc;

    invoke-direct {p2, v3, v2}, Lxc;-><init>(ZLjava/lang/Throwable;)V

    :goto_3
    if-eqz v2, :cond_8

    invoke-virtual {p0, v2}, Luu;->n(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {p0, v2}, Luu;->A(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_8

    :cond_7
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object v2, p2

    check-cast v2, Lxc;

    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v3, Lxc;->b:J

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->compareAndSwapInt(Ljava/lang/Object;JII)Z

    :cond_8
    invoke-virtual {p0, p2}, Luu;->K(Ljava/lang/Object;)V

    instance-of v0, p2, Lut;

    if-eqz v0, :cond_9

    new-instance v0, Lvt;

    move-object v1, p2

    check-cast v1, Lut;

    invoke-direct {v0, v1}, Lvt;-><init>(Lut;)V

    move-object v7, v0

    goto :goto_4

    :cond_9
    move-object v7, p2

    :goto_4
    sget-object v2, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v4, Luu;->d:J

    move-object v3, p0

    move-object v6, p1

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    goto :goto_5

    :cond_a
    invoke-virtual {v2, v3, v4, v5}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v6, :cond_b

    :goto_5
    invoke-virtual {v3, v6, p2}, Luu;->r(Lut;Ljava/lang/Object;)V

    return-object p2

    :cond_b
    move-object p0, v3

    move-object p1, v6

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v6, p1

    move-object p0, v0

    :goto_6
    monitor-exit v6

    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Luu;->H()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x7b

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Luu;->z()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Luu;->P(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x7d

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lch;->r(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final u()Ljava/util/concurrent/CancellationException;
    .locals 4

    invoke-virtual {p0}, Luu;->z()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ltu;

    const-string v2, "Job is still new or active: "

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    check-cast v0, Ltu;

    invoke-virtual {v0}, Ltu;->b()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, " is cancelling"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    instance-of v2, v0, Ljava/util/concurrent/CancellationException;

    if-eqz v2, :cond_0

    move-object v3, v0

    check-cast v3, Ljava/util/concurrent/CancellationException;

    :cond_0
    if-nez v3, :cond_1

    new-instance v2, Lou;

    invoke-direct {v2, v1, v0, p0}, Lou;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Luu;)V

    return-object v2

    :cond_1
    return-object v3

    :cond_2
    invoke-static {p0, v2}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v3

    :cond_3
    instance-of v1, v0, Lut;

    if-nez v1, :cond_7

    instance-of v1, v0, Lxc;

    if-eqz v1, :cond_6

    check-cast v0, Lxc;

    iget-object v0, v0, Lxc;->a:Ljava/lang/Throwable;

    instance-of v1, v0, Ljava/util/concurrent/CancellationException;

    if-eqz v1, :cond_4

    move-object v3, v0

    check-cast v3, Ljava/util/concurrent/CancellationException;

    :cond_4
    if-nez v3, :cond_5

    new-instance v1, Lou;

    invoke-virtual {p0}, Luu;->p()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0, p0}, Lou;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Luu;)V

    return-object v1

    :cond_5
    return-object v3

    :cond_6
    new-instance v0, Lou;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, " has completed normally"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v3, p0}, Lou;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Luu;)V

    return-object v0

    :cond_7
    invoke-static {p0, v2}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v3
.end method

.method public final v(Ltu;Ljava/util/ArrayList;)Ljava/lang/Throwable;
    .locals 4

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ltu;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Lou;

    invoke-virtual {p0}, Luu;->p()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, v1, p0}, Lou;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Luu;)V

    return-object p1

    :cond_0
    return-object v1

    :cond_1
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 p1, 0x0

    move v0, p1

    :cond_2
    if-ge v0, p0, :cond_3

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    move-object v3, v2

    check-cast v3, Ljava/lang/Throwable;

    instance-of v3, v3, Ljava/util/concurrent/CancellationException;

    if-nez v3, :cond_2

    goto :goto_0

    :cond_3
    move-object v2, v1

    :goto_0
    check-cast v2, Ljava/lang/Throwable;

    if-eqz v2, :cond_4

    return-object v2

    :cond_4
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Throwable;

    instance-of v0, p0, Lwh0;

    if-eqz v0, :cond_7

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    :cond_5
    if-ge p1, v0, :cond_6

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 p1, p1, 0x1

    move-object v3, v2

    check-cast v3, Ljava/lang/Throwable;

    if-eq v3, p0, :cond_5

    instance-of v3, v3, Lwh0;

    if-eqz v3, :cond_5

    move-object v1, v2

    :cond_6
    check-cast v1, Ljava/lang/Throwable;

    if-eqz v1, :cond_7

    return-object v1

    :cond_7
    return-object p0
.end method

.method public w()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public x()Z
    .locals 0

    instance-of p0, p0, Luc;

    return p0
.end method

.method public final y(Lut;)Lz10;
    .locals 2

    invoke-interface {p1}, Lut;->c()Lz10;

    move-result-object v0

    if-nez v0, :cond_2

    instance-of v0, p1, Lml;

    if-eqz v0, :cond_0

    new-instance p0, Lz10;

    invoke-direct {p0}, Lux;-><init>()V

    return-object p0

    :cond_0
    instance-of v0, p1, Lqu;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    check-cast p1, Lqu;

    invoke-virtual {p0, p1}, Luu;->N(Lqu;)V

    return-object v1

    :cond_1
    const-string p0, "State should have list: "

    invoke-static {p1, p0}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1

    :cond_2
    return-object v0
.end method

.method public final z()Ljava/lang/Object;
    .locals 3

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Luu;->d:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
