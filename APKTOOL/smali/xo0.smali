.class public final Lxo0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final a:Lvo0;

.field public b:Lzp0;


# direct methods
.method public constructor <init>(Landroid/view/View;Lvo0;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lxo0;->a:Lvo0;

    sget-object p2, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1}, Lhm0;->a(Landroid/view/View;)Lzp0;

    move-result-object p1

    if-eqz p1, :cond_6

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x24

    if-lt p2, v0, :cond_0

    new-instance p2, Ljp0;

    invoke-direct {p2, p1}, Ljp0;-><init>(Lzp0;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x23

    if-lt p2, v0, :cond_1

    new-instance p2, Lip0;

    invoke-direct {p2, p1}, Lip0;-><init>(Lzp0;)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x22

    if-lt p2, v0, :cond_2

    new-instance p2, Lhp0;

    invoke-direct {p2, p1}, Lhp0;-><init>(Lzp0;)V

    goto :goto_0

    :cond_2
    const/16 v0, 0x1f

    if-lt p2, v0, :cond_3

    new-instance p2, Lgp0;

    invoke-direct {p2, p1}, Lgp0;-><init>(Lzp0;)V

    goto :goto_0

    :cond_3
    const/16 v0, 0x1e

    if-lt p2, v0, :cond_4

    new-instance p2, Lfp0;

    invoke-direct {p2, p1}, Lfp0;-><init>(Lzp0;)V

    goto :goto_0

    :cond_4
    const/16 v0, 0x1d

    if-lt p2, v0, :cond_5

    new-instance p2, Lep0;

    invoke-direct {p2, p1}, Lep0;-><init>(Lzp0;)V

    goto :goto_0

    :cond_5
    new-instance p2, Ldp0;

    invoke-direct {p2, p1}, Ldp0;-><init>(Lzp0;)V

    :goto_0
    invoke-virtual {p2}, Lkp0;->b()Lzp0;

    move-result-object p1

    goto :goto_1

    :cond_6
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lxo0;->b:Lzp0;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    invoke-virtual {v6}, Landroid/view/View;->isLaidOut()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static/range {p1 .. p2}, Lzp0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lzp0;

    move-result-object v1

    iput-object v1, v0, Lxo0;->b:Lzp0;

    invoke-static/range {p1 .. p2}, Lyo0;->j(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static/range {p1 .. p2}, Lzp0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lzp0;

    move-result-object v3

    iget-object v1, v3, Lzp0;->a:Lvp0;

    iget-object v2, v0, Lxo0;->b:Lzp0;

    if-nez v2, :cond_1

    sget-object v2, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-static {v6}, Lhm0;->a(Landroid/view/View;)Lzp0;

    move-result-object v2

    iput-object v2, v0, Lxo0;->b:Lzp0;

    :cond_1
    if-nez v2, :cond_2

    iput-object v3, v0, Lxo0;->b:Lzp0;

    invoke-static/range {p1 .. p2}, Lyo0;->j(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v0

    return-object v0

    :cond_2
    invoke-static {v6}, Lyo0;->k(Landroid/view/View;)Lvo0;

    move-result-object v2

    if-eqz v2, :cond_3

    iget-object v2, v2, Lvo0;->mDispachedInsets:Lzp0;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static/range {p1 .. p2}, Lyo0;->j(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v0

    return-object v0

    :cond_3
    const/4 v2, 0x1

    new-array v4, v2, [I

    new-array v5, v2, [I

    iget-object v7, v0, Lxo0;->b:Lzp0;

    move v8, v2

    :goto_0
    const/16 v9, 0x200

    if-gt v8, v9, :cond_a

    invoke-virtual {v1, v8}, Lvp0;->h(I)Ldu;

    move-result-object v9

    iget-object v11, v7, Lzp0;->a:Lvp0;

    invoke-virtual {v11, v8}, Lvp0;->h(I)Ldu;

    move-result-object v11

    iget v12, v9, Ldu;->a:I

    iget v13, v9, Ldu;->d:I

    iget v14, v9, Ldu;->c:I

    iget v9, v9, Ldu;->b:I

    iget v15, v11, Ldu;->a:I

    iget v2, v11, Ldu;->d:I

    const/16 v17, 0x0

    iget v10, v11, Ldu;->c:I

    iget v11, v11, Ldu;->b:I

    if-gt v12, v15, :cond_5

    if-gt v9, v11, :cond_5

    if-gt v14, v10, :cond_5

    if-le v13, v2, :cond_4

    goto :goto_1

    :cond_4
    move-object/from16 v18, v4

    move/from16 v4, v17

    goto :goto_2

    :cond_5
    :goto_1
    move-object/from16 v18, v4

    const/4 v4, 0x1

    :goto_2
    if-lt v12, v15, :cond_7

    if-lt v9, v11, :cond_7

    if-lt v14, v10, :cond_7

    if-ge v13, v2, :cond_6

    goto :goto_3

    :cond_6
    move/from16 v2, v17

    goto :goto_4

    :cond_7
    :goto_3
    const/4 v2, 0x1

    :goto_4
    if-eq v4, v2, :cond_9

    if-eqz v4, :cond_8

    aget v2, v18, v17

    or-int/2addr v2, v8

    aput v2, v18, v17

    goto :goto_5

    :cond_8
    aget v2, v5, v17

    or-int/2addr v2, v8

    aput v2, v5, v17

    :cond_9
    :goto_5
    shl-int/lit8 v8, v8, 0x1

    move-object/from16 v4, v18

    const/4 v2, 0x1

    goto :goto_0

    :cond_a
    move-object/from16 v18, v4

    const/16 v17, 0x0

    aget v2, v18, v17

    aget v4, v5, v17

    or-int v5, v2, v4

    if-nez v5, :cond_b

    iput-object v3, v0, Lxo0;->b:Lzp0;

    invoke-static/range {p1 .. p2}, Lyo0;->j(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v0

    return-object v0

    :cond_b
    iget-object v7, v0, Lxo0;->b:Lzp0;

    and-int/lit8 v8, v2, 0x8

    if-eqz v8, :cond_c

    sget-object v2, Lyo0;->e:Landroid/view/animation/PathInterpolator;

    goto :goto_6

    :cond_c
    and-int/lit8 v8, v4, 0x8

    if-eqz v8, :cond_d

    sget-object v2, Lyo0;->f:Lgn;

    goto :goto_6

    :cond_d
    and-int/lit16 v2, v2, 0x207

    if-eqz v2, :cond_e

    sget-object v2, Lyo0;->g:Landroid/view/animation/DecelerateInterpolator;

    goto :goto_6

    :cond_e
    and-int/lit16 v2, v4, 0x207

    if-eqz v2, :cond_f

    sget-object v2, Lyo0;->h:Landroid/view/animation/AccelerateInterpolator;

    goto :goto_6

    :cond_f
    const/4 v2, 0x0

    :goto_6
    new-instance v4, Lcp0;

    and-int/lit8 v8, v5, 0x8

    if-eqz v8, :cond_10

    const-wide/16 v8, 0xa0

    goto :goto_7

    :cond_10
    const-wide/16 v8, 0xfa

    :goto_7
    invoke-direct {v4, v5, v2, v8, v9}, Lcp0;-><init>(ILandroid/view/animation/Interpolator;J)V

    iget-object v2, v4, Lcp0;->a:Lbp0;

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Lbp0;->e(F)V

    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iget-object v8, v4, Lcp0;->a:Lbp0;

    invoke-virtual {v8}, Lbp0;->b()J

    move-result-wide v8

    invoke-virtual {v2, v8, v9}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v8

    invoke-virtual {v1, v5}, Lvp0;->h(I)Ldu;

    move-result-object v1

    iget-object v2, v7, Lzp0;->a:Lvp0;

    invoke-virtual {v2, v5}, Lvp0;->h(I)Ldu;

    move-result-object v2

    iget v9, v1, Ldu;->a:I

    iget v10, v2, Ldu;->a:I

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    iget v10, v1, Ldu;->b:I

    iget v11, v2, Ldu;->b:I

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v12

    iget v13, v1, Ldu;->c:I

    iget v14, v2, Ldu;->c:I

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v15

    move/from16 v16, v5

    iget v5, v1, Ldu;->d:I

    move-object/from16 v18, v7

    iget v7, v2, Ldu;->d:I

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v9, v12, v15, v0}, Ldu;->c(IIII)Ldu;

    move-result-object v0

    iget v1, v1, Ldu;->a:I

    iget v2, v2, Ldu;->a:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v1, v2, v9, v5}, Ldu;->c(IIII)Ldu;

    move-result-object v1

    new-instance v7, Luo0;

    invoke-direct {v7, v0, v1}, Luo0;-><init>(Ldu;Ldu;)V

    move/from16 v0, v17

    invoke-static {v6, v4, v3, v0}, Lyo0;->g(Landroid/view/View;Lcp0;Lzp0;Z)V

    new-instance v1, Lwo0;

    move-object v2, v4

    move/from16 v5, v16

    move-object/from16 v4, v18

    invoke-direct/range {v1 .. v6}, Lwo0;-><init>(Lcp0;Lzp0;Lzp0;ILandroid/view/View;)V

    invoke-virtual {v8, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Ldj0;

    invoke-direct {v0, v2, v6}, Ldj0;-><init>(Lcp0;Landroid/view/View;)V

    invoke-virtual {v8, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, Lra;

    invoke-direct {v0, v6, v2, v7, v8}, Lra;-><init>(Landroid/view/View;Lcp0;Luo0;Landroid/animation/ValueAnimator;)V

    invoke-static {v6, v0}, Lg30;->a(Landroid/view/View;Ljava/lang/Runnable;)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lxo0;->b:Lzp0;

    invoke-static/range {p1 .. p2}, Lyo0;->j(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v0

    return-object v0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
