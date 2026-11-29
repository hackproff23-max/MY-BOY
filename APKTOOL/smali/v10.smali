.class public final Lv10;
.super Lw10;
.source "MyBoy"


# instance fields
.field public final synthetic d:I

.field public final synthetic f:Ly10;

.field public g:Ljava/lang/Object;

.field public i:Ljava/io/Closeable;


# direct methods
.method public constructor <init>(Ly10;)V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lv10;->d:I

    iput-object p1, p0, Lv10;->f:Ly10;

    invoke-direct {p0, p1}, Lw10;-><init>(Ly10;)V

    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    const-string v0, "MyBoy"

    sget-object v1, Ly10;->k:Ljava/util/UUID;

    invoke-virtual {p1, v0, v1}, Landroid/bluetooth/BluetoothAdapter;->listenUsingRfcommWithServiceRecord(Ljava/lang/String;Ljava/util/UUID;)Landroid/bluetooth/BluetoothServerSocket;

    move-result-object p1

    iput-object p1, p0, Lv10;->g:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ly10;Ljava/net/InetAddress;I)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lv10;->d:I

    iput-object p1, p0, Lv10;->f:Ly10;

    invoke-direct {p0, p1}, Lw10;-><init>(Ly10;)V

    new-instance p1, Ljava/net/InetSocketAddress;

    invoke-direct {p1, p2, p3}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    iput-object p1, p0, Lv10;->g:Ljava/lang/Object;

    new-instance p1, Ljava/net/Socket;

    invoke-direct {p1}, Ljava/net/Socket;-><init>()V

    iput-object p1, p0, Lv10;->i:Ljava/io/Closeable;

    return-void
.end method

.method public constructor <init>(Ly10;Ljava/net/ServerSocket;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lv10;->d:I

    iput-object p1, p0, Lv10;->f:Ly10;

    invoke-direct {p0, p1}, Lw10;-><init>(Ly10;)V

    iput-object p2, p0, Lv10;->g:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget v0, p0, Lv10;->d:I

    packed-switch v0, :pswitch_data_0

    :try_start_0
    iget-object v0, p0, Lv10;->g:Ljava/lang/Object;

    check-cast v0, Ljava/net/ServerSocket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    :try_start_1
    iget-object p0, p0, Lv10;->i:Ljava/io/Closeable;

    check-cast p0, Ljava/net/Socket;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    return-void

    :pswitch_0
    :try_start_2
    iget-object p0, p0, Lv10;->i:Ljava/io/Closeable;

    check-cast p0, Ljava/net/Socket;

    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void

    :pswitch_1
    :try_start_3
    iget-object v0, p0, Lv10;->g:Ljava/lang/Object;

    check-cast v0, Landroid/bluetooth/BluetoothServerSocket;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothServerSocket;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :cond_2
    :try_start_4
    iget-object p0, p0, Lv10;->i:Ljava/io/Closeable;

    check-cast p0, Landroid/bluetooth/BluetoothSocket;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothSocket;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final b()I
    .locals 6

    iget v0, p0, Lv10;->d:I

    const/4 v1, 0x1

    const/16 v2, 0x1f4

    iget-object v3, p0, Lv10;->f:Ly10;

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lv10;->g:Ljava/lang/Object;

    check-cast v0, Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    iput-object v0, p0, Lv10;->i:Ljava/io/Closeable;

    :try_start_0
    invoke-virtual {v0, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    iget-object v0, p0, Lv10;->i:Ljava/io/Closeable;

    check-cast v0, Ljava/net/Socket;

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setTcpNoDelay(Z)V
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object v0, p0, Lv10;->g:Ljava/lang/Object;

    check-cast v0, Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V

    iput-object v4, p0, Lv10;->g:Ljava/lang/Object;

    iget-object v0, p0, Lv10;->i:Ljava/io/Closeable;

    check-cast v0, Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iget-object p0, p0, Lv10;->i:Ljava/io/Closeable;

    check-cast p0, Ljava/net/Socket;

    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {v3, v0, p0}, Ly10;->b(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    move-result p0

    return p0

    :pswitch_0
    iget-object v0, p0, Lv10;->i:Ljava/io/Closeable;

    check-cast v0, Ljava/net/Socket;

    iget-object v5, p0, Lv10;->g:Ljava/lang/Object;

    check-cast v5, Ljava/net/InetSocketAddress;

    invoke-virtual {v0, v5}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;)V

    iput-object v4, p0, Lv10;->g:Ljava/lang/Object;

    :try_start_1
    invoke-virtual {v0, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setTcpNoDelay(Z)V
    :try_end_1
    .catch Ljava/net/SocketException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v3, p0, v0}, Ly10;->b(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    move-result p0

    return p0

    :pswitch_1
    iget-object v0, p0, Lv10;->g:Ljava/lang/Object;

    check-cast v0, Landroid/bluetooth/BluetoothServerSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothServerSocket;->accept()Landroid/bluetooth/BluetoothSocket;

    move-result-object v0

    iput-object v0, p0, Lv10;->i:Ljava/io/Closeable;

    iget-object v0, p0, Lv10;->g:Ljava/lang/Object;

    check-cast v0, Landroid/bluetooth/BluetoothServerSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothServerSocket;->close()V

    iput-object v4, p0, Lv10;->g:Ljava/lang/Object;

    iget-object v0, p0, Lv10;->i:Ljava/io/Closeable;

    check-cast v0, Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iget-object p0, p0, Lv10;->i:Ljava/io/Closeable;

    check-cast p0, Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {v3, v0, p0}, Ly10;->b(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
