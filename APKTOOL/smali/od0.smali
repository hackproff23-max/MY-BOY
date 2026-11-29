.class public final Lod0;
.super Lsm0;
.source "MyBoy"


# instance fields
.field public final synthetic a:Ltd0;


# direct methods
.method public constructor <init>(Ltd0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lod0;->a:Ltd0;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 2

    iget-object p0, p0, Lod0;->a:Ltd0;

    iget-boolean v0, p0, Ltd0;->I:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ltd0;->getLockMode()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ltd0;->d()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ltd0;->getLockMode()I

    move-result v0

    if-ne v0, v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ltd0;->d()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Ltd0;->getLockMode()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_3

    :goto_0
    const/4 p0, 0x0

    return p0

    :cond_3
    return v1
.end method

.method public final clampViewPositionHorizontal(Landroid/view/View;II)I
    .locals 1

    iget-object p0, p0, Lod0;->a:Ltd0;

    iget-object p1, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lpd0;

    invoke-virtual {p0}, Ltd0;->c()Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    iget p1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v0, p1

    iget-object p1, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    add-int/2addr p1, v0

    sub-int/2addr p3, p1

    iget p0, p0, Ltd0;->q:I

    sub-int p0, p3, p0

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p3

    iget p1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr p3, p1

    iget p0, p0, Ltd0;->q:I

    add-int/2addr p0, p3

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method public final clampViewPositionVertical(Landroid/view/View;II)I
    .locals 0

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p0

    return p0
.end method

.method public final getViewHorizontalDragRange(Landroid/view/View;)I
    .locals 0

    iget-object p0, p0, Lod0;->a:Ltd0;

    iget p0, p0, Ltd0;->q:I

    return p0
.end method

.method public final onEdgeDragStarted(II)V
    .locals 0

    invoke-virtual {p0}, Lod0;->a()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lod0;->a:Ltd0;

    iget-object p1, p0, Ltd0;->O:Ltm0;

    iget-object p0, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {p1, p2, p0}, Ltm0;->c(ILandroid/view/View;)V

    return-void
.end method

.method public final onEdgeTouched(II)V
    .locals 0

    invoke-virtual {p0}, Lod0;->a()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lod0;->a:Ltd0;

    iget-object p1, p0, Ltd0;->O:Ltm0;

    iget-object p0, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {p1, p2, p0}, Ltm0;->c(ILandroid/view/View;)V

    return-void
.end method

.method public final onViewCaptured(Landroid/view/View;I)V
    .locals 4

    iget-object p0, p0, Lod0;->a:Ltd0;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    const/4 p2, 0x0

    move v0, p2

    :goto_0
    if-ge v0, p1, :cond_1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_0

    invoke-virtual {v1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final onViewDragStateChanged(I)V
    .locals 4

    iget-object p0, p0, Lod0;->a:Ltd0;

    iget-object p1, p0, Ltd0;->M:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Ltd0;->O:Ltm0;

    iget v0, v0, Ltm0;->a:I

    if-nez v0, :cond_3

    iget v0, p0, Ltd0;->o:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    iget-object v1, p0, Ltd0;->j:Landroid/view/View;

    const/16 v2, 0x20

    if-nez v0, :cond_1

    invoke-virtual {p0, v1}, Ltd0;->h(Landroid/view/View;)V

    iget-object v0, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lqd0;

    check-cast v1, Lq50;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v3}, Lo20;->e(Z)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v2}, Landroid/view/View;->sendAccessibilityEvent(I)V

    iput-boolean v3, p0, Ltd0;->P:Z

    return-void

    :cond_1
    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lqd0;

    check-cast v0, Lq50;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v3}, Lo20;->e(Z)V

    goto :goto_1

    :cond_2
    invoke-virtual {p0, v2}, Landroid/view/View;->sendAccessibilityEvent(I)V

    iput-boolean v3, p0, Ltd0;->P:Z

    :cond_3
    return-void
.end method

.method public final onViewPositionChanged(Landroid/view/View;IIII)V
    .locals 0

    iget-object p0, p0, Lod0;->a:Ltd0;

    iget-object p1, p0, Ltd0;->j:Landroid/view/View;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    iput p1, p0, Ltd0;->o:F

    goto :goto_3

    :cond_0
    invoke-virtual {p0}, Ltd0;->c()Z

    move-result p1

    iget-object p3, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    check-cast p3, Lpd0;

    iget-object p4, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {p4}, Landroid/view/View;->getWidth()I

    move-result p4

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p5

    sub-int/2addr p5, p2

    sub-int p2, p5, p4

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p4

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p4

    :goto_0
    if-eqz p1, :cond_3

    iget p1, p3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    goto :goto_1

    :cond_3
    iget p1, p3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    :goto_1
    add-int/2addr p4, p1

    sub-int/2addr p2, p4

    int-to-float p1, p2

    iget p2, p0, Ltd0;->q:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    iput p1, p0, Ltd0;->o:F

    iget p2, p0, Ltd0;->J:I

    if-eqz p2, :cond_4

    invoke-virtual {p0, p1}, Ltd0;->f(F)V

    :cond_4
    iget-object p1, p0, Ltd0;->j:Landroid/view/View;

    iget-object p2, p0, Ltd0;->M:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lqd0;

    check-cast p3, Lq50;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_2

    :cond_5
    :goto_3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final onViewReleased(Landroid/view/View;FF)V
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    check-cast p3, Lpd0;

    iget-object p0, p0, Lod0;->a:Ltd0;

    invoke-virtual {p0}, Ltd0;->c()Z

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    iget p3, p3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v0, p3

    cmpg-float p3, p2, v2

    if-ltz p3, :cond_0

    cmpl-float p2, p2, v2

    if-nez p2, :cond_1

    iget p2, p0, Ltd0;->o:F

    cmpl-float p2, p2, v1

    if-lez p2, :cond_1

    :cond_0
    iget p2, p0, Ltd0;->q:I

    add-int/2addr v0, p2

    :cond_1
    iget-object p2, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p3

    sub-int/2addr p3, v0

    sub-int/2addr p3, p2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    iget p3, p3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr p3, v0

    cmpl-float p2, p2, v2

    if-gtz p2, :cond_3

    if-nez p2, :cond_4

    iget p2, p0, Ltd0;->o:F

    cmpl-float p2, p2, v1

    if-lez p2, :cond_4

    :cond_3
    iget p2, p0, Ltd0;->q:I

    add-int/2addr p3, p2

    :cond_4
    :goto_0
    iget-object p2, p0, Ltd0;->O:Ltm0;

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    invoke-virtual {p2, p3, p1}, Ltm0;->r(II)Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final tryCaptureView(Landroid/view/View;I)Z
    .locals 0

    invoke-virtual {p0}, Lod0;->a()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Lpd0;

    iget-boolean p0, p0, Lpd0;->b:Z

    return p0
.end method
