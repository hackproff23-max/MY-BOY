.class public final Lu10;
.super Lw10;
.source "MyBoy"


# instance fields
.field public final d:Landroid/bluetooth/BluetoothSocket;

.field public final synthetic f:Ly10;


# direct methods
.method public constructor <init>(Ly10;Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lu10;->f:Ly10;

    invoke-direct {p0, p1}, Lw10;-><init>(Ly10;)V

    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p2

    sget-object v0, Ly10;->k:Ljava/util/UUID;

    invoke-virtual {p2, v0}, Landroid/bluetooth/BluetoothDevice;->createRfcommSocketToServiceRecord(Ljava/util/UUID;)Landroid/bluetooth/BluetoothSocket;

    move-result-object p2

    iput-object p2, p0, Lu10;->d:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    :try_start_0
    iget-object p0, p0, Lu10;->d:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final b()I
    .locals 2

    iget-object v0, p0, Lu10;->d:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->connect()V

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    iget-object p0, p0, Lu10;->f:Ly10;

    invoke-virtual {p0, v1, v0}, Ly10;->b(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    move-result p0

    return p0
.end method
