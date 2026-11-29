.class public final Laz;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Ltg;

.field public final b:F

.field public c:F

.field public d:F

.field public final synthetic e:Lbz;


# direct methods
.method public constructor <init>(Lbz;Ltg;FF)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Laz;->e:Lbz;

    iput-object p2, p0, Laz;->a:Ltg;

    cmpl-float v0, p4, p3

    if-ltz v0, :cond_0

    iget-object p1, p1, Lbz;->c:Ln3;

    invoke-virtual {p1, p2}, Ln3;->a(Ltg;)F

    move-result p1

    iput p1, p0, Laz;->b:F

    iput p3, p0, Laz;->c:F

    iput p4, p0, Laz;->d:F

    return-void

    :cond_0
    const-string p0, "endOutlineProgress is expected to be equal or greater than startOutlineProgress"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public final a(F)Lq30;
    .locals 11

    iget v0, p0, Laz;->c:F

    iget v1, p0, Laz;->d:F

    cmpl-float v2, v0, v1

    if-gtz v2, :cond_5

    cmpg-float v2, p1, v0

    if-gez v2, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    cmpl-float v2, p1, v1

    if-lez v2, :cond_1

    move p1, v1

    :cond_1
    :goto_0
    sub-float/2addr v1, v0

    sub-float v0, p1, v0

    div-float/2addr v0, v1

    iget-object v1, p0, Laz;->e:Lbz;

    iget-object v2, v1, Lbz;->c:Ln3;

    iget v3, p0, Laz;->b:F

    mul-float/2addr v0, v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Laz;->a:Ltg;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v3, Ltg;->a:[F

    const/4 v5, 0x0

    aget v5, v4, v5

    iget v6, v2, Ln3;->a:F

    sub-float/2addr v5, v6

    const/4 v6, 0x1

    aget v4, v4, v6

    iget v6, v2, Ln3;->b:F

    sub-float/2addr v4, v6

    invoke-static {v5, v4}, Ldl0;->a(FF)F

    move-result v4

    new-instance v5, Lm3;

    invoke-direct {v5, v3, v2, v4, v0}, Lm3;-><init>(Ltg;Ln3;FF)V

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    move v4, v0

    move v6, v2

    :goto_1
    sub-float v7, v4, v6

    const v8, 0x3727c5ac    # 1.0E-5f

    cmpl-float v7, v7, v8

    const/high16 v8, 0x40000000    # 2.0f

    if-lez v7, :cond_3

    mul-float v7, v8, v6

    add-float/2addr v7, v4

    const/high16 v9, 0x40400000    # 3.0f

    div-float/2addr v7, v9

    mul-float/2addr v8, v4

    add-float/2addr v8, v6

    div-float/2addr v8, v9

    invoke-virtual {v5, v7}, Lm3;->a(F)F

    move-result v9

    invoke-virtual {v5, v8}, Lm3;->a(F)F

    move-result v10

    cmpg-float v9, v9, v10

    if-gez v9, :cond_2

    move v4, v8

    goto :goto_1

    :cond_2
    move v6, v7

    goto :goto_1

    :cond_3
    add-float/2addr v6, v4

    div-float/2addr v6, v8

    cmpg-float v2, v2, v6

    if-gtz v2, :cond_4

    cmpg-float v0, v6, v0

    if-gtz v0, :cond_4

    invoke-virtual {v3, v6}, Ltg;->d(F)Lq30;

    move-result-object v0

    iget-object v2, v0, Lq30;->c:Ljava/lang/Object;

    check-cast v2, Ltg;

    iget-object v0, v0, Lq30;->d:Ljava/lang/Object;

    check-cast v0, Ltg;

    new-instance v3, Laz;

    iget v4, p0, Laz;->c:F

    invoke-direct {v3, v1, v2, v4, p1}, Laz;-><init>(Lbz;Ltg;FF)V

    new-instance v2, Laz;

    iget p0, p0, Laz;->d:F

    invoke-direct {v2, v1, v0, p1, p0}, Laz;-><init>(Lbz;Ltg;FF)V

    new-instance p0, Lq30;

    invoke-direct {p0, v3, v2}, Lq30;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_4
    const-string p0, "Cubic cut point is expected to be between 0 and 1"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot coerce value to an empty range: maximum "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " is less than minimum "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MeasuredCubic(outlineProgress=["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Laz;->c:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " .. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Laz;->d:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "], size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Laz;->b:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", cubic="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Laz;->a:Ltg;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
