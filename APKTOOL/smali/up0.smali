.class public final Lup0;
.super Lsp0;
.source "MyBoy"


# direct methods
.method public constructor <init>(Lzp0;Landroid/view/WindowInsets;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lsp0;-><init>(Lzp0;Landroid/view/WindowInsets;)V

    return-void
.end method


# virtual methods
.method public e(I)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Llp0;->c:Landroid/view/WindowInsets;

    invoke-static {p1}, Lyp0;->a(I)I

    move-result p1

    invoke-static {p0, p1}, Ltp0;->a(Landroid/view/WindowInsets;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public f(I)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Llp0;->c:Landroid/view/WindowInsets;

    invoke-static {p1}, Lyp0;->a(I)I

    move-result p1

    invoke-static {p0, p1}, Ltp0;->b(Landroid/view/WindowInsets;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public p()V
    .locals 0

    return-void
.end method
