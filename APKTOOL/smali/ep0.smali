.class public Lep0;
.super Lkp0;
.source "MyBoy"


# instance fields
.field public final e:Landroid/view/WindowInsets$Builder;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lkp0;-><init>()V

    invoke-static {}, Lnk0;->c()Landroid/view/WindowInsets$Builder;

    move-result-object v0

    iput-object v0, p0, Lep0;->e:Landroid/view/WindowInsets$Builder;

    return-void
.end method

.method public constructor <init>(Lzp0;)V
    .locals 0

    invoke-direct {p0, p1}, Lkp0;-><init>(Lzp0;)V

    invoke-virtual {p1}, Lzp0;->f()Landroid/view/WindowInsets;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-static {p1}, Lnk0;->d(Landroid/view/WindowInsets;)Landroid/view/WindowInsets$Builder;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {}, Lnk0;->c()Landroid/view/WindowInsets$Builder;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lep0;->e:Landroid/view/WindowInsets$Builder;

    return-void
.end method


# virtual methods
.method public b()Lzp0;
    .locals 4

    invoke-virtual {p0}, Lkp0;->a()V

    iget-object v0, p0, Lep0;->e:Landroid/view/WindowInsets$Builder;

    invoke-static {v0}, Lnk0;->e(Landroid/view/WindowInsets$Builder;)Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lzp0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lzp0;

    move-result-object v0

    iget-object v2, p0, Lkp0;->b:[Ldu;

    iget-object v3, v0, Lzp0;->a:Lvp0;

    invoke-virtual {v3, v2}, Lvp0;->u([Ldu;)V

    invoke-virtual {v3, v1}, Lvp0;->t(Lcj;)V

    iget-object v1, p0, Lkp0;->c:[[Landroid/graphics/Rect;

    invoke-virtual {v3, v1}, Lvp0;->y([[Landroid/graphics/Rect;)V

    iget-object p0, p0, Lkp0;->d:[[Landroid/graphics/Rect;

    invoke-virtual {v3, p0}, Lvp0;->z([[Landroid/graphics/Rect;)V

    return-object v0
.end method

.method public e(Ldu;)V
    .locals 0

    iget-object p0, p0, Lep0;->e:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, Ldu;->e()Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {p0, p1}, Lnk0;->s(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)V

    return-void
.end method

.method public f(Ldu;)V
    .locals 0

    iget-object p0, p0, Lep0;->e:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, Ldu;->e()Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {p0, p1}, Lnk0;->n(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)V

    return-void
.end method

.method public g(Ldu;)V
    .locals 0

    iget-object p0, p0, Lep0;->e:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, Ldu;->e()Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {p0, p1}, Lnk0;->q(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)V

    return-void
.end method

.method public h(Ldu;)V
    .locals 0

    iget-object p0, p0, Lep0;->e:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, Ldu;->e()Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {p0, p1}, Lnk0;->k(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)V

    return-void
.end method

.method public i(Ldu;)V
    .locals 0

    iget-object p0, p0, Lep0;->e:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, Ldu;->e()Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {p0, p1}, Lnk0;->u(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)V

    return-void
.end method
