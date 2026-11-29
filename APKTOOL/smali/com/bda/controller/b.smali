.class public final Lcom/bda/controller/b;
.super Lcom/bda/controller/IControllerListener$Stub;
.source "MyBoy"


# instance fields
.field public final synthetic c:Lcom/bda/controller/Controller;


# direct methods
.method public constructor <init>(Lcom/bda/controller/Controller;)V
    .locals 0

    iput-object p1, p0, Lcom/bda/controller/b;->c:Lcom/bda/controller/Controller;

    invoke-direct {p0}, Lcom/bda/controller/IControllerListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public final onKeyEvent(Lcom/bda/controller/KeyEvent;)V
    .locals 2

    invoke-virtual {p1}, Lcom/bda/controller/a;->getControllerId()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object p0, p0, Lcom/bda/controller/b;->c:Lcom/bda/controller/Controller;

    iget-object v0, p0, Lcom/bda/controller/Controller;->mListener:Lcom/bda/controller/ControllerListener;

    if-eqz v0, :cond_1

    new-instance v0, Lcom/bda/controller/d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/bda/controller/d;-><init>(Lcom/bda/controller/Controller;Lcom/bda/controller/a;I)V

    iget-object p0, p0, Lcom/bda/controller/Controller;->mHandler:Landroid/os/Handler;

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/bda/controller/d;->run()V

    :cond_1
    return-void
.end method

.method public final onMotionEvent(Lcom/bda/controller/MotionEvent;)V
    .locals 2

    invoke-virtual {p1}, Lcom/bda/controller/a;->getControllerId()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object p0, p0, Lcom/bda/controller/b;->c:Lcom/bda/controller/Controller;

    iget-object v0, p0, Lcom/bda/controller/Controller;->mListener:Lcom/bda/controller/ControllerListener;

    if-eqz v0, :cond_1

    new-instance v0, Lcom/bda/controller/d;

    invoke-direct {v0, p0, p1, v1}, Lcom/bda/controller/d;-><init>(Lcom/bda/controller/Controller;Lcom/bda/controller/a;I)V

    iget-object p0, p0, Lcom/bda/controller/Controller;->mHandler:Landroid/os/Handler;

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/bda/controller/d;->run()V

    :cond_1
    return-void
.end method

.method public final onStateEvent(Lcom/bda/controller/StateEvent;)V
    .locals 2

    invoke-virtual {p1}, Lcom/bda/controller/a;->getControllerId()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object p0, p0, Lcom/bda/controller/b;->c:Lcom/bda/controller/Controller;

    iget-object v0, p0, Lcom/bda/controller/Controller;->mListener:Lcom/bda/controller/ControllerListener;

    if-eqz v0, :cond_1

    new-instance v0, Lcom/bda/controller/d;

    const/4 v1, 0x2

    invoke-direct {v0, p0, p1, v1}, Lcom/bda/controller/d;-><init>(Lcom/bda/controller/Controller;Lcom/bda/controller/a;I)V

    iget-object p0, p0, Lcom/bda/controller/Controller;->mHandler:Landroid/os/Handler;

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/bda/controller/d;->run()V

    :cond_1
    return-void
.end method
