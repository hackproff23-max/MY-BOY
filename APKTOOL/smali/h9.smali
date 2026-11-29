.class public final Lh9;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lfo0;


# instance fields
.field public c:Ljava/lang/Object;

.field public d:Ly9;

.field public final synthetic f:Lrd;


# direct methods
.method public constructor <init>(Lrd;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh9;->f:Lrd;

    sget-object p1, Lk9;->p:Lio;

    iput-object p1, p0, Lh9;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Lfc0;I)V
    .locals 0

    iget-object p0, p0, Lh9;->d:Ly9;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2}, Ly9;->a(Lfc0;I)V

    :cond_0
    return-void
.end method

.method public final b(Lto0;)Ljava/lang/Object;
    .locals 12

    iget-object v0, p0, Lh9;->c:Ljava/lang/Object;

    sget-object v1, Lk9;->p:Lio;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    sget-object v1, Lk9;->l:Lio;

    if-eq v0, v1, :cond_0

    goto/16 :goto_9

    :cond_0
    sget-object v0, Li9;->f:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    iget-object v3, p0, Lh9;->f:Lrd;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldb;

    :goto_0
    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v4, Li9;->n:J

    invoke-virtual {v1, v3, v4, v5}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5, v2}, Li9;->m(JZ)Z

    move-result v4

    if-eqz v4, :cond_2

    sget-object p1, Lk9;->l:Lio;

    iput-object p1, p0, Lh9;->c:Ljava/lang/Object;

    sget-wide p0, Li9;->g:J

    invoke-virtual {v1, v3, p0, p1}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Throwable;

    if-nez p0, :cond_1

    const/4 v2, 0x0

    goto/16 :goto_9

    :cond_1
    sget p1, Lne0;->a:I

    throw p0

    :cond_2
    sget-object v1, Li9;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v6

    sget v1, Lk9;->b:I

    int-to-long v4, v1

    div-long v8, v6, v4

    rem-long v4, v6, v4

    long-to-int v5, v4

    iget-wide v10, v0, Lfc0;->d:J

    cmp-long v1, v10, v8

    if-eqz v1, :cond_4

    invoke-virtual {v3, v8, v9, v0}, Li9;->e(JLdb;)Ldb;

    move-result-object v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    move-object v4, v1

    goto :goto_1

    :cond_4
    move-object v4, v0

    :goto_1
    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Li9;->v(Ldb;IJLh9;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lk9;->m:Lio;

    const/4 v9, 0x0

    if-eq v0, v1, :cond_13

    sget-object v10, Lk9;->o:Lio;

    if-ne v0, v10, :cond_6

    invoke-virtual {v3}, Li9;->j()J

    move-result-wide v0

    cmp-long v0, v6, v0

    if-gez v0, :cond_5

    invoke-virtual {v4}, Lpd;->a()V

    :cond_5
    move-object v0, v4

    goto :goto_0

    :cond_6
    sget-object v8, Lk9;->n:Lio;

    if-ne v0, v8, :cond_12

    invoke-static {p1}, Lv90;->A(Lqf;)Lqf;

    move-result-object p1

    invoke-static {p1}, Lv90;->u(Lqf;)Ly9;

    move-result-object p1

    :try_start_0
    iput-object p1, p0, Lh9;->d:Ly9;

    move-object v8, p0

    invoke-virtual/range {v3 .. v8}, Li9;->v(Ldb;IJLh9;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_7

    invoke-virtual {v8, v4, v5}, Lh9;->a(Lfc0;I)V

    goto/16 :goto_7

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto/16 :goto_8

    :cond_7
    if-ne p0, v10, :cond_11

    invoke-virtual {v3}, Li9;->j()J

    move-result-wide v0

    cmp-long p0, v6, v0

    if-gez p0, :cond_8

    invoke-virtual {v4}, Lpd;->a()V

    :cond_8
    sget-object p0, Li9;->f:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldb;

    :goto_2
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v4, Li9;->n:J

    invoke-virtual {v0, v3, v4, v5}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5, v2}, Li9;->m(JZ)Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object p0, v8, Lh9;->d:Ly9;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v9, v8, Lh9;->d:Ly9;

    sget-object v1, Lk9;->l:Lio;

    iput-object v1, v8, Lh9;->c:Ljava/lang/Object;

    sget-wide v1, Li9;->g:J

    invoke-virtual {v0, v3, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    if-nez v0, :cond_9

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Ly9;->e(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_9
    new-instance v1, Lx80;

    invoke-direct {v1, v0}, Lx80;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Ly9;->e(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_a
    sget-object v0, Li9;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v6

    sget v0, Lk9;->b:I

    int-to-long v0, v0

    div-long v4, v6, v0

    rem-long v0, v6, v0

    long-to-int v0, v0

    iget-wide v10, p0, Lfc0;->d:J

    cmp-long v1, v10, v4

    if-eqz v1, :cond_c

    invoke-virtual {v3, v4, v5, p0}, Li9;->e(JLdb;)Ldb;

    move-result-object v1

    if-nez v1, :cond_b

    goto :goto_2

    :cond_b
    move-object v4, v1

    :goto_3
    move v5, v0

    goto :goto_4

    :cond_c
    move-object v4, p0

    goto :goto_3

    :goto_4
    invoke-virtual/range {v3 .. v8}, Li9;->v(Ldb;IJLh9;)Ljava/lang/Object;

    move-result-object p0

    move-object v1, v4

    sget-object v0, Lk9;->m:Lio;

    if-ne p0, v0, :cond_d

    invoke-virtual {v8, v1, v5}, Lh9;->a(Lfc0;I)V

    goto :goto_7

    :cond_d
    sget-object v0, Lk9;->o:Lio;

    if-ne p0, v0, :cond_f

    invoke-virtual {v3}, Li9;->j()J

    move-result-wide v4

    cmp-long p0, v6, v4

    if-gez p0, :cond_e

    invoke-virtual {v1}, Lpd;->a()V

    :cond_e
    move-object p0, v1

    goto :goto_2

    :cond_f
    sget-object v0, Lk9;->n:Lio;

    if-eq p0, v0, :cond_10

    invoke-virtual {v1}, Lpd;->a()V

    iput-object p0, v8, Lh9;->c:Ljava/lang/Object;

    iput-object v9, v8, Lh9;->d:Ly9;

    :goto_5
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_6

    :cond_10
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "unexpected"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_11
    invoke-virtual {v4}, Lpd;->a()V

    iput-object p0, v8, Lh9;->c:Ljava/lang/Object;

    iput-object v9, v8, Lh9;->d:Ly9;

    goto :goto_5

    :goto_6
    invoke-virtual {p1, p0, v9}, Ly9;->i(Ljava/lang/Object;Lxr;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_7
    invoke-virtual {p1}, Ly9;->u()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :goto_8
    invoke-virtual {p1}, Ly9;->B()V

    throw p0

    :cond_12
    move-object v8, p0

    invoke-virtual {v4}, Lpd;->a()V

    iput-object v0, v8, Lh9;->c:Ljava/lang/Object;

    :goto_9
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_13
    const-string p0, "unreachable"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-object v9
.end method
