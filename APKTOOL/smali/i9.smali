.class public Li9;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final synthetic b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

.field public static final synthetic c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

.field public static final synthetic d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

.field public static final synthetic e:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

.field public static final synthetic f:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic g:J

.field public static final synthetic h:J

.field public static final synthetic i:J

.field public static final synthetic j:J

.field public static final synthetic k:J

.field public static final synthetic l:J

.field public static final synthetic m:J

.field public static final synthetic n:J


# instance fields
.field private volatile synthetic _closeCause$volatile:Ljava/lang/Object;

.field public final a:I

.field private volatile synthetic bufferEnd$volatile:J

.field private volatile synthetic bufferEndSegment$volatile:Ljava/lang/Object;

.field private volatile synthetic closeHandler$volatile:Ljava/lang/Object;

.field private volatile synthetic completedExpandBuffersAndPauseFlag$volatile:J

.field private volatile synthetic receiveSegment$volatile:Ljava/lang/Object;

.field private volatile synthetic receivers$volatile:J

.field private volatile synthetic sendSegment$volatile:Ljava/lang/Object;

.field private volatile synthetic sendersAndCloseStatus$volatile:J


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const-class v0, Li9;

    const-string v1, "sendersAndCloseStatus$volatile"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-result-object v2

    sput-object v2, Li9;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    sget-object v2, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v2, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    sput-wide v3, Li9;->n:J

    const-string v1, "receivers$volatile"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-result-object v3

    sput-object v3, Li9;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v2, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    sput-wide v3, Li9;->l:J

    const-string v1, "bufferEnd$volatile"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-result-object v3

    sput-object v3, Li9;->d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v2, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    sput-wide v3, Li9;->h:J

    const-string v1, "completedExpandBuffersAndPauseFlag$volatile"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-result-object v3

    sput-object v3, Li9;->e:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v2, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    sput-wide v3, Li9;->j:J

    const-string v1, "sendSegment$volatile"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v2, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    sput-wide v3, Li9;->m:J

    const-class v1, Ljava/lang/Object;

    const-string v3, "receiveSegment$volatile"

    invoke-static {v0, v1, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v4

    sput-object v4, Li9;->f:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v2, v3}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    sput-wide v3, Li9;->k:J

    const-string v3, "bufferEndSegment$volatile"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v2, v3}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    sput-wide v3, Li9;->i:J

    const-string v3, "_closeCause$volatile"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v2, v3}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    sput-wide v2, Li9;->g:J

    const-string v2, "closeHandler$volatile"

    invoke-static {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Li9;->a:I

    if-ltz p1, :cond_3

    sget-object v0, Lk9;->a:Ldb;

    if-eqz p1, :cond_1

    const v0, 0x7fffffff

    if-eq p1, v0, :cond_0

    int-to-long v0, p1

    goto :goto_0

    :cond_0
    const-wide v0, 0x7fffffffffffffffL

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    :goto_0
    iput-wide v0, p0, Li9;->bufferEnd$volatile:J

    invoke-virtual {p0}, Li9;->g()J

    move-result-wide v0

    iput-wide v0, p0, Li9;->completedExpandBuffersAndPauseFlag$volatile:J

    new-instance v2, Ldb;

    const/4 v5, 0x0

    const/4 v7, 0x3

    const-wide/16 v3, 0x0

    move-object v6, p0

    invoke-direct/range {v2 .. v7}, Ldb;-><init>(JLdb;Li9;I)V

    iput-object v2, v6, Li9;->sendSegment$volatile:Ljava/lang/Object;

    iput-object v2, v6, Li9;->receiveSegment$volatile:Ljava/lang/Object;

    invoke-virtual {v6}, Li9;->p()Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object v2, Lk9;->a:Ldb;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_2
    iput-object v2, v6, Li9;->bufferEndSegment$volatile:Ljava/lang/Object;

    sget-object p0, Lk9;->q:Lio;

    iput-object p0, v6, Li9;->_closeCause$volatile:Ljava/lang/Object;

    return-void

    :cond_3
    const-string p0, "Invalid channel capacity: "

    const-string v0, ", should be >=0"

    invoke-static {p1, p0, v0}, Lae0;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lbv;->d(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static synthetic l(Li9;)V
    .locals 2

    const-wide/16 v0, 0x1

    invoke-virtual {p0, v0, v1}, Li9;->k(J)V

    return-void
.end method

.method public static t(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p0, Lw9;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    check-cast p0, Lw9;

    sget-object v0, Lk9;->a:Ldb;

    const/4 v0, 0x0

    sget-object v2, Lzk0;->a:Lzk0;

    invoke-interface {p0, v2, v0}, Lw9;->j(Ljava/lang/Object;Lxr;)Lio;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {p0, v0}, Lw9;->l(Ljava/lang/Object;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1

    :cond_1
    const-string v0, "Unexpected waiter: "

    invoke-static {p0, v0}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    return v1
.end method


# virtual methods
.method public final a(J)Z
    .locals 4

    invoke-virtual {p0}, Li9;->g()J

    move-result-wide v0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_1

    invoke-virtual {p0}, Li9;->h()J

    move-result-wide v0

    iget p0, p0, Li9;->a:I

    int-to-long v2, p0

    add-long/2addr v0, v2

    cmp-long p0, p1, v0

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public final b(J)Ldb;
    .locals 11

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Li9;->i:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    sget-wide v2, Li9;->m:J

    invoke-virtual {v0, p0, v2, v3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldb;

    iget-wide v3, v2, Lfc0;->d:J

    move-object v5, v1

    check-cast v5, Ldb;

    iget-wide v5, v5, Lfc0;->d:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    move-object v1, v2

    :cond_0
    sget-wide v2, Li9;->k:J

    invoke-virtual {v0, p0, v2, v3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldb;

    iget-wide v2, v0, Lfc0;->d:J

    move-object v4, v1

    check-cast v4, Ldb;

    iget-wide v4, v4, Lfc0;->d:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    move-object v1, v0

    :cond_1
    check-cast v1, Lpd;

    :cond_2
    move-object v3, v1

    :goto_0
    sget v0, Lpd;->c:I

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Lpd;->a:J

    invoke-virtual {v0, v3, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    sget-object v7, Lv90;->b:Lio;

    if-ne v0, v7, :cond_3

    goto :goto_1

    :cond_3
    move-object v1, v0

    check-cast v1, Lpd;

    if-nez v1, :cond_2

    :cond_4
    sget-object v2, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v4, Lpd;->a:J

    const/4 v6, 0x0

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    :goto_1
    check-cast v3, Ldb;

    invoke-virtual {p0}, Li9;->o()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eqz v0, :cond_b

    move-object v0, v3

    :cond_5
    sget v4, Lk9;->b:I

    sub-int/2addr v4, v1

    :goto_2
    const-wide/16 v5, -0x1

    if-ge v2, v4, :cond_a

    iget-wide v7, v0, Lfc0;->d:J

    sget v9, Lk9;->b:I

    int-to-long v9, v9

    mul-long/2addr v7, v9

    int-to-long v9, v4

    add-long/2addr v7, v9

    invoke-virtual {p0}, Li9;->h()J

    move-result-wide v9

    cmp-long v9, v7, v9

    if-gez v9, :cond_6

    :goto_3
    move-wide v7, v5

    goto :goto_5

    :cond_6
    invoke-virtual {v0, v4}, Ldb;->k(I)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_8

    sget-object v10, Lk9;->e:Lio;

    if-ne v9, v10, :cond_7

    goto :goto_4

    :cond_7
    sget-object v10, Lk9;->d:Lio;

    if-ne v9, v10, :cond_9

    goto :goto_5

    :cond_8
    :goto_4
    sget-object v10, Lk9;->l:Lio;

    invoke-virtual {v0, v4, v9, v10}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-virtual {v0}, Lfc0;->h()V

    :cond_9
    add-int/lit8 v4, v4, -0x1

    goto :goto_2

    :cond_a
    sget-object v4, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v7, Lpd;->b:J

    invoke-virtual {v4, v0, v7, v8}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lpd;

    check-cast v0, Ldb;

    if-nez v0, :cond_5

    goto :goto_3

    :goto_5
    cmp-long v0, v7, v5

    if-eqz v0, :cond_b

    invoke-virtual {p0, v7, v8}, Li9;->c(J)V

    :cond_b
    const/4 v0, 0x0

    move-object v4, v3

    :goto_6
    if-eqz v4, :cond_12

    sget v5, Lk9;->b:I

    sub-int/2addr v5, v1

    :goto_7
    if-ge v2, v5, :cond_11

    iget-wide v6, v4, Lfc0;->d:J

    sget v8, Lk9;->b:I

    int-to-long v8, v8

    mul-long/2addr v6, v8

    int-to-long v8, v5

    add-long/2addr v6, v8

    cmp-long v6, v6, p1

    if-ltz v6, :cond_12

    :cond_c
    invoke-virtual {v4, v5}, Ldb;->k(I)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_f

    sget-object v7, Lk9;->e:Lio;

    if-ne v6, v7, :cond_d

    goto :goto_8

    :cond_d
    instance-of v7, v6, Lgo0;

    if-eqz v7, :cond_e

    sget-object v7, Lk9;->l:Lio;

    invoke-virtual {v4, v5, v6, v7}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    check-cast v6, Lgo0;

    iget-object v6, v6, Lgo0;->a:Lfo0;

    invoke-static {v0, v6}, Lhu;->x(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v4, v5, v1}, Ldb;->l(IZ)V

    goto :goto_9

    :cond_e
    instance-of v7, v6, Lfo0;

    if-eqz v7, :cond_10

    sget-object v7, Lk9;->l:Lio;

    invoke-virtual {v4, v5, v6, v7}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-static {v0, v6}, Lhu;->x(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v4, v5, v1}, Ldb;->l(IZ)V

    goto :goto_9

    :cond_f
    :goto_8
    sget-object v7, Lk9;->l:Lio;

    invoke-virtual {v4, v5, v6, v7}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-virtual {v4}, Lfc0;->h()V

    :cond_10
    :goto_9
    add-int/lit8 v5, v5, -0x1

    goto :goto_7

    :cond_11
    sget-object v5, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v6, Lpd;->b:J

    invoke-virtual {v5, v4, v6, v7}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lpd;

    check-cast v4, Ldb;

    goto :goto_6

    :cond_12
    if-eqz v0, :cond_14

    instance-of p1, v0, Ljava/util/ArrayList;

    if-nez p1, :cond_13

    check-cast v0, Lfo0;

    invoke-virtual {p0, v0, v1}, Li9;->r(Lfo0;Z)V

    return-object v3

    :cond_13
    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v1

    :goto_a
    if-ge v2, p1, :cond_14

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lfo0;

    invoke-virtual {p0, p2, v1}, Li9;->r(Lfo0;Z)V

    add-int/lit8 p1, p1, -0x1

    goto :goto_a

    :cond_14
    return-object v3

    :cond_15
    invoke-virtual {v2, v3, v4, v5}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    goto/16 :goto_0
.end method

.method public final c(J)V
    .locals 11

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Li9;->k:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldb;

    :goto_0
    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v3, Li9;->l:J

    invoke-virtual {v1, p0, v3, v4}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v5

    iget v2, p0, Li9;->a:I

    int-to-long v7, v2

    add-long/2addr v7, v5

    invoke-virtual {p0}, Li9;->g()J

    move-result-wide v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    cmp-long v2, p1, v7

    if-gez v2, :cond_0

    return-void

    :cond_0
    const-wide/16 v7, 0x1

    add-long/2addr v7, v5

    move-object v2, p0

    invoke-virtual/range {v1 .. v8}, Lsun/misc/Unsafe;->compareAndSwapLong(Ljava/lang/Object;JJJ)Z

    move-result p0

    if-eqz p0, :cond_5

    sget p0, Lk9;->b:I

    int-to-long v3, p0

    div-long v7, v5, v3

    rem-long v3, v5, v3

    long-to-int p0, v3

    iget-wide v3, v0, Lfc0;->d:J

    cmp-long v1, v3, v7

    if-eqz v1, :cond_2

    invoke-virtual {v2, v7, v8, v0}, Li9;->e(JLdb;)Ldb;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    move-object v0, v1

    :cond_2
    const/4 v10, 0x0

    move v7, p0

    move-wide v8, v5

    move-object v6, v0

    move-object v5, v2

    invoke-virtual/range {v5 .. v10}, Li9;->v(Ldb;IJLh9;)Ljava/lang/Object;

    move-result-object p0

    sget-object v0, Lk9;->o:Lio;

    if-ne p0, v0, :cond_3

    invoke-virtual {v2}, Li9;->j()J

    move-result-wide v0

    cmp-long p0, v8, v0

    if-gez p0, :cond_4

    invoke-virtual {v6}, Lpd;->a()V

    goto :goto_1

    :cond_3
    invoke-virtual {v6}, Lpd;->a()V

    :cond_4
    :goto_1
    move-object p0, v2

    move-object v0, v6

    goto :goto_0

    :cond_5
    :goto_2
    move-object p0, v2

    goto :goto_0
.end method

.method public final d()V
    .locals 15

    invoke-virtual {p0}, Li9;->p()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v8, Li9;->i:J

    invoke-virtual {v0, p0, v8, v9}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldb;

    move-object v10, v0

    :goto_0
    sget-object v0, Li9;->d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v11

    sget v0, Lk9;->b:I

    int-to-long v2, v0

    div-long v6, v11, v2

    invoke-virtual {p0}, Li9;->j()J

    move-result-wide v2

    cmp-long v0, v2, v11

    if-gtz v0, :cond_2

    iget-wide v2, v10, Lfc0;->d:J

    cmp-long v0, v2, v6

    if-gez v0, :cond_1

    invoke-virtual {v10}, Lpd;->b()Lpd;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v6, v7, v10}, Li9;->q(JLdb;)V

    :cond_1
    invoke-static {p0}, Li9;->l(Li9;)V

    return-void

    :cond_2
    iget-wide v2, v10, Lfc0;->d:J

    cmp-long v0, v2, v6

    if-eqz v0, :cond_c

    sget-object v13, Lj9;->q:Lj9;

    :goto_1
    invoke-static {v10, v6, v7, v13}, Lv90;->o(Lfc0;JLwr;)Ljava/lang/Object;

    move-result-object v14

    invoke-static {v14}, Llq0;->y(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static {v14}, Llq0;->t(Ljava/lang/Object;)Lfc0;

    move-result-object v5

    :cond_3
    :goto_2
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v0, p0, v8, v9}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lfc0;

    iget-wide v2, v4, Lfc0;->d:J

    iget-wide v0, v5, Lfc0;->d:J

    cmp-long v0, v2, v0

    if-ltz v0, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v5}, Lfc0;->i()Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_1

    :cond_5
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Li9;->i:J

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {v4}, Lfc0;->e()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {v4}, Lpd;->d()V

    goto :goto_3

    :cond_6
    invoke-virtual {v0, p0, v8, v9}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, v4, :cond_5

    invoke-virtual {v5}, Lfc0;->e()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v5}, Lpd;->d()V

    goto :goto_2

    :cond_7
    :goto_3
    invoke-static {v14}, Llq0;->y(Ljava/lang/Object;)Z

    move-result v0

    const/4 v13, 0x0

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Li9;->n()V

    invoke-virtual {p0, v6, v7, v10}, Li9;->q(JLdb;)V

    invoke-static {p0}, Li9;->l(Li9;)V

    goto :goto_4

    :cond_8
    invoke-static {v14}, Llq0;->t(Ljava/lang/Object;)Lfc0;

    move-result-object v0

    check-cast v0, Ldb;

    iget-wide v2, v0, Lfc0;->d:J

    cmp-long v4, v2, v6

    if-lez v4, :cond_a

    const-wide/16 v4, 0x1

    add-long/2addr v4, v11

    sget v0, Lk9;->b:I

    int-to-long v6, v0

    mul-long/2addr v6, v2

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Li9;->h:J

    move-object v1, p0

    invoke-virtual/range {v0 .. v7}, Lsun/misc/Unsafe;->compareAndSwapLong(Ljava/lang/Object;JJJ)Z

    move-result v0

    if-eqz v0, :cond_9

    sub-long/2addr v6, v11

    invoke-virtual {p0, v6, v7}, Li9;->k(J)V

    goto :goto_4

    :cond_9
    invoke-static {p0}, Li9;->l(Li9;)V

    goto :goto_4

    :cond_a
    move-object v13, v0

    :goto_4
    if-nez v13, :cond_b

    goto/16 :goto_0

    :cond_b
    move-object v10, v13

    :cond_c
    sget v0, Lk9;->b:I

    int-to-long v2, v0

    rem-long v2, v11, v2

    long-to-int v0, v2

    invoke-virtual {v10, v0}, Ldb;->k(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lfo0;

    sget-wide v4, Li9;->l:J

    if-eqz v3, :cond_e

    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v3, p0, v4, v5}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v6

    cmp-long v3, v11, v6

    if-ltz v3, :cond_e

    sget-object v3, Lk9;->g:Lio;

    invoke-virtual {v10, v0, v2, v3}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-static {v2}, Li9;->t(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    sget-object v2, Lk9;->d:Lio;

    invoke-virtual {v10, v0, v2}, Ldb;->n(ILjava/lang/Object;)V

    goto/16 :goto_7

    :cond_d
    sget-object v2, Lk9;->j:Lio;

    invoke-virtual {v10, v0, v2}, Ldb;->n(ILjava/lang/Object;)V

    invoke-virtual {v10}, Lfc0;->h()V

    goto :goto_6

    :cond_e
    :goto_5
    invoke-virtual {v10, v0}, Ldb;->k(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lfo0;

    if-eqz v3, :cond_11

    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v3, p0, v4, v5}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v6

    cmp-long v3, v11, v6

    if-gez v3, :cond_f

    new-instance v3, Lgo0;

    move-object v6, v2

    check-cast v6, Lfo0;

    invoke-direct {v3, v6}, Lgo0;-><init>(Lfo0;)V

    invoke-virtual {v10, v0, v2, v3}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    goto :goto_7

    :cond_f
    sget-object v3, Lk9;->g:Lio;

    invoke-virtual {v10, v0, v2, v3}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-static {v2}, Li9;->t(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    sget-object v2, Lk9;->d:Lio;

    invoke-virtual {v10, v0, v2}, Ldb;->n(ILjava/lang/Object;)V

    goto :goto_7

    :cond_10
    sget-object v2, Lk9;->j:Lio;

    invoke-virtual {v10, v0, v2}, Ldb;->n(ILjava/lang/Object;)V

    invoke-virtual {v10}, Lfc0;->h()V

    goto :goto_6

    :cond_11
    sget-object v3, Lk9;->j:Lio;

    if-ne v2, v3, :cond_12

    :goto_6
    invoke-static {p0}, Li9;->l(Li9;)V

    goto/16 :goto_0

    :cond_12
    if-nez v2, :cond_13

    sget-object v3, Lk9;->e:Lio;

    invoke-virtual {v10, v0, v2, v3}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    goto :goto_7

    :cond_13
    sget-object v3, Lk9;->d:Lio;

    if-ne v2, v3, :cond_14

    goto :goto_7

    :cond_14
    sget-object v3, Lk9;->h:Lio;

    if-eq v2, v3, :cond_18

    sget-object v3, Lk9;->i:Lio;

    if-eq v2, v3, :cond_18

    sget-object v3, Lk9;->k:Lio;

    if-ne v2, v3, :cond_15

    goto :goto_7

    :cond_15
    sget-object v3, Lk9;->l:Lio;

    if-ne v2, v3, :cond_16

    goto :goto_7

    :cond_16
    sget-object v3, Lk9;->f:Lio;

    if-ne v2, v3, :cond_17

    goto :goto_5

    :cond_17
    const-string v0, "Unexpected cell state: "

    invoke-static {v2, v0}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_18
    :goto_7
    invoke-static {p0}, Li9;->l(Li9;)V

    return-void
.end method

.method public final e(JLdb;)Ldb;
    .locals 15

    move-wide/from16 v6, p1

    move-object/from16 v8, p3

    sget-object v0, Lk9;->a:Ldb;

    sget-object v9, Lj9;->q:Lj9;

    :goto_0
    invoke-static {v8, v6, v7, v9}, Lv90;->o(Lfc0;JLwr;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Llq0;->y(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {v10}, Llq0;->t(Ljava/lang/Object;)Lfc0;

    move-result-object v5

    :cond_0
    :goto_1
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v11, Li9;->k:J

    invoke-virtual {v0, p0, v11, v12}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lfc0;

    iget-wide v2, v4, Lfc0;->d:J

    iget-wide v13, v5, Lfc0;->d:J

    cmp-long v0, v2, v13

    if-ltz v0, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v5}, Lfc0;->i()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Li9;->k:J

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v4}, Lfc0;->e()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v4}, Lpd;->d()V

    goto :goto_2

    :cond_3
    invoke-virtual {v0, p0, v11, v12}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, v4, :cond_2

    invoke-virtual {v5}, Lfc0;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v5}, Lpd;->d()V

    goto :goto_1

    :cond_4
    :goto_2
    invoke-static {v10}, Llq0;->y(Ljava/lang/Object;)Z

    move-result v0

    const/4 v9, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Li9;->n()V

    iget-wide v2, v8, Lfc0;->d:J

    sget v0, Lk9;->b:I

    int-to-long v4, v0

    mul-long/2addr v2, v4

    invoke-virtual {p0}, Li9;->j()J

    move-result-wide v0

    cmp-long v0, v2, v0

    if-gez v0, :cond_d

    invoke-virtual {v8}, Lpd;->a()V

    return-object v9

    :cond_5
    invoke-static {v10}, Llq0;->t(Ljava/lang/Object;)Lfc0;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ldb;

    iget-wide v10, v5, Lfc0;->d:J

    invoke-virtual {p0}, Li9;->p()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p0}, Li9;->g()J

    move-result-wide v2

    sget v0, Lk9;->b:I

    int-to-long v12, v0

    div-long/2addr v2, v12

    cmp-long v0, v6, v2

    if-gtz v0, :cond_9

    :goto_3
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v12, Li9;->i:J

    invoke-virtual {v0, p0, v12, v13}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lfc0;

    iget-wide v2, v4, Lfc0;->d:J

    cmp-long v0, v2, v10

    if-gez v0, :cond_9

    invoke-virtual {v5}, Lfc0;->i()Z

    move-result v0

    if-eqz v0, :cond_9

    :goto_4
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Li9;->i:J

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    move-object v8, v5

    if-eqz v2, :cond_6

    invoke-virtual {v4}, Lfc0;->e()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v4}, Lpd;->d()V

    goto :goto_5

    :cond_6
    invoke-virtual {v0, p0, v12, v13}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, v4, :cond_8

    invoke-virtual {v8}, Lfc0;->e()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {v8}, Lpd;->d()V

    :cond_7
    move-object v5, v8

    goto :goto_3

    :cond_8
    move-object v5, v8

    goto :goto_4

    :cond_9
    move-object v8, v5

    :cond_a
    :goto_5
    cmp-long v0, v10, v6

    if-lez v0, :cond_e

    sget v0, Lk9;->b:I

    int-to-long v2, v0

    mul-long v6, v10, v2

    :cond_b
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Li9;->l:J

    invoke-virtual {v0, p0, v2, v3}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v4

    cmp-long v12, v4, v6

    if-ltz v12, :cond_c

    goto :goto_6

    :cond_c
    move-object v1, p0

    invoke-virtual/range {v0 .. v7}, Lsun/misc/Unsafe;->compareAndSwapLong(Ljava/lang/Object;JJJ)Z

    move-result v0

    if-eqz v0, :cond_b

    :goto_6
    sget v0, Lk9;->b:I

    int-to-long v0, v0

    mul-long/2addr v10, v0

    invoke-virtual {p0}, Li9;->j()J

    move-result-wide v0

    cmp-long v0, v10, v0

    if-gez v0, :cond_d

    invoke-virtual {v8}, Lpd;->a()V

    :cond_d
    return-object v9

    :cond_e
    return-object v8
.end method

.method public final f(JLdb;)Ldb;
    .locals 18

    move-object/from16 v1, p0

    move-wide/from16 v6, p1

    move-object/from16 v8, p3

    sget-object v0, Lk9;->a:Ldb;

    sget-object v9, Lj9;->q:Lj9;

    :goto_0
    invoke-static {v8, v6, v7, v9}, Lv90;->o(Lfc0;JLwr;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Llq0;->y(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {v10}, Llq0;->t(Ljava/lang/Object;)Lfc0;

    move-result-object v5

    :cond_0
    :goto_1
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v11, Li9;->m:J

    invoke-virtual {v0, v1, v11, v12}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lfc0;

    iget-wide v2, v4, Lfc0;->d:J

    iget-wide v13, v5, Lfc0;->d:J

    cmp-long v0, v2, v13

    if-ltz v0, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v5}, Lfc0;->i()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Li9;->m:J

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v4}, Lfc0;->e()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v4}, Lpd;->d()V

    goto :goto_2

    :cond_3
    invoke-virtual {v0, v1, v11, v12}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, v4, :cond_2

    invoke-virtual {v5}, Lfc0;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v5}, Lpd;->d()V

    goto :goto_1

    :cond_4
    :goto_2
    invoke-static {v10}, Llq0;->y(Ljava/lang/Object;)Z

    move-result v0

    const/4 v9, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {v1}, Li9;->n()V

    iget-wide v2, v8, Lfc0;->d:J

    sget v0, Lk9;->b:I

    int-to-long v4, v0

    mul-long/2addr v2, v4

    invoke-virtual {v1}, Li9;->h()J

    move-result-wide v0

    cmp-long v0, v2, v0

    if-gez v0, :cond_5

    invoke-virtual {v8}, Lpd;->a()V

    return-object v9

    :cond_5
    move-object v15, v9

    goto :goto_5

    :cond_6
    invoke-static {v10}, Llq0;->t(Ljava/lang/Object;)Lfc0;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ldb;

    iget-wide v10, v8, Lfc0;->d:J

    cmp-long v0, v10, v6

    if-lez v0, :cond_a

    sget v0, Lk9;->b:I

    int-to-long v2, v0

    mul-long v12, v10, v2

    :goto_3
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Li9;->n:J

    invoke-virtual {v0, v1, v2, v3}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v4

    const-wide v6, 0xfffffffffffffffL

    and-long/2addr v6, v4

    cmp-long v14, v6, v12

    if-ltz v14, :cond_7

    move-object v15, v9

    move-wide/from16 v16, v10

    goto :goto_4

    :cond_7
    const/16 v14, 0x3c

    move-object v15, v9

    move-wide/from16 v16, v10

    shr-long v9, v4, v14

    long-to-int v9, v9

    sget-object v10, Lk9;->a:Ldb;

    int-to-long v9, v9

    shl-long/2addr v9, v14

    add-long/2addr v6, v9

    invoke-virtual/range {v0 .. v7}, Lsun/misc/Unsafe;->compareAndSwapLong(Ljava/lang/Object;JJJ)Z

    move-result v0

    if-eqz v0, :cond_9

    :goto_4
    sget v0, Lk9;->b:I

    int-to-long v0, v0

    mul-long v10, v16, v0

    invoke-virtual/range {p0 .. p0}, Li9;->h()J

    move-result-wide v0

    cmp-long v0, v10, v0

    if-gez v0, :cond_8

    invoke-virtual {v8}, Lpd;->a()V

    :cond_8
    :goto_5
    return-object v15

    :cond_9
    move-object/from16 v1, p0

    move-object v9, v15

    move-wide/from16 v10, v16

    goto :goto_3

    :cond_a
    return-object v8
