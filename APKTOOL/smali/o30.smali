.class public final Lo30;
.super Lgw;
.source "MyBoy"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lvd0;


# direct methods
.method public synthetic constructor <init>(Lvd0;Landroid/content/Context;I)V
    .locals 0

    iput p3, p0, Lo30;->a:I

    iput-object p1, p0, Lo30;->b:Lvd0;

    invoke-direct {p0, p2}, Lgw;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final calculateSpeedPerPixel(Landroid/util/DisplayMetrics;)F
    .locals 1

    iget p0, p0, Lo30;->a:I

    const/high16 v0, 0x42c80000    # 100.0f

    packed-switch p0, :pswitch_data_0

    iget p0, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    :goto_0
    int-to-float p0, p0

    div-float/2addr v0, p0

    return v0

    :pswitch_0
    iget p0, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public calculateTimeForScrolling(I)I
    .locals 1

    iget v0, p0, Lo30;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Lgw;->calculateTimeForScrolling(I)I

    move-result p0

    return p0

    :pswitch_0
    const/16 v0, 0x64

    invoke-super {p0, p1}, Lgw;->calculateTimeForScrolling(I)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onTargetFound(Landroid/view/View;Lv70;Landroidx/recyclerview/widget/k;)V
    .locals 3

    iget p2, p0, Lo30;->a:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Lo30;->b:Lvd0;

    packed-switch p2, :pswitch_data_0

    iget-object p2, v2, Lvd0;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/h;

    move-result-object p2

    invoke-virtual {v2, p2, p1}, Lvd0;->calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/h;Landroid/view/View;)[I

    move-result-object p1

    aget p2, p1, v1

    aget p1, p1, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lgw;->calculateTimeForDeceleration(I)I

    move-result v0

    if-lez v0, :cond_1

    iget-object p0, p0, Lgw;->mDecelerateInterpolator:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {p3, p2, p1, p0, v0}, Landroidx/recyclerview/widget/k;->b(IILandroid/view/animation/Interpolator;I)V

    :cond_1
    :goto_0
    return-void

    :pswitch_0
    check-cast v2, Lp30;

    iget-object p2, v2, Lvd0;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/h;

    move-result-object p2

    invoke-virtual {v2, p2, p1}, Lp30;->calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/h;Landroid/view/View;)[I

    move-result-object p1

    aget p2, p1, v1

    aget p1, p1, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lgw;->calculateTimeForDeceleration(I)I

    move-result v0

    if-lez v0, :cond_2

    iget-object p0, p0, Lgw;->mDecelerateInterpolator:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {p3, p2, p1, p0, v0}, Landroidx/recyclerview/widget/k;->b(IILandroid/view/animation/Interpolator;I)V

    :cond_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
