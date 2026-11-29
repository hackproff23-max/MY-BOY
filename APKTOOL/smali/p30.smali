.class public final Lp30;
.super Lvd0;
.source "MyBoy"


# instance fields
.field public a:Li30;

.field public b:Li30;


# direct methods
.method public static a(Landroid/view/View;Lj30;)I
    .locals 1

    invoke-virtual {p1, p0}, Lj30;->e(Landroid/view/View;)I

    move-result v0

    invoke-virtual {p1, p0}, Lj30;->c(Landroid/view/View;)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    add-int/2addr p0, v0

    invoke-virtual {p1}, Lj30;->k()I

    move-result v0

    invoke-virtual {p1}, Lj30;->l()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    add-int/2addr p1, v0

    sub-int/2addr p0, p1

    return p0
.end method

.method public static b(Landroidx/recyclerview/widget/h;Lj30;)Landroid/view/View;
    .locals 8

    invoke-virtual {p0}, Landroidx/recyclerview/widget/h;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p1}, Lj30;->k()I

    move-result v2

    invoke-virtual {p1}, Lj30;->l()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v2

    const v2, 0x7fffffff

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_2

    invoke-virtual {p0, v4}, Landroidx/recyclerview/widget/h;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {p1, v5}, Lj30;->e(Landroid/view/View;)I

    move-result v6

    invoke-virtual {p1, v5}, Lj30;->c(Landroid/view/View;)I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v7, v6

    sub-int/2addr v7, v3

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v6

    if-ge v6, v2, :cond_1

    move-object v1, v5

    move v2, v6

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method


# virtual methods
.method public final c(Landroidx/recyclerview/widget/h;)Lj30;
    .locals 2

    iget-object v0, p0, Lp30;->b:Li30;

    if-eqz v0, :cond_1

    iget-object v1, v0, Lj30;->a:Landroidx/recyclerview/widget/h;

    if-eq v1, p1, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    :goto_0
    new-instance v0, Li30;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Li30;-><init>(Landroidx/recyclerview/widget/h;I)V

    iput-object v0, p0, Lp30;->b:Li30;

    return-object v0
.end method

.method public final calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/h;Landroid/view/View;)[I
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {p1}, Landroidx/recyclerview/widget/h;->canScrollHorizontally()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {p0, p1}, Lp30;->c(Landroidx/recyclerview/widget/h;)Lj30;

    move-result-object v1

    invoke-static {p2, v1}, Lp30;->a(Landroid/view/View;Lj30;)I

    move-result v1

    aput v1, v0, v2

    goto :goto_0

    :cond_0
    aput v2, v0, v2

    :goto_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/h;->canScrollVertically()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {p0, p1}, Lp30;->d(Landroidx/recyclerview/widget/h;)Lj30;

    move-result-object p0

    invoke-static {p2, p0}, Lp30;->a(Landroid/view/View;Lj30;)I

    move-result p0

    aput p0, v0, v3

    return-object v0

    :cond_1
    aput v2, v0, v3

    return-object v0
.end method

.method public final createScroller(Landroidx/recyclerview/widget/h;)Landroidx/recyclerview/widget/l;
    .locals 2

    instance-of p1, p1, Lu70;

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p1, Lo30;

    iget-object v0, p0, Lvd0;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, p0, v0, v1}, Lo30;-><init>(Lvd0;Landroid/content/Context;I)V

    return-object p1
.end method

.method public final d(Landroidx/recyclerview/widget/h;)Lj30;
    .locals 2

    iget-object v0, p0, Lp30;->a:Li30;

    if-eqz v0, :cond_1

    iget-object v1, v0, Lj30;->a:Landroidx/recyclerview/widget/h;

    if-eq v1, p1, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    :goto_0
    new-instance v0, Li30;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Li30;-><init>(Landroidx/recyclerview/widget/h;I)V

    iput-object v0, p0, Lp30;->a:Li30;

    return-object v0
.end method

