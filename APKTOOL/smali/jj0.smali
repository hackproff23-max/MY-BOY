.class public final Ljj0;
.super Lnj0;
.source "MyBoy"

# interfaces
.implements Lsj0;


# instance fields
.field public a:J

.field public b:Z

.field public c:Z

.field public d:Lle0;

.field public final e:Lzc;

.field public f:Lu4;

.field public final synthetic g:Lmj0;


# direct methods
.method public constructor <init>(Lmj0;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljj0;->g:Lmj0;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ljj0;->a:J

    new-instance p1, Lzc;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x14

    new-array v1, v0, [J

    iput-object v1, p1, Lzc;->b:Ljava/lang/Object;

    new-array v0, v0, [F

    iput-object v0, p1, Lzc;->c:Ljava/lang/Object;

    const/4 v0, 0x0

    iput v0, p1, Lzc;->a:I

    const-wide/high16 v2, -0x8000000000000000L

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->fill([JJ)V

    iput-object p1, p0, Ljj0;->e:Lzc;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 22

    move-object/from16 v0, p0

    iget-object v1, v0, Ljj0;->e:Lzc;

    iget-object v2, v1, Lzc;->c:Ljava/lang/Object;

    check-cast v2, [F

    iget-object v3, v1, Lzc;->b:Ljava/lang/Object;

    check-cast v3, [J

    iget-object v4, v0, Ljj0;->d:Lle0;

    if-eqz v4, :cond_0

    goto/16 :goto_9

    :cond_0
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v4

    iget-wide v6, v0, Ljj0;->a:J

    long-to-float v6, v6

    iget v7, v1, Lzc;->a:I

    const/4 v8, 0x1

    add-int/2addr v7, v8

    const/16 v9, 0x14

    rem-int/2addr v7, v9

    iput v7, v1, Lzc;->a:I

    aput-wide v4, v3, v7

    aput v6, v2, v7

    new-instance v4, Lle0;

    new-instance v5, Lzn;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    const/4 v6, 0x0

    iput v6, v5, Lzn;->a:F

    invoke-direct {v4, v5}, Ljk;-><init>(Lzn;)V

    const/4 v5, 0x0

    iput-object v5, v4, Lle0;->u:Lme0;

    const v5, 0x7f7fffff    # Float.MAX_VALUE

    iput v5, v4, Lle0;->v:F

    const/4 v5, 0x0

    iput-boolean v5, v4, Lle0;->w:Z

    iput-object v4, v0, Ljj0;->d:Lle0;

    new-instance v4, Lme0;

    invoke-direct {v4}, Lme0;-><init>()V

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v4, v7}, Lme0;->a(F)V

    const/high16 v7, 0x43480000    # 200.0f

    invoke-virtual {v4, v7}, Lme0;->b(F)V

    iget-object v7, v0, Ljj0;->d:Lle0;

    iput-object v4, v7, Lle0;->u:Lme0;

    iget-wide v10, v0, Ljj0;->a:J

    long-to-float v4, v10

    iput v4, v7, Ljk;->b:F

    iput-boolean v8, v7, Ljk;->c:Z

    iget-object v4, v7, Ljk;->l:Ljava/util/ArrayList;

    iget-boolean v7, v7, Ljk;->f:Z

    if-nez v7, :cond_10

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    iget-object v4, v0, Ljj0;->d:Lle0;

    iget v7, v1, Lzc;->a:I

    const-wide/high16 v10, -0x8000000000000000L

    if-nez v7, :cond_2

    aget-wide v12, v3, v7

    cmp-long v12, v12, v10

    if-nez v12, :cond_2

    goto/16 :goto_8

    :cond_2
    aget-wide v12, v3, v7

    move/from16 v16, v5

    move-wide v14, v12

    :goto_0
    aget-wide v17, v3, v7

    cmp-long v19, v17, v10

    if-nez v19, :cond_3

    move/from16 v19, v6

    goto :goto_2

    :cond_3
    move/from16 v19, v6

    move/from16 v20, v7

    sub-long v6, v12, v17

    long-to-float v6, v6

    sub-long v14, v17, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->abs(J)J

    move-result-wide v14

    long-to-float v7, v14

    const/high16 v14, 0x42c80000    # 100.0f

    cmpl-float v6, v6, v14

    if-gtz v6, :cond_7

    const/high16 v6, 0x42200000    # 40.0f

    cmpl-float v6, v7, v6

    if-lez v6, :cond_4

    goto :goto_2

    :cond_4
    if-nez v20, :cond_5

    move v7, v9

    goto :goto_1

    :cond_5
    move/from16 v7, v20

    :goto_1
    sub-int/2addr v7, v8

    add-int/lit8 v6, v16, 0x1

    if-lt v6, v9, :cond_6

    goto :goto_3

    :cond_6
    move/from16 v16, v6

    move-wide/from16 v14, v17

    move/from16 v6, v19

    goto :goto_0

    :cond_7
    :goto_2
    move/from16 v6, v16

    :goto_3
    const/4 v7, 0x2

    if-ge v6, v7, :cond_8

    :goto_4
    move/from16 v6, v19

    goto/16 :goto_8

    :cond_8
    iget v1, v1, Lzc;->a:I

    const/high16 v10, 0x447a0000    # 1000.0f

    if-ne v6, v7, :cond_b

    if-nez v1, :cond_9

    const/16 v6, 0x13

    goto :goto_5

    :cond_9
    add-int/lit8 v6, v1, -0x1

    :goto_5
    aget-wide v7, v3, v1

    aget-wide v11, v3, v6

    sub-long/2addr v7, v11

    long-to-float v3, v7

    cmpl-float v7, v3, v19

    if-nez v7, :cond_a

    goto :goto_4

    :cond_a
    aget v1, v2, v1

    aget v2, v2, v6

    sub-float/2addr v1, v2

    div-float/2addr v1, v3

    mul-float v6, v1, v10

    goto/16 :goto_8

    :cond_b
    sub-int v6, v1, v6

    add-int/lit8 v6, v6, 0x15

    rem-int/2addr v6, v9

    add-int/lit8 v1, v1, 0x15

    rem-int/2addr v1, v9

    aget-wide v11, v3, v6

    aget v7, v2, v6

    add-int/2addr v6, v8

    rem-int/lit8 v8, v6, 0x14

    move/from16 v13, v19

    :goto_6
    const/high16 v14, 0x40000000    # 2.0f

    if-eq v8, v1, :cond_e

    aget-wide v15, v3, v8

    move/from16 v17, v9

    move/from16 v18, v10

    sub-long v9, v15, v11

    long-to-float v9, v9

    cmpl-float v10, v9, v19

    if-nez v10, :cond_c

    move v5, v6

    goto :goto_7

    :cond_c
    aget v10, v2, v8

    invoke-static {v13}, Ljava/lang/Math;->signum(F)F

    move-result v11

    float-to-double v11, v11

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v20

    mul-float v14, v14, v20

    move/from16 v21, v6

    float-to-double v5, v14

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    mul-double/2addr v5, v11

    double-to-float v5, v5

    sub-float v6, v10, v7

    div-float/2addr v6, v9

    sub-float v5, v6, v5

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    mul-float/2addr v6, v5

    add-float/2addr v6, v13

    move/from16 v5, v21

    if-ne v8, v5, :cond_d

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v6, v7

    :cond_d
    move v13, v6

    move v7, v10

    move-wide v11, v15

    :goto_7
    add-int/lit8 v8, v8, 0x1

    rem-int/lit8 v8, v8, 0x14

    move v6, v5

    move/from16 v9, v17

    move/from16 v10, v18

    const/4 v5, 0x0

    goto :goto_6

    :cond_e
    move/from16 v18, v10

    invoke-static {v13}, Ljava/lang/Math;->signum(F)F

    move-result v1

    float-to-double v1, v1

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v3

    mul-float/2addr v3, v14

    float-to-double v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    mul-double/2addr v5, v1

    double-to-float v1, v5

    mul-float v6, v1, v18

    :goto_8
    iput v6, v4, Ljk;->a:F

    iget-object v1, v0, Ljj0;->d:Lle0;

    iget-object v2, v0, Ljj0;->g:Lmj0;

    invoke-virtual {v2}, Lmj0;->getTotalDurationMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    long-to-float v2, v2

    iput v2, v1, Ljk;->g:F

    iget-object v1, v0, Ljj0;->d:Lle0;

    const/high16 v2, -0x40800000    # -1.0f

    iput v2, v1, Ljk;->h:F

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {v1, v2}, Ljk;->d(F)V

    iget-object v1, v0, Ljj0;->d:Lle0;

    new-instance v2, Lij0;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lij0;-><init>(Ljava/lang/Object;I)V

    iget-object v0, v1, Ljk;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_f
    :goto_9
    return-void

    :cond_10
    const-string v0, "Error: Update listeners must be added beforethe animation."

    invoke-static {v0}, Lq;->o(Ljava/lang/String;)V

    return-void
.end method

.method public final onTransitionCancel(Lmj0;)V
    .locals 0

    const/4 p1, 0x1

    iput-boolean p1, p0, Ljj0;->c:Z

    return-void
.end method
