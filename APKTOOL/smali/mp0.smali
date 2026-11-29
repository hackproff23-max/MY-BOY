.class public Lmp0;
.super Llp0;
.source "MyBoy"


# instance fields
.field public r:Ldu;


# direct methods
.method public constructor <init>(Lzp0;Landroid/view/WindowInsets;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Llp0;-><init>(Lzp0;Landroid/view/WindowInsets;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lmp0;->r:Ldu;

    return-void
.end method


# virtual methods
.method public b()Lzp0;
    .locals 1

    iget-object p0, p0, Llp0;->c:Landroid/view/WindowInsets;

    invoke-virtual {p0}, Landroid/view/WindowInsets;->consumeStableInsets()Landroid/view/WindowInsets;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Lzp0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lzp0;

    move-result-object p0

    return-object p0
.end method

.method public c()Lzp0;
    .locals 1

    iget-object p0, p0, Llp0;->c:Landroid/view/WindowInsets;

    invoke-virtual {p0}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Lzp0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lzp0;

    move-result-object p0

    return-object p0
.end method

.method public final k()Ldu;
    .locals 4

    iget-object v0, p0, Lmp0;->r:Ldu;

    if-nez v0, :cond_0

    iget-object v0, p0, Llp0;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetLeft()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetTop()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetRight()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetBottom()I

    move-result v0

    invoke-static {v1, v2, v3, v0}, Ldu;->c(IIII)Ldu;

    move-result-object v0

    iput-object v0, p0, Lmp0;->r:Ldu;

    :cond_0
    return-object v0
.end method

.method public r()Z
    .locals 0

    iget-object p0, p0, Llp0;->c:Landroid/view/WindowInsets;

    invoke-virtual {p0}, Landroid/view/WindowInsets;->isConsumed()Z

    move-result p0

    return p0
.end method

.method public w(Ldu;)V
    .locals 0

    iput-object p1, p0, Lmp0;->r:Ldu;

    return-void
.end method
