.class public final Lcom/bda/controller/c;
.super Lcom/bda/controller/IControllerMonitor$Stub;
.source "MyBoy"


# instance fields
.field public final synthetic c:Lcom/bda/controller/Controller;


# direct methods
.method public constructor <init>(Lcom/bda/controller/Controller;)V
    .locals 0

    iput-object p1, p0, Lcom/bda/controller/c;->c:Lcom/bda/controller/Controller;

    invoke-direct {p0}, Lcom/bda/controller/IControllerMonitor$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLog(IILjava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/bda/controller/c;->c:Lcom/bda/controller/Controller;

    iget-object p0, p0, Lcom/bda/controller/Controller;->mMonitor:Lcom/bda/controller/ControllerMonitor;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2, p3}, Lcom/bda/controller/ControllerMonitor;->onLog(IILjava/lang/String;)V

    :cond_0
    return-void
.end method
