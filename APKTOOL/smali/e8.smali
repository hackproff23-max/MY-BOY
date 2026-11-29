.class public final Le8;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static o:Landroid/os/Handler;


# instance fields
.field public final c:Lo00;

.field public volatile d:I

.field public final f:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final g:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public i:Z

.field public final synthetic j:Lf8;


# direct methods
.method public constructor <init>(Lf8;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le8;->j:Lf8;

    const/4 p1, 0x1

    iput p1, p0, Le8;->d:I

    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object p1, p0, Le8;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object p1, p0, Le8;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance p1, Ln00;

    invoke-direct {p1, p0}, Ln00;-><init>(Le8;)V

    new-instance v0, Lo00;

    invoke-direct {v0, p0, p1}, Lo00;-><init>(Le8;Ln00;)V

    iput-object v0, p0, Le8;->c:Lo00;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 3

    const-class v0, Le8;

    monitor-enter v0

    :try_start_0
    sget-object v1, Le8;->o:Landroid/os/Handler;

    if-nez v1, :cond_0

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Le8;->o:Landroid/os/Handler;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v0, Lv1;

    const/4 v2, 0x6

    invoke-direct {v0, v2, p0, p1}, Lv1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public final run()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Le8;->i:Z

    iget-object p0, p0, Le8;->j:Lf8;

    invoke-virtual {p0}, Lf8;->executePendingTask()V

    return-void
.end method
