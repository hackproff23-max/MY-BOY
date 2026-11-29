.class public final Lrd;
.super Li9;
.source "MyBoy"


# instance fields
.field public final o:Lg9;


# direct methods
.method public constructor <init>(ILg9;)V
    .locals 0

    invoke-direct {p0, p1}, Li9;-><init>(I)V

    iput-object p2, p0, Lrd;->o:Lg9;

    sget-object p0, Lg9;->c:Lg9;

    if-eq p2, p0, :cond_1

    const/4 p0, 0x1

    if-lt p1, p0, :cond_0

    return-void

    :cond_0
    const-string p0, "Buffered channel capacity must be at least 1, but "

    const-string p2, " was specified"

    invoke-static {p1, p0, p2}, Lae0;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lbv;->d(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    const-class p0, Li9;

    invoke-static {p0}, La80;->a(Ljava/lang/Class;)Lpb;

    move-result-object p0

    invoke-virtual {p0}, Lpb;->c()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "This implementation does not support suspension for senders, use "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " instead"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final o()Z
    .locals 1

    iget-object p0, p0, Lrd;->o:Lg9;

    sget-object v0, Lg9;->d:Lg9;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final u(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 15

    iget-object v1, p0, Lrd;->o:Lg9;

    sget-object v2, Lg9;->f:Lg9;

    sget-object v8, Lzk0;->a:Lzk0;

    if-ne v1, v2, :cond_1

    invoke-super/range {p0 .. p1}, Li9;->u(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lcb;

    if-eqz v1, :cond_0

    instance-of v1, v0, Lbb;

    if-eqz v1, :cond_d

    :cond_0
    return-object v0

    :cond_1
    sget-object v6, Lk9;->d:Lio;

    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Li9;->m:J

    invoke-virtual {v1, p0, v2, v3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldb;

    :cond_2
    :goto_0
    sget-object v2, Li9;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v2

    const-wide v4, 0xfffffffffffffffL

    and-long/2addr v4, v2

    const/4 v7, 0x0

    invoke-virtual {p0, v2, v3, v7}, Li9;->m(JZ)Z

    move-result v7

    sget v9, Lk9;->b:I

    int-to-long v10, v9

    div-long v2, v4, v10

    rem-long v12, v4, v10

    long-to-int v12, v12

    iget-wide v13, v1, Lfc0;->d:J

    cmp-long v13, v13, v2

    if-eqz v13, :cond_4

    invoke-virtual {p0, v2, v3, v1}, Li9;->f(JLdb;)Ldb;

    move-result-object v2

    if-nez v2, :cond_3

    if-eqz v7, :cond_2

    invoke-virtual {p0}, Li9;->i()Ljava/lang/Throwable;

    move-result-object v0

    new-instance v1, Lbb;

    invoke-direct {v1, v0}, Lbb;-><init>(Ljava/lang/Throwable;)V

    return-object v1

    :cond_3
    move-object v1, v2

    :cond_4
    move-object v0, p0

    move-object/from16 v3, p1

    move v2, v12

    invoke-virtual/range {v0 .. v7}, Li9;->w(Ldb;ILjava/lang/Object;JLjava/lang/Object;Z)I

    move-result v12

    if-eqz v12, :cond_e

    const/4 v3, 0x1

    if-eq v12, v3, :cond_d

    const/4 v3, 0x2

    const/4 v13, 0x0

    if-eq v12, v3, :cond_9

    const/4 v2, 0x3

    if-eq v12, v2, :cond_8

    const/4 v2, 0x4

    if-eq v12, v2, :cond_6

    const/4 v2, 0x5

    if-eq v12, v2, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {v1}, Lpd;->a()V

    goto :goto_0

    :cond_6
    invoke-virtual {p0}, Li9;->h()J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-gez v2, :cond_7

    invoke-virtual {v1}, Lpd;->a()V

    :cond_7
    invoke-virtual {p0}, Li9;->i()Ljava/lang/Throwable;

    move-result-object v0

    new-instance v1, Lbb;

    invoke-direct {v1, v0}, Lbb;-><init>(Ljava/lang/Throwable;)V

    return-object v1

    :cond_8
    const-string v0, "unexpected"

    invoke-static {v0}, Lbv;->s(Ljava/lang/String;)V

    return-object v13

    :cond_9
    if-eqz v7, :cond_a

    invoke-virtual {v1}, Lfc0;->h()V

    invoke-virtual {p0}, Li9;->i()Ljava/lang/Throwable;

    move-result-object v0

    new-instance v1, Lbb;

    invoke-direct {v1, v0}, Lbb;-><init>(Ljava/lang/Throwable;)V

    return-object v1

    :cond_a
    instance-of v3, v6, Lfo0;

    if-eqz v3, :cond_b

    move-object v13, v6

    check-cast v13, Lfo0;

    :cond_b
    if-eqz v13, :cond_c

    add-int v12, v2, v9

    invoke-interface {v13, v1, v12}, Lfo0;->a(Lfc0;I)V

    :cond_c
    iget-wide v3, v1, Lfc0;->d:J

    mul-long/2addr v3, v10

    int-to-long v1, v2

    add-long/2addr v3, v1

    invoke-virtual {p0, v3, v4}, Li9;->c(J)V

    :cond_d
    return-object v8

    :cond_e
    invoke-virtual {v1}, Lpd;->a()V

    return-object v8
.end method