.method public final findSnapView(Landroidx/recyclerview/widget/h;)Landroid/view/View;
    .locals 1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/h;->canScrollVertically()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lp30;->d(Landroidx/recyclerview/widget/h;)Lj30;

    move-result-object p0

    invoke-static {p1, p0}, Lp30;->b(Landroidx/recyclerview/widget/h;Lj30;)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/h;->canScrollHorizontally()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lp30;->c(Landroidx/recyclerview/widget/h;)Lj30;

    move-result-object p0

    invoke-static {p1, p0}, Lp30;->b(Landroidx/recyclerview/widget/h;Lj30;)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public final findTargetSnapPosition(Landroidx/recyclerview/widget/h;II)I
    .locals 11

    invoke-virtual {p1}, Landroidx/recyclerview/widget/h;->getItemCount()I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/h;->canScrollVertically()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {p0, p1}, Lp30;->d(Landroidx/recyclerview/widget/h;)Lj30;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroidx/recyclerview/widget/h;->canScrollHorizontally()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0, p1}, Lp30;->c(Landroidx/recyclerview/widget/h;)Lj30;

    move-result-object p0

    goto :goto_0

    :cond_2
    move-object p0, v3

    :goto_0
    if-nez p0, :cond_3

    goto/16 :goto_5

    :cond_3
    invoke-virtual {p1}, Landroidx/recyclerview/widget/h;->getChildCount()I

    move-result v2

    const/4 v4, 0x0

    const/high16 v5, -0x80000000

    const v6, 0x7fffffff

    move v8, v4

    move v7, v6

    move v6, v5

    move-object v5, v3

    :goto_1
    if-ge v8, v2, :cond_7

    invoke-virtual {p1, v8}, Landroidx/recyclerview/widget/h;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    if-nez v9, :cond_4

    goto :goto_2

    :cond_4
    invoke-static {v9, p0}, Lp30;->a(Landroid/view/View;Lj30;)I

    move-result v10

    if-gtz v10, :cond_5

    if-le v10, v6, :cond_5

    move-object v5, v9

    move v6, v10

    :cond_5
    if-ltz v10, :cond_6

    if-ge v10, v7, :cond_6

    move-object v3, v9

    move v7, v10

    :cond_6
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_7
    invoke-virtual {p1}, Landroidx/recyclerview/widget/h;->canScrollHorizontally()Z

    move-result p0

    const/4 v2, 0x1

    if-eqz p0, :cond_9

    if-lez p2, :cond_8

    :goto_3
    move p0, v2

    goto :goto_4

    :cond_8
    move p0, v4

    goto :goto_4

    :cond_9
    if-lez p3, :cond_8

    goto :goto_3

    :goto_4
    if-eqz p0, :cond_a

    if-eqz v3, :cond_a

    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/h;->getPosition(Landroid/view/View;)I

    move-result p0

    return p0

    :cond_a
    if-nez p0, :cond_b

    if-eqz v5, :cond_b

    invoke-virtual {p1, v5}, Landroidx/recyclerview/widget/h;->getPosition(Landroid/view/View;)I

    move-result p0

    return p0

    :cond_b
    if-eqz p0, :cond_c

    move-object v3, v5

    :cond_c
    if-nez v3, :cond_d

    goto :goto_5

    :cond_d
    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/h;->getPosition(Landroid/view/View;)I

    move-result p2

    invoke-virtual {p1}, Landroidx/recyclerview/widget/h;->getItemCount()I

    move-result p3

    instance-of v3, p1, Lu70;

    if-eqz v3, :cond_f

    check-cast p1, Lu70;

    sub-int/2addr p3, v2

    invoke-interface {p1, p3}, Lu70;->computeScrollVectorForPosition(I)Landroid/graphics/PointF;

    move-result-object p1

    if-eqz p1, :cond_f

    iget p3, p1, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x0

    cmpg-float p3, p3, v3

    if-ltz p3, :cond_e

    iget p1, p1, Landroid/graphics/PointF;->y:F

    cmpg-float p1, p1, v3

    if-gez p1, :cond_f

    :cond_e
    move v4, v2

    :cond_f
    if-ne v4, p0, :cond_10

    move v2, v1

    :cond_10
    add-int/2addr p2, v2

    if-ltz p2, :cond_12

    if-lt p2, v0, :cond_11

    goto :goto_5

    :cond_11
    return p2

    :cond_12
    :goto_5
    return v1
.end method
