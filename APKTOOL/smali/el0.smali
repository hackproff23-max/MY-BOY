.class public final Lel0;
.super Lcu;
.source "MyBoy"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public I:I

.field public J:Z

.field public final f:Landroid/content/Context;

.field public final g:Landroid/content/SharedPreferences;

.field public final i:Landroid/view/View;

.field public final j:Ljava/util/ArrayList;

.field public final o:Landroid/util/SparseArray;

.field public p:Lwd0;

.field public q:Le80;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lel0;->j:Ljava/util/ArrayList;

    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lel0;->o:Landroid/util/SparseArray;

    iput-object p1, p0, Lel0;->i:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lel0;->f:Landroid/content/Context;

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lel0;->g:Landroid/content/SharedPreferences;

    sput-object p0, Lcom/fastemulator/gba/HdPad;->el:Lel0;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcu;->d:Lxl;

    iget-object p0, p0, Lel0;->i:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public final b(Landroid/content/SharedPreferences;)V
    .locals 3

    const-string v0, "enableVibrator"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lel0;->p:Lwd0;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lel0;->p:Lwd0;

    if-nez v0, :cond_1

    new-instance v0, Lwd0;

    iget-object v2, p0, Lel0;->i:Landroid/view/View;

    invoke-direct {v0, v2}, Lwd0;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lel0;->p:Lwd0;

    :cond_1
    :goto_0
    const-string v0, "controlsSensitivity"

    const/4 v2, 0x7

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-gtz p1, :cond_2

    iput v1, p0, Lel0;->I:I

    return-void

    :cond_2
    const/16 v0, 0xa

    if-lt p1, v0, :cond_3

    const p1, 0x7fffffff

    iput p1, p0, Lel0;->I:I

    return-void

    :cond_3
    iget-object v1, p0, Lel0;->f:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    mul-int/2addr v1, v0

    sub-int/2addr v0, p1

    div-int/2addr v1, v0

    iput v1, p0, Lel0;->I:I

    return-void
.end method

.method public final c(I)V
    .locals 3

    iget-object v0, p0, Lel0;->p:Lwd0;

    if-eqz v0, :cond_0

    iget v1, p0, Lcu;->c:I

    xor-int/2addr v1, p1

    and-int/2addr v1, p1

    if-eqz v1, :cond_0

    iget-object v0, v0, Lwd0;->a:Landroid/view/View;

    const/4 v1, 0x1

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->performHapticFeedback(II)Z

    :cond_0
    invoke-super {p0, p1}, Lcu;->c(I)V

    return-void
.end method

