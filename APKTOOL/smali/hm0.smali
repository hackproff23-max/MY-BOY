.class public abstract Lhm0;
.super Ljava/lang/Object;
.source "MyBoy"


# direct methods
.method public static a(Landroid/view/View;)Lzp0;
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-static {v1, v0}, Lzp0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lzp0;

    move-result-object v0

    iget-object v1, v0, Lzp0;->a:Lvp0;

    invoke-virtual {v1, v0}, Lvp0;->v(Lzp0;)V

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {v1, p0}, Lvp0;->d(Landroid/view/View;)V

    invoke-virtual {v1, p0}, Lvp0;->o(Landroid/view/View;)V

    invoke-virtual {v1}, Lvp0;->p()V

    return-object v0
.end method
