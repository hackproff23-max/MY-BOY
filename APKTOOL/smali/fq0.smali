.class public final Lfq0;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Leq0;


# direct methods
.method public constructor <init>(Landroid/view/Window;Landroid/view/View;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lx1;

    invoke-direct {v0, p2}, Lx1;-><init>(Landroid/view/View;)V

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt p2, v1, :cond_0

    new-instance p2, Ldq0;

    invoke-static {p1}, Lpp0;->e(Landroid/view/Window;)Landroid/view/WindowInsetsController;

    move-result-object v1

    invoke-direct {p2, v1, v0}, Lcq0;-><init>(Landroid/view/WindowInsetsController;Lx1;)V

    iput-object p1, p2, Lcq0;->c:Landroid/view/Window;

    iput-object p2, p0, Lfq0;->a:Leq0;

    return-void

    :cond_0
    const/16 v1, 0x1e

    if-lt p2, v1, :cond_1

    new-instance p2, Lcq0;

    invoke-static {p1}, Lpp0;->e(Landroid/view/Window;)Landroid/view/WindowInsetsController;

    move-result-object v1

    invoke-direct {p2, v1, v0}, Lcq0;-><init>(Landroid/view/WindowInsetsController;Lx1;)V

    iput-object p1, p2, Lcq0;->c:Landroid/view/Window;

    iput-object p2, p0, Lfq0;->a:Leq0;

    return-void

    :cond_1
    const/16 v1, 0x1a

    if-lt p2, v1, :cond_2

    new-instance p2, Lbq0;

    invoke-direct {p2, p1, v0}, Laq0;-><init>(Landroid/view/Window;Lx1;)V

    iput-object p2, p0, Lfq0;->a:Leq0;

    return-void

    :cond_2
    new-instance p2, Laq0;

    invoke-direct {p2, p1, v0}, Laq0;-><init>(Landroid/view/Window;Lx1;)V

    iput-object p2, p0, Lfq0;->a:Leq0;

    return-void
.end method

.method public constructor <init>(Landroid/view/WindowInsetsController;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_0

    new-instance v0, Ldq0;

    new-instance v1, Lx1;

    invoke-direct {v1, p1}, Lx1;-><init>(Landroid/view/WindowInsetsController;)V

    invoke-direct {v0, p1, v1}, Lcq0;-><init>(Landroid/view/WindowInsetsController;Lx1;)V

    iput-object v0, p0, Lfq0;->a:Leq0;

    return-void

    :cond_0
    new-instance v0, Lcq0;

    new-instance v1, Lx1;

    invoke-direct {v1, p1}, Lx1;-><init>(Landroid/view/WindowInsetsController;)V

    invoke-direct {v0, p1, v1}, Lcq0;-><init>(Landroid/view/WindowInsetsController;Lx1;)V

    iput-object v0, p0, Lfq0;->a:Leq0;

    return-void
.end method
