.class public final Lcp0;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public a:Lbp0;


# direct methods
.method public constructor <init>(ILandroid/view/animation/Interpolator;J)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    new-instance v0, Lap0;

    invoke-static {p1, p2, p3, p4}, Ll0;->i(ILandroid/view/animation/Interpolator;J)Landroid/view/WindowInsetsAnimation;

    move-result-object p1

    invoke-direct {v0, p1}, Lap0;-><init>(Landroid/view/WindowInsetsAnimation;)V

    iput-object v0, p0, Lcp0;->a:Lbp0;

    return-void

    :cond_0
    new-instance v0, Lyo0;

    invoke-direct {v0, p1, p2, p3, p4}, Lbp0;-><init>(ILandroid/view/animation/Interpolator;J)V

    iput-object v0, p0, Lcp0;->a:Lbp0;

    return-void
.end method

.method public static a(Landroid/view/View;Lvo0;)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    new-instance v0, Lzo0;

    invoke-direct {v0, p1}, Lzo0;-><init>(Lvo0;)V

    invoke-static {p0, v0}, Ll0;->q(Landroid/view/View;Lzo0;)V

    return-void

    :cond_0
    sget-object v0, Lyo0;->e:Landroid/view/animation/PathInterpolator;

    new-instance v0, Lxo0;

    invoke-direct {v0, p0, p1}, Lxo0;-><init>(Landroid/view/View;Lvo0;)V

    const p1, 0x7f090220

    invoke-virtual {p0, p1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const p1, 0x7f090216

    invoke-virtual {p0, p1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_1

    const p1, 0x7f090217

    invoke-virtual {p0, p1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_1

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    :cond_1
    return-void
.end method
