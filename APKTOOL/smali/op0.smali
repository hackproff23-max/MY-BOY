.class public Lop0;
.super Lnp0;
.source "MyBoy"


# instance fields
.field public s:Ldu;

.field public t:Ldu;

.field public u:Ldu;


# direct methods
.method public constructor <init>(Lzp0;Landroid/view/WindowInsets;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lnp0;-><init>(Lzp0;Landroid/view/WindowInsets;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lop0;->s:Ldu;

    iput-object p1, p0, Lop0;->t:Ldu;

    iput-object p1, p0, Lop0;->u:Ldu;

    return-void
.end method


# virtual methods
.method public j()Ldu;
    .locals 1

    iget-object v0, p0, Lop0;->t:Ldu;

    if-nez v0, :cond_0

    iget-object v0, p0, Llp0;->c:Landroid/view/WindowInsets;

    invoke-static {v0}, Lnk0;->l(Landroid/view/WindowInsets;)Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, Ldu;->d(Landroid/graphics/Insets;)Ldu;

    move-result-object v0

    iput-object v0, p0, Lop0;->t:Ldu;

    :cond_0
    return-object v0
.end method

.method public l()Ldu;
    .locals 1

    iget-object v0, p0, Lop0;->s:Ldu;

    if-nez v0, :cond_0

    iget-object v0, p0, Llp0;->c:Landroid/view/WindowInsets;

    invoke-static {v0}, Lnk0;->o(Landroid/view/WindowInsets;)Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, Ldu;->d(Landroid/graphics/Insets;)Ldu;

    move-result-object v0

    iput-object v0, p0, Lop0;->s:Ldu;

    :cond_0
    return-object v0
.end method

.method public n()Ldu;
    .locals 1

    iget-object v0, p0, Lop0;->u:Ldu;

    if-nez v0, :cond_0

    iget-object v0, p0, Llp0;->c:Landroid/view/WindowInsets;

    invoke-static {v0}, Lnk0;->b(Landroid/view/WindowInsets;)Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, Ldu;->d(Landroid/graphics/Insets;)Ldu;

    move-result-object v0

    iput-object v0, p0, Lop0;->u:Ldu;

    :cond_0
    return-object v0
.end method

.method public q(IIII)Lzp0;
    .locals 0

    iget-object p0, p0, Llp0;->c:Landroid/view/WindowInsets;

    invoke-static {p0, p1, p2, p3, p4}, Lnk0;->f(Landroid/view/WindowInsets;IIII)Landroid/view/WindowInsets;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Lzp0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lzp0;

    move-result-object p0

    return-object p0
.end method

.method public w(Ldu;)V
    .locals 0

    return-void
.end method