.end method

.method public final g()J
    .locals 3

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Li9;->h:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public final h()J
    .locals 3

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Li9;->l:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public final i()Ljava/lang/Throwable;
    .locals 3

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Li9;->g:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Throwable;

    if-nez p0, :cond_0

    new-instance p0, Lub;

    const-string v0, "Channel was closed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public final j()J
    .locals 4

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Li9;->n:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v0

    const-wide v2, 0xfffffffffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public final k(J)V
    .locals 6

    sget-object v0, Li9;->e:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0, p1, p2}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->addAndGet(Ljava/lang/Object;J)J

    move-result-wide p1

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    and-long/2addr p1, v0

    const-wide/16 v2, 0x0

    cmp-long p1, p1, v2

    if-eqz p1, :cond_0

    :goto_0
    sget-object p1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v4, Li9;->j:J

    invoke-virtual {p1, p0, v4, v5}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide p1

    and-long/2addr p1, v0

    cmp-long p1, p1, v2

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final m(JZ)Z
    .locals 11

    const/16 v0, 0x3c

    shr-long v0, p1, v0

    long-to-int v0, v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1d

    const/4 v3, 0x2

    const-wide v4, 0xfffffffffffffffL

    if-eq v0, v3, :cond_d

    const/4 p3, 0x3

    if-ne v0, p3, :cond_c

    and-long/2addr p1, v4

    invoke-virtual {p0, p1, p2}, Li9;->b(J)Ldb;

    move-result-object p1

    const/4 p2, 0x0

    move-object p3, p2

    :cond_0
    sget v0, Lk9;->b:I

    sub-int/2addr v0, v2

    :goto_0
    const/4 v3, -0x1

    if-ge v3, v0, :cond_9

    iget-wide v4, p1, Lfc0;->d:J

    sget v6, Lk9;->b:I

    int-to-long v6, v6

    mul-long/2addr v4, v6

    int-to-long v6, v0

    add-long/2addr v4, v6

    :cond_1
    invoke-virtual {p1, v0}, Ldb;->k(I)Ljava/lang/Object;

    move-result-object v6

    sget-object v7, Lk9;->i:Lio;

    if-eq v6, v7, :cond_a

    sget-object v7, Lk9;->d:Lio;

    if-ne v6, v7, :cond_2

    invoke-virtual {p0}, Li9;->h()J

    move-result-wide v7

    cmp-long v7, v4, v7

    if-ltz v7, :cond_a

    sget-object v7, Lk9;->l:Lio;

    invoke-virtual {p1, v0, v6, v7}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {p1, v0, p2}, Ldb;->m(ILjava/lang/Object;)V

    invoke-virtual {p1}, Lfc0;->h()V

    goto :goto_4

    :cond_2
    sget-object v7, Lk9;->e:Lio;

    if-eq v6, v7, :cond_8

    if-nez v6, :cond_3

    goto :goto_3

    :cond_3
    instance-of v7, v6, Lfo0;

    if-nez v7, :cond_6

    instance-of v7, v6, Lgo0;

    if-eqz v7, :cond_4

    goto :goto_1

    :cond_4
    sget-object v7, Lk9;->g:Lio;

    if-eq v6, v7, :cond_a

    sget-object v8, Lk9;->f:Lio;

    if-ne v6, v8, :cond_5

    goto :goto_5

    :cond_5
    if-eq v6, v7, :cond_1

    goto :goto_4

    :cond_6
    :goto_1
    invoke-virtual {p0}, Li9;->h()J

    move-result-wide v7

    cmp-long v7, v4, v7

    if-ltz v7, :cond_a

    instance-of v7, v6, Lgo0;

    if-eqz v7, :cond_7

    move-object v7, v6

    check-cast v7, Lgo0;

    iget-object v7, v7, Lgo0;->a:Lfo0;

    goto :goto_2

    :cond_7
    move-object v7, v6

    check-cast v7, Lfo0;

    :goto_2
    sget-object v8, Lk9;->l:Lio;

    invoke-virtual {p1, v0, v6, v8}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-static {p3, v7}, Lhu;->x(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p1, v0, p2}, Ldb;->m(ILjava/lang/Object;)V

    invoke-virtual {p1}, Lfc0;->h()V

    goto :goto_4

    :cond_8
    :goto_3
    sget-object v7, Lk9;->l:Lio;

    invoke-virtual {p1, v0, v6, v7}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {p1}, Lfc0;->h()V

    :goto_4
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_9
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v4, Lpd;->b:J

    invoke-virtual {v0, p1, v4, v5}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lpd;

    check-cast p1, Ldb;

    if-nez p1, :cond_0

    :cond_a
    :goto_5
    if-eqz p3, :cond_1c

    instance-of p1, p3, Ljava/util/ArrayList;

    if-nez p1, :cond_b

    check-cast p3, Lfo0;

    invoke-virtual {p0, p3, v1}, Li9;->r(Lfo0;Z)V

    goto/16 :goto_a

    :cond_b
    check-cast p3, Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v2

    :goto_6
    if-ge v3, p1, :cond_1c

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lfo0;

    invoke-virtual {p0, p2, v1}, Li9;->r(Lfo0;Z)V

    add-int/lit8 p1, p1, -0x1

    goto :goto_6

    :cond_c
    const-string p0, "unexpected close status: "

    invoke-static {v0, p0}, Lae0;->d(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_d
    and-long/2addr p1, v4

    invoke-virtual {p0, p1, p2}, Li9;->b(J)Ldb;

    if-eqz p3, :cond_1c

    :cond_e
    :goto_7
    sget-object p1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide p2, Li9;->k:J

    invoke-virtual {p1, p0, p2, p3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldb;

    invoke-virtual {p0}, Li9;->h()J

    move-result-wide v7

    invoke-virtual {p0}, Li9;->j()J

    move-result-wide v3

    cmp-long v3, v3, v7

    if-gtz v3, :cond_f

    goto/16 :goto_a

    :cond_f
    sget v3, Lk9;->b:I

    int-to-long v3, v3

    div-long v5, v7, v3

    iget-wide v9, v0, Lfc0;->d:J

    cmp-long v9, v9, v5

    if-eqz v9, :cond_10

    invoke-virtual {p0, v5, v6, v0}, Li9;->e(JLdb;)Ldb;

    move-result-object v0

    if-nez v0, :cond_10

    invoke-virtual {p1, p0, p2, p3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldb;

    iget-wide p1, p1, Lfc0;->d:J

    cmp-long p1, p1, v5

    if-gez p1, :cond_e

    goto :goto_a

    :cond_10
    invoke-virtual {v0}, Lpd;->a()V

    rem-long p1, v7, v3

    long-to-int p1, p1

    :cond_11
    invoke-virtual {v0, p1}, Ldb;->k(I)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_1a

    sget-object p3, Lk9;->e:Lio;

    if-ne p2, p3, :cond_12

    goto :goto_8

    :cond_12
    sget-object p1, Lk9;->d:Lio;

    if-ne p2, p1, :cond_13

    goto :goto_b

    :cond_13
    sget-object p1, Lk9;->j:Lio;

    if-ne p2, p1, :cond_14

    goto :goto_9

    :cond_14
    sget-object p1, Lk9;->l:Lio;

    if-ne p2, p1, :cond_15

    goto :goto_9

    :cond_15
    sget-object p1, Lk9;->i:Lio;

    if-ne p2, p1, :cond_16

    goto :goto_9

    :cond_16
    sget-object p1, Lk9;->h:Lio;

    if-ne p2, p1, :cond_17

    goto :goto_9

    :cond_17
    sget-object p1, Lk9;->g:Lio;

    if-ne p2, p1, :cond_18

    goto :goto_b

    :cond_18
    sget-object p1, Lk9;->f:Lio;

    if-ne p2, p1, :cond_19

    goto :goto_9

    :cond_19
    invoke-virtual {p0}, Li9;->h()J

    move-result-wide p1

    cmp-long p1, v7, p1

    if-nez p1, :cond_1b

    goto :goto_b

    :cond_1a
    :goto_8
    sget-object p3, Lk9;->h:Lio;

    invoke-virtual {v0, p1, p2, p3}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_11

    invoke-virtual {p0}, Li9;->d()V

    :cond_1b
    :goto_9
    const-wide/16 p1, 0x1

    add-long v9, v7, p1

    sget-object v3, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v5, Li9;->l:J

    move-object v4, p0

    invoke-virtual/range {v3 .. v10}, Lsun/misc/Unsafe;->compareAndSwapLong(Ljava/lang/Object;JJJ)Z

    goto/16 :goto_7

    :cond_1c
    :goto_a
    return v2

    :cond_1d
    :goto_b
    return v1
.end method

.method public final n()V
    .locals 3

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Li9;->n:J

    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Li9;->m(JZ)Z

    return-void
.end method

.method public o()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final p()Z
    .locals 4

    invoke-virtual {p0}, Li9;->g()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_1

    const-wide v2, 0x7fffffffffffffffL

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public final q(JLdb;)V
    .locals 6

    :goto_0
    iget-wide v0, p3, Lfc0;->d:J

    cmp-long v0, v0, p1

    if-gez v0, :cond_1

    invoke-virtual {p3}, Lpd;->b()Lpd;

    move-result-object v0

    check-cast v0, Ldb;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    move-object p3, v0

    goto :goto_0

    :cond_1
    :goto_1
    move-object v5, p3

    :goto_2
    invoke-virtual {v5}, Lfc0;->c()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v5}, Lpd;->b()Lpd;

    move-result-object p1

    check-cast p1, Ldb;

    if-nez p1, :cond_2

    goto :goto_3

    :cond_2
    move-object v5, p1

    goto :goto_2

    :cond_3
    :goto_3
    sget-object p1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide p2, Li9;->i:J

    invoke-virtual {p1, p0, p2, p3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Lfc0;

    iget-wide v0, v4, Lfc0;->d:J

    iget-wide v2, v5, Lfc0;->d:J

    cmp-long p1, v0, v2

    if-ltz p1, :cond_4

    goto :goto_5

    :cond_4
    invoke-virtual {v5}, Lfc0;->i()Z

    move-result p1

    if-nez p1, :cond_5

    move-object p3, v5

    goto :goto_1

    :cond_5
    :goto_4
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Li9;->i:J

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    invoke-virtual {v4}, Lfc0;->e()Z

    move-result p0

    if-eqz p0, :cond_6

    invoke-virtual {v4}, Lpd;->d()V

    :cond_6
    :goto_5
    return-void

    :cond_7
    invoke-virtual {v0, v1, p2, p3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v4, :cond_9

    invoke-virtual {v5}, Lfc0;->e()Z

    move-result p0

    if-eqz p0, :cond_8

    invoke-virtual {v5}, Lpd;->d()V

    :cond_8
    move-object p0, v1

    goto :goto_3

    :cond_9
    move-object p0, v1

    goto :goto_4
.end method

.method public final r(Lfo0;Z)V
    .locals 3

    instance-of v0, p1, Lw9;

    sget-wide v1, Li9;->g:J

    if-eqz v0, :cond_2

    check-cast p1, Lqf;

    if-eqz p2, :cond_0

    sget-object p2, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {p2, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Throwable;

    if-nez p0, :cond_1

    new-instance p0, Ltb;

    const-string p2, "Channel was closed"

    invoke-direct {p0, p2}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Li9;->i()Ljava/lang/Throwable;

    move-result-object p0

    :cond_1
    :goto_0
    new-instance p2, Lx80;

    invoke-direct {p2, p0}, Lx80;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {p1, p2}, Lqf;->e(Ljava/lang/Object;)V

    return-void

    :cond_2
    instance-of p0, p1, Lh9;

    if-eqz p0, :cond_4

    check-cast p1, Lh9;

    iget-object p0, p1, Lh9;->d:Ly9;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p2, 0x0

    iput-object p2, p1, Lh9;->d:Ly9;

    sget-object p2, Lk9;->l:Lio;

    iput-object p2, p1, Lh9;->c:Ljava/lang/Object;

    iget-object p1, p1, Lh9;->f:Lrd;

    sget-object p2, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {p2, p1, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    if-nez p1, :cond_3

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ly9;->e(Ljava/lang/Object;)V

    return-void

    :cond_3
    new-instance p2, Lx80;

    invoke-direct {p2, p1}, Lx80;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0, p2}, Ly9;->e(Ljava/lang/Object;)V

    return-void

    :cond_4
    const-string p0, "Unexpected waiter: "

    invoke-static {p1, p0}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final s(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 3

    instance-of p0, p1, Lh9;

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p0, :cond_1

    check-cast p1, Lh9;

    iget-object p0, p1, Lh9;->d:Ly9;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v2, p1, Lh9;->d:Ly9;

    iput-object p2, p1, Lh9;->c:Ljava/lang/Object;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object p2, Lk9;->a:Ldb;

    invoke-virtual {p0, p1, v2}, Ly9;->j(Ljava/lang/Object;Lxr;)Lio;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Ly9;->l(Ljava/lang/Object;)V

    return v1

    :cond_0
    return v0

    :cond_1
    instance-of p0, p1, Lw9;

    if-eqz p0, :cond_3

    check-cast p1, Lw9;

    sget-object p0, Lk9;->a:Ldb;

    invoke-interface {p1, p2, v2}, Lw9;->j(Ljava/lang/Object;Lxr;)Lio;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-interface {p1, p0}, Lw9;->l(Ljava/lang/Object;)V

    return v1

    :cond_2
    return v0

    :cond_3
    const-string p0, "Unexpected receiver type: "

    invoke-static {p1, p0}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v3, Li9;->n:J

    invoke-virtual {v2, v0, v3, v4}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v3

    const/16 v5, 0x3c

    shr-long/2addr v3, v5

    long-to-int v3, v3

    const/4 v4, 0x3

    const/4 v5, 0x2

    if-eq v3, v5, :cond_1

    if-eq v3, v4, :cond_0

    goto :goto_0

    :cond_0
    const-string v3, "cancelled,"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const-string v3, "closed,"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "capacity="

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v6, v0, Li9;->a:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v6, 0x2c

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "data=["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v3, v4, [Ldb;

    sget-wide v7, Li9;->k:J

    invoke-virtual {v2, v0, v7, v8}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    const/4 v7, 0x0

    aput-object v4, v3, v7

    sget-wide v8, Li9;->m:J

    invoke-virtual {v2, v0, v8, v9}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    const/4 v8, 0x1

    aput-object v4, v3, v8

    sget-wide v9, Li9;->i:J

    invoke-virtual {v2, v0, v9, v10}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v3, v5

    invoke-static {v3}, Lgc;->a0([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ldb;

    sget-object v9, Lk9;->a:Ldb;

    if-eq v5, v9, :cond_2

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_16

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    move-object v4, v3

    check-cast v4, Ldb;

    iget-wide v4, v4, Lfc0;->d:J

    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Ldb;

    iget-wide v10, v10, Lfc0;->d:J

    cmp-long v12, v4, v10

    if-lez v12, :cond_6

    move-object v3, v9

    move-wide v4, v10

    :cond_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_5

    :goto_2
    check-cast v3, Ldb;

    invoke-virtual {v0}, Li9;->h()J

    move-result-wide v9

    invoke-virtual {v0}, Li9;->j()J

    move-result-wide v11

    :goto_3
    sget v0, Lk9;->b:I

    move v2, v7

    :goto_4
    if-ge v2, v0, :cond_11

    iget-wide v4, v3, Lfc0;->d:J

    sget v13, Lk9;->b:I

    int-to-long v13, v13

    mul-long/2addr v4, v13

    int-to-long v13, v2

    add-long/2addr v4, v13

    cmp-long v13, v4, v11

    if-ltz v13, :cond_7

    cmp-long v14, v4, v9

    if-gez v14, :cond_12

    :cond_7
    invoke-virtual {v3, v2}, Ldb;->k(I)Ljava/lang/Object;

    move-result-object v14

    iget-object v15, v3, Ldb;->h:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    mul-int/lit8 v7, v2, 0x2

    invoke-virtual {v15, v7}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    instance-of v15, v14, Lw9;

    if-eqz v15, :cond_a

    cmp-long v4, v4, v9

    if-gez v4, :cond_8

    if-ltz v13, :cond_8

    const-string v4, "receive"

    goto/16 :goto_6

    :cond_8
    if-gez v13, :cond_9

    if-ltz v4, :cond_9

    const-string v4, "send"

    goto :goto_6

    :cond_9
    const-string v4, "cont"

    goto :goto_6

    :cond_a
    instance-of v4, v14, Lgo0;

    if-eqz v4, :cond_b

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "EB("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v5, 0x29

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_6

    :cond_b
    sget-object v4, Lk9;->f:Lio;

    invoke-static {v14, v4}, Lhu;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e

    sget-object v4, Lk9;->g:Lio;

    invoke-static {v14, v4}, Lhu;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    goto :goto_5

    :cond_c
    if-eqz v14, :cond_10

    sget-object v4, Lk9;->e:Lio;

    invoke-virtual {v14, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    sget-object v4, Lk9;->i:Lio;

    invoke-virtual {v14, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    sget-object v4, Lk9;->h:Lio;

    invoke-virtual {v14, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    sget-object v4, Lk9;->k:Lio;

    invoke-virtual {v14, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    sget-object v4, Lk9;->j:Lio;

    invoke-virtual {v14, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    sget-object v4, Lk9;->l:Lio;

    invoke-virtual {v14, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    goto :goto_7

    :cond_d
    invoke-virtual {v14}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_6

    :cond_e
    :goto_5
    const-string v4, "resuming_sender"

    :goto_6
    if-eqz v7, :cond_f

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v13, "("

    invoke-direct {v5, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "),"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    :cond_f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_10
    :goto_7
    add-int/lit8 v2, v2, 0x1

    const/4 v7, 0x0

    goto/16 :goto_4

    :cond_11
    invoke-virtual {v3}, Lpd;->b()Lpd;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ldb;

    if-nez v3, :cond_15

    :cond_12
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    sub-int/2addr v0, v8

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    if-ne v0, v6, :cond_13

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    sub-int/2addr v0, v8

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_13
    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_14
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "Char sequence is empty."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    const/4 v7, 0x0

    goto/16 :goto_3

    :cond_16
    invoke-static {}, Lbv;->b()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public u(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    sget-object v8, Lch;->b:Lcb;

    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Li9;->n:J

    invoke-virtual {v1, v0, v2, v3}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v2

    const/4 v9, 0x0

    invoke-virtual {v0, v2, v3, v9}, Li9;->m(JZ)Z

    move-result v4

    const/4 v10, 0x1

    const-wide v11, 0xfffffffffffffffL

    if-eqz v4, :cond_0

    move v2, v9

    goto :goto_0

    :cond_0
    and-long/2addr v2, v11

    invoke-virtual {v0, v2, v3}, Li9;->a(J)Z

    move-result v2

    xor-int/2addr v2, v10

    :goto_0
    if-eqz v2, :cond_1

    return-object v8

    :cond_1
    sget-object v6, Lk9;->j:Lio;

    sget-wide v2, Li9;->m:J

    invoke-virtual {v1, v0, v2, v3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldb;

    :goto_1
    sget-object v2, Li9;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v2

    and-long v4, v2, v11

    invoke-virtual {v0, v2, v3, v9}, Li9;->m(JZ)Z

    move-result v7

    sget v13, Lk9;->b:I

    int-to-long v2, v13

    div-long v14, v4, v2

    rem-long v2, v4, v2

    long-to-int v2, v2

    iget-wide v11, v1, Lfc0;->d:J

    cmp-long v3, v11, v14

    if-eqz v3, :cond_4

    invoke-virtual {v0, v14, v15, v1}, Li9;->f(JLdb;)Ldb;

    move-result-object v3

    if-nez v3, :cond_3

    if-eqz v7, :cond_2

    invoke-virtual {v0}, Li9;->i()Ljava/lang/Throwable;

    move-result-object v0

    new-instance v1, Lbb;

    invoke-direct {v1, v0}, Lbb;-><init>(Ljava/lang/Throwable;)V

    return-object v1

    :cond_2
    const-wide v11, 0xfffffffffffffffL

    goto :goto_1

    :cond_3
    move-object v1, v3

    :cond_4
    move-object/from16 v3, p1

    invoke-virtual/range {v0 .. v7}, Li9;->w(Ldb;ILjava/lang/Object;JLjava/lang/Object;Z)I

    move-result v11

    sget-object v0, Lzk0;->a:Lzk0;

    if-eqz v11, :cond_e

    if-eq v11, v10, :cond_d

    const/4 v0, 0x2

    const/4 v3, 0x0

    if-eq v11, v0, :cond_9

    const/4 v0, 0x3

    if-eq v11, v0, :cond_8

    const/4 v0, 0x4

    if-eq v11, v0, :cond_6

    const/4 v0, 0x5

    if-eq v11, v0, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v1}, Lpd;->a()V

    :goto_2
    const-wide v11, 0xfffffffffffffffL

    move-object/from16 v0, p0

    goto :goto_1

    :cond_6
    invoke-virtual/range {p0 .. p0}, Li9;->h()J

    move-result-wide v2

    cmp-long v0, v4, v2

    if-gez v0, :cond_7

    invoke-virtual {v1}, Lpd;->a()V

    :cond_7
    invoke-virtual/range {p0 .. p0}, Li9;->i()Ljava/lang/Throwable;

    move-result-object v0

    new-instance v1, Lbb;

    invoke-direct {v1, v0}, Lbb;-><init>(Ljava/lang/Throwable;)V

    return-object v1

    :cond_8
    const-string v0, "unexpected"

    invoke-static {v0}, Lbv;->s(Ljava/lang/String;)V

    return-object v3

    :cond_9
    if-eqz v7, :cond_a

    invoke-virtual {v1}, Lfc0;->h()V

    invoke-virtual/range {p0 .. p0}, Li9;->i()Ljava/lang/Throwable;

    move-result-object v0

    new-instance v1, Lbb;

    invoke-direct {v1, v0}, Lbb;-><init>(Ljava/lang/Throwable;)V

    return-object v1

    :cond_a
    instance-of v0, v6, Lfo0;

    if-eqz v0, :cond_b

    move-object v3, v6

    check-cast v3, Lfo0;

    :cond_b
    if-eqz v3, :cond_c

    add-int/2addr v2, v13

    invoke-interface {v3, v1, v2}, Lfo0;->a(Lfc0;I)V

    :cond_c
    invoke-virtual {v1}, Lfc0;->h()V

    return-object v8

    :cond_d
    return-object v0

    :cond_e
    invoke-virtual {v1}, Lpd;->a()V

    return-object v0
.end method

.method public final v(Ldb;IJLh9;)Ljava/lang/Object;
    .locals 9

    iget-object v0, p1, Ldb;->h:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {p1, p2}, Ldb;->k(I)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    const-wide v3, 0xfffffffffffffffL

    sget-wide v5, Li9;->n:J

    if-nez v1, :cond_1

    sget-object v7, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v7, p0, v5, v6}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v7

    and-long/2addr v7, v3

    cmp-long v7, p3, v7

    if-ltz v7, :cond_2

    if-nez p5, :cond_0

    sget-object p0, Lk9;->n:Lio;

    return-object p0

    :cond_0
    invoke-virtual {p1, p2, v1, p5}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Li9;->d()V

    sget-object p0, Lk9;->m:Lio;

    return-object p0

    :cond_1
    sget-object v7, Lk9;->d:Lio;

    if-ne v1, v7, :cond_2

    sget-object v7, Lk9;->i:Lio;

    invoke-virtual {p1, p2, v1, v7}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Li9;->d()V

    mul-int/lit8 p0, p2, 0x2

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p2, v2}, Ldb;->m(ILjava/lang/Object;)V

    return-object p0

    :cond_2
    invoke-virtual {p1, p2}, Ldb;->k(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_b

    sget-object v7, Lk9;->e:Lio;

    if-ne v1, v7, :cond_3

    goto :goto_0

    :cond_3
    sget-object v7, Lk9;->d:Lio;

    if-ne v1, v7, :cond_4

    sget-object v7, Lk9;->i:Lio;

    invoke-virtual {p1, p2, v1, v7}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Li9;->d()V

    mul-int/lit8 p0, p2, 0x2

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p2, v2}, Ldb;->m(ILjava/lang/Object;)V

    return-object p0

    :cond_4
    sget-object v7, Lk9;->j:Lio;

    if-ne v1, v7, :cond_5

    sget-object p0, Lk9;->o:Lio;

    return-object p0

    :cond_5
    sget-object v8, Lk9;->h:Lio;

    if-ne v1, v8, :cond_6

    sget-object p0, Lk9;->o:Lio;

    return-object p0

    :cond_6
    sget-object v8, Lk9;->l:Lio;

    if-ne v1, v8, :cond_7

    invoke-virtual {p0}, Li9;->d()V

    sget-object p0, Lk9;->o:Lio;

    return-object p0

    :cond_7
    sget-object v8, Lk9;->g:Lio;

    if-eq v1, v8, :cond_2

    sget-object v8, Lk9;->f:Lio;

    invoke-virtual {p1, p2, v1, v8}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    instance-of p3, v1, Lgo0;

    if-eqz p3, :cond_8

    check-cast v1, Lgo0;

    iget-object v1, v1, Lgo0;->a:Lfo0;

    :cond_8
    invoke-static {v1}, Li9;->t(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_9

    sget-object p3, Lk9;->i:Lio;

    invoke-virtual {p1, p2, p3}, Ldb;->n(ILjava/lang/Object;)V

    invoke-virtual {p0}, Li9;->d()V

    mul-int/lit8 p0, p2, 0x2

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p2, v2}, Ldb;->m(ILjava/lang/Object;)V

    return-object p0

    :cond_9
    invoke-virtual {p1, p2, v7}, Ldb;->n(ILjava/lang/Object;)V

    invoke-virtual {p1}, Lfc0;->h()V

    if-eqz p3, :cond_a

    invoke-virtual {p0}, Li9;->d()V

    :cond_a
    sget-object p0, Lk9;->o:Lio;

    return-object p0

    :cond_b
    :goto_0
    sget-object v7, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v7, p0, v5, v6}, Lsun/misc/Unsafe;->getLongVolatile(Ljava/lang/Object;J)J

    move-result-wide v7

    and-long/2addr v7, v3

    cmp-long v7, p3, v7

    if-gez v7, :cond_c

    sget-object v7, Lk9;->h:Lio;

    invoke-virtual {p1, p2, v1, v7}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Li9;->d()V

    sget-object p0, Lk9;->o:Lio;

    return-object p0

    :cond_c
    if-nez p5, :cond_d

    sget-object p0, Lk9;->n:Lio;

    return-object p0

    :cond_d
    invoke-virtual {p1, p2, v1, p5}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Li9;->d()V

    sget-object p0, Lk9;->m:Lio;

    return-object p0
.end method

.method public final w(Ldb;ILjava/lang/Object;JLjava/lang/Object;Z)I
    .locals 4

    invoke-virtual {p1, p2, p3}, Ldb;->m(ILjava/lang/Object;)V

    if-eqz p7, :cond_0

    invoke-virtual/range {p0 .. p7}, Li9;->x(Ldb;ILjava/lang/Object;JLjava/lang/Object;Z)I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p1, p2}, Ldb;->k(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_3

    invoke-virtual {p0, p4, p5}, Li9;->a(J)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lk9;->d:Lio;

    invoke-virtual {p1, p2, v2, v0}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    return v1

    :cond_1
    if-nez p6, :cond_2

    const/4 p0, 0x3

    return p0

    :cond_2
    invoke-virtual {p1, p2, v2, p6}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 p0, 0x2

    return p0

    :cond_3
    instance-of v3, v0, Lfo0;

    if-eqz v3, :cond_6

    invoke-virtual {p1, p2, v2}, Ldb;->m(ILjava/lang/Object;)V

    invoke-virtual {p0, v0, p3}, Li9;->s(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    sget-object p0, Lk9;->i:Lio;

    invoke-virtual {p1, p2, p0}, Ldb;->n(ILjava/lang/Object;)V

    const/4 p0, 0x0

    return p0

    :cond_4
    sget-object p0, Lk9;->k:Lio;

    iget-object p3, p1, Ldb;->h:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    mul-int/lit8 p4, p2, 0x2

    add-int/2addr p4, v1

    invoke-virtual {p3, p4, p0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->getAndSet(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    if-eq p3, p0, :cond_5

    invoke-virtual {p1, p2, v1}, Ldb;->l(IZ)V

    :cond_5
    const/4 p0, 0x5

    return p0

    :cond_6
    invoke-virtual/range {p0 .. p7}, Li9;->x(Ldb;ILjava/lang/Object;JLjava/lang/Object;Z)I

    move-result p0

    return p0
.end method

.method public final x(Ldb;ILjava/lang/Object;JLjava/lang/Object;Z)I
    .locals 5

    :cond_0
    invoke-virtual {p1, p2}, Ldb;->k(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_4

    invoke-virtual {p0, p4, p5}, Li9;->a(J)Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p7, :cond_1

    sget-object v0, Lk9;->d:Lio;

    invoke-virtual {p1, p2, v3, v0}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_1
    if-eqz p7, :cond_2

    sget-object v0, Lk9;->j:Lio;

    invoke-virtual {p1, p2, v3, v0}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lfc0;->h()V

    return v1

    :cond_2
    if-nez p6, :cond_3

    const/4 p0, 0x3

    return p0

    :cond_3
    invoke-virtual {p1, p2, v3, p6}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x2

    return p0

    :cond_4
    sget-object v4, Lk9;->e:Lio;

    if-ne v0, v4, :cond_5

    sget-object v1, Lk9;->d:Lio;

    invoke-virtual {p1, p2, v0, v1}, Ldb;->j(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return v2

    :cond_5
    sget-object p4, Lk9;->k:Lio;

    const/4 p5, 0x5

    if-ne v0, p4, :cond_6

    invoke-virtual {p1, p2, v3}, Ldb;->m(ILjava/lang/Object;)V

    return p5

    :cond_6
    sget-object p6, Lk9;->h:Lio;

    if-ne v0, p6, :cond_7

    invoke-virtual {p1, p2, v3}, Ldb;->m(ILjava/lang/Object;)V

    return p5

    :cond_7
    sget-object p6, Lk9;->l:Lio;

    if-ne v0, p6, :cond_8

    invoke-virtual {p1, p2, v3}, Ldb;->m(ILjava/lang/Object;)V

    invoke-virtual {p0}, Li9;->n()V

    return v1

    :cond_8
    invoke-virtual {p1, p2, v3}, Ldb;->m(ILjava/lang/Object;)V

    instance-of p6, v0, Lgo0;

    if-eqz p6, :cond_9

    check-cast v0, Lgo0;

    iget-object v0, v0, Lgo0;->a:Lfo0;

    :cond_9
    invoke-virtual {p0, v0, p3}, Li9;->s(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    sget-object p0, Lk9;->i:Lio;

    invoke-virtual {p1, p2, p0}, Ldb;->n(ILjava/lang/Object;)V

    const/4 p0, 0x0

    return p0

    :cond_a
    iget-object p0, p1, Ldb;->h:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    mul-int/lit8 p3, p2, 0x2

    add-int/2addr p3, v2

    invoke-virtual {p0, p3, p4}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->getAndSet(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, p4, :cond_b

    invoke-virtual {p1, p2, v2}, Ldb;->l(IZ)V

    :cond_b
    return p5
.end method
