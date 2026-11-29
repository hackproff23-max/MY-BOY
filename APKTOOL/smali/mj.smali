.class public final Lmj;
.super Lsf;
.source "MyBoy"


# instance fields
.field public e:Z


# virtual methods
.method public final b(FF)I
    .locals 6

    iget-boolean p0, p0, Lmj;->e:Z

    const/16 v0, 0x40

    const/16 v1, 0x80

    const/16 v2, 0x10

    const/16 v3, 0x20

    if-eqz p0, :cond_3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float p0, p0, v4

    const/4 v4, 0x0

    if-ltz p0, :cond_1

    cmpg-float p0, p1, v4

    if-gez p0, :cond_0

    return v3

    :cond_0
    return v2

    :cond_1
    cmpg-float p0, p2, v4

    if-gez p0, :cond_2

    return v1

    :cond_2
    return v0

    :cond_3
    const p0, -0x41555555

    cmpg-float v4, p1, p0

    const v5, 0x3eaaaaab

    if-gez v4, :cond_4

    move v2, v3

    goto :goto_0

    :cond_4
    cmpl-float p1, p1, v5

    if-lez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :goto_0
    cmpg-float p0, p2, p0

    if-gez p0, :cond_6

    or-int/lit16 p0, v2, 0x80

    return p0

    :cond_6
    cmpl-float p0, p2, v5

    if-lez p0, :cond_7

    or-int/lit8 p0, v2, 0x40

    return p0

    :cond_7
    return v2
.end method
