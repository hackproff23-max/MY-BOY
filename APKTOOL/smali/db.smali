.class public final Ldb;
.super Lfc0;
.source "MyBoy"


# instance fields
.field public final g:Li9;

.field public final synthetic h:Ljava/util/concurrent/atomic/AtomicReferenceArray;


# direct methods
.method public constructor <init>(JLdb;Li9;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p5}, Lfc0;-><init>(JLfc0;I)V

    iput-object p4, p0, Ldb;->g:Li9;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicReferenceArray;

    sget p2, Lk9;->b:I

    mul-int/lit8 p2, p2, 0x2

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;-><init>(I)V

    iput-object p1, p0, Ldb;->h:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    return-void
.end method


# virtual methods
.method public final f()I
    .locals 0

    sget p0, Lk9;->b:I

    return p0
.end method

.method public final g(ILdg;)V
    .locals 4

    sget p2, Lk9;->b:I

    if-lt p1, p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    sub-int/2addr p1, p2

    :cond_1
    mul-int/lit8 p2, p1, 0x2

    iget-object v1, p0, Ldb;->h:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    :cond_2
    :goto_1
    invoke-virtual {p0, p1}, Ldb;->k(I)Ljava/lang/Object;

    move-result-object p2

    instance-of v1, p2, Lfo0;

    iget-object v2, p0, Ldb;->g:Li9;

    const/4 v3, 0x0

    if-nez v1, :cond_9

    instance-of v1, p2, Lgo0;

    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    sget-object v1, Lk9;->j:Lio;

    if-eq p2, v1, :cond_8

    sget-object v1, Lk9;->k:Lio;

    if-ne p2, v1, :cond_4

    goto :goto_2

    :cond_4
    sget-object v1, Lk9;->g:Lio;

    if-eq p2, v1, :cond_2

    sget-object v1, Lk9;->f:Lio;

    if-ne p2, v1, :cond_5

    goto :goto_1

    :cond_5
    sget-object p0, Lk9;->i:Lio;

    if-eq p2, p0, :cond_b

    sget-object p0, Lk9;->d:Lio;

    if-ne p2, p0, :cond_6

    goto :goto_5

    :cond_6
    sget-object p0, Lk9;->l:Lio;

    if-ne p2, p0, :cond_7

    goto :goto_5

    :cond_7
    const-string p0, "unexpected state: "

    invoke-static {p2, p0}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_8
    :goto_2
    invoke-virtual {p0, p1, v3}, Ldb;->m(ILjava/lang/Object;)V

    if-eqz v0, :cond_b

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :cond_9
    :goto_3
    if-eqz v0, :cond_a

    sget-object v1, Lk9;->j:Lio;

    goto :goto_4

    :cond_a
    sget-object v1, Lk9;->k:Lio;

    :goto_4
    invoke-virtual {p0, p1, p2, v1}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {p0, p1, v3}, Ldb;->m(ILjava/lang/Object;)V

    xor-int/lit8 p2, v0, 0x1

    invoke-virtual {p0, p1, p2}, Ldb;->l(IZ)V

    if-eqz v0, :cond_b

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_b
    :goto_5
    return-void
.end method

.method public final j(ILjava/lang/Object;Ljava/lang/Object;)Z
    .locals 3

    mul-int/lit8 p1, p1, 0x2

    const/4 v0, 0x1

    add-int/2addr p1, v0

    :cond_0
    iget-object v1, p0, Ldb;->h:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v1, p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->compareAndSet(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v0

    :cond_1
    invoke-virtual {v1, p1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eq v1, p2, :cond_0

    const/4 p0, 0x0

    return p0
.end method

.method public final k(I)Ljava/lang/Object;
    .locals 0

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    iget-object p0, p0, Ldb;->h:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final l(IZ)V
    .locals 20

    move-object/from16 v0, p0

    if-eqz p2, :cond_7

    iget-object v2, v0, Ldb;->g:Li9;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v1, Lk9;->b:I

    int-to-long v3, v1

    iget-wide v5, v0, Lfc0;->d:J

    mul-long/2addr v5, v3

    move/from16 v1, p1

    int-to-long v3, v1

    add-long/2addr v5, v3

    sget-wide v9, Li9;->j:J

    invoke-virtual {v2}, Li9;->p()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {v2}, Li9;->g()J

    move-result-wide v3

    cmp-long v1, v3, v5

    if-lez v1, :cond_0

    sget v1, Lk9;->c:I

    const/4 v11, 0x0

    move v3, v11

    :goto_0
    const-wide v12, 0x3fffffffffffffffL    # 1.9999999999999998

    if-ge v3, v1, :cond_2

    invoke-virtual {v2}, Li9;->g()J

    move-result-wide v4

    sget-object v6, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v6, v2, v9, v10}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v6

    and-long/2addr v6, v12

    cmp-long v6, v4, v6

    if-nez v6, :cond_1

    invoke-virtual {v2}, Li9;->g()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-nez v4, :cond_1

    goto :goto_3

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v1, v2, v9, v10}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v5

    and-long v3, v5, v12

    const-wide/high16 v14, 0x4000000000000000L    # 2.0

    add-long v7, v14, v3

    sget-wide v3, Li9;->j:J

    invoke-virtual/range {v1 .. v8}, Lsun/misc/Unsafe;->compareAndSwapLong(Ljava/lang/Object;JJJ)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_3
    :goto_1
    invoke-virtual {v2}, Li9;->g()J

    move-result-wide v3

    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v1, v2, v9, v10}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v5

    and-long v7, v5, v12

    and-long v16, v5, v14

    const-wide/16 v18, 0x0

    cmp-long v16, v16, v18

    if-eqz v16, :cond_4

    const/16 v16, 0x1

    goto :goto_2

    :cond_4
    move/from16 v16, v11

    :goto_2
    cmp-long v17, v3, v7

    if-nez v17, :cond_6

    invoke-virtual {v2}, Li9;->g()J

    move-result-wide v17

    cmp-long v3, v3, v17

    if-nez v3, :cond_6

    :cond_5
    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v1, v2, v9, v10}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v5

    and-long v7, v5, v12

    sget-wide v3, Li9;->j:J

    invoke-virtual/range {v1 .. v8}, Lsun/misc/Unsafe;->compareAndSwapLong(Ljava/lang/Object;JJJ)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_3

    :cond_6
    if-nez v16, :cond_3

    add-long/2addr v7, v14

    sget-wide v3, Li9;->j:J

    invoke-virtual/range {v1 .. v8}, Lsun/misc/Unsafe;->compareAndSwapLong(Ljava/lang/Object;JJJ)Z

    goto :goto_1

    :cond_7
    :goto_3
    invoke-virtual {v0}, Lfc0;->h()V

    return-void
.end method

.method public final m(ILjava/lang/Object;)V
    .locals 0

    mul-int/lit8 p1, p1, 0x2

    iget-object p0, p0, Ldb;->h:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->set(ILjava/lang/Object;)V

    return-void
.end method

.method public final n(ILjava/lang/Object;)V
    .locals 0

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    iget-object p0, p0, Ldb;->h:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->set(ILjava/lang/Object;)V

    return-void
.end method
