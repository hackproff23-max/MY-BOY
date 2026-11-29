.class public final Lhm;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public a:Lbm;

.field public b:Lgm;

.field public c:Lfm;

.field public d:Lea0;

.field public final e:Ljava/nio/ByteBuffer;

.field public f:Landroid/media/AudioTrack;

.field public volatile g:I

.field public h:I

.field public i:F

.field public j:I

.field public k:I

.field public l:Le80;

.field public m:Lf80;

.field public final n:Lcom/fastemulator/gba/Link;

.field public o:Z

.field public volatile p:I

.field public q:Ljava/lang/Runnable;

.field public r:Ly10;

.field public s:Z

.field public t:I

.field public final u:Ltq;

.field public final v:[S

.field public final w:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/Link;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x12c00

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lhm;->e:Ljava/nio/ByteBuffer;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lhm;->i:F

    const/4 v0, 0x0

    iput v0, p0, Lhm;->p:I

    new-instance v0, Ltq;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x2

    iput v1, v0, Ltq;->a:I

    const/16 v1, 0x3c

    iput v1, v0, Ltq;->b:I

    iput-object v0, p0, Lhm;->u:Ltq;

    const/16 v0, 0x2000

    new-array v0, v0, [S

    iput-object v0, p0, Lhm;->v:[S

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lh2;

    const/16 v2, 0xd

    invoke-direct {v1, p0, v2}, Lh2;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lhm;->w:Ljava/lang/Thread;

    iput-object p1, p0, Lhm;->n:Lcom/fastemulator/gba/Link;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static a(IZ)I
    .locals 1

    const v0, 0xf000

    and-int/2addr v0, p0

    if-eqz v0, :cond_4

    if-eqz p1, :cond_3

    and-int/lit16 p1, p0, 0x1000

    if-eqz p1, :cond_0

    or-int/lit8 p0, p0, 0x1

    :cond_0
    and-int/lit16 p1, p0, 0x2000

    if-eqz p1, :cond_1

    or-int/lit8 p0, p0, 0x2

    :cond_1
    and-int/lit16 p1, p0, 0x4000

    if-eqz p1, :cond_2

    or-int/lit16 p0, p0, 0x200

    :cond_2
    const p1, 0x8000

    and-int/2addr p1, p0

    if-eqz p1, :cond_3

    or-int/lit16 p0, p0, 0x100

    :cond_3
    const p1, -0xf001

    and-int/2addr p0, p1

    :cond_4
    return p0
.end method


# virtual methods
.method public final declared-synchronized b()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget v0, p0, Lhm;->p:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x2

    iput v0, p0, Lhm;->p:I

    iget-object v1, p0, Lhm;->w:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :catch_0
    :goto_0
    iget v1, p0, Lhm;->p:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v1, v0, :cond_0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    monitor-exit p0

    return-void

    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public final declared-synchronized c()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lhm;->o:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lhm;->n:Lcom/fastemulator/gba/Link;

    iget-object v0, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lhm;->m:Lf80;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget v0, p0, Lhm;->p:I

    if-nez v0, :cond_1

    const/4 v0, 0x3

    iput v0, p0, Lhm;->p:I

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    :catch_0
    :goto_0
    iget v1, p0, Lhm;->p:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v1, v0, :cond_1

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_2

    :cond_1
    monitor-exit p0

    return-void

    :cond_2
    :goto_1
    monitor-exit p0

    return-void

    :goto_2
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public final declared-synchronized d(Ljava/lang/Runnable;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lhm;->b()V

    iput-object p1, p0, Lhm;->q:Ljava/lang/Runnable;

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    :catch_0
    :goto_0
    iget-object p1, p0, Lhm;->q:Ljava/lang/Runnable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :try_start_2
    invoke-virtual {p0}, Lhm;->c()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    :goto_1
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public final e(Lgm;)V
    .locals 0

    iput-object p1, p0, Lhm;->b:Lgm;

    iget-boolean p0, p0, Lhm;->o:Z

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lgm;->onStart()V

    :cond_0
    return-void
.end method
