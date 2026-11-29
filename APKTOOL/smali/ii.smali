.class public final Lii;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public a:Z

.field public b:Z

.field public c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/util/List;

.field public f:Ljava/lang/Object;

.field public g:Ljava/lang/Object;

.field public h:Ljava/lang/Object;


# direct methods
.method public static e(Lia0;)V
    .locals 5

    const-string v0, "PRAGMA busy_timeout"

    invoke-interface {p0, v0}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object v0

    :try_start_0
    invoke-interface {v0}, Lka0;->q()Z

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lka0;->getLong(I)J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    const-wide/16 v3, 0xbb8

    cmp-long v0, v1, v3

    if-gez v0, :cond_0

    const-string v0, "PRAGMA busy_timeout = 3000"

    invoke-static {p0, v0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    :cond_0
    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    invoke-static {v0, p0}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public a(Lji;ILjava/util/ArrayList;Lga0;)V
    .locals 9

    iget-object p1, p1, Lji;->d:Lio0;

    iget-object v0, p1, Lio0;->c:Lga0;

    iget-object v1, p1, Lio0;->i:Lji;

    iget-object v2, p1, Lio0;->h:Lji;

    if-nez v0, :cond_a

    iget-object v0, p0, Lii;->c:Ljava/lang/Object;

    check-cast v0, Lve;

    iget-object v3, v0, Lue;->d:Lft;

    if-eq p1, v3, :cond_a

    iget-object v0, v0, Lue;->e:Lxl0;

    if-ne p1, v0, :cond_0

    goto/16 :goto_6

    :cond_0
    if-nez p4, :cond_1

    new-instance p4, Lga0;

    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p4, Lga0;->a:Lio0;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p4, Lga0;->b:Ljava/util/ArrayList;

    iput-object p1, p4, Lga0;->a:Lio0;

    invoke-virtual {p3, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    iput-object p4, p1, Lio0;->c:Lga0;

    iget-object v0, p4, Lga0;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v2, Lji;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    :cond_2
    :goto_0
    if-ge v5, v3, :cond_3

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lhi;

    instance-of v7, v6, Lji;

    if-eqz v7, :cond_2

    check-cast v6, Lji;

    invoke-virtual {p0, v6, p2, p3, p4}, Lii;->a(Lji;ILjava/util/ArrayList;Lga0;)V

    goto :goto_0

    :cond_3
    iget-object v0, v1, Lji;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v5, v4

    :cond_4
    :goto_1
    if-ge v5, v3, :cond_5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lhi;

    instance-of v7, v6, Lji;

    if-eqz v7, :cond_4

    check-cast v6, Lji;

    invoke-virtual {p0, v6, p2, p3, p4}, Lii;->a(Lji;ILjava/util/ArrayList;Lga0;)V

    goto :goto_1

    :cond_5
    const/4 v0, 0x1

    if-ne p2, v0, :cond_7

    instance-of v3, p1, Lxl0;

    if-eqz v3, :cond_7

    move-object v3, p1

    check-cast v3, Lxl0;

    iget-object v3, v3, Lxl0;->k:Lji;

    iget-object v3, v3, Lji;->k:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v6, v4

    :cond_6
    :goto_2
    if-ge v6, v5, :cond_7

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lhi;

    instance-of v8, v7, Lji;

    if-eqz v8, :cond_6

    check-cast v7, Lji;

    invoke-virtual {p0, v7, p2, p3, p4}, Lii;->a(Lji;ILjava/util/ArrayList;Lga0;)V

    goto :goto_2

    :cond_7
    iget-object v2, v2, Lji;->l:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v5, v4

    :goto_3
    if-ge v5, v3, :cond_8

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lji;

    invoke-virtual {p0, v6, p2, p3, p4}, Lii;->a(Lji;ILjava/util/ArrayList;Lga0;)V

    goto :goto_3

    :cond_8
    iget-object v1, v1, Lji;->l:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v3, v4

    :goto_4
    if-ge v3, v2, :cond_9

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Lji;

    invoke-virtual {p0, v5, p2, p3, p4}, Lii;->a(Lji;ILjava/util/ArrayList;Lga0;)V

    goto :goto_4

    :cond_9
    if-ne p2, v0, :cond_a

    instance-of v0, p1, Lxl0;

    if-eqz v0, :cond_a

    check-cast p1, Lxl0;

    iget-object p1, p1, Lxl0;->k:Lji;

    iget-object p1, p1, Lji;->l:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_5
    if-ge v4, v0, :cond_a

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v4, v4, 0x1

    check-cast v1, Lji;

    :try_start_0
    invoke-virtual {p0, v1, p2, p3, p4}, Lii;->a(Lji;ILjava/util/ArrayList;Lga0;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception p0

    throw p0

    :cond_a
    :goto_6
    return-void
.end method

.method public b(Lve;)V
    .locals 24

    move-object/from16 v0, p1

    iget-object v1, v0, Lve;->q0:Ljava/util/ArrayList;

    iget-object v2, v0, Lue;->p0:[I

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_2e

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    move-object v12, v6

    check-cast v12, Lue;

    iget-object v6, v12, Lue;->p0:[I

    iget-object v7, v12, Lue;->Q:[Lde;

    iget-object v8, v12, Lue;->L:Lde;

    iget-object v9, v12, Lue;->J:Lde;

    iget-object v10, v12, Lue;->K:Lde;

    iget-object v11, v12, Lue;->I:Lde;

    aget v13, v6, v4

    const/4 v14, 0x1

    aget v6, v6, v14

    iget v15, v12, Lue;->g0:I

    move/from16 v16, v4

    const/16 v4, 0x8

    if-ne v15, v4, :cond_0

    iput-boolean v14, v12, Lue;->a:Z

    move/from16 v4, v16

    goto :goto_0

    :cond_0
    iget v4, v12, Lue;->w:F

    const/high16 v15, 0x3f800000    # 1.0f

    cmpg-float v17, v4, v15

    move/from16 v18, v15

    const/4 v15, 0x3

    const/4 v14, 0x2

    if-gez v17, :cond_1

    if-ne v13, v15, :cond_1

    iput v14, v12, Lue;->r:I

    :cond_1
    iget v14, v12, Lue;->z:F

    cmpg-float v19, v14, v18

    if-gez v19, :cond_2

    if-ne v6, v15, :cond_2

    const/4 v15, 0x2

    iput v15, v12, Lue;->s:I

    :cond_2
    iget v15, v12, Lue;->W:F

    const/16 v20, 0x0

    cmpl-float v15, v15, v20

    const/4 v0, 0x2

    if-lez v15, :cond_a

    const/4 v15, 0x3

    if-ne v13, v15, :cond_4

    if-eq v6, v0, :cond_3

    const/4 v0, 0x1

    if-ne v6, v0, :cond_5

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    :goto_1
    iput v15, v12, Lue;->r:I

    goto :goto_4

    :cond_4
    const/4 v0, 0x1

    :cond_5
    if-ne v6, v15, :cond_8

    const/4 v15, 0x2

    if-eq v13, v15, :cond_6

    if-ne v13, v0, :cond_7

    :cond_6
    const/4 v15, 0x3

    goto :goto_2

    :cond_7
    const/4 v15, 0x3

    goto :goto_3

    :goto_2
    iput v15, v12, Lue;->s:I

    goto :goto_4

    :cond_8
    :goto_3
    if-ne v13, v15, :cond_b

    if-ne v6, v15, :cond_b

    iget v0, v12, Lue;->r:I

    if-nez v0, :cond_9

    iput v15, v12, Lue;->r:I

    :cond_9
    iget v0, v12, Lue;->s:I

    if-nez v0, :cond_b

    iput v15, v12, Lue;->s:I

    goto :goto_4

    :cond_a
    const/4 v15, 0x3

    :cond_b
    :goto_4
    if-ne v13, v15, :cond_d

    iget v0, v12, Lue;->r:I

    const/4 v15, 0x1

    if-ne v0, v15, :cond_d

    iget-object v0, v11, Lde;->f:Lde;

    if-eqz v0, :cond_c

    iget-object v0, v10, Lde;->f:Lde;

    if-nez v0, :cond_d

    :cond_c
    const/4 v13, 0x2

    :cond_d
    const/4 v15, 0x3

    if-ne v6, v15, :cond_f

    iget v0, v12, Lue;->s:I

    const/4 v15, 0x1

    if-ne v0, v15, :cond_f

    iget-object v0, v9, Lde;->f:Lde;

    if-eqz v0, :cond_e

    iget-object v0, v8, Lde;->f:Lde;

    if-nez v0, :cond_f

    :cond_e
    const/4 v6, 0x2

    :cond_f
    iget-object v0, v12, Lue;->d:Lft;

    iput v13, v0, Lio0;->d:I

    iget v15, v12, Lue;->r:I

    iput v15, v0, Lio0;->a:I

    iget-object v0, v12, Lue;->e:Lxl0;

    iput v6, v0, Lio0;->d:I

    move-object/from16 v22, v1

    iget v1, v12, Lue;->s:I

    iput v1, v0, Lio0;->a:I

    const/4 v0, 0x4

    if-eq v13, v0, :cond_10

    const/4 v0, 0x1

    if-eq v13, v0, :cond_10

    const/4 v0, 0x2

    if-ne v13, v0, :cond_12

    :cond_10
    const/4 v0, 0x4

    if-eq v6, v0, :cond_11

    const/4 v0, 0x1

    if-eq v6, v0, :cond_2b

    const/4 v0, 0x2

    if-ne v6, v0, :cond_12

    :cond_11
    const/16 v20, 0x1

    goto/16 :goto_10

    :cond_12
    const/high16 v21, 0x3f000000    # 0.5f

    const/4 v8, 0x3

    if-ne v13, v8, :cond_1d

    if-eq v6, v0, :cond_14

    const/4 v10, 0x1

    if-ne v6, v10, :cond_13

    goto :goto_5

    :cond_13
    move/from16 v23, v10

    move v10, v6

    move v6, v8

    move/from16 v8, v23

    goto/16 :goto_9

    :cond_14
    :goto_5
    if-ne v15, v8, :cond_17

    if-ne v6, v0, :cond_15

    const/4 v9, 0x0

    const/4 v11, 0x0

    move v10, v0

    move-object/from16 v7, p0

    move v8, v0

    invoke-virtual/range {v7 .. v12}, Lii;->h(IIIILue;)V

    :cond_15
    invoke-virtual {v12}, Lue;->k()I

    move-result v11

    int-to-float v0, v11

    iget v1, v12, Lue;->W:F

    mul-float/2addr v0, v1

    add-float v0, v0, v21

    float-to-int v9, v0

    const/16 v20, 0x1

    move/from16 v10, v20

    move-object/from16 v7, p0

    move/from16 v8, v20

    invoke-virtual/range {v7 .. v12}, Lii;->h(IIIILue;)V

    iget-object v0, v12, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    iget-object v0, v12, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    const/4 v0, 0x1

    iput-boolean v0, v12, Lue;->a:Z

    :cond_16
    :goto_6
    move-object/from16 v0, p1

    move/from16 v4, v16

    move-object/from16 v1, v22

    goto/16 :goto_0

    :cond_17
    move v10, v0

    const/4 v0, 0x1

    const/4 v8, 0x1

    if-ne v15, v0, :cond_18

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object/from16 v7, p0

    move v8, v10

    move v10, v6

    invoke-virtual/range {v7 .. v12}, Lii;->h(IIIILue;)V

    iget-object v0, v12, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->q()I

    move-result v1

    iput v1, v0, Lti;->m:I

    goto :goto_6

    :cond_18
    move v0, v10

    move v10, v6

    const/4 v6, 0x2

    if-ne v15, v6, :cond_1b

    aget v6, v2, v16

    if-eq v6, v8, :cond_1a

    const/4 v9, 0x4

    if-ne v6, v9, :cond_19

    goto :goto_8

    :cond_19
    :goto_7
    const/4 v6, 0x3

    goto :goto_9

    :cond_1a
    :goto_8
    invoke-virtual/range {p1 .. p1}, Lue;->q()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v4, v0

    add-float v4, v4, v21

    float-to-int v9, v4

    invoke-virtual {v12}, Lue;->k()I

    move-result v11

    move-object/from16 v7, p0

    invoke-virtual/range {v7 .. v12}, Lii;->h(IIIILue;)V

    iget-object v0, v12, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    iget-object v0, v12, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    const/4 v6, 0x1

    iput-boolean v6, v12, Lue;->a:Z

    goto :goto_6

    :cond_1b
    const/4 v6, 0x1

    aget-object v9, v7, v16

    iget-object v9, v9, Lde;->f:Lde;

    if-eqz v9, :cond_1c

    aget-object v9, v7, v6

    iget-object v6, v9, Lde;->f:Lde;

    if-nez v6, :cond_19

    :cond_1c
    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object/from16 v7, p0

    move v8, v0

    invoke-virtual/range {v7 .. v12}, Lii;->h(IIIILue;)V

    iget-object v0, v12, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    iget-object v0, v12, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    const/4 v15, 0x1

    iput-boolean v15, v12, Lue;->a:Z

    goto/16 :goto_6

    :cond_1d
    move v10, v6

    const/4 v8, 0x1

    goto :goto_7

    :goto_9
    if-ne v10, v6, :cond_28

    if-eq v13, v0, :cond_1f

    if-ne v13, v8, :cond_1e

    goto :goto_a

    :cond_1e
    move v7, v6

    move v6, v10

    move v10, v0

    const/4 v0, 0x1

    goto/16 :goto_e

    :cond_1f
    :goto_a
    if-ne v1, v6, :cond_22

    if-ne v13, v0, :cond_20

    const/4 v9, 0x0

    const/4 v11, 0x0

    move v10, v0

    move-object/from16 v7, p0

    move/from16 v20, v8

    move v8, v0

    invoke-virtual/range {v7 .. v12}, Lii;->h(IIIILue;)V

    goto :goto_b

    :cond_20
    move/from16 v20, v8

    :goto_b
    invoke-virtual {v12}, Lue;->q()I

    move-result v9

    iget v0, v12, Lue;->W:F

    iget v1, v12, Lue;->X:I

    const/4 v4, -0x1

    if-ne v1, v4, :cond_21

    div-float v0, v18, v0

    :cond_21
    int-to-float v1, v9

    mul-float/2addr v1, v0

    add-float v1, v1, v21

    float-to-int v11, v1

    move/from16 v10, v20

    move-object/from16 v7, p0

    move/from16 v8, v20

    invoke-virtual/range {v7 .. v12}, Lii;->h(IIIILue;)V

    iget-object v0, v12, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    iget-object v0, v12, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    const/4 v0, 0x1

    iput-boolean v0, v12, Lue;->a:Z

    goto/16 :goto_6

    :cond_22
    move v6, v10

    move v10, v0

    const/4 v0, 0x1

    if-ne v1, v0, :cond_23

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object/from16 v7, p0

    move v8, v13

    invoke-virtual/range {v7 .. v12}, Lii;->h(IIIILue;)V

    iget-object v0, v12, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->k()I

    move-result v1

    iput v1, v0, Lti;->m:I

    goto/16 :goto_6

    :cond_23
    const/4 v9, 0x2

    if-ne v1, v9, :cond_26

    aget v7, v2, v0

    if-eq v7, v8, :cond_25

    const/4 v0, 0x4

    if-ne v7, v0, :cond_24

    goto :goto_d

    :cond_24
    :goto_c
    const/4 v0, 0x1

    const/4 v7, 0x3

    goto :goto_e

    :cond_25
    :goto_d
    invoke-virtual {v12}, Lue;->q()I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Lue;->k()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v14, v0

    add-float v14, v14, v21

    float-to-int v11, v14

    move-object/from16 v7, p0

    move v10, v8

    move v8, v13

    invoke-virtual/range {v7 .. v12}, Lii;->h(IIIILue;)V

    iget-object v0, v12, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    iget-object v0, v12, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    const/4 v15, 0x1

    iput-boolean v15, v12, Lue;->a:Z

    goto/16 :goto_6

    :cond_26
    move/from16 v17, v9

    aget-object v0, v7, v17

    iget-object v0, v0, Lde;->f:Lde;

    if-eqz v0, :cond_27

    const/16 v19, 0x3

    aget-object v0, v7, v19

    iget-object v0, v0, Lde;->f:Lde;

    if-nez v0, :cond_24

    :cond_27
    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object/from16 v7, p0

    move v8, v10

    move v10, v6

    invoke-virtual/range {v7 .. v12}, Lii;->h(IIIILue;)V

    iget-object v0, v12, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    iget-object v0, v12, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    const/4 v0, 0x1

    iput-boolean v0, v12, Lue;->a:Z

    goto/16 :goto_6

    :cond_28
    move v6, v10

    move v10, v0

    goto :goto_c

    :goto_e
    if-ne v13, v7, :cond_16

    if-ne v6, v7, :cond_16

    if-eq v15, v0, :cond_2a

    if-ne v1, v0, :cond_29

    goto :goto_f

    :cond_29
    const/4 v6, 0x2

    if-ne v1, v6, :cond_16

    if-ne v15, v6, :cond_16

    aget v1, v2, v16

    if-ne v1, v8, :cond_16

    aget v1, v2, v0

    if-ne v1, v8, :cond_16

    invoke-virtual/range {p1 .. p1}, Lue;->q()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v4, v0

    add-float v4, v4, v21

    float-to-int v9, v4

    invoke-virtual/range {p1 .. p1}, Lue;->k()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v14, v0

    add-float v14, v14, v21

    float-to-int v11, v14

    move v10, v8

    move-object/from16 v7, p0

    invoke-virtual/range {v7 .. v12}, Lii;->h(IIIILue;)V

    iget-object v0, v12, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    iget-object v0, v12, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    const/4 v15, 0x1

    iput-boolean v15, v12, Lue;->a:Z

    goto/16 :goto_6

    :cond_2a
    :goto_f
    const/4 v9, 0x0

    const/4 v11, 0x0

    move v8, v10

    move-object/from16 v7, p0

    invoke-virtual/range {v7 .. v12}, Lii;->h(IIIILue;)V

    iget-object v0, v12, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->q()I

    move-result v1

    iput v1, v0, Lti;->m:I

    iget-object v0, v12, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->k()I

    move-result v1

    iput v1, v0, Lti;->m:I

    goto/16 :goto_6

    :cond_2b
    move/from16 v20, v0

    :goto_10
    invoke-virtual {v12}, Lue;->q()I

    move-result v0

    const/4 v1, 0x4

    if-ne v13, v1, :cond_2c

    invoke-virtual/range {p1 .. p1}, Lue;->q()I

    move-result v0

    iget v4, v11, Lde;->g:I

    sub-int/2addr v0, v4

    iget v4, v10, Lde;->g:I

    sub-int/2addr v0, v4

    move v4, v0

    move/from16 v0, v20

    goto :goto_11

    :cond_2c
    move v4, v0

    move v0, v13

    :goto_11
    invoke-virtual {v12}, Lue;->k()I

    move-result v7

    if-ne v6, v1, :cond_2d

    invoke-virtual/range {p1 .. p1}, Lue;->k()I

    move-result v1

    iget v6, v9, Lde;->g:I

    sub-int/2addr v1, v6

    iget v6, v8, Lde;->g:I

    sub-int v7, v1, v6

    move/from16 v10, v20

    :goto_12
    move v8, v0

    move v9, v4

    move v11, v7

    move-object/from16 v7, p0

    goto :goto_13

    :cond_2d
    move v10, v6

    goto :goto_12

    :goto_13
    invoke-virtual/range {v7 .. v12}, Lii;->h(IIIILue;)V

    iget-object v0, v12, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    iget-object v0, v12, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v12}, Lue;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    const/4 v15, 0x1

    iput-boolean v15, v12, Lue;->a:Z

    goto/16 :goto_6

    :cond_2e
    return-void
.end method

.method public c()V
    .locals 12

    iget-object v0, p0, Lii;->c:Ljava/lang/Object;

    check-cast v0, Lve;

    iget-object v1, p0, Lii;->f:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lii;->e:Ljava/util/List;

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v3, p0, Lii;->d:Ljava/lang/Object;

    check-cast v3, Lve;

    iget-object v4, v3, Lue;->d:Lft;

    invoke-virtual {v4}, Lft;->f()V

    iget-object v4, v3, Lue;->e:Lxl0;

    invoke-virtual {v4}, Lxl0;->f()V

    iget-object v4, v3, Lue;->d:Lft;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v3, Lue;->e:Lxl0;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v3, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v7

    :cond_0
    :goto_0
    const/4 v9, 0x1

    if-ge v8, v5, :cond_8

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v8, v8, 0x1

    check-cast v10, Lue;

    instance-of v11, v10, Lus;

    if-eqz v11, :cond_1

    new-instance v9, Lvs;

    invoke-direct {v9, v10}, Lio0;-><init>(Lue;)V

    iget-object v11, v10, Lue;->d:Lft;

    invoke-virtual {v11}, Lft;->f()V

    iget-object v11, v10, Lue;->e:Lxl0;

    invoke-virtual {v11}, Lxl0;->f()V

    check-cast v10, Lus;

    iget v10, v10, Lus;->u0:I

    iput v10, v9, Lio0;->f:I

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v10}, Lue;->x()Z

    move-result v11

    if-eqz v11, :cond_4

    iget-object v11, v10, Lue;->b:Lva;

    if-nez v11, :cond_2

    new-instance v11, Lva;

    invoke-direct {v11, v10, v7}, Lva;-><init>(Lue;I)V

    iput-object v11, v10, Lue;->b:Lva;

    :cond_2
    if-nez v6, :cond_3

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    :cond_3
    iget-object v11, v10, Lue;->b:Lva;

    invoke-virtual {v6, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    iget-object v11, v10, Lue;->d:Lft;

    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    invoke-virtual {v10}, Lue;->y()Z

    move-result v11

    if-eqz v11, :cond_7

    iget-object v11, v10, Lue;->c:Lva;

    if-nez v11, :cond_5

    new-instance v11, Lva;

    invoke-direct {v11, v10, v9}, Lva;-><init>(Lue;I)V

    iput-object v11, v10, Lue;->c:Lva;

    :cond_5
    if-nez v6, :cond_6

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    :cond_6
    iget-object v9, v10, Lue;->c:Lva;

    invoke-virtual {v6, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    iget-object v9, v10, Lue;->e:Lxl0;

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    instance-of v9, v10, Ldt;

    if-eqz v9, :cond_0

    new-instance v9, Lct;

    invoke-direct {v9, v10}, Lio0;-><init>(Lue;)V

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_8
    if-eqz v6, :cond_9

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_9
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v5, v7

    :goto_3
    if-ge v5, v4, :cond_a

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lio0;

    invoke-virtual {v6}, Lio0;->f()V

    goto :goto_3

    :cond_a
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v5, v7

    :goto_4
    if-ge v5, v4, :cond_c

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lio0;

    iget-object v8, v6, Lio0;->b:Lue;

    if-ne v8, v3, :cond_b

    goto :goto_4

    :cond_b
    invoke-virtual {v6}, Lio0;->d()V

    goto :goto_4

    :cond_c
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v2, v0, Lue;->d:Lft;

    invoke-virtual {p0, v2, v7, v1}, Lii;->g(Lio0;ILjava/util/ArrayList;)V

    iget-object v0, v0, Lue;->e:Lxl0;

    invoke-virtual {p0, v0, v9, v1}, Lii;->g(Lio0;ILjava/util/ArrayList;)V

    iput-boolean v7, p0, Lii;->a:Z

    return-void
.end method

.method public d(Lve;I)I
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    move/from16 v2, p2

    iget-object v1, v1, Lii;->f:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    move-wide v7, v4

    :goto_0
    if-ge v6, v3, :cond_d

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lga0;

    iget-object v9, v9, Lga0;->a:Lio0;

    instance-of v10, v9, Lva;

    if-eqz v10, :cond_0

    move-object v10, v9

    check-cast v10, Lva;

    iget v10, v10, Lio0;->f:I

    if-eq v10, v2, :cond_2

    :goto_1
    move-object/from16 p0, v1

    move-wide v0, v4

    move/from16 v16, v6

    goto/16 :goto_8

    :cond_0
    if-nez v2, :cond_1

    instance-of v10, v9, Lft;

    if-nez v10, :cond_2

    goto :goto_1

    :cond_1
    instance-of v10, v9, Lxl0;

    if-nez v10, :cond_2

    goto :goto_1

    :cond_2
    if-nez v2, :cond_3

    iget-object v10, v0, Lue;->d:Lft;

    :goto_2
    iget-object v10, v10, Lio0;->h:Lji;

    goto :goto_3

    :cond_3
    iget-object v10, v0, Lue;->e:Lxl0;

    goto :goto_2

    :goto_3
    if-nez v2, :cond_4

    iget-object v11, v0, Lue;->d:Lft;

    :goto_4
    iget-object v11, v11, Lio0;->i:Lji;

    goto :goto_5

    :cond_4
    iget-object v11, v0, Lue;->e:Lxl0;

    goto :goto_4

    :goto_5
    iget-object v12, v9, Lio0;->h:Lji;

    iget-object v13, v9, Lio0;->i:Lji;

    iget-object v14, v12, Lji;->l:Ljava/util/ArrayList;

    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v10

    iget-object v14, v13, Lji;->l:Ljava/util/ArrayList;

    invoke-virtual {v14, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v9}, Lio0;->j()J

    move-result-wide v14

    if-eqz v10, :cond_a

    if-eqz v11, :cond_a

    invoke-static {v12, v4, v5}, Lga0;->b(Lji;J)J

    move-result-wide v10

    move-object/from16 p0, v1

    invoke-static {v13, v4, v5}, Lga0;->a(Lji;J)J

    move-result-wide v0

    sub-long/2addr v10, v14

    iget v4, v13, Lji;->f:I

    neg-int v5, v4

    move/from16 v16, v6

    int-to-long v5, v5

    cmp-long v5, v10, v5

    if-ltz v5, :cond_5

    int-to-long v4, v4

    add-long/2addr v10, v4

    :cond_5
    neg-long v0, v0

    sub-long/2addr v0, v14

    iget v4, v12, Lji;->f:I

    int-to-long v4, v4

    sub-long/2addr v0, v4

    cmp-long v6, v0, v4

    if-ltz v6, :cond_6

    sub-long/2addr v0, v4

    :cond_6
    iget-object v4, v9, Lio0;->b:Lue;

    if-nez v2, :cond_7

    iget v4, v4, Lue;->d0:F

    goto :goto_6

    :cond_7
    const/4 v5, 0x1

    if-ne v2, v5, :cond_8

    iget v4, v4, Lue;->e0:F

    goto :goto_6

    :cond_8
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v4, -0x40800000    # -1.0f

    :goto_6
    const/4 v5, 0x0

    cmpl-float v5, v4, v5

    const/high16 v6, 0x3f800000    # 1.0f

    if-lez v5, :cond_9

    long-to-float v0, v0

    div-float/2addr v0, v4

    long-to-float v1, v10

    sub-float v5, v6, v4

    div-float/2addr v1, v5

    add-float/2addr v1, v0

    float-to-long v0, v1

    goto :goto_7

    :cond_9
    const-wide/16 v0, 0x0

    :goto_7
    long-to-float v0, v0

    mul-float v1, v0, v4

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v1, v5

    float-to-long v9, v1

    invoke-static {v6, v4, v0, v5}, Lae0;->c(FFFF)F

    move-result v0

    float-to-long v0, v0

    add-long/2addr v9, v14

    add-long/2addr v9, v0

    iget v0, v12, Lji;->f:I

    int-to-long v0, v0

    add-long/2addr v0, v9

    iget v4, v13, Lji;->f:I

    int-to-long v4, v4

    sub-long/2addr v0, v4

    goto :goto_8

    :cond_a
    move-object/from16 p0, v1

    move/from16 v16, v6

    if-eqz v10, :cond_b

    iget v0, v12, Lji;->f:I

    int-to-long v0, v0

    invoke-static {v12, v0, v1}, Lga0;->b(Lji;J)J

    move-result-wide v0

    iget v4, v12, Lji;->f:I

    int-to-long v4, v4

    add-long/2addr v4, v14

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_8

    :cond_b
    if-eqz v11, :cond_c

    iget v0, v13, Lji;->f:I

    int-to-long v0, v0

    invoke-static {v13, v0, v1}, Lga0;->a(Lji;J)J

    move-result-wide v0

    iget v4, v13, Lji;->f:I

    neg-int v4, v4

    int-to-long v4, v4

    add-long/2addr v4, v14

    neg-long v0, v0

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_8

    :cond_c
    iget v0, v12, Lji;->f:I

    int-to-long v0, v0

    invoke-virtual {v9}, Lio0;->j()J

    move-result-wide v4

    add-long/2addr v4, v0

    iget v0, v13, Lji;->f:I

    int-to-long v0, v0

    sub-long v0, v4, v0

    :goto_8
    invoke-static {v7, v8, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    add-int/lit8 v6, v16, 0x1

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-wide/16 v4, 0x0

    goto/16 :goto_0

    :cond_d
    long-to-int v0, v7

    return v0
.end method

.method public f(Lia0;)V
    .locals 5

    iget-object v0, p0, Lii;->d:Ljava/lang/Object;

    check-cast v0, Lsk;

    const-string v1, "PRAGMA user_version = "

    invoke-static {p1}, Lii;->e(Lia0;)V

    iget-object v2, p0, Lii;->c:Ljava/lang/Object;

    check-cast v2, Lzg;

    iget-object v3, v2, Lzg;->g:Lr90;

    sget-object v4, Lr90;->d:Lr90;

    if-ne v3, v4, :cond_0

    const-string v3, "PRAGMA journal_mode = WAL"

    invoke-static {p1, v3}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v3, "PRAGMA journal_mode = TRUNCATE"

    invoke-static {p1, v3}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    :goto_0
    iget-object v2, v2, Lzg;->g:Lr90;

    if-ne v2, v4, :cond_1

    const-string v2, "PRAGMA synchronous = NORMAL"

    invoke-static {p1, v2}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const-string v2, "PRAGMA synchronous = FULL"

    invoke-static {p1, v2}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    :goto_1
    const-string v2, "PRAGMA user_version"

    invoke-interface {p1, v2}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object v2

    :try_start_0
    invoke-interface {v2}, Lka0;->q()Z

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Lka0;->getLong(I)J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    long-to-int v3, v3

    const/4 v4, 0x0

    invoke-static {v2, v4}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    iget v2, v0, Lsk;->a:I

    iget v0, v0, Lsk;->a:I

    if-eq v3, v2, :cond_5

    const-string v2, "BEGIN EXCLUSIVE TRANSACTION"

    invoke-static {p1, v2}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    if-nez v3, :cond_2

    :try_start_1
    invoke-virtual {p0, p1}, Lii;->j(Lia0;)V

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_2
    invoke-virtual {p0, p1, v3, v0}, Lii;->k(Lia0;II)V

    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    sget-object v0, Lzk0;->a:Lzk0;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :goto_3
    new-instance v1, Lx80;

    invoke-direct {v1, v0}, Lx80;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v1

    :goto_4
    nop

    instance-of v1, v0, Lx80;

    if-nez v1, :cond_3

    move-object v1, v0

    check-cast v1, Lzk0;

    const-string v1, "END TRANSACTION"

    invoke-static {p1, v1}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    :cond_3
    invoke-static {v0}, Ly80;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_5

    :cond_4
    const-string p0, "ROLLBACK TRANSACTION"

    invoke-static {p1, p0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    throw v0

    :cond_5
    :goto_5
    invoke-virtual {p0, p1}, Lii;->l(Lia0;)V

    return-void

    :catchall_1
    move-exception p0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    move-exception p1

    invoke-static {v2, p0}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public g(Lio0;ILjava/util/ArrayList;)V
    .locals 8

    iget-object v0, p1, Lio0;->h:Lji;

    iget-object v1, p1, Lio0;->i:Lji;

    iget-object v0, v0, Lji;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :cond_0
    :goto_0
    const/4 v5, 0x0

    if-ge v4, v2, :cond_2

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    check-cast v6, Lhi;

    instance-of v7, v6, Lji;

    if-eqz v7, :cond_1

    check-cast v6, Lji;

    invoke-virtual {p0, v6, p2, p3, v5}, Lii;->a(Lji;ILjava/util/ArrayList;Lga0;)V

    goto :goto_0

    :cond_1
    instance-of v7, v6, Lio0;

    if-eqz v7, :cond_0

    check-cast v6, Lio0;

    iget-object v6, v6, Lio0;->h:Lji;

    invoke-virtual {p0, v6, p2, p3, v5}, Lii;->a(Lji;ILjava/util/ArrayList;Lga0;)V

    goto :goto_0

    :cond_2
    iget-object v0, v1, Lji;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    move v2, v3

    :cond_3
    :goto_1
    if-ge v2, v1, :cond_5

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Lhi;

    instance-of v6, v4, Lji;

    if-eqz v6, :cond_4

    check-cast v4, Lji;

    invoke-virtual {p0, v4, p2, p3, v5}, Lii;->a(Lji;ILjava/util/ArrayList;Lga0;)V

    goto :goto_1

    :cond_4
    instance-of v6, v4, Lio0;

    if-eqz v6, :cond_3

    check-cast v4, Lio0;

    iget-object v4, v4, Lio0;->i:Lji;

    invoke-virtual {p0, v4, p2, p3, v5}, Lii;->a(Lji;ILjava/util/ArrayList;Lga0;)V

    goto :goto_1

    :cond_5
    const/4 v0, 0x1

    if-ne p2, v0, :cond_7

    check-cast p1, Lxl0;

    iget-object p1, p1, Lxl0;->k:Lji;

    iget-object p1, p1, Lji;->k:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :cond_6
    :goto_2
    if-ge v3, v0, :cond_7

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v3, v3, 0x1

    check-cast v1, Lhi;

    instance-of v2, v1, Lji;

    if-eqz v2, :cond_6

    check-cast v1, Lji;

    invoke-virtual {p0, v1, p2, p3, v5}, Lii;->a(Lji;ILjava/util/ArrayList;Lga0;)V

    goto :goto_2

    :cond_7
    return-void
.end method

.method public h(IIIILue;)V
    .locals 1

    iget-object v0, p0, Lii;->h:Ljava/lang/Object;

    check-cast v0, Ls8;

    iput p1, v0, Ls8;->a:I

    iput p3, v0, Ls8;->b:I

    iput p2, v0, Ls8;->c:I

    iput p4, v0, Ls8;->d:I

    iget-object p0, p0, Lii;->g:Ljava/lang/Object;

    check-cast p0, Lie;

    invoke-virtual {p0, p5, v0}, Lie;->b(Lue;Ls8;)V

    iget p0, v0, Ls8;->e:I

    invoke-virtual {p5, p0}, Lue;->O(I)V

    iget p0, v0, Ls8;->f:I

    invoke-virtual {p5, p0}, Lue;->L(I)V

    iget-boolean p0, v0, Ls8;->h:Z

    iput-boolean p0, p5, Lue;->E:Z

    iget p0, v0, Ls8;->g:I

    invoke-virtual {p5, p0}, Lue;->I(I)V

    return-void
.end method

.method public i()V
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lii;->c:Ljava/lang/Object;

    check-cast v1, Lve;

    iget-object v6, v1, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    move v1, v8

    :goto_0
    if-ge v1, v7, :cond_b

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v9, v1, 0x1

    move-object v5, v2

    check-cast v5, Lue;

    iget-boolean v1, v5, Lue;->a:Z

    if-eqz v1, :cond_0

    :goto_1
    move v1, v9

    goto :goto_0

    :cond_0
    iget-object v1, v5, Lue;->p0:[I

    aget v10, v1, v8

    const/4 v11, 0x1

    aget v12, v1, v11

    iget v1, v5, Lue;->r:I

    iget v2, v5, Lue;->s:I

    const/4 v13, 0x3

    const/4 v3, 0x2

    if-eq v10, v3, :cond_2

    if-ne v10, v13, :cond_1

    if-ne v1, v11, :cond_1

    goto :goto_2

    :cond_1
    move v1, v8

    goto :goto_3

    :cond_2
    :goto_2
    move v1, v11

    :goto_3
    if-eq v12, v3, :cond_4

    if-ne v12, v13, :cond_3

    if-ne v2, v11, :cond_3

    goto :goto_4

    :cond_3
    move v2, v8

    goto :goto_5

    :cond_4
    :goto_4
    move v2, v11

    :goto_5
    iget-object v4, v5, Lue;->d:Lft;

    iget-object v4, v4, Lio0;->e:Lti;

    iget-boolean v14, v4, Lji;->j:Z

    iget-object v15, v5, Lue;->e:Lxl0;

    iget-object v15, v15, Lio0;->e:Lti;

    iget-boolean v3, v15, Lji;->j:Z

    move/from16 v17, v1

    const/4 v1, 0x1

    if-eqz v14, :cond_5

    if-eqz v3, :cond_5

    iget v2, v4, Lji;->g:I

    iget v4, v15, Lji;->g:I

    move v3, v1

    invoke-virtual/range {v0 .. v5}, Lii;->h(IIIILue;)V

    iput-boolean v11, v5, Lue;->a:Z

    goto :goto_6

    :cond_5
    if-eqz v14, :cond_7

    if-eqz v2, :cond_7

    iget v2, v4, Lji;->g:I

    iget v4, v15, Lji;->g:I

    const/4 v3, 0x2

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lii;->h(IIIILue;)V

    iget-object v0, v5, Lue;->e:Lxl0;

    if-ne v12, v13, :cond_6

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v5}, Lue;->k()I

    move-result v1

    iput v1, v0, Lti;->m:I

    goto :goto_6

    :cond_6
    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v5}, Lue;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    iput-boolean v11, v5, Lue;->a:Z

    goto :goto_6

    :cond_7
    const/16 v16, 0x2

    if-eqz v3, :cond_9

    if-eqz v17, :cond_9

    iget v2, v4, Lji;->g:I

    iget v4, v15, Lji;->g:I

    move-object/from16 v0, p0

    move v3, v1

    move/from16 v1, v16

    invoke-virtual/range {v0 .. v5}, Lii;->h(IIIILue;)V

    iget-object v0, v5, Lue;->d:Lft;

    if-ne v10, v13, :cond_8

    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v5}, Lue;->q()I

    move-result v1

    iput v1, v0, Lti;->m:I

    goto :goto_6

    :cond_8
    iget-object v0, v0, Lio0;->e:Lti;

    invoke-virtual {v5}, Lue;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lti;->d(I)V

    iput-boolean v11, v5, Lue;->a:Z

    :cond_9
    :goto_6
    iget-boolean v0, v5, Lue;->a:Z

    if-eqz v0, :cond_a

    iget-object v0, v5, Lue;->e:Lxl0;

    iget-object v0, v0, Lxl0;->l:Lr8;

    if-eqz v0, :cond_a

    iget v1, v5, Lue;->a0:I

    invoke-virtual {v0, v1}, Lti;->d(I)V

    :cond_a
    move-object/from16 v0, p0

    goto/16 :goto_1

    :cond_b
    return-void
.end method

.method public j(Lia0;)V
    .locals 8

    iget-object v0, p0, Lii;->d:Ljava/lang/Object;

    check-cast v0, Lsk;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "SELECT count(*) FROM sqlite_master WHERE name != \'android_metadata\'"

    invoke-interface {p1, v1}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object v1

    :try_start_0
    invoke-interface {v1}, Lka0;->q()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-interface {v1, v3}, Lka0;->getLong(I)J

    move-result-wide v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-nez v2, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_3

    :cond_0
    :goto_0
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    invoke-virtual {v0, p1}, Lsk;->a(Lia0;)V

    if-nez v3, :cond_2

    invoke-virtual {v0, p1}, Lsk;->g(Lia0;)Lx90;

    move-result-object v1

    iget-boolean v2, v1, Lx90;->a:Z

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    iget-object p1, v1, Lx90;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Pre-packaged database has an invalid schema: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_1
    invoke-virtual {p0, p1}, Lii;->m(Lia0;)V

    invoke-virtual {v0, p1}, Lsk;->c(Lia0;)V

    iget-object p0, p0, Lii;->e:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp90;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lfg0;

    if-eqz v0, :cond_3

    move-object v0, p1

    check-cast v0, Lfg0;

    iget-object v0, v0, Lfg0;->c:Lxq;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_2

    :cond_4
    return-void

    :goto_3
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {v1, p0}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public k(Lia0;II)V
    .locals 6

    iget-object v0, p0, Lii;->d:Ljava/lang/Object;

    check-cast v0, Lsk;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Lii;->c:Ljava/lang/Object;

    check-cast v1, Lzg;

    iget-object v2, v1, Lzg;->d:Lx1;

    invoke-static {v2, p2, p3}, Lhu;->p(Lx1;II)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v0, p1}, Lsk;->f(Lia0;)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lb90;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p3, "CREATE TABLE IF NOT EXISTS `rom_patch` (`name` TEXT NOT NULL, `uri` TEXT NOT NULL, PRIMARY KEY(`name`))"

    invoke-static {p1, p3}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lsk;->g(Lia0;)Lx90;

    move-result-object p2

    iget-boolean p3, p2, Lx90;->a:Z

    if-eqz p3, :cond_1

    invoke-virtual {v0, p1}, Lsk;->e(Lia0;)V

    invoke-virtual {p0, p1}, Lii;->m(Lia0;)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    iget-object p1, p2, Lx90;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Migration didn\'t properly handle: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-le p2, p3, :cond_4

    iget-boolean v4, v1, Lzg;->k:Z

    if-eqz v4, :cond_4

    :cond_3
    move v4, v3

    goto :goto_1

    :cond_4
    iget-object v4, v1, Lzg;->l:Ljava/util/Set;

    iget-boolean v5, v1, Lzg;->j:Z

    if-eqz v5, :cond_3

    if-eqz v4, :cond_5

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    :cond_5
    move v4, v2

    :goto_1
    if-nez v4, :cond_e

    iget-boolean p2, v1, Lzg;->o:Z

    if-eqz p2, :cond_a

    const-string p2, "SELECT name, type FROM sqlite_master WHERE type = \'table\' OR type = \'view\'"

    invoke-interface {p1, p2}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object p2

    :try_start_0
    invoke-static {}, Lv90;->l()Llw;

    move-result-object p3

    :cond_6
    :goto_2
    invoke-interface {p2}, Lka0;->q()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p2, v3}, Lka0;->c(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "sqlite_"

    invoke-static {v1, v4}, Ltf0;->d0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "android_metadata"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_2

    :cond_7
    invoke-interface {p2, v2}, Lka0;->c(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "view"

    invoke-static {v4, v5}, Lhu;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    new-instance v5, Lq30;

    invoke-direct {v5, v1, v4}, Lq30;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p3, v5}, Llw;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :catchall_0
    move-exception p0

    goto :goto_4

    :cond_8
    invoke-static {p3}, Lv90;->d(Llw;)Llw;

    move-result-object p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    invoke-static {p2, v1}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    invoke-virtual {p3, v3}, Llw;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p2

    :goto_3
    move-object p3, p2

    check-cast p3, Ljw;

    invoke-virtual {p3}, Ljw;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {p3}, Ljw;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lq30;

    iget-object v1, p3, Lq30;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object p3, p3, Lq30;->d:Ljava/lang/Object;

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    const/16 v2, 0x60

    if-eqz p3, :cond_9

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v3, "DROP VIEW IF EXISTS `"

    invoke-direct {p3, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    goto :goto_3

    :cond_9
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v3, "DROP TABLE IF EXISTS `"

    invoke-direct {p3, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    goto :goto_3

    :goto_4
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {p2, p0}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    throw p1

    :cond_a
    invoke-virtual {v0, p1}, Lsk;->b(Lia0;)V

    :cond_b
    iget-object p0, p0, Lii;->e:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lp90;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of p2, p1, Lfg0;

    if-eqz p2, :cond_c

    move-object p2, p1

    check-cast p2, Lfg0;

    iget-object p2, p2, Lfg0;->c:Lxq;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_5

    :cond_d
    invoke-virtual {v0, p1}, Lsk;->a(Lia0;)V

    return-void

    :cond_e
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "A migration from "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " to "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " was required but not found. Please provide the necessary Migration path via RoomDatabase.Builder.addMigration(...) or allow for destructive migrations via one of the RoomDatabase.Builder.fallbackToDestructiveMigration* functions."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public l(Lia0;)V
    .locals 10

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lii;->d:Ljava/lang/Object;

    check-cast v0, Lsk;

    const-string v1, "Pre-packaged database has an invalid schema: "

    const-string v2, "SELECT 1 FROM sqlite_master WHERE type = \'table\' AND name = \'room_master_table\'"

    invoke-interface {p1, v2}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object v2

    :try_start_0
    invoke-interface {v2}, Lka0;->q()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    invoke-interface {v2, v5}, Lka0;->getLong(I)J

    move-result-wide v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v8, 0x0

    cmp-long v3, v6, v8

    if-eqz v3, :cond_0

    move v3, v4

    goto :goto_0

    :catchall_0
    move-exception p0

    goto/16 :goto_7

    :cond_0
    move v3, v5

    :goto_0
    const/4 v6, 0x0

    invoke-static {v2, v6}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    if-eqz v3, :cond_3

    const-string v1, "SELECT identity_hash FROM room_master_table WHERE id = 42 LIMIT 1"

    invoke-interface {p1, v1}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object v1

    :try_start_1
    invoke-interface {v1}, Lka0;->q()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1, v5}, Lka0;->c(I)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    goto :goto_2

    :cond_1
    move-object v2, v6

    :goto_1
    invoke-static {v1, v6}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    iget-object v1, v0, Lsk;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, v0, Lsk;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_5

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    iget-object p1, v0, Lsk;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Room cannot verify the data integrity. Looks like you\'ve changed schema but forgot to update the version number. You can simply fix this by increasing the version number. Expected identity hash: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", found: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :goto_2
    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    move-exception p1

    invoke-static {v1, p0}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    throw p1

    :cond_3
    const-string v2, "BEGIN EXCLUSIVE TRANSACTION"

    invoke-static {p1, v2}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    :try_start_3
    invoke-virtual {v0, p1}, Lsk;->g(Lia0;)Lx90;

    move-result-object v2

    iget-boolean v3, v2, Lx90;->a:Z

    if-eqz v3, :cond_4

    invoke-virtual {v0, p1}, Lsk;->e(Lia0;)V

    invoke-virtual {p0, p1}, Lii;->m(Lia0;)V

    sget-object v1, Lzk0;->a:Lzk0;

    goto :goto_4

    :catchall_3
    move-exception v1

    goto :goto_3

    :cond_4
    new-instance v3, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Lx90;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :goto_3
    new-instance v2, Lx80;

    invoke-direct {v2, v1}, Lx80;-><init>(Ljava/lang/Throwable;)V

    move-object v1, v2

    :goto_4
    nop

    instance-of v2, v1, Lx80;

    if-nez v2, :cond_5

    move-object v2, v1

    check-cast v2, Lzk0;

    const-string v2, "END TRANSACTION"

    invoke-static {p1, v2}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    :cond_5
    invoke-static {v1}, Ly80;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_9

    :cond_6
    :goto_5
    invoke-virtual {v0, p1}, Lsk;->d(Lia0;)V

    iget-object v0, p0, Lii;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lp90;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, p1, Lfg0;

    if-eqz v2, :cond_7

    move-object v2, p1

    check-cast v2, Lfg0;

    iget-object v2, v2, Lfg0;->c:Lxq;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, Lp90;->a:Le;

    invoke-virtual {v1, v2}, Le;->h(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_8
    iput-boolean v4, p0, Lii;->a:Z

    return-void

    :cond_9
    const-string p0, "ROLLBACK TRANSACTION"

    invoke-static {p1, p0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    throw v1

    :goto_7
    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :catchall_4
    move-exception p1

    invoke-static {v2, p0}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public m(Lia0;)V
    .locals 2

    const-string v0, "CREATE TABLE IF NOT EXISTS room_master_table (id INTEGER PRIMARY KEY,identity_hash TEXT)"

    invoke-static {p1, v0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    iget-object p0, p0, Lii;->d:Ljava/lang/Object;

    check-cast p0, Lsk;

    iget-object p0, p0, Lsk;->b:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\')"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    return-void
.end method
