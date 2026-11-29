.class public Lsp0;
.super Lrp0;
.source "MyBoy"


# static fields
.field public static final w:Lzp0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    invoke-static {}, Lpp0;->d()Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lzp0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lzp0;

    move-result-object v0

    sput-object v0, Lsp0;->w:Lzp0;

    return-void
.end method

.method public constructor <init>(Lzp0;Landroid/view/WindowInsets;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lrp0;-><init>(Lzp0;Landroid/view/WindowInsets;)V

    return-void
.end method


# virtual methods
.method public h(I)Ldu;
    .locals 0

    iget-object p0, p0, Llp0;->c:Landroid/view/WindowInsets;

    invoke-static {p1}, Lyp0;->a(I)I

    move-result p1

    invoke-static {p0, p1}, Lpp0;->c(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object p0

    invoke-static {p0}, Ldu;->d(Landroid/graphics/Insets;)Ldu;

    move-result-object p0

    return-object p0
.end method

.method public i(I)Ldu;
    .locals 0

    iget-object p0, p0, Llp0;->c:Landroid/view/WindowInsets;

    invoke-static {p1}, Lyp0;->a(I)I

    move-result p1

    invoke-static {p0, p1}, Ll0;->e(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object p0

    invoke-static {p0}, Ldu;->d(Landroid/graphics/Insets;)Ldu;

    move-result-object p0

    return-object p0
.end method

.method public o(Landroid/view/View;)V
    .locals 0

    return-void
.end method
