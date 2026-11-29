.class public final Lrq;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lkj0;


# instance fields
.field public final synthetic a:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrq;->a:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onTransitionCancel(Lmj0;)V
    .locals 0

    return-void
.end method

.method public final onTransitionEnd(Lmj0;)V
    .locals 0

    iget-object p0, p0, Lrq;->a:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public final onTransitionEnd(Lmj0;Z)V
    .locals 0

    invoke-virtual {p0, p1}, Lrq;->onTransitionEnd(Lmj0;)V

    return-void
.end method

.method public final onTransitionPause(Lmj0;)V
    .locals 0

    return-void
.end method

.method public final onTransitionResume(Lmj0;)V
    .locals 0

    return-void
.end method

.method public final onTransitionStart(Lmj0;)V
    .locals 0

    const/4 p0, 0x0

    throw p0
.end method

.method public final onTransitionStart(Lmj0;Z)V
    .locals 0

    return-void
.end method
