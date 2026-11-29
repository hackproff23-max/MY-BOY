.class public final Lp7;
.super Llq0;
.source "MyBoy"


# static fields
.field public static volatile r:Lp7;

.field public static final s:Lo7;


# instance fields
.field public final q:Lei;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lo7;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lo7;-><init>(I)V

    sput-object v0, Lp7;->s:Lo7;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lei;

    invoke-direct {v0}, Lei;-><init>()V

    iput-object v0, p0, Lp7;->q:Lei;

    return-void
.end method

.method public static U()Lp7;
    .locals 2

    sget-object v0, Lp7;->r:Lp7;

    if-eqz v0, :cond_0

    sget-object v0, Lp7;->r:Lp7;

    return-object v0

    :cond_0
    const-class v0, Lp7;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lp7;->r:Lp7;

    if-nez v1, :cond_1

    new-instance v1, Lp7;

    invoke-direct {v1}, Lp7;-><init>()V

    sput-object v1, Lp7;->r:Lp7;

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_1
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Lp7;->r:Lp7;

    return-object v0

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method public final V(Ljava/lang/Runnable;)V
    .locals 2

    iget-object p0, p0, Lp7;->q:Lei;

    iget-object v0, p0, Lei;->s:Landroid/os/Handler;

    if-nez v0, :cond_1

    iget-object v0, p0, Lei;->q:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lei;->s:Landroid/os/Handler;

    if-nez v1, :cond_0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v1}, Lei;->U(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object v1

    iput-object v1, p0, Lei;->s:Landroid/os/Handler;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v0

    goto :goto_2

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_2
    iget-object p0, p0, Lei;->s:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
