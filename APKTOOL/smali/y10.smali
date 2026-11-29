.class public final Ly10;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final k:Ljava/util/UUID;


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Ll90;

.field public c:Lcom/fastemulator/gba/Console;

.field public d:Lw10;

.field public e:Lm90;

.field public f:Lx10;

.field public g:Z

.field public h:Z

.field public i:I

.field public j:Ljava/nio/ByteBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "8b4e594c-f39c-457f-a4a4-a11c69f755c9"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Ly10;->k:Ljava/util/UUID;

    return-void
.end method

.method public constructor <init>(Lc3;Ll90;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly10;->a:Landroid/os/Handler;

    iput-object p2, p0, Ly10;->b:Ll90;

    return-void
.end method

.method public static a(SI)Ljava/nio/ByteBuffer;
    .locals 2

    add-int/lit8 v0, p1, 0x2

    sget v1, Lx10;->f:I

    add-int/lit8 p1, p1, 0x6

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final b(Ljava/io/InputStream;Ljava/io/OutputStream;)I
    .locals 8

    new-instance v0, Lm90;

    invoke-direct {v0, p1}, Lm90;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Ly10;->e:Lm90;

    new-instance p1, Lx10;

    invoke-direct {p1, p2}, Lx10;-><init>(Ljava/io/OutputStream;)V

    iput-object p1, p0, Ly10;->f:Lx10;

    iget-boolean p1, p0, Ly10;->g:Z

    const/4 p2, 0x4

    const/4 v0, 0x6

    const/4 v1, 0x1

    if-nez p1, :cond_0

    invoke-static {v1, p2}, Ly10;->a(SI)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v2, p0, Ly10;->f:Lx10;

    invoke-virtual {v2, p1}, Lx10;->b(Ljava/nio/ByteBuffer;)V

    :cond_0
    iget-object p1, p0, Ly10;->e:Lm90;

    invoke-virtual {p1}, Lm90;->I()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v1, :cond_1

    goto/16 :goto_1

    :cond_1
    iget-boolean v2, p0, Ly10;->g:Z

    if-eqz v2, :cond_3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    if-eq p1, v0, :cond_2

    goto/16 :goto_1

    :cond_2
    invoke-static {v1, p2}, Ly10;->a(SI)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v2, p0, Ly10;->f:Lx10;

    invoke-virtual {v2, p1}, Lx10;->b(Ljava/nio/ByteBuffer;)V

    :cond_3
    iget-object p1, p0, Ly10;->a:Landroid/os/Handler;

    const/4 v2, 0x3

    invoke-virtual {p1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    iget-object p1, p0, Ly10;->e:Lm90;

    invoke-virtual {p1}, Lm90;->I()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    if-eq v4, v3, :cond_4

    goto/16 :goto_1

    :cond_4
    const/16 v4, 0x20

    new-array v4, v4, [B

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    new-array v5, v5, [B

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v4}, Ljava/lang/String;-><init>([B)V

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([B)V

    iget-object v5, p0, Ly10;->b:Ll90;

    iget-object v5, v5, Ll90;->a:Ljava/lang/Object;

    check-cast v5, Lt90;

    new-instance v6, Li90;

    const/4 v7, 0x0

    invoke-direct {v6, v4, v7}, Li90;-><init>(Ljava/lang/String;I)V

    invoke-static {v5, v1, v7, v6}, Lv90;->H(Lt90;ZZLir;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ld90;

    iget-object v5, p0, Ly10;->a:Landroid/os/Handler;

    if-eqz v4, :cond_5

    iget-object v4, v4, Ld90;->b:Landroid/net/Uri;

    goto :goto_0

    :cond_5
    const/4 v4, 0x0

    :goto_0
    new-array v6, v3, [Ljava/lang/Object;

    aput-object p1, v6, v7

    aput-object v4, v6, v1

    invoke-virtual {v5, p2, v6}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    monitor-enter p0

    :try_start_0
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    iget p1, p1, Landroid/os/Message;->what:I

    iput p1, p0, Ly10;->i:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_6
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V

    iget p1, p0, Ly10;->i:I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p1, :cond_6

    monitor-exit p0

    iget-object p1, p0, Ly10;->e:Lm90;

    invoke-virtual {p1}, Lm90;->I()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    if-eq p1, v2, :cond_7

    goto :goto_1

    :cond_7
    iget-boolean p1, p0, Ly10;->g:Z

    const/4 p2, 0x5

    if-nez p1, :cond_8

    iget-object p1, p0, Ly10;->a:Landroid/os/Handler;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_8
    iget-object p1, p0, Ly10;->e:Lm90;

    invoke-virtual {p1}, Lm90;->I()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    if-eq v4, v0, :cond_9

    :goto_1
    return v3

    :cond_9
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    new-array v0, v0, [B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    iget-object p1, p0, Ly10;->c:Lcom/fastemulator/gba/Console;

    invoke-virtual {p1, v0}, Lcom/fastemulator/gba/Console;->loadStateFromMemory([B)I

    move-result p1

    const/4 v0, -0x5

    if-eq p1, v0, :cond_b

    if-eqz p1, :cond_a

    move v2, v1

    goto :goto_2

    :cond_a
    move v2, v7

    :cond_b
    :goto_2
    if-eqz v2, :cond_c

    return v2

    :cond_c
    iget-boolean p1, p0, Ly10;->g:Z

    if-eqz p1, :cond_d

    iget-object p1, p0, Ly10;->a:Landroid/os/Handler;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_d
    iget-object p1, p0, Ly10;->a:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :goto_3
    :try_start_2
    iget-object p1, p0, Ly10;->e:Lm90;

    invoke-virtual {p1}, Lm90;->I()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ly10;->c(Ljava/nio/ByteBuffer;)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :catch_0
    return v7

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_1
    :try_start_3
    iput v7, p0, Ly10;->i:I

    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1

    :goto_4
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public final declared-synchronized c(Ljava/nio/ByteBuffer;)V
    .locals 1

    monitor-enter p0

    :goto_0
    :try_start_0
    iget-object v0, p0, Ly10;->j:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->wait()V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    iput-object p1, p0, Ly10;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final d(Lw10;)V
    .locals 1

    iget-object v0, p0, Ly10;->d:Lw10;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Ly10;->h:Z

    iput-object p1, p0, Ly10;->d:Lw10;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public final e()V
    .locals 3

    :goto_0
    monitor-enter p0

    :goto_1
    :try_start_0
    iget-object v0, p0, Ly10;->j:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->wait()V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Ly10;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_3

    const/4 v2, 0x5

    if-eq v1, v2, :cond_2

    const/4 v2, 0x6

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    new-array v1, v1, [B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Ly10;->c:Lcom/fastemulator/gba/Console;

    invoke-virtual {v0, v1}, Lcom/fastemulator/gba/Console;->loadStateFromMemory([B)I

    goto :goto_0

    :cond_2
    iget-object v0, p0, Ly10;->c:Lcom/fastemulator/gba/Console;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/fastemulator/gba/Console;->reset(Z)V

    goto :goto_0

    :cond_3
    iget-object p0, p0, Ly10;->c:Lcom/fastemulator/gba/Console;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/Console;->setKeys(I)V

    return-void

    :goto_2
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
