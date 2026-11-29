.class public final Lzv;
.super Lgg;
.source "MyBoy"

# interfaces
.implements Lfi;


# static fields
.field public static final synthetic p:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

.field public static final synthetic q:J


# instance fields
.field public final synthetic f:Lfi;

.field public final g:Lgg;

.field public final i:I

.field public final j:Lvx;

.field public final o:Ljava/lang/Object;

.field private volatile synthetic runningWorkers$volatile:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-class v0, Lzv;

    const-string v1, "runningWorkers$volatile"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v2

    sput-object v2, Lzv;->p:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    sget-object v2, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v2, v0}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v0

    sput-wide v0, Lzv;->q:J

    return-void
.end method

.method public constructor <init>(Lgg;I)V
    .locals 1

    invoke-direct {p0}, Lgg;-><init>()V

    instance-of v0, p1, Lfi;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lfi;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    sget-object v0, Lgh;->a:Lfi;

    :cond_1
    iput-object v0, p0, Lzv;->f:Lfi;

    iput-object p1, p0, Lzv;->g:Lgg;

    iput p2, p0, Lzv;->i:I

    new-instance p1, Lvx;

    invoke-direct {p1}, Lvx;-><init>()V

    iput-object p1, p0, Lzv;->j:Lvx;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzv;->o:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final d(JLxh0;Ldg;)Lej;
    .locals 0

    iget-object p0, p0, Lzv;->f:Lfi;

    invoke-interface {p0, p1, p2, p3, p4}, Lfi;->d(JLxh0;Ldg;)Lej;

    move-result-object p0

    return-object p0
.end method

.method public final t(Ldg;Ljava/lang/Runnable;)V
    .locals 4

    iget-object p1, p0, Lzv;->j:Lvx;

    invoke-virtual {p1, p2}, Lvx;->a(Ljava/lang/Runnable;)Z

    sget-object p1, Lzv;->p:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    sget-object p2, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v0, Lzv;->q:J

    invoke-virtual {p2, p0, v0, v1}, Lsun/misc/Unsafe;->getIntVolatile(Ljava/lang/Object;J)I

    move-result v2

    iget v3, p0, Lzv;->i:I

    if-ge v2, v3, :cond_2

    iget-object v2, p0, Lzv;->o:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    invoke-virtual {p2, p0, v0, v1}, Lsun/misc/Unsafe;->getIntVolatile(Ljava/lang/Object;J)I

    move-result p2

    iget v0, p0, Lzv;->i:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lt p2, v0, :cond_0

    monitor-exit v2

    return-void

    :cond_0
    :try_start_1
    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v2

    invoke-virtual {p0}, Lzv;->w()Ljava/lang/Runnable;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    new-instance p2, Lv1;

    const/4 v0, 0x5

    invoke-direct {p2, v0, p0, p1}, Lv1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, Lzv;->g:Lgg;

    invoke-virtual {p1, p0, p2}, Lgg;->t(Ldg;Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v2

    throw p0

    :cond_2
    :goto_0
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lzv;->g:Lgg;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ".limitedParallelism("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lzv;->i:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final w()Ljava/lang/Runnable;
    .locals 3

    :goto_0
    iget-object v0, p0, Lzv;->j:Lvx;

    invoke-virtual {v0}, Lvx;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    if-nez v0, :cond_1

    iget-object v0, p0, Lzv;->o:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lzv;->p:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->decrementAndGet(Ljava/lang/Object;)I

    iget-object v2, p0, Lzv;->j:Lvx;

    invoke-virtual {v2}, Lvx;->c()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    :try_start_1
    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_1
    return-object v0
.end method