.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    and-int/lit16 v3, v2, 0xff

    const/4 v4, 0x0

    iget-object v5, v0, Lel0;->o:Landroid/util/SparseArray;

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1d

    if-lt v6, v7, :nogx

    if-nez v3, :nogx

    move-object/from16 v6, p1

    new-instance v7, Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v8

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v9

    invoke-direct {v7, v4, v4, v8, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setSystemGestureExclusionRects(Ljava/util/List;)V

    :nogx
    packed-switch v3, :pswitch_data_0

    return v4

    :pswitch_0
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v2

    move v3, v4

    :goto_0
    if-ge v3, v2, :cond_0

    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lsf;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v5}, Landroid/util/SparseArray;->clear()V

    goto/16 :goto_5

    :pswitch_1
    const v6, 0xff00

    and-int/2addr v2, v6

    shr-int/lit8 v2, v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v6

    const/4 v7, 0x6

    if-eq v3, v7, :cond_9

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    iget-object v7, v0, Lel0;->j:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    const v9, 0x7fffffff

    const/4 v10, 0x0

    move v12, v4

    move-object v11, v10

    :goto_1
    if-ge v12, v8, :cond_7

    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    check-cast v13, Lsf;

    iget-object v14, v13, Lsf;->b:Landroid/graphics/RectF;

    iget v15, v14, Landroid/graphics/RectF;->left:F

    cmpg-float v16, v3, v15

    const/16 v17, 0x0

    if-gez v16, :cond_1

    sub-float/2addr v15, v3

    goto :goto_2

    :cond_1
    iget v15, v14, Landroid/graphics/RectF;->right:F

    cmpl-float v16, v3, v15

    if-lez v16, :cond_2

    sub-float v15, v3, v15

    goto :goto_2

    :cond_2
    move/from16 v15, v17

    :goto_2
    iget v4, v14, Landroid/graphics/RectF;->top:F

    cmpg-float v16, v2, v4

    if-gez v16, :cond_3

    sub-float v17, v4, v2

    goto :goto_3

    :cond_3
    iget v4, v14, Landroid/graphics/RectF;->bottom:F

    cmpl-float v14, v2, v4

    if-lez v14, :cond_4

    sub-float v17, v2, v4

    :cond_4
    :goto_3
    add-float v15, v15, v17

    float-to-int v4, v15

    iget v14, v13, Lsf;->a:I

    mul-int/2addr v4, v14

    if-gtz v4, :cond_5

    move-object v10, v13

    goto :goto_4

    :cond_5
    if-le v9, v4, :cond_6

    move v9, v4

    move-object v11, v13

    :cond_6
    const/4 v4, 0x0

    goto :goto_1

    :cond_7
    iget v2, v0, Lel0;->I:I

    if-le v9, v2, :cond_8

    goto :goto_4

    :cond_8
    move-object v10, v11

    :goto_4
    if-eqz v10, :cond_a

    invoke-virtual {v5, v6, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_5

    :cond_9
    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lsf;

    if-eqz v2, :cond_a

    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->delete(I)V

    :cond_a
    :goto_5
    :pswitch_2
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_6
    if-ge v4, v2, :cond_c

    invoke-virtual {v1, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lsf;

    if-eqz v6, :cond_b

    invoke-virtual {v1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    invoke-virtual {v1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v8

    iget-object v9, v6, Lsf;->b:Landroid/graphics/RectF;

    iget v10, v9, Landroid/graphics/RectF;->left:F

    iget v11, v9, Landroid/graphics/RectF;->right:F

    sub-float/2addr v7, v10

    sub-float/2addr v11, v10

    div-float/2addr v7, v11

    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v7, v10

    const/high16 v11, 0x3f800000    # 1.0f

    sub-float/2addr v7, v11

    iget v12, v9, Landroid/graphics/RectF;->top:F

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v8, v12

    sub-float/2addr v9, v12

    div-float/2addr v8, v9

    mul-float/2addr v8, v10

    sub-float/2addr v8, v11

    neg-float v8, v8

    invoke-virtual {v6, v7, v8}, Lsf;->b(FF)I

    move-result v7

    or-int/2addr v3, v7

    iget v8, v6, Lsf;->m:I

    or-int/2addr v8, v7

    iput v8, v6, Lsf;->m:I

    :cond_b
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_c
    invoke-virtual {v0}, Lel0;->hdSync()V

    invoke-virtual {v0, v3}, Lel0;->c(I)V

    const/4 v0, 0x1

    return v0

    :pswitch_cancel
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_cancel
        :pswitch_2
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public final hdSync()V
    .locals 5

    iget-object v0, p0, Lel0;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :clr
    if-ge v2, v1, :clr_done

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lsf;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lsf;->p:Z

    iget v4, v3, Lsf;->m:I

    iput v4, v3, Lsf;->k:I

    const/4 v4, 0x0

    iput v4, v3, Lsf;->m:I

    add-int/lit8 v2, v2, 0x1

    goto :clr

    :clr_done
    iget-object v0, p0, Lel0;->o:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v2, 0x0

    :set
    if-ge v2, v1, :set_done

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lsf;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lsf;->p:Z

    add-int/lit8 v2, v2, 0x1

    goto :set

    :set_done
    return-void
.end method
