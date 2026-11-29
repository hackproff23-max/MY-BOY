.class public final Lma;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Loa;


# virtual methods
.method public final a(Lna;F)V
    .locals 4

    move-object v0, p1

    check-cast v0, Lm90;

    iget-object v1, v0, Lm90;->d:Ljava/lang/Object;

    check-cast v1, Ly90;

    iget-object v0, v0, Lm90;->f:Ljava/lang/Object;

    check-cast v0, Lla;

    invoke-virtual {v0}, Lla;->getUseCompatPadding()Z

    move-result v0

    move-object v2, p1

    check-cast v2, Lm90;

    iget-object v2, v2, Lm90;->f:Ljava/lang/Object;

    check-cast v2, Lla;

    invoke-virtual {v2}, Lla;->getPreventCornerOverlap()Z

    move-result v2

    iget v3, v1, Ly90;->e:F

    cmpl-float v3, p2, v3

    if-nez v3, :cond_0

    iget-boolean v3, v1, Ly90;->f:Z

    if-ne v3, v0, :cond_0

    iget-boolean v3, v1, Ly90;->g:Z

    if-ne v3, v2, :cond_0

    goto :goto_0

    :cond_0
    iput p2, v1, Ly90;->e:F

    iput-boolean v0, v1, Ly90;->f:Z

    iput-boolean v2, v1, Ly90;->g:Z

    const/4 p2, 0x0

    invoke-virtual {v1, p2}, Ly90;->b(Landroid/graphics/Rect;)V

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :goto_0
    invoke-virtual {p0, p1}, Lma;->b(Lna;)V

    return-void
.end method

.method public final b(Lna;)V
    .locals 11

    move-object p0, p1

    check-cast p0, Lm90;

    iget-object p0, p0, Lm90;->f:Ljava/lang/Object;

    check-cast p0, Lla;

    invoke-virtual {p0}, Lla;->getUseCompatPadding()Z

    move-result p0

    if-nez p0, :cond_0

    check-cast p1, Lm90;

    const/4 p0, 0x0

    invoke-virtual {p1, p0, p0, p0, p0}, Lm90;->J(IIII)V

    return-void

    :cond_0
    check-cast p1, Lm90;

    iget-object p0, p1, Lm90;->d:Ljava/lang/Object;

    check-cast p0, Ly90;

    iget v0, p0, Ly90;->e:F

    iget p0, p0, Ly90;->a:F

    iget-object v1, p1, Lm90;->f:Ljava/lang/Object;

    check-cast v1, Lla;

    invoke-virtual {v1}, Lla;->getPreventCornerOverlap()Z

    move-result v2

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    if-eqz v2, :cond_1

    float-to-double v5, v0

    sget-wide v7, Lz90;->a:D

    sub-double v7, v3, v7

    float-to-double v9, p0

    mul-double/2addr v7, v9

    add-double/2addr v7, v5

    double-to-float v2, v7

    goto :goto_0

    :cond_1
    sget v2, Lz90;->b:I

    move v2, v0

    :goto_0
    float-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v2, v5

    invoke-virtual {v1}, Lla;->getPreventCornerOverlap()Z

    move-result v1

    const/high16 v5, 0x3fc00000    # 1.5f

    if-eqz v1, :cond_2

    mul-float/2addr v0, v5

    float-to-double v0, v0

    sget-wide v5, Lz90;->a:D

    sub-double/2addr v3, v5

    float-to-double v5, p0

    mul-double/2addr v3, v5

    add-double/2addr v3, v0

    double-to-float p0, v3

    goto :goto_1

    :cond_2
    mul-float p0, v0, v5

    :goto_1
    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p0, v0

    invoke-virtual {p1, v2, p0, v2, p0}, Lm90;->J(IIII)V

    return-void
.end method
