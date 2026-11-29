.class public abstract Lw10;
.super Ljava/lang/Thread;
.source "MyBoy"


# instance fields
.field public final synthetic c:Ly10;


# direct methods
.method public constructor <init>(Ly10;)V
    .locals 0

    iput-object p1, p0, Lw10;->c:Ly10;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a()V
.end method

.method public abstract b()I
.end method

.method public final run()V
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Lw10;->b()I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x1

    :goto_0
    iget-object p0, p0, Lw10;->c:Ly10;

    iget-boolean v1, p0, Ly10;->h:Z

    if-nez v1, :cond_0

    iget-object p0, p0, Ly10;->a:Landroid/os/Handler;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :cond_0
    return-void
.end method
