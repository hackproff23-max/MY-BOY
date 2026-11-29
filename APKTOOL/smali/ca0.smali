.class public final Lca0;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Ljava/util/List;

.field public final b:F

.field public final c:F

.field public final d:Llw;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/util/AbstractList;FF)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lca0;->a:Ljava/util/List;

    move/from16 v2, p2

    iput v2, v0, Lca0;->b:F

    move/from16 v2, p3

    iput v2, v0, Lca0;->c:F

    invoke-static {}, Lv90;->l()Llw;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-lez v3, :cond_0

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lpn;

    iget-object v3, v3, Lpn;->a:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v4, :cond_0

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lpn;

    iget-object v3, v3, Lpn;->a:Ljava/util/List;

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ltg;

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-virtual {v3, v9}, Ltg;->d(F)Lq30;

    move-result-object v3

    iget-object v9, v3, Lq30;->c:Ljava/lang/Object;

    check-cast v9, Ltg;

    iget-object v3, v3, Lq30;->d:Ljava/lang/Object;

    check-cast v3, Ltg;

    new-array v10, v5, [Ltg;

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lpn;

    iget-object v11, v11, Lpn;->a:Ljava/util/List;

    invoke-interface {v11, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    aput-object v11, v10, v7

    aput-object v9, v10, v6

    invoke-static {v10}, Lgc;->b0([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v9

    new-array v10, v5, [Ltg;

    aput-object v3, v10, v7

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lpn;

    iget-object v3, v3, Lpn;->a:Ljava/util/List;

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v10, v6

    invoke-static {v10}, Lgc;->b0([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v8

    move-object v9, v3

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ltz v1, :cond_9

    move v10, v7

    move-object v11, v8

    move-object v12, v11

    :goto_1
    if-nez v10, :cond_1

    if-eqz v3, :cond_1

    move-object v13, v3

    goto :goto_2

    :cond_1
    iget-object v13, v0, Lca0;->a:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    if-ne v10, v13, :cond_3

    if-nez v9, :cond_2

    move/from16 p2, v4

    goto :goto_5

    :cond_2
    move-object v13, v9

    goto :goto_2

    :cond_3
    iget-object v13, v0, Lca0;->a:Ljava/util/List;

    invoke-interface {v13, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lpn;

    iget-object v13, v13, Lpn;->a:Ljava/util/List;

    :goto_2
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v14

    move v15, v7

    :goto_3
    if-ge v15, v14, :cond_8

    invoke-interface {v13, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ltg;

    invoke-virtual/range {v16 .. v16}, Ltg;->f()Z

    move-result v17

    if-nez v17, :cond_6

    if-eqz v12, :cond_4

    invoke-virtual {v2, v12}, Llw;->add(Ljava/lang/Object;)Z

    :cond_4
    move/from16 p2, v4

    if-nez v11, :cond_5

    move-object/from16 v11, v16

    move-object v12, v11

    goto :goto_4

    :cond_5
    move-object/from16 v12, v16

    goto :goto_4

    :cond_6
    move/from16 p2, v4

    if-eqz v12, :cond_7

    iget-object v4, v12, Ltg;->a:[F

    const/16 v17, 0x6

    invoke-virtual/range {v16 .. v16}, Ltg;->a()F

    move-result v18

    aput v18, v4, v17

    const/16 v17, 0x7

    invoke-virtual/range {v16 .. v16}, Ltg;->b()F

    move-result v16

    aput v16, v4, v17

    :cond_7
    :goto_4
    add-int/lit8 v15, v15, 0x1

    move/from16 v4, p2

    goto :goto_3

    :cond_8
    move/from16 p2, v4

    if-eq v10, v1, :cond_a

    add-int/lit8 v10, v10, 0x1

    move/from16 v4, p2

    goto :goto_1

    :cond_9
    move/from16 p2, v4

    move-object v11, v8

    move-object v12, v11

    :cond_a
    :goto_5
    if-eqz v12, :cond_b

    if-eqz v11, :cond_b

    iget-object v1, v12, Ltg;->a:[F

    aget v12, v1, v7

    aget v13, v1, v6

    aget v14, v1, v5

    aget v15, v1, p2

    const/4 v3, 0x4

    aget v16, v1, v3

    const/4 v3, 0x5

    aget v17, v1, v3

    iget-object v1, v11, Ltg;->a:[F

    aget v18, v1, v7

    aget v19, v1, v6

    invoke-static/range {v12 .. v19}, Lhu;->a(FFFFFFFF)Ltg;

    move-result-object v1

    invoke-virtual {v2, v1}, Llw;->add(Ljava/lang/Object;)Z

    :cond_b
    invoke-static {v2}, Lv90;->d(Llw;)Llw;

    move-result-object v1

    iput-object v1, v0, Lca0;->d:Llw;

    invoke-virtual {v1}, Llw;->a()I

    move-result v2

    sub-int/2addr v2, v6

    invoke-virtual {v1, v2}, Llw;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1}, Llw;->a()I

    move-result v1

    move v3, v7

    :goto_6
    if-ge v3, v1, :cond_d

    iget-object v4, v0, Lca0;->d:Llw;

    invoke-virtual {v4, v3}, Llw;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ltg;

    iget-object v5, v4, Ltg;->a:[F

    aget v5, v5, v7

    check-cast v2, Ltg;

    invoke-virtual {v2}, Ltg;->a()F

    move-result v9

    sub-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v9, 0x38d1b717    # 1.0E-4f

    cmpl-float v5, v5, v9

    if-gtz v5, :cond_c

    iget-object v5, v4, Ltg;->a:[F

    aget v5, v5, v6

    invoke-virtual {v2}, Ltg;->b()F

    move-result v2

    sub-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v9

    if-gtz v2, :cond_c

    add-int/lit8 v3, v3, 0x1

    move-object v2, v4

    goto :goto_6

    :cond_c
    const-string v0, "RoundedPolygon must be contiguous, with the anchor points of all curves matching the anchor points of the preceding and succeeding cubics"

    invoke-static {v0}, Lbv;->k(Ljava/lang/String;)V

    throw v8

    :cond_d
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    instance-of v0, p1, Lca0;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    check-cast p1, Lca0;

    iget-object p1, p1, Lca0;->a:Ljava/util/List;

    iget-object p0, p0, Lca0;->a:Ljava/util/List;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .locals 0

    iget-object p0, p0, Lca0;->a:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 8

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[RoundedPolygon. Cubics = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x0

    const/16 v7, 0x3f

    iget-object v2, p0, Lca0;->d:Llw;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lfc;->j0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " || Features = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lca0;->a:Ljava/util/List;

    invoke-static/range {v2 .. v7}, Lfc;->j0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " || Center = ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lca0;->b:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lca0;->c:F

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, ")]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
