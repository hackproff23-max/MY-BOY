.class public Lfp0;
.super Lep0;
.source "MyBoy"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lep0;-><init>()V

    return-void
.end method

.method public constructor <init>(Lzp0;)V
    .locals 0

    invoke-direct {p0, p1}, Lep0;-><init>(Lzp0;)V

    return-void
.end method


# virtual methods
.method public d(ILdu;)V
    .locals 0

    iget-object p0, p0, Lep0;->e:Landroid/view/WindowInsets$Builder;

    invoke-static {p1}, Lxp0;->a(I)I

    move-result p1

    invoke-virtual {p2}, Ldu;->e()Landroid/graphics/Insets;

    move-result-object p2

    invoke-static {p0, p1, p2}, Ll0;->r(Landroid/view/WindowInsets$Builder;ILandroid/graphics/Insets;)V

    return-void
.end method
