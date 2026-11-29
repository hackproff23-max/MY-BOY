.class public Lcq0;
.super Leq0;
.source "MyBoy"


# instance fields
.field public final a:Landroid/view/WindowInsetsController;

.field public final b:Lx1;

.field public c:Landroid/view/Window;


# direct methods
.method public constructor <init>(Landroid/view/WindowInsetsController;Lx1;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcq0;->a:Landroid/view/WindowInsetsController;

    iput-object p2, p0, Lcq0;->b:Lx1;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-object v0, p0, Lcq0;->b:Lx1;

    iget-object v0, v0, Lx1;->d:Ljava/lang/Object;

    check-cast v0, Lwd0;

    invoke-virtual {v0}, Lwd0;->a()V

    iget-object p0, p0, Lcq0;->a:Landroid/view/WindowInsetsController;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lpp0;->l(Landroid/view/WindowInsetsController;I)V

    return-void
.end method

.method public b()Z
    .locals 1

    iget-object v0, p0, Lcq0;->c:Landroid/view/Window;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p0

    and-int/lit16 p0, p0, 0x2000

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcq0;->a:Landroid/view/WindowInsetsController;

    invoke-static {v0}, Lpp0;->f(Landroid/view/WindowInsetsController;)V

    iget-object p0, p0, Lcq0;->a:Landroid/view/WindowInsetsController;

    invoke-static {p0}, Lpp0;->b(Landroid/view/WindowInsetsController;)I

    move-result p0

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_1

    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public c(Z)V
    .locals 1

    const/16 v0, 0x10

    invoke-virtual {p0, v0, v0, p1}, Lcq0;->f(IIZ)V

    return-void
.end method

.method public d(Z)V
    .locals 2

    const/16 v0, 0x2000

    const/16 v1, 0x8

    invoke-virtual {p0, v0, v1, p1}, Lcq0;->f(IIZ)V

    return-void
.end method

.method public final e()V
    .locals 1

    iget-object v0, p0, Lcq0;->b:Lx1;

    iget-object v0, v0, Lx1;->d:Ljava/lang/Object;

    check-cast v0, Lwd0;

    invoke-virtual {v0}, Lwd0;->b()V

    iget-object p0, p0, Lcq0;->a:Landroid/view/WindowInsetsController;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lpp0;->j(Landroid/view/WindowInsetsController;I)V

    return-void
.end method

.method public final f(IIZ)V
    .locals 1

    iget-object v0, p0, Lcq0;->c:Landroid/view/Window;

    if-eqz v0, :cond_1

    if-eqz p3, :cond_0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p2

    or-int/2addr p1, p2

    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p2

    not-int p1, p1

    and-int/2addr p1, p2

    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void

    :cond_1
    iget-object p0, p0, Lcq0;->a:Landroid/view/WindowInsetsController;

    if-eqz p3, :cond_2

    invoke-static {p0, p2, p2}, Lpp0;->h(Landroid/view/WindowInsetsController;II)V

    return-void

    :cond_2
    invoke-static {p0, p2}, Lpp0;->g(Landroid/view/WindowInsetsController;I)V

    return-void
.end method
