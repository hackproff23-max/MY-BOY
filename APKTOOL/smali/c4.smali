.class public final Lc4;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/animation/TypeEvaluator;


# instance fields
.field public a:[Lb40;


# virtual methods
.method public final evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    check-cast p2, [Lb40;

    check-cast p3, [Lb40;

    invoke-static {p2, p3}, Lmk0;->f([Lb40;[Lb40;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc4;->a:[Lb40;

    invoke-static {v0, p2}, Lmk0;->f([Lb40;[Lb40;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p2}, Lmk0;->x([Lb40;)[Lb40;

    move-result-object v0

    iput-object v0, p0, Lc4;->a:[Lb40;

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p2

    iget-object v3, p0, Lc4;->a:[Lb40;

    if-ge v1, v2, :cond_2

    aget-object v2, v3, v1

    aget-object v3, p2, v1

    aget-object v4, p3, v1

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-char v5, v3, Lb40;->a:C

    iput-char v5, v2, Lb40;->a:C

    move v5, v0

    :goto_1
    iget-object v6, v3, Lb40;->b:[F

    array-length v7, v6

    if-ge v5, v7, :cond_1

    iget-object v7, v2, Lb40;->b:[F

    aget v6, v6, v5

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v8, p1

    mul-float/2addr v8, v6

    iget-object v6, v4, Lb40;->b:[F

    aget v6, v6, v5

    mul-float/2addr v6, p1

    add-float/2addr v6, v8

    aput v6, v7, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v3

    :cond_3
    const-string p0, "Can\'t interpolate between two incompatible pathData"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
