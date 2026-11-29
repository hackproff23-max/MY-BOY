.class public final Ldq0;
.super Lcq0;
.source "MyBoy"


# virtual methods
.method public final b()Z
    .locals 0

    iget-object p0, p0, Lcq0;->a:Landroid/view/WindowInsetsController;

    invoke-static {p0}, Lpp0;->b(Landroid/view/WindowInsetsController;)I

    move-result p0

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final c(Z)V
    .locals 0

    iget-object p0, p0, Lcq0;->a:Landroid/view/WindowInsetsController;

    if-eqz p1, :cond_0

    const/16 p1, 0x10

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p0, p1}, Lpp0;->n(Landroid/view/WindowInsetsController;I)V

    return-void
.end method

.method public final d(Z)V
    .locals 0

    iget-object p0, p0, Lcq0;->a:Landroid/view/WindowInsetsController;

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p0, p1}, Lpp0;->p(Landroid/view/WindowInsetsController;I)V

    return-void
.end method
