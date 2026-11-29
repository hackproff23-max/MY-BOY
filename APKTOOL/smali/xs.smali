.class public final synthetic Lxs;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lej;


# instance fields
.field public final synthetic c:Lys;

.field public final synthetic d:Lxh0;


# direct methods
.method public synthetic constructor <init>(Lys;Lxh0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxs;->c:Lys;

    iput-object p2, p0, Lxs;->d:Lxh0;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-object v0, p0, Lxs;->d:Lxh0;

    iget-object p0, p0, Lxs;->c:Lys;

    iget-object p0, p0, Lys;->f:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
