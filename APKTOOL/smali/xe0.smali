.class public final Lxe0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lbo;
.implements Leo;


# static fields
.field public static final synthetic i:J


# instance fields
.field private volatile synthetic _state$volatile:Ljava/lang/Object;

.field public c:[Lye0;

.field public d:I

.field public f:I

.field public g:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    const-class v1, Lxe0;

    const-string v2, "_state$volatile"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v0

    sput-wide v0, Lxe0;->i:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxe0;->_state$volatile:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Leo;Lqf;)Ljava/lang/Object;
    .locals 13

    sget-object v0, Lng;->c:Lng;

    instance-of v1, p2, Lwe0;

    if-eqz v1, :cond_0

    move-object v1, p2

    check-cast v1, Lwe0;

    iget v2, v1, Lwe0;->J:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lwe0;->J:I

    goto :goto_0

    :cond_0
    new-instance v1, Lwe0;

    check-cast p2, Lrf;

    invoke-direct {v1, p0, p2}, Lwe0;-><init>(Lxe0;Lrf;)V

    :goto_0
    iget-object p2, v1, Lwe0;->q:Ljava/lang/Object;

    iget v2, v1, Lwe0;->J:I

    const/4 v3, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v1, Lwe0;->p:Ljava/lang/Object;

    iget-object p1, v1, Lwe0;->o:Luu;

    iget-object v2, v1, Lwe0;->j:Lye0;

    iget-object v7, v1, Lwe0;->i:Leo;

    iget-object v8, v1, Lwe0;->g:Lxe0;

    :try_start_0
    invoke-static {p2}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_4

    :catchall_0
    move-exception p0

    goto/16 :goto_a

    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-object v3

    :cond_2
    iget-object p0, v1, Lwe0;->p:Ljava/lang/Object;

    iget-object p1, v1, Lwe0;->o:Luu;

    iget-object v2, v1, Lwe0;->j:Lye0;

    iget-object v7, v1, Lwe0;->i:Leo;

    iget-object v8, v1, Lwe0;->g:Lxe0;

    :try_start_1
    invoke-static {p2}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_7

    :cond_3
    iget-object v2, v1, Lwe0;->j:Lye0;

    iget-object p1, v1, Lwe0;->i:Leo;

    iget-object p0, v1, Lwe0;->g:Lxe0;

    :try_start_2
    invoke-static {p2}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    move-object v8, p0

    move-object p0, p1

    goto/16 :goto_a

    :cond_4
    invoke-static {p2}, Lhu;->T(Ljava/lang/Object;)V

    monitor-enter p0

    :try_start_3
    iget-object p2, p0, Lxe0;->c:[Lye0;

    if-nez p2, :cond_5

    new-array p2, v5, [Lye0;

    iput-object p2, p0, Lxe0;->c:[Lye0;

    goto :goto_1

    :catchall_2
    move-exception p1

    goto/16 :goto_b

    :cond_5
    iget v2, p0, Lxe0;->d:I

    array-length v7, p2

    if-lt v2, v7, :cond_6

    array-length v2, p2

    mul-int/2addr v2, v5

    invoke-static {p2, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, [Lye0;

    iput-object v2, p0, Lxe0;->c:[Lye0;

    check-cast p2, [Lye0;

    :cond_6
    :goto_1
    iget v2, p0, Lxe0;->f:I

    :cond_7
    aget-object v7, p2, v2

    if-nez v7, :cond_8

    new-instance v7, Lye0;

    invoke-direct {v7}, Lye0;-><init>()V

    aput-object v7, p2, v2

    :cond_8
    add-int/lit8 v2, v2, 0x1

    array-length v8, p2

    const/4 v9, 0x0

    if-lt v2, v8, :cond_9

    move v2, v9

    :cond_9
    iget-object v8, v7, Lye0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_a

    goto :goto_2

    :cond_a
    sget-object v9, Lhu;->r:Lio;

    invoke-virtual {v8, v9}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    move v9, v6

    :goto_2
    if-eqz v9, :cond_7

    iput v2, p0, Lxe0;->f:I

    iget p2, p0, Lxe0;->d:I

    add-int/2addr p2, v6

    iput p2, p0, Lxe0;->d:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    monitor-exit p0

    move-object v2, v7

    :goto_3
    :try_start_4
    iget-object p2, v1, Lrf;->d:Ldg;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lk3;->j:Lk3;

    invoke-interface {p2, v7}, Ldg;->k(Lcg;)Lbg;

    move-result-object p2

    check-cast p2, Luu;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object v8, p0

    move-object v7, p1

    move-object p1, p2

    move-object p0, v3

    :cond_b
    :goto_4
    if-eqz v8, :cond_16

    :try_start_5
    sget-object p2, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v9, Lxe0;->i:J

    invoke-virtual {p2, v8, v9, v10}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Luu;->E()Z

    move-result v9

    if-eqz v9, :cond_c

    goto :goto_5

    :cond_c
    invoke-virtual {p1}, Luu;->u()Ljava/util/concurrent/CancellationException;

    move-result-object p0

    throw p0

    :cond_d
    :goto_5
    if-eqz p0, :cond_e

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_11

    :cond_e
    sget-object p0, Lmk0;->i:Lio;

    if-ne p2, p0, :cond_f

    move-object p0, v3

    goto :goto_6

    :cond_f
    move-object p0, p2

    :goto_6
    iput-object v8, v1, Lwe0;->g:Lxe0;

    iput-object v7, v1, Lwe0;->i:Leo;

    iput-object v2, v1, Lwe0;->j:Lye0;

    iput-object p1, v1, Lwe0;->o:Luu;

    iput-object p2, v1, Lwe0;->p:Ljava/lang/Object;

    iput v5, v1, Lwe0;->J:I

    invoke-interface {v7, p0, v1}, Leo;->k(Ljava/lang/Object;Lqf;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_10

    goto :goto_9

    :cond_10
    move-object p0, p2

    :cond_11
    :goto_7
    iget-object p2, v2, Lye0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v9, Lhu;->r:Lio;

    invoke-virtual {p2, v9}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lhu;->s:Lio;

    if-ne p2, v10, :cond_12

    goto :goto_4

    :cond_12
    iput-object v8, v1, Lwe0;->g:Lxe0;

    iput-object v7, v1, Lwe0;->i:Leo;

    iput-object v2, v1, Lwe0;->j:Lye0;

    iput-object p1, v1, Lwe0;->o:Luu;

    iput-object p0, v1, Lwe0;->p:Ljava/lang/Object;

    iput v4, v1, Lwe0;->J:I

    sget-object p2, Lzk0;->a:Lzk0;

    new-instance v10, Ly9;

    invoke-static {v1}, Lv90;->A(Lqf;)Lqf;

    move-result-object v11

    invoke-direct {v10, v6, v11}, Ly9;-><init>(ILqf;)V

    invoke-virtual {v10}, Ly9;->v()V

    iget-object v11, v2, Lye0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    :cond_13
    invoke-virtual {v11, v9, v10}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_14

    goto :goto_8

    :cond_14
    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v12

    if-eq v12, v9, :cond_13

    invoke-virtual {v10, p2}, Ly9;->e(Ljava/lang/Object;)V

    :goto_8
    invoke-virtual {v10}, Ly9;->u()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v0, :cond_15

    move-object p2, v9

    :cond_15
    if-ne p2, v0, :cond_b

    :goto_9
    return-object v0

    :cond_16
    new-instance p0, Ljava/lang/ClassCastException;

    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :goto_a
    invoke-virtual {v8, v2}, Lxe0;->b(Lye0;)V

    throw p0

    :goto_b
    monitor-exit p0

    throw p1
.end method

.method public final b(Lye0;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget v0, p0, Lxe0;->d:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lxe0;->d:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iput v1, p0, Lxe0;->f:I

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Lye0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    sget-object p1, Lch;->a:[Lqf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    array-length p0, p1

    :goto_1
    if-ge v1, p0, :cond_2

    aget-object v0, p1, v1

    if-eqz v0, :cond_1

    sget-object v2, Lzk0;->a:Lzk0;

    invoke-interface {v0, v2}, Lqf;->e(Ljava/lang/Object;)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void

    :goto_2
    monitor-exit p0

    throw p1
.end method

.method public final c(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 9

    monitor-enter p0

    :try_start_0
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Lxe0;->i:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz p1, :cond_0

    invoke-static {v3, p1}, Lhu;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_0

    monitor-exit p0

    return v4

    :catchall_0
    move-exception p1

    goto/16 :goto_5

    :cond_0
    :try_start_1
    invoke-static {v3, p2}, Lhu;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v3, 0x1

    if-eqz p1, :cond_1

    monitor-exit p0

    return v3

    :cond_1
    :try_start_2
    invoke-virtual {v0, p0, v1, v2, p2}, Lsun/misc/Unsafe;->putObjectVolatile(Ljava/lang/Object;JLjava/lang/Object;)V

    iget p1, p0, Lxe0;->g:I

    and-int/lit8 p2, p1, 0x1

    if-nez p2, :cond_b

    add-int/2addr p1, v3

    iput p1, p0, Lxe0;->g:I

    iget-object p2, p0, Lxe0;->c:[Lye0;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    :goto_0
    check-cast p2, [Lye0;

    if-eqz p2, :cond_9

    array-length v0, p2

    move v1, v4

    :goto_1
    if-ge v1, v0, :cond_9

    aget-object v2, p2, v1

    if-eqz v2, :cond_8

    iget-object v2, v2, Lye0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    :goto_2
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_2

    goto :goto_3

    :cond_2
    sget-object v6, Lhu;->s:Lio;

    if-ne v5, v6, :cond_3

    goto :goto_3

    :cond_3
    sget-object v7, Lhu;->r:Lio;

    if-ne v5, v7, :cond_6

    :cond_4
    invoke-virtual {v2, v5, v6}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v7

    if-eq v7, v5, :cond_4

    goto :goto_2

    :cond_6
    invoke-virtual {v2, v5, v7}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    check-cast v5, Ly9;

    sget-object v2, Lzk0;->a:Lzk0;

    invoke-virtual {v5, v2}, Ly9;->e(Ljava/lang/Object;)V

    goto :goto_3

    :cond_7
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v6

    if-eq v6, v5, :cond_6

    goto :goto_2

    :cond_8
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_9
    monitor-enter p0

    :try_start_3
    iget p2, p0, Lxe0;->g:I

    if-ne p2, p1, :cond_a

    add-int/2addr p1, v3

    iput p1, p0, Lxe0;->g:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit p0

    return v3

    :catchall_1
    move-exception p1

    goto :goto_4

    :cond_a
    :try_start_4
    iget-object p1, p0, Lxe0;->c:[Lye0;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    monitor-exit p0

    move v8, p2

    move-object p2, p1

    move p1, v8

    goto :goto_0

    :goto_4
    monitor-exit p0

    throw p1

    :cond_b
    add-int/lit8 p1, p1, 0x2

    :try_start_5
    iput p1, p0, Lxe0;->g:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return v3

    :goto_5
    monitor-exit p0

    throw p1
.end method

.method public final k(Ljava/lang/Object;Lqf;)Ljava/lang/Object;
    .locals 0

    if-nez p1, :cond_0

    sget-object p1, Lmk0;->i:Lio;

    :cond_0
    const/4 p2, 0x0

    invoke-virtual {p0, p2, p1}, Lxe0;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    sget-object p0, Lzk0;->a:Lzk0;

    return-object p0
.end method
