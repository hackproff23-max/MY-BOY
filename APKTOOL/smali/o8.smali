.class public final Lo8;
.super Lfe;
.source "MyBoy"


# instance fields
.field public p:I

.field public q:Lp8;


# virtual methods
.method public getAllowsGoneWidget()Z
    .locals 0

    iget-object p0, p0, Lo8;->q:Lp8;

    iget-boolean p0, p0, Lp8;->t0:Z

    return p0
.end method

.method public getMargin()I
    .locals 0

    iget-object p0, p0, Lo8;->q:Lp8;

    iget p0, p0, Lp8;->u0:I

    return p0
.end method

.method public getType()I
    .locals 0

    iget p0, p0, Lo8;->p:I

    return p0
.end method

.method public final h(Lue;Z)V
    .locals 4

    iget p0, p0, Lo8;->p:I

    const/4 v0, 0x0

    const/4 v1, 0x6

    const/4 v2, 0x1

    const/4 v3, 0x5

    if-eqz p2, :cond_1

    if-ne p0, v3, :cond_0

    :goto_0
    move p0, v2

    goto :goto_2

    :cond_0
    if-ne p0, v1, :cond_3

    :goto_1
    move p0, v0

    goto :goto_2

    :cond_1
    if-ne p0, v3, :cond_2

    goto :goto_1

    :cond_2
    if-ne p0, v1, :cond_3

    goto :goto_0

    :cond_3
    :goto_2
    instance-of p2, p1, Lp8;

    if-eqz p2, :cond_4

    check-cast p1, Lp8;

    iput p0, p1, Lp8;->s0:I

    :cond_4
    return-void
.end method

.method public setAllowsGoneWidget(Z)V
    .locals 0

    iget-object p0, p0, Lo8;->q:Lp8;

    iput-boolean p1, p0, Lp8;->t0:Z

    return-void
.end method

.method public setDpMargin(I)V
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    iget-object p0, p0, Lo8;->q:Lp8;

    iput p1, p0, Lp8;->u0:I

    return-void
.end method

.method public setMargin(I)V
    .locals 0

    iget-object p0, p0, Lo8;->q:Lp8;

    iput p1, p0, Lp8;->u0:I

    return-void
.end method

.method public setType(I)V
    .locals 0

    iput p1, p0, Lo8;->p:I

    return-void
.end method
