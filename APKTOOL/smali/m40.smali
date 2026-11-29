.class public final Lm40;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:I

.field public final b:Lgr;

.field public final c:Ljava/util/concurrent/locks/ReentrantLock;

.field public d:I

.field public e:Z

.field public final f:[Lbe;

.field public final g:Ljc0;

.field public final h:Ls7;


# direct methods
.method public constructor <init>(ILgr;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lm40;->a:I

    iput-object p2, p0, Lm40;->b:Lgr;

    new-instance p2, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p2}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object p2, p0, Lm40;->c:Ljava/util/concurrent/locks/ReentrantLock;

    new-array p2, p1, [Lbe;

    iput-object p2, p0, Lm40;->f:[Lbe;

    sget p2, Lkc0;->a:I

    new-instance p2, Ljc0;

    invoke-direct {p2, p1}, Lic0;-><init>(I)V

    iput-object p2, p0, Lm40;->g:Ljc0;

    new-instance p2, Ls7;

    invoke-direct {p2, p1}, Ls7;-><init>(I)V

    iput-object p2, p0, Lm40;->h:Ls7;

    return-void
.end method


# virtual methods
.method public final a(Lrf;)Ljava/lang/Object;
    .locals 7

    iget-object v0, p0, Lm40;->g:Ljc0;

    iget v1, v0, Lic0;->c:I

    iget-object v2, p0, Lm40;->h:Ls7;

    instance-of v3, p1, Lj40;

    if-eqz v3, :cond_0

    move-object v3, p1

    check-cast v3, Lj40;

    iget v4, v3, Lj40;->j:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lj40;->j:I

    goto :goto_0

    :cond_0
    new-instance v3, Lj40;

    invoke-direct {v3, p0, p1}, Lj40;-><init>(Lm40;Lrf;)V

    :goto_0
    iget-object p1, v3, Lj40;->g:Ljava/lang/Object;

    iget v4, v3, Lj40;->j:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_2

    if-ne v4, v6, :cond_1

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_4

    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-object v5

    :cond_2
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iput v6, v3, Lj40;->j:I

    :cond_3
    sget-object p1, Lic0;->i:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->getAndDecrement(Ljava/lang/Object;)I

    move-result p1

    if-gt p1, v1, :cond_3

    sget-object v4, Lzk0;->a:Lzk0;

    sget-object v6, Lng;->c:Lng;

    if-lez p1, :cond_4

    goto :goto_3

    :cond_4
    invoke-static {v3}, Lv90;->A(Lqf;)Lqf;

    move-result-object p1

    invoke-static {p1}, Lv90;->u(Lqf;)Ly9;

    move-result-object p1

    :try_start_0
    invoke-virtual {v0, p1}, Lic0;->a(Lfo0;)Z

    move-result v3

    if-nez v3, :cond_7

    :cond_5
    sget-object v3, Lic0;->i:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->getAndDecrement(Ljava/lang/Object;)I

    move-result v3

    if-gt v3, v1, :cond_5

    if-lez v3, :cond_6

    iget-object v1, v0, Lic0;->d:Lx9;

    invoke-virtual {p1, v4, v1}, Ly9;->i(Ljava/lang/Object;Lxr;)V

    goto :goto_1

    :cond_6
    invoke-virtual {v0, p1}, Lic0;->a(Lfo0;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v3, :cond_5

    :cond_7
    :goto_1
    invoke-virtual {p1}, Ly9;->u()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v6, :cond_8

    goto :goto_2

    :cond_8
    move-object p1, v4

    :goto_2
    if-ne p1, v6, :cond_9

    move-object v4, p1

    :cond_9
    :goto_3
    if-ne v4, v6, :cond_a

    return-object v6

    :cond_a
    :goto_4
    :try_start_1
    iget-object p1, p0, Lm40;->c:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-boolean v1, p0, Lm40;->e:Z

    if-nez v1, :cond_d

    invoke-virtual {v2}, Ls7;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    iget v1, p0, Lm40;->d:I

    iget v3, p0, Lm40;->a:I

    if-lt v1, v3, :cond_b

    goto :goto_5

    :cond_b
    new-instance v1, Lbe;

    iget-object v3, p0, Lm40;->b:Lgr;

    invoke-interface {v3}, Lgr;->a()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lia0;

    invoke-direct {v1, v3}, Lbe;-><init>(Lia0;)V

    iget-object v3, p0, Lm40;->f:[Lbe;

    iget v4, p0, Lm40;->d:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lm40;->d:I

    aput-object v1, v3, v4

    invoke-virtual {v2, v1}, Ls7;->addLast(Ljava/lang/Object;)V

    :cond_c
    :goto_5
    invoke-virtual {v2}, Ls7;->removeLast()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lbe;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_7

    :catchall_1
    move-exception p0

    goto :goto_6

    :cond_d
    :try_start_4
    const-string p0, "Connection pool is closed"

    const/16 v1, 0x15

    invoke-static {v1, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_6
    :try_start_5
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :goto_7
    invoke-virtual {v0}, Lic0;->b()V

    throw p0

    :catchall_2
    move-exception p0

    invoke-virtual {p1}, Ly9;->B()V

    throw p0
.end method

.method public final b(JLvd;Lrf;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p4, Lk40;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lk40;

    iget v1, v0, Lk40;->q:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lk40;->q:I

    goto :goto_0

    :cond_0
    new-instance v0, Lk40;

    invoke-direct {v0, p0, p4}, Lk40;-><init>(Lm40;Lrf;)V

    :goto_0
    iget-object p4, v0, Lk40;->o:Ljava/lang/Object;

    iget v1, v0, Lk40;->q:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    if-ne v1, v2, :cond_1

    iget-wide p1, v0, Lk40;->g:J

    iget-object p3, v0, Lk40;->j:Lz70;

    iget-object v1, v0, Lk40;->i:Lgr;

    :try_start_0
    invoke-static {p4}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p4

    goto :goto_3

    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-object v3

    :cond_2
    invoke-static {p4}, Lhu;->T(Ljava/lang/Object;)V

    :goto_1
    new-instance p4, Lz70;

    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    :try_start_1
    new-instance v1, Ll40;

    const/4 v4, 0x0

    invoke-direct {v1, p4, p0, v3, v4}, Ll40;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    iput-object p3, v0, Lk40;->i:Lgr;

    iput-object p4, v0, Lk40;->j:Lz70;

    iput-wide p1, v0, Lk40;->g:J

    iput v2, v0, Lk40;->q:I

    invoke-static {p1, p2, v1, v0}, Lv90;->X(JLl40;Lk40;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    sget-object v4, Lng;->c:Lng;

    if-ne v1, v4, :cond_3

    return-object v4

    :cond_3
    move-object v1, p3

    move-object p3, p4

    :goto_2
    move-object p4, p3

    move-object p3, v1

    move-object v1, v0

    move-object v0, v3

    goto :goto_4

    :catchall_1
    move-exception v1

    move-object v5, v1

    move-object v1, p3

    move-object p3, p4

    move-object p4, v5

    :goto_3
    move-object v5, p4

    move-object p4, p3

    move-object p3, v1

    move-object v1, v0

    move-object v0, v5

    :goto_4
    :try_start_2
    instance-of v4, v0, Lwh0;

    if-eqz v4, :cond_4

    invoke-interface {p3}, Lgr;->a()Ljava/lang/Object;

    goto :goto_5

    :catchall_2
    move-exception p1

    goto :goto_6

    :cond_4
    if-nez v0, :cond_6

    iget-object p4, p4, Lz70;->c:Ljava/lang/Object;

    if-eqz p4, :cond_5

    return-object p4

    :cond_5
    :goto_5
    move-object v0, v1

    goto :goto_1

    :cond_6
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :goto_6
    iget-object p2, p4, Lz70;->c:Ljava/lang/Object;

    check-cast p2, Lbe;

    if-eqz p2, :cond_7

    invoke-virtual {p0, p2}, Lm40;->e(Lbe;)V

    :cond_7
    throw p1
.end method

.method public final c()V
    .locals 4

    iget-object v0, p0, Lm40;->c:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lm40;->e:Z

    iget-object p0, p0, Lm40;->f:[Lbe;

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lbe;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_0
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :goto_2
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method

.method public final d(Ljava/lang/StringBuilder;)V
    .locals 12

    const-string v0, ", "

    iget-object v1, p0, Lm40;->h:Ls7;

    iget-object v2, p0, Lm40;->c:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_0
    invoke-static {}, Lv90;->l()Llw;

    move-result-object v3

    iget v4, v1, Ls7;->f:I

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_0

    invoke-virtual {v1, v6}, Ls7;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v3, v7}, Llw;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto/16 :goto_3

    :cond_0
    invoke-static {v3}, Lv90;->d(Llw;)Llw;

    move-result-object v6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v3, 0x9

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "capacity="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lm40;->a:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "permits="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lm40;->g:Ljc0;

    sget-object v4, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v7, Lic0;->j:J

    invoke-virtual {v4, v3, v7, v8}, Lsun/misc/Unsafe;->getIntVolatile(Ljava/lang/Object;J)I

    move-result v3

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "queue=(size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lo;->a()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v10, 0x0

    const/16 v11, 0x3f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lfc;->j0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lm40;->f:[Lbe;

    array-length v1, p0

    move v3, v5

    :goto_1
    if-ge v5, v1, :cond_3

    aget-object v4, p0, v5

    add-int/lit8 v3, v3, 0x1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\t\t["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "] - "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_1

    iget-object v7, v4, Lbe;->c:Lia0;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    :cond_1
    const/4 v7, 0x0

    :goto_2
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_2

    invoke-virtual {v4, p1}, Lbe;->h(Ljava/lang/StringBuilder;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :goto_3
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method

.method public final e(Lbe;)V
    .locals 2

    iget-object v0, p0, Lm40;->c:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_0
    iget-object v1, p0, Lm40;->h:Ls7;

    invoke-virtual {v1, p1}, Ls7;->addLast(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    iget-object p0, p0, Lm40;->g:Ljc0;

    invoke-virtual {p0}, Lic0;->b()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method
