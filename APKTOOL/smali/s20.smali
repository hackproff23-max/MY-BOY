.class public final Ls20;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/window/OnBackAnimationCallback;


# instance fields
.field public final synthetic a:Lir;

.field public final synthetic b:Lir;

.field public final synthetic c:Lgr;

.field public final synthetic d:Lgr;


# direct methods
.method public constructor <init>(Lir;Lir;Lgr;Lgr;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls20;->a:Lir;

    iput-object p2, p0, Ls20;->b:Lir;

    iput-object p3, p0, Ls20;->c:Lgr;

    iput-object p4, p0, Ls20;->d:Lgr;

    return-void
.end method


# virtual methods
.method public final onBackCancelled()V
    .locals 0

    iget-object p0, p0, Ls20;->d:Lgr;

    invoke-interface {p0}, Lgr;->a()Ljava/lang/Object;

    return-void
.end method

.method public final onBackInvoked()V
    .locals 0

    iget-object p0, p0, Ls20;->c:Lgr;

    invoke-interface {p0}, Lgr;->a()Ljava/lang/Object;

    return-void
.end method

.method public final onBackProgressed(Landroid/window/BackEvent;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lm8;

    invoke-direct {v0, p1}, Lm8;-><init>(Landroid/window/BackEvent;)V

    iget-object p0, p0, Ls20;->b:Lir;

    invoke-interface {p0, v0}, Lir;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final onBackStarted(Landroid/window/BackEvent;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lm8;

    invoke-direct {v0, p1}, Lm8;-><init>(Landroid/window/BackEvent;)V

    iget-object p0, p0, Ls20;->a:Lir;

    invoke-interface {p0, v0}, Lir;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
