.class public final Lcom/bda/controller/e;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field public final synthetic c:Lcom/bda/controller/Controller;


# direct methods
.method public constructor <init>(Lcom/bda/controller/Controller;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bda/controller/e;->c:Lcom/bda/controller/Controller;

    return-void
.end method


# virtual methods
.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    invoke-static {p2}, Lcom/bda/controller/IControllerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/bda/controller/IControllerService;

    move-result-object p1

    iget-object p0, p0, Lcom/bda/controller/e;->c:Lcom/bda/controller/Controller;

    iput-object p1, p0, Lcom/bda/controller/Controller;->mService:Lcom/bda/controller/IControllerService;

    invoke-virtual {p0}, Lcom/bda/controller/Controller;->a()V

    iget-object p1, p0, Lcom/bda/controller/Controller;->mMonitor:Lcom/bda/controller/ControllerMonitor;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bda/controller/Controller;->mService:Lcom/bda/controller/IControllerService;

    if-eqz p1, :cond_0

    :try_start_0
    iget-object p2, p0, Lcom/bda/controller/Controller;->mMonitorStub:Lcom/bda/controller/IControllerMonitor$Stub;

    iget v0, p0, Lcom/bda/controller/Controller;->mActivityEvent:I

    invoke-interface {p1, p2, v0}, Lcom/bda/controller/IControllerService;->registerMonitor(Lcom/bda/controller/IControllerMonitor;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    iget p1, p0, Lcom/bda/controller/Controller;->mActivityEvent:I

    const/4 p2, 0x5

    if-ne p1, p2, :cond_2

    iget-object p1, p0, Lcom/bda/controller/Controller;->mService:Lcom/bda/controller/IControllerService;

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    :try_start_1
    invoke-interface {p1, v0, p2}, Lcom/bda/controller/IControllerService;->sendMessage(II)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    iget-object p0, p0, Lcom/bda/controller/Controller;->mService:Lcom/bda/controller/IControllerService;

    if-eqz p0, :cond_2

    const/4 p1, 0x7

    :try_start_2
    invoke-interface {p0, v0, p1}, Lcom/bda/controller/IControllerService;->sendMessage(II)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_2
    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    iget-object p0, p0, Lcom/bda/controller/e;->c:Lcom/bda/controller/Controller;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/bda/controller/Controller;->mService:Lcom/bda/controller/IControllerService;

    return-void
.end method
