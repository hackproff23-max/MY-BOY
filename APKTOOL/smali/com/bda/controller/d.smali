.class public final Lcom/bda/controller/d;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Lcom/bda/controller/Controller;

.field public final f:Lcom/bda/controller/a;


# direct methods
.method public synthetic constructor <init>(Lcom/bda/controller/Controller;Lcom/bda/controller/a;I)V
    .locals 0

    iput p3, p0, Lcom/bda/controller/d;->c:I

    iput-object p1, p0, Lcom/bda/controller/d;->d:Lcom/bda/controller/Controller;

    iput-object p2, p0, Lcom/bda/controller/d;->f:Lcom/bda/controller/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lcom/bda/controller/d;->c:I

    iget-object v1, p0, Lcom/bda/controller/d;->f:Lcom/bda/controller/a;

    iget-object p0, p0, Lcom/bda/controller/d;->d:Lcom/bda/controller/Controller;

    packed-switch v0, :pswitch_data_0

    iget-object p0, p0, Lcom/bda/controller/Controller;->mListener:Lcom/bda/controller/ControllerListener;

    if-eqz p0, :cond_0

    check-cast v1, Lcom/bda/controller/StateEvent;

    invoke-interface {p0, v1}, Lcom/bda/controller/ControllerListener;->onStateEvent(Lcom/bda/controller/StateEvent;)V

    :cond_0
    return-void

    :pswitch_0
    iget-object p0, p0, Lcom/bda/controller/Controller;->mListener:Lcom/bda/controller/ControllerListener;

    if-eqz p0, :cond_1

    check-cast v1, Lcom/bda/controller/MotionEvent;

    invoke-interface {p0, v1}, Lcom/bda/controller/ControllerListener;->onMotionEvent(Lcom/bda/controller/MotionEvent;)V

    :cond_1
    return-void

    :pswitch_1
    iget-object p0, p0, Lcom/bda/controller/Controller;->mListener:Lcom/bda/controller/ControllerListener;

    if-eqz p0, :cond_2

    check-cast v1, Lcom/bda/controller/KeyEvent;

    invoke-interface {p0, v1}, Lcom/bda/controller/ControllerListener;->onKeyEvent(Lcom/bda/controller/KeyEvent;)V

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
