.class public Landroidx/constraintlayout/widget/ConstraintLayout;
.super Landroid/view/ViewGroup;
.source "MyBoy"


# static fields
.field private static final DEBUG:Z = false

.field private static final DEBUG_DRAW_CONSTRAINTS:Z = false

.field public static final DESIGN_INFO_ID:I = 0x0

.field private static final OPTIMIZE_HEIGHT_CHANGE:Z = false

.field private static final TAG:Ljava/lang/String; = "ConstraintLayout"

.field private static final USE_CONSTRAINTS_HELPER:Z = true

.field public static final VERSION:Ljava/lang/String; = "ConstraintLayout-2.2.0-alpha04"

.field private static sSharedValues:Luc0;


# instance fields
.field mChildrenByIds:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mConstraintHelpers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lfe;",
            ">;"
        }
    .end annotation
.end field

.field protected mConstraintLayoutSpec:Lme;

.field private mConstraintSet:Lte;

.field private mConstraintSetId:I

.field private mDesignIds:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected mDirtyHierarchy:Z

.field private mLastMeasureHeight:I

.field mLastMeasureHeightMode:I

.field mLastMeasureHeightSize:I

.field private mLastMeasureWidth:I

.field mLastMeasureWidthMode:I

.field mLastMeasureWidthSize:I

.field protected mLayoutWidget:Lve;

.field private mMaxHeight:I

.field private mMaxWidth:I

.field mMeasurer:Lie;

.field private mMetrics:Lm00;

.field private mMinHeight:I

.field private mMinWidth:I

.field private mModifiers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lje;",
            ">;"
        }
    .end annotation
.end field

.field private mOnMeasureHeightMeasureSpec:I

.field private mOnMeasureWidthMeasureSpec:I

.field private mOptimizationLevel:I

.field private mTempMapIdToWidget:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lue;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mChildrenByIds:Landroid/util/SparseArray;

    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintHelpers:Ljava/util/ArrayList;

    new-instance p1, Lve;

    invoke-direct {p1}, Lve;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    const/4 p1, 0x0

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinWidth:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinHeight:I

    const v0, 0x7fffffff

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxWidth:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxHeight:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDirtyHierarchy:Z

    const/16 v0, 0x101

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOptimizationLevel:I

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintSet:Lte;

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintLayoutSpec:Lme;

    const/4 v0, -0x1

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintSetId:I

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDesignIds:Ljava/util/HashMap;

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureWidth:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureHeight:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureWidthSize:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureHeightSize:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureWidthMode:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureHeightMode:I

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mTempMapIdToWidget:Landroid/util/SparseArray;

    new-instance v0, Lie;

    invoke-direct {v0, p0, p0}, Lie;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;)V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMeasurer:Lie;

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOnMeasureWidthMeasureSpec:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOnMeasureHeightMeasureSpec:I

    invoke-virtual {p0, p2, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->a(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mChildrenByIds:Landroid/util/SparseArray;

    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintHelpers:Ljava/util/ArrayList;

    new-instance p1, Lve;

    invoke-direct {p1}, Lve;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    const/4 p1, 0x0

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinWidth:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinHeight:I

    const v0, 0x7fffffff

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxWidth:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxHeight:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDirtyHierarchy:Z

    const/16 v0, 0x101

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOptimizationLevel:I

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintSet:Lte;

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintLayoutSpec:Lme;

    const/4 v0, -0x1

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintSetId:I

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDesignIds:Ljava/util/HashMap;

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureWidth:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureHeight:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureWidthSize:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureHeightSize:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureWidthMode:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureHeightMode:I

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mTempMapIdToWidget:Landroid/util/SparseArray;

    new-instance v0, Lie;

    invoke-direct {v0, p0, p0}, Lie;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;)V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMeasurer:Lie;

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOnMeasureWidthMeasureSpec:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOnMeasureHeightMeasureSpec:I

    invoke-virtual {p0, p2, p3}, Landroidx/constraintlayout/widget/ConstraintLayout;->a(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static synthetic access$000(Landroidx/constraintlayout/widget/ConstraintLayout;)Lm00;
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    return-object p0
.end method

.method public static synthetic access$100(Landroidx/constraintlayout/widget/ConstraintLayout;)I
    .locals 0

    iget p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOptimizationLevel:I

    return p0
.end method

.method public static synthetic access$200(Landroidx/constraintlayout/widget/ConstraintLayout;)Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintHelpers:Ljava/util/ArrayList;

    return-object p0
.end method

.method private getPaddingWidth()I
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingStart()I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingEnd()I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    add-int/2addr p0, v0

    if-lez p0, :cond_0

    return p0

    :cond_0
    return v2
.end method

.method public static getSharedValues()Luc0;
    .locals 2

    sget-object v0, Landroidx/constraintlayout/widget/ConstraintLayout;->sSharedValues:Luc0;

    if-nez v0, :cond_0

    new-instance v0, Luc0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroidx/constraintlayout/widget/ConstraintLayout;->sSharedValues:Luc0;

    :cond_0
    return-object v0
.end method


# virtual methods
.method public final a(Landroid/util/AttributeSet;I)V
    .locals 6

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iput-object p0, v0, Lue;->f0:Landroid/view/View;

    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMeasurer:Lie;

    iput-object v1, v0, Lve;->u0:Lie;

    iget-object v0, v0, Lve;->s0:Lii;

    iput-object v1, v0, Lii;->g:Ljava/lang/Object;

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mChildrenByIds:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintSet:Lte;

    if-eqz p1, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Ln60;->b:[I

    const/4 v3, 0x0

    invoke-virtual {v1, p1, v2, p2, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    move v1, v3

    :goto_0
    if-ge v1, p2, :cond_7

    invoke-virtual {p1, v1}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v2

    const/16 v4, 0x10

    if-ne v2, v4, :cond_0

    iget v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinWidth:I

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinWidth:I

    goto :goto_2

    :cond_0
    const/16 v4, 0x11

    if-ne v2, v4, :cond_1

    iget v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinHeight:I

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinHeight:I

    goto :goto_2

    :cond_1
    const/16 v4, 0xe

    if-ne v2, v4, :cond_2

    iget v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxWidth:I

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxWidth:I

    goto :goto_2

    :cond_2
    const/16 v4, 0xf

    if-ne v2, v4, :cond_3

    iget v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxHeight:I

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxHeight:I

    goto :goto_2

    :cond_3
    const/16 v4, 0x71

    if-ne v2, v4, :cond_4

    iget v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOptimizationLevel:I

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOptimizationLevel:I

    goto :goto_2

    :cond_4
    const/16 v4, 0x38

    if-ne v2, v4, :cond_5

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    if-eqz v2, :cond_6

    :try_start_0
    invoke-virtual {p0, v2}, Landroidx/constraintlayout/widget/ConstraintLayout;->parseLayoutDescription(I)V
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintLayoutSpec:Lme;

    goto :goto_2

    :cond_5
    const/16 v4, 0x22

    if-ne v2, v4, :cond_6

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    :try_start_1
    new-instance v4, Lte;

    invoke-direct {v4}, Lte;-><init>()V

    iput-object v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintSet:Lte;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v4, v5, v2}, Lte;->e(Landroid/content/Context;I)V
    :try_end_1
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintSet:Lte;

    :goto_1
    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintSetId:I

    :cond_6
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_7
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_8
    iget-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOptimizationLevel:I

    iput p0, p1, Lve;->D0:I

    const/16 p0, 0x200

    invoke-virtual {p1, p0}, Lve;->W(I)Z

    move-result p0

    sput-boolean p0, Lhw;->q:Z

    return-void
.end method

.method public addValueModifier(Lje;)V
    .locals 1

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mModifiers:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mModifiers:Ljava/util/ArrayList;

    :cond_0
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public applyConstraintsFromLayoutParams(ZLandroid/view/View;Lue;Lhe;Landroid/util/SparseArray;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Landroid/view/View;",
            "Lue;",
            "Lhe;",
            "Landroid/util/SparseArray<",
            "Lue;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    invoke-virtual {v6}, Lhe;->a()V

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v2

    iput v2, v1, Lue;->g0:I

    iput-object v0, v1, Lue;->f0:Landroid/view/View;

    instance-of v2, v0, Lfe;

    if-eqz v2, :cond_0

    check-cast v0, Lfe;

    move-object/from16 v8, p0

    iget-object v2, v8, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget-boolean v2, v2, Lve;->v0:Z

    invoke-virtual {v0, v1, v2}, Lfe;->h(Lue;Z)V

    goto :goto_0

    :cond_0
    move-object/from16 v8, p0

    :goto_0
    iget-boolean v0, v6, Lhe;->d0:Z

    const/4 v9, -0x1

    if-eqz v0, :cond_3

    move-object v0, v1

    check-cast v0, Lus;

    iget v1, v6, Lhe;->m0:I

    iget v2, v6, Lhe;->n0:I

    iget v3, v6, Lhe;->o0:F

    const/high16 v4, -0x40800000    # -1.0f

    cmpl-float v5, v3, v4

    if-eqz v5, :cond_1

    if-lez v5, :cond_2e

    iput v3, v0, Lus;->q0:F

    iput v9, v0, Lus;->r0:I

    iput v9, v0, Lus;->s0:I

    return-void

    :cond_1
    if-eq v1, v9, :cond_2

    if-le v1, v9, :cond_2e

    iput v4, v0, Lus;->q0:F

    iput v1, v0, Lus;->r0:I

    iput v9, v0, Lus;->s0:I

    return-void

    :cond_2
    if-eq v2, v9, :cond_2e

    if-le v2, v9, :cond_2e

    iput v4, v0, Lus;->q0:F

    iput v9, v0, Lus;->r0:I

    iput v2, v0, Lus;->s0:I

    return-void

    :cond_3
    iget v0, v6, Lhe;->f0:I

    iget v2, v6, Lhe;->g0:I

    iget v10, v6, Lhe;->h0:I

    iget v11, v6, Lhe;->i0:I

    iget v4, v6, Lhe;->j0:I

    iget v12, v6, Lhe;->k0:I

    iget v13, v6, Lhe;->l0:F

    iget v3, v6, Lhe;->p:I

    const/4 v14, 0x4

    const/4 v15, 0x2

    const/4 v5, 0x0

    const/16 v16, 0x5

    const/16 v17, 0x3

    if-eq v3, v9, :cond_5

    invoke-virtual {v7, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lue;

    if-eqz v0, :cond_4

    iget v7, v6, Lhe;->r:F

    iget v3, v6, Lhe;->q:I

    const/4 v1, 0x7

    const/4 v4, 0x0

    move v2, v1

    move v8, v5

    move-object v5, v0

    move-object/from16 v0, p3

    invoke-virtual/range {v0 .. v5}, Lue;->v(IIIILue;)V

    move-object v1, v0

    iput v7, v1, Lue;->D:F

    goto :goto_1

    :cond_4
    move v8, v5

    :goto_1
    move-object v0, v1

    move-object v2, v6

    move v11, v14

    move v10, v15

    move/from16 v1, v16

    move/from16 v12, v17

    move v15, v8

    goto/16 :goto_c

    :cond_5
    move v3, v5

    if-eq v0, v9, :cond_8

    invoke-virtual {v7, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lue;

    if-eqz v5, :cond_6

    move v0, v3

    iget v3, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    move v2, v15

    move/from16 v18, v15

    move v15, v0

    move-object v0, v1

    move/from16 v1, v18

    invoke-virtual/range {v0 .. v5}, Lue;->v(IIIILue;)V

    goto :goto_2

    :cond_6
    move v1, v15

    move v15, v3

    :cond_7
    :goto_2
    move v2, v1

    move v1, v14

    goto :goto_3

    :cond_8
    move v1, v15

    move v15, v3

    if-eq v2, v9, :cond_7

    invoke-virtual {v7, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lue;

    if-eqz v5, :cond_7

    iget v3, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    move-object/from16 v0, p3

    move v2, v14

    invoke-virtual/range {v0 .. v5}, Lue;->v(IIIILue;)V

    move/from16 v18, v2

    move v2, v1

    move/from16 v1, v18

    :goto_3
    if-eq v10, v9, :cond_b

    invoke-virtual {v7, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lue;

    if-eqz v5, :cond_9

    iget v3, v6, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    move-object/from16 v0, p3

    move v4, v12

    invoke-virtual/range {v0 .. v5}, Lue;->v(IIIILue;)V

    :cond_9
    move v10, v2

    :cond_a
    :goto_4
    move v11, v1

    goto :goto_5

    :cond_b
    move v10, v2

    move v4, v12

    if-eq v11, v9, :cond_a

    invoke-virtual {v7, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lue;

    if-eqz v5, :cond_a

    iget v3, v6, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    move v2, v1

    move-object/from16 v0, p3

    invoke-virtual/range {v0 .. v5}, Lue;->v(IIIILue;)V

    goto :goto_4

    :goto_5
    iget v0, v6, Lhe;->i:I

    if-eq v0, v9, :cond_e

    invoke-virtual {v7, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lue;

    if-eqz v5, :cond_c

    iget v3, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v4, v6, Lhe;->x:I

    move/from16 v2, v17

    move-object/from16 v0, p3

    move/from16 v1, v17

    invoke-virtual/range {v0 .. v5}, Lue;->v(IIIILue;)V

    goto :goto_6

    :cond_c
    move/from16 v1, v17

    :cond_d
    :goto_6
    move v2, v1

    move/from16 v1, v16

    goto :goto_7

    :cond_e
    move/from16 v1, v17

    iget v0, v6, Lhe;->j:I

    if-eq v0, v9, :cond_d

    invoke-virtual {v7, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lue;

    if-eqz v5, :cond_d

    iget v3, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v4, v6, Lhe;->x:I

    move-object/from16 v0, p3

    move/from16 v2, v16

    invoke-virtual/range {v0 .. v5}, Lue;->v(IIIILue;)V

    move/from16 v18, v2

    move v2, v1

    move/from16 v1, v18

    :goto_7
    iget v0, v6, Lhe;->k:I

    if-eq v0, v9, :cond_11

    invoke-virtual {v7, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lue;

    if-eqz v5, :cond_f

    iget v3, v6, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iget v4, v6, Lhe;->z:I

    move-object/from16 v0, p3

    invoke-virtual/range {v0 .. v5}, Lue;->v(IIIILue;)V

    :cond_f
    move v12, v2

    :cond_10
    :goto_8
    move v14, v1

    goto :goto_9

    :cond_11
    move v12, v2

    iget v0, v6, Lhe;->l:I

    if-eq v0, v9, :cond_10

    invoke-virtual {v7, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lue;

    if-eqz v5, :cond_10

    iget v3, v6, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iget v4, v6, Lhe;->z:I

    move v2, v1

    move-object/from16 v0, p3

    invoke-virtual/range {v0 .. v5}, Lue;->v(IIIILue;)V

    goto :goto_8

    :goto_9
    iget v4, v6, Lhe;->m:I

    if-eq v4, v9, :cond_13

    const/4 v5, 0x6

    move-object/from16 v1, p3

    move-object v2, v6

    move-object v3, v7

    move-object v0, v8

    invoke-virtual/range {v0 .. v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->b(Lue;Lhe;Landroid/util/SparseArray;II)V

    :cond_12
    :goto_a
    move-object/from16 v0, p3

    move v1, v14

    goto :goto_b

    :cond_13
    move-object v2, v6

    iget v4, v2, Lhe;->n:I

    if-eq v4, v9, :cond_14

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v3, p5

    move v5, v12

    invoke-virtual/range {v0 .. v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->b(Lue;Lhe;Landroid/util/SparseArray;II)V

    goto :goto_a

    :cond_14
    iget v4, v2, Lhe;->o:I

    if-eq v4, v9, :cond_12

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v3, p5

    move v5, v14

    invoke-virtual/range {v0 .. v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->b(Lue;Lhe;Landroid/util/SparseArray;II)V

    move-object v0, v1

    move v1, v5

    :goto_b
    cmpl-float v3, v13, v15

    if-ltz v3, :cond_15

    iput v13, v0, Lue;->d0:F

    :cond_15
    iget v3, v2, Lhe;->F:F

    cmpl-float v4, v3, v15

    if-ltz v4, :cond_16

    iput v3, v0, Lue;->e0:F

    :cond_16
    :goto_c
    if-eqz p1, :cond_18

    iget v3, v2, Lhe;->T:I

    if-ne v3, v9, :cond_17

    iget v4, v2, Lhe;->U:I

    if-eq v4, v9, :cond_18

    :cond_17
    iget v4, v2, Lhe;->U:I

    iput v3, v0, Lue;->Y:I

    iput v4, v0, Lue;->Z:I

    :cond_18
    iget-boolean v3, v2, Lhe;->a0:Z

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, -0x2

    const/4 v7, 0x4

    const/4 v8, 0x3

    const/4 v13, 0x0

    if-nez v3, :cond_1b

    iget v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    if-ne v3, v9, :cond_1a

    iget-boolean v3, v2, Lhe;->W:Z

    if-eqz v3, :cond_19

    invoke-virtual {v0, v8}, Lue;->M(I)V

    goto :goto_d

    :cond_19
    invoke-virtual {v0, v7}, Lue;->M(I)V

    :goto_d
    invoke-virtual {v0, v10}, Lue;->i(I)Lde;

    move-result-object v3

    iget v10, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v10, v3, Lde;->g:I

    invoke-virtual {v0, v11}, Lue;->i(I)Lde;

    move-result-object v3

    iget v10, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iput v10, v3, Lde;->g:I

    goto :goto_e

    :cond_1a
    invoke-virtual {v0, v8}, Lue;->M(I)V

    invoke-virtual {v0, v13}, Lue;->O(I)V

    goto :goto_e

    :cond_1b
    invoke-virtual {v0, v5}, Lue;->M(I)V

    iget v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-virtual {v0, v3}, Lue;->O(I)V

    iget v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    if-ne v3, v6, :cond_1c

    invoke-virtual {v0, v4}, Lue;->M(I)V

    :cond_1c
    :goto_e
    iget-boolean v3, v2, Lhe;->b0:Z

    if-nez v3, :cond_1f

    iget v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    if-ne v3, v9, :cond_1e

    iget-boolean v3, v2, Lhe;->X:Z

    if-eqz v3, :cond_1d

    invoke-virtual {v0, v8}, Lue;->N(I)V

    goto :goto_f

    :cond_1d
    invoke-virtual {v0, v7}, Lue;->N(I)V

    :goto_f
    invoke-virtual {v0, v12}, Lue;->i(I)Lde;

    move-result-object v3

    iget v6, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput v6, v3, Lde;->g:I

    invoke-virtual {v0, v1}, Lue;->i(I)Lde;

    move-result-object v1

    iget v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iput v3, v1, Lde;->g:I

    goto :goto_10

    :cond_1e
    invoke-virtual {v0, v8}, Lue;->N(I)V

    invoke-virtual {v0, v13}, Lue;->L(I)V

    goto :goto_10

    :cond_1f
    invoke-virtual {v0, v5}, Lue;->N(I)V

    iget v1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-virtual {v0, v1}, Lue;->L(I)V

    iget v1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    if-ne v1, v6, :cond_20

    invoke-virtual {v0, v4}, Lue;->N(I)V

    :cond_20
    :goto_10
    iget-object v1, v2, Lhe;->G:Ljava/lang/String;

    if-eqz v1, :cond_28

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_21

    goto/16 :goto_14

    :cond_21
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v6, 0x2c

    invoke-virtual {v1, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-lez v6, :cond_24

    add-int/lit8 v7, v3, -0x1

    if-ge v6, v7, :cond_24

    invoke-virtual {v1, v13, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    const-string v10, "W"

    invoke-virtual {v7, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_22

    move v9, v13

    goto :goto_11

    :cond_22
    const-string v10, "H"

    invoke-virtual {v7, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_23

    move v9, v5

    :cond_23
    :goto_11
    add-int/2addr v6, v5

    goto :goto_12

    :cond_24
    move v6, v13

    :goto_12
    const/16 v7, 0x3a

    invoke-virtual {v1, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-ltz v7, :cond_26

    sub-int/2addr v3, v5

    if-ge v7, v3, :cond_26

    invoke-virtual {v1, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/2addr v7, v5

    invoke-virtual {v1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_27

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_27

    :try_start_0
    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    cmpl-float v6, v3, v15

    if-lez v6, :cond_27

    cmpl-float v6, v1, v15

    if-lez v6, :cond_27

    if-ne v9, v5, :cond_25

    div-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    goto :goto_13

    :cond_25
    div-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_13

    :cond_26
    invoke-virtual {v1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_27

    :try_start_1
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_13

    :catch_0
    :cond_27
    move v1, v15

    :goto_13
    cmpl-float v3, v1, v15

    if-lez v3, :cond_29

    iput v1, v0, Lue;->W:F

    iput v9, v0, Lue;->X:I

    goto :goto_15

    :cond_28
    :goto_14
    iput v15, v0, Lue;->W:F

    :cond_29
    :goto_15
    iget v1, v2, Lhe;->H:F

    iget-object v3, v0, Lue;->k0:[F

    aput v1, v3, v13

    iget v1, v2, Lhe;->I:F

    aput v1, v3, v5

    iget v1, v2, Lhe;->J:I

    iput v1, v0, Lue;->i0:I

    iget v1, v2, Lhe;->K:I

    iput v1, v0, Lue;->j0:I

    iget v1, v2, Lhe;->Z:I

    if-ltz v1, :cond_2a

    if-gt v1, v8, :cond_2a

    iput v1, v0, Lue;->q:I

    :cond_2a
    iget v1, v2, Lhe;->L:I

    iget v3, v2, Lhe;->N:I

    iget v5, v2, Lhe;->P:I

    iget v6, v2, Lhe;->R:F

    iput v1, v0, Lue;->r:I

    iput v3, v0, Lue;->u:I

    const v3, 0x7fffffff

    if-ne v5, v3, :cond_2b

    move v5, v13

    :cond_2b
    iput v5, v0, Lue;->v:I

    iput v6, v0, Lue;->w:F

    cmpl-float v5, v6, v15

    const/high16 v7, 0x3f800000    # 1.0f

    if-lez v5, :cond_2c

    cmpg-float v5, v6, v7

    if-gez v5, :cond_2c

    if-nez v1, :cond_2c

    iput v4, v0, Lue;->r:I

    :cond_2c
    iget v1, v2, Lhe;->M:I

    iget v5, v2, Lhe;->O:I

    iget v6, v2, Lhe;->Q:I

    iget v2, v2, Lhe;->S:F

    iput v1, v0, Lue;->s:I

    iput v5, v0, Lue;->x:I

    if-ne v6, v3, :cond_2d

    goto :goto_16

    :cond_2d
    move v13, v6

    :goto_16
    iput v13, v0, Lue;->y:I

    iput v2, v0, Lue;->z:F

    cmpl-float v3, v2, v15

    if-lez v3, :cond_2e

    cmpg-float v2, v2, v7

    if-gez v2, :cond_2e

    if-nez v1, :cond_2e

    iput v4, v0, Lue;->s:I

    :cond_2e
    return-void
.end method

.method public final b(Lue;Lhe;Landroid/util/SparseArray;II)V
    .locals 1

    iget-object p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mChildrenByIds:Landroid/util/SparseArray;

    invoke-virtual {p0, p4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p3, p4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lue;

    if-eqz p3, :cond_1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    instance-of p4, p4, Lhe;

    if-eqz p4, :cond_1

    const/4 p4, 0x1

    iput-boolean p4, p2, Lhe;->c0:Z

    const/4 v0, 0x6

    if-ne p5, v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Lhe;

    iput-boolean p4, p0, Lhe;->c0:Z

    iget-object p0, p0, Lhe;->p0:Lue;

    iput-boolean p4, p0, Lue;->E:Z

    :cond_0
    invoke-virtual {p1, v0}, Lue;->i(I)Lde;

    move-result-object p0

    invoke-virtual {p3, p5}, Lue;->i(I)Lde;

    move-result-object p3

    iget p5, p2, Lhe;->D:I

    iget p2, p2, Lhe;->C:I

    invoke-virtual {p0, p3, p5, p2, p4}, Lde;->b(Lde;IIZ)Z

    iput-boolean p4, p1, Lue;->E:Z

    const/4 p0, 0x3

    invoke-virtual {p1, p0}, Lue;->i(I)Lde;

    move-result-object p0

    invoke-virtual {p0}, Lde;->j()V

    const/4 p0, 0x5

    invoke-virtual {p1, p0}, Lue;->i(I)Lde;

    move-result-object p0

    invoke-virtual {p0}, Lde;->j()V

    :cond_1
    return-void
.end method

.method public checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 0

    instance-of p0, p1, Lhe;

    return p0
.end method

.method public dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintHelpers:Ljava/util/ArrayList;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    iget-object v4, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintHelpers:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lfe;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-super/range {p0 .. p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {v0}, Landroid/view/View;->isInEditMode()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    move v5, v2

    :goto_1
    if-ge v5, v4, :cond_3

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    const/16 v8, 0x8

    if-ne v7, v8, :cond_1

    goto/16 :goto_2

    :cond_1
    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_2

    instance-of v7, v6, Ljava/lang/String;

    if-eqz v7, :cond_2

    check-cast v6, Ljava/lang/String;

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/4 v8, 0x4

    if-ne v7, v8, :cond_2

    aget-object v7, v6, v2

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x1

    aget-object v8, v6, v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x2

    aget-object v9, v6, v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/4 v10, 0x3

    aget-object v6, v6, v10

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-float v7, v7

    const/high16 v10, 0x44870000    # 1080.0f

    div-float/2addr v7, v10

    mul-float/2addr v7, v1

    float-to-int v7, v7

    int-to-float v8, v8

    const/high16 v11, 0x44f00000    # 1920.0f

    div-float/2addr v8, v11

    mul-float/2addr v8, v3

    float-to-int v8, v8

    int-to-float v9, v9

    div-float/2addr v9, v10

    mul-float/2addr v9, v1

    float-to-int v9, v9

    int-to-float v6, v6

    div-float/2addr v6, v11

    mul-float/2addr v6, v3

    float-to-int v6, v6

    new-instance v15, Landroid/graphics/Paint;

    invoke-direct {v15}, Landroid/graphics/Paint;-><init>()V

    const/high16 v10, -0x10000

    invoke-virtual {v15, v10}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v11, v7

    int-to-float v12, v8

    add-int/2addr v7, v9

    int-to-float v13, v7

    move v14, v12

    move-object/from16 v10, p1

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v7, v11

    add-int/2addr v8, v6

    int-to-float v14, v8

    move v11, v13

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v6, v12

    move v12, v14

    move v13, v7

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v7, v11

    move v11, v13

    move v14, v6

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v16, v14

    move v14, v12

    move/from16 v12, v16

    const v6, -0xff0100

    invoke-virtual {v15, v6}, Landroid/graphics/Paint;->setColor(I)V

    move v13, v7

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v16, v14

    move v14, v12

    move/from16 v12, v16

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_2
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_3
    return-void
.end method

.method public dynamicUpdateConstraints(II)Z
    .locals 4

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mModifiers:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    iget-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mModifiers:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    move v0, v1

    :goto_0
    if-ge v0, p2, :cond_3

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    if-nez v2, :cond_2

    iget-object v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget-object v2, v2, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lue;

    iget-object p0, p0, Lue;->f0:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Lhe;

    const/4 p0, 0x0

    throw p0

    :cond_2
    invoke-static {}, Lbv;->n()V

    :cond_3
    :goto_1
    return v1
.end method

.method public fillMetrics(Lm00;)V
    .locals 0

    iget-object p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget-object p0, p0, Lve;->w0:Lhw;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public forceLayout()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDirtyHierarchy:Z

    const/4 v0, -0x1

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureWidth:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureHeight:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureWidthSize:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureHeightSize:I

    const/4 v0, 0x0

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureWidthMode:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureHeightMode:I

    invoke-super {p0}, Landroid/view/ViewGroup;->forceLayout()V

    return-void
.end method

.method public bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->generateDefaultLayoutParams()Lhe;

    move-result-object p0

    return-object p0
.end method

.method public generateDefaultLayoutParams()Lhe;
    .locals 7

    new-instance p0, Lhe;

    const/4 v0, -0x2

    invoke-direct {p0, v0, v0}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    const/4 v0, -0x1

    iput v0, p0, Lhe;->a:I

    iput v0, p0, Lhe;->b:I

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lhe;->c:F

    const/4 v2, 0x1

    iput-boolean v2, p0, Lhe;->d:Z

    iput v0, p0, Lhe;->e:I

    iput v0, p0, Lhe;->f:I

    iput v0, p0, Lhe;->g:I

    iput v0, p0, Lhe;->h:I

    iput v0, p0, Lhe;->i:I

    iput v0, p0, Lhe;->j:I

    iput v0, p0, Lhe;->k:I

    iput v0, p0, Lhe;->l:I

    iput v0, p0, Lhe;->m:I

    iput v0, p0, Lhe;->n:I

    iput v0, p0, Lhe;->o:I

    iput v0, p0, Lhe;->p:I

    const/4 v3, 0x0

    iput v3, p0, Lhe;->q:I

    const/4 v4, 0x0

    iput v4, p0, Lhe;->r:F

    iput v0, p0, Lhe;->s:I

    iput v0, p0, Lhe;->t:I

    iput v0, p0, Lhe;->u:I

    iput v0, p0, Lhe;->v:I

    const/high16 v4, -0x80000000

    iput v4, p0, Lhe;->w:I

    iput v4, p0, Lhe;->x:I

    iput v4, p0, Lhe;->y:I

    iput v4, p0, Lhe;->z:I

    iput v4, p0, Lhe;->A:I

    iput v4, p0, Lhe;->B:I

    iput v4, p0, Lhe;->C:I

    iput v3, p0, Lhe;->D:I

    const/high16 v5, 0x3f000000    # 0.5f

    iput v5, p0, Lhe;->E:F

    iput v5, p0, Lhe;->F:F

    const/4 v6, 0x0

    iput-object v6, p0, Lhe;->G:Ljava/lang/String;

    iput v1, p0, Lhe;->H:F

    iput v1, p0, Lhe;->I:F

    iput v3, p0, Lhe;->J:I

    iput v3, p0, Lhe;->K:I

    iput v3, p0, Lhe;->L:I

    iput v3, p0, Lhe;->M:I

    iput v3, p0, Lhe;->N:I

    iput v3, p0, Lhe;->O:I

    iput v3, p0, Lhe;->P:I

    iput v3, p0, Lhe;->Q:I

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lhe;->R:F

    iput v1, p0, Lhe;->S:F

    iput v0, p0, Lhe;->T:I

    iput v0, p0, Lhe;->U:I

    iput v0, p0, Lhe;->V:I

    iput-boolean v3, p0, Lhe;->W:Z

    iput-boolean v3, p0, Lhe;->X:Z

    iput-object v6, p0, Lhe;->Y:Ljava/lang/String;

    iput v3, p0, Lhe;->Z:I

    iput-boolean v2, p0, Lhe;->a0:Z

    iput-boolean v2, p0, Lhe;->b0:Z

    iput-boolean v3, p0, Lhe;->c0:Z

    iput-boolean v3, p0, Lhe;->d0:Z

    iput-boolean v3, p0, Lhe;->e0:Z

    iput v0, p0, Lhe;->f0:I

    iput v0, p0, Lhe;->g0:I

    iput v0, p0, Lhe;->h0:I

    iput v0, p0, Lhe;->i0:I

    iput v4, p0, Lhe;->j0:I

    iput v4, p0, Lhe;->k0:I

    iput v5, p0, Lhe;->l0:F

    new-instance v0, Lue;

    invoke-direct {v0}, Lue;-><init>()V

    iput-object v0, p0, Lhe;->p0:Lue;

    return-object p0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Lhe;

    move-result-object p0

    return-object p0
.end method

.method public generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 7

    new-instance p0, Lhe;

    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, -0x1

    iput v0, p0, Lhe;->a:I

    iput v0, p0, Lhe;->b:I

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lhe;->c:F

    const/4 v2, 0x1

    iput-boolean v2, p0, Lhe;->d:Z

    iput v0, p0, Lhe;->e:I

    iput v0, p0, Lhe;->f:I

    iput v0, p0, Lhe;->g:I

    iput v0, p0, Lhe;->h:I

    iput v0, p0, Lhe;->i:I

    iput v0, p0, Lhe;->j:I

    iput v0, p0, Lhe;->k:I

    iput v0, p0, Lhe;->l:I

    iput v0, p0, Lhe;->m:I

    iput v0, p0, Lhe;->n:I

    iput v0, p0, Lhe;->o:I

    iput v0, p0, Lhe;->p:I

    const/4 v3, 0x0

    iput v3, p0, Lhe;->q:I

    const/4 v4, 0x0

    iput v4, p0, Lhe;->r:F

    iput v0, p0, Lhe;->s:I

    iput v0, p0, Lhe;->t:I

    iput v0, p0, Lhe;->u:I

    iput v0, p0, Lhe;->v:I

    const/high16 v4, -0x80000000

    iput v4, p0, Lhe;->w:I

    iput v4, p0, Lhe;->x:I

    iput v4, p0, Lhe;->y:I

    iput v4, p0, Lhe;->z:I

    iput v4, p0, Lhe;->A:I

    iput v4, p0, Lhe;->B:I

    iput v4, p0, Lhe;->C:I

    iput v3, p0, Lhe;->D:I

    const/high16 v5, 0x3f000000    # 0.5f

    iput v5, p0, Lhe;->E:F

    iput v5, p0, Lhe;->F:F

    const/4 v6, 0x0

    iput-object v6, p0, Lhe;->G:Ljava/lang/String;

    iput v1, p0, Lhe;->H:F

    iput v1, p0, Lhe;->I:F

    iput v3, p0, Lhe;->J:I

    iput v3, p0, Lhe;->K:I

    iput v3, p0, Lhe;->L:I

    iput v3, p0, Lhe;->M:I

    iput v3, p0, Lhe;->N:I

    iput v3, p0, Lhe;->O:I

    iput v3, p0, Lhe;->P:I

    iput v3, p0, Lhe;->Q:I

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lhe;->R:F

    iput v1, p0, Lhe;->S:F

    iput v0, p0, Lhe;->T:I

    iput v0, p0, Lhe;->U:I

    iput v0, p0, Lhe;->V:I

    iput-boolean v3, p0, Lhe;->W:Z

    iput-boolean v3, p0, Lhe;->X:Z

    iput-object v6, p0, Lhe;->Y:Ljava/lang/String;

    iput v3, p0, Lhe;->Z:I

    iput-boolean v2, p0, Lhe;->a0:Z

    iput-boolean v2, p0, Lhe;->b0:Z

    iput-boolean v3, p0, Lhe;->c0:Z

    iput-boolean v3, p0, Lhe;->d0:Z

    iput-boolean v3, p0, Lhe;->e0:Z

    iput v0, p0, Lhe;->f0:I

    iput v0, p0, Lhe;->g0:I

    iput v0, p0, Lhe;->h0:I

    iput v0, p0, Lhe;->i0:I

    iput v4, p0, Lhe;->j0:I

    iput v4, p0, Lhe;->k0:I

    iput v5, p0, Lhe;->l0:F

    new-instance v0, Lue;

    invoke-direct {v0}, Lue;-><init>()V

    iput-object v0, p0, Lhe;->p0:Lue;

    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iput v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iput v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v0}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v0}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginEnd()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    :cond_0
    instance-of v0, p1, Lhe;

    if-nez v0, :cond_1

    return-object p0

    :cond_1
    check-cast p1, Lhe;

    iget v0, p1, Lhe;->a:I

    iput v0, p0, Lhe;->a:I

    iget v0, p1, Lhe;->b:I

    iput v0, p0, Lhe;->b:I

    iget v0, p1, Lhe;->c:F

    iput v0, p0, Lhe;->c:F

    iget-boolean v0, p1, Lhe;->d:Z

    iput-boolean v0, p0, Lhe;->d:Z

    iget v0, p1, Lhe;->e:I

    iput v0, p0, Lhe;->e:I

    iget v0, p1, Lhe;->f:I

    iput v0, p0, Lhe;->f:I

    iget v0, p1, Lhe;->g:I

    iput v0, p0, Lhe;->g:I

    iget v0, p1, Lhe;->h:I

    iput v0, p0, Lhe;->h:I

    iget v0, p1, Lhe;->i:I

    iput v0, p0, Lhe;->i:I

    iget v0, p1, Lhe;->j:I

    iput v0, p0, Lhe;->j:I

    iget v0, p1, Lhe;->k:I

    iput v0, p0, Lhe;->k:I

    iget v0, p1, Lhe;->l:I

    iput v0, p0, Lhe;->l:I

    iget v0, p1, Lhe;->m:I

    iput v0, p0, Lhe;->m:I

    iget v0, p1, Lhe;->n:I

    iput v0, p0, Lhe;->n:I

    iget v0, p1, Lhe;->o:I

    iput v0, p0, Lhe;->o:I

    iget v0, p1, Lhe;->p:I

    iput v0, p0, Lhe;->p:I

    iget v0, p1, Lhe;->q:I

    iput v0, p0, Lhe;->q:I

    iget v0, p1, Lhe;->r:F

    iput v0, p0, Lhe;->r:F

    iget v0, p1, Lhe;->s:I

    iput v0, p0, Lhe;->s:I

    iget v0, p1, Lhe;->t:I

    iput v0, p0, Lhe;->t:I

    iget v0, p1, Lhe;->u:I

    iput v0, p0, Lhe;->u:I

    iget v0, p1, Lhe;->v:I

    iput v0, p0, Lhe;->v:I

    iget v0, p1, Lhe;->w:I

    iput v0, p0, Lhe;->w:I

    iget v0, p1, Lhe;->x:I

    iput v0, p0, Lhe;->x:I

    iget v0, p1, Lhe;->y:I

    iput v0, p0, Lhe;->y:I

    iget v0, p1, Lhe;->z:I

    iput v0, p0, Lhe;->z:I

    iget v0, p1, Lhe;->A:I

    iput v0, p0, Lhe;->A:I

    iget v0, p1, Lhe;->B:I

    iput v0, p0, Lhe;->B:I

    iget v0, p1, Lhe;->C:I

    iput v0, p0, Lhe;->C:I

    iget v0, p1, Lhe;->D:I

    iput v0, p0, Lhe;->D:I

    iget v0, p1, Lhe;->E:F

    iput v0, p0, Lhe;->E:F

    iget v0, p1, Lhe;->F:F

    iput v0, p0, Lhe;->F:F

    iget-object v0, p1, Lhe;->G:Ljava/lang/String;

    iput-object v0, p0, Lhe;->G:Ljava/lang/String;

    iget v0, p1, Lhe;->H:F

    iput v0, p0, Lhe;->H:F

    iget v0, p1, Lhe;->I:F

    iput v0, p0, Lhe;->I:F

    iget v0, p1, Lhe;->J:I

    iput v0, p0, Lhe;->J:I

    iget v0, p1, Lhe;->K:I

    iput v0, p0, Lhe;->K:I

    iget-boolean v0, p1, Lhe;->W:Z

    iput-boolean v0, p0, Lhe;->W:Z

    iget-boolean v0, p1, Lhe;->X:Z

    iput-boolean v0, p0, Lhe;->X:Z

    iget v0, p1, Lhe;->L:I

    iput v0, p0, Lhe;->L:I

    iget v0, p1, Lhe;->M:I

    iput v0, p0, Lhe;->M:I

    iget v0, p1, Lhe;->N:I

    iput v0, p0, Lhe;->N:I

    iget v0, p1, Lhe;->P:I

    iput v0, p0, Lhe;->P:I

    iget v0, p1, Lhe;->O:I

    iput v0, p0, Lhe;->O:I

    iget v0, p1, Lhe;->Q:I

    iput v0, p0, Lhe;->Q:I

    iget v0, p1, Lhe;->R:F

    iput v0, p0, Lhe;->R:F

    iget v0, p1, Lhe;->S:F

    iput v0, p0, Lhe;->S:F

    iget v0, p1, Lhe;->T:I

    iput v0, p0, Lhe;->T:I

    iget v0, p1, Lhe;->U:I

    iput v0, p0, Lhe;->U:I

    iget v0, p1, Lhe;->V:I

    iput v0, p0, Lhe;->V:I

    iget-boolean v0, p1, Lhe;->a0:Z

    iput-boolean v0, p0, Lhe;->a0:Z

    iget-boolean v0, p1, Lhe;->b0:Z

    iput-boolean v0, p0, Lhe;->b0:Z

    iget-boolean v0, p1, Lhe;->c0:Z

    iput-boolean v0, p0, Lhe;->c0:Z

    iget-boolean v0, p1, Lhe;->d0:Z

    iput-boolean v0, p0, Lhe;->d0:Z

    iget v0, p1, Lhe;->f0:I

    iput v0, p0, Lhe;->f0:I

    iget v0, p1, Lhe;->g0:I

    iput v0, p0, Lhe;->g0:I

    iget v0, p1, Lhe;->h0:I

    iput v0, p0, Lhe;->h0:I

    iget v0, p1, Lhe;->i0:I

    iput v0, p0, Lhe;->i0:I

    iget v0, p1, Lhe;->j0:I

    iput v0, p0, Lhe;->j0:I

    iget v0, p1, Lhe;->k0:I

    iput v0, p0, Lhe;->k0:I

    iget v0, p1, Lhe;->l0:F

    iput v0, p0, Lhe;->l0:F

    iget-object v0, p1, Lhe;->Y:Ljava/lang/String;

    iput-object v0, p0, Lhe;->Y:Ljava/lang/String;

    iget v0, p1, Lhe;->Z:I

    iput v0, p0, Lhe;->Z:I

    iget-object p1, p1, Lhe;->p0:Lue;

    iput-object p1, p0, Lhe;->p0:Lue;

    return-object p0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Lhe;
    .locals 11

    new-instance v0, Lhe;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v1, -0x1

    iput v1, v0, Lhe;->a:I

    iput v1, v0, Lhe;->b:I

    const/high16 v2, -0x40800000    # -1.0f

    iput v2, v0, Lhe;->c:F

    const/4 v3, 0x1

    iput-boolean v3, v0, Lhe;->d:Z

    iput v1, v0, Lhe;->e:I

    iput v1, v0, Lhe;->f:I

    iput v1, v0, Lhe;->g:I

    iput v1, v0, Lhe;->h:I

    iput v1, v0, Lhe;->i:I

    iput v1, v0, Lhe;->j:I

    iput v1, v0, Lhe;->k:I

    iput v1, v0, Lhe;->l:I

    iput v1, v0, Lhe;->m:I

    iput v1, v0, Lhe;->n:I

    iput v1, v0, Lhe;->o:I

    iput v1, v0, Lhe;->p:I

    const/4 v4, 0x0

    iput v4, v0, Lhe;->q:I

    const/4 v5, 0x0

    iput v5, v0, Lhe;->r:F

    iput v1, v0, Lhe;->s:I

    iput v1, v0, Lhe;->t:I

    iput v1, v0, Lhe;->u:I

    iput v1, v0, Lhe;->v:I

    const/high16 v6, -0x80000000

    iput v6, v0, Lhe;->w:I

    iput v6, v0, Lhe;->x:I

    iput v6, v0, Lhe;->y:I

    iput v6, v0, Lhe;->z:I

    iput v6, v0, Lhe;->A:I

    iput v6, v0, Lhe;->B:I

    iput v6, v0, Lhe;->C:I

    iput v4, v0, Lhe;->D:I

    const/high16 v7, 0x3f000000    # 0.5f

    iput v7, v0, Lhe;->E:F

    iput v7, v0, Lhe;->F:F

    const/4 v8, 0x0

    iput-object v8, v0, Lhe;->G:Ljava/lang/String;

    iput v2, v0, Lhe;->H:F

    iput v2, v0, Lhe;->I:F

    iput v4, v0, Lhe;->J:I

    iput v4, v0, Lhe;->K:I

    iput v4, v0, Lhe;->L:I

    iput v4, v0, Lhe;->M:I

    iput v4, v0, Lhe;->N:I

    iput v4, v0, Lhe;->O:I

    iput v4, v0, Lhe;->P:I

    iput v4, v0, Lhe;->Q:I

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Lhe;->R:F

    iput v2, v0, Lhe;->S:F

    iput v1, v0, Lhe;->T:I

    iput v1, v0, Lhe;->U:I

    iput v1, v0, Lhe;->V:I

    iput-boolean v4, v0, Lhe;->W:Z

    iput-boolean v4, v0, Lhe;->X:Z

    iput-object v8, v0, Lhe;->Y:Ljava/lang/String;

    iput v4, v0, Lhe;->Z:I

    iput-boolean v3, v0, Lhe;->a0:Z

    iput-boolean v3, v0, Lhe;->b0:Z

    iput-boolean v4, v0, Lhe;->c0:Z

    iput-boolean v4, v0, Lhe;->d0:Z

    iput-boolean v4, v0, Lhe;->e0:Z

    iput v1, v0, Lhe;->f0:I

    iput v1, v0, Lhe;->g0:I

    iput v1, v0, Lhe;->h0:I

    iput v1, v0, Lhe;->i0:I

    iput v6, v0, Lhe;->j0:I

    iput v6, v0, Lhe;->k0:I

    iput v7, v0, Lhe;->l0:F

    new-instance v2, Lue;

    invoke-direct {v2}, Lue;-><init>()V

    iput-object v2, v0, Lhe;->p0:Lue;

    sget-object v2, Ln60;->b:[I

    invoke-virtual {p0, p1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p1

    move v2, v4

    :goto_0
    if-ge v2, p1, :cond_1

    invoke-virtual {p0, v2}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v6

    sget-object v7, Lge;->a:Landroid/util/SparseIntArray;

    invoke-virtual {v7, v6}, Landroid/util/SparseIntArray;->get(I)I

    move-result v7

    const-string v8, "ConstraintLayout"

    const/4 v9, 0x2

    const/4 v10, -0x2

    packed-switch v7, :pswitch_data_0

    packed-switch v7, :pswitch_data_1

    packed-switch v7, :pswitch_data_2

    goto/16 :goto_1

    :pswitch_0
    iget-boolean v7, v0, Lhe;->d:Z

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v6

    iput-boolean v6, v0, Lhe;->d:Z

    goto/16 :goto_1

    :pswitch_1
    iget v7, v0, Lhe;->Z:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->Z:I

    goto/16 :goto_1

    :pswitch_2
    invoke-static {v0, p0, v6, v3}, Lte;->g(Ljava/lang/Object;Landroid/content/res/TypedArray;II)V

    goto/16 :goto_1

    :pswitch_3
    invoke-static {v0, p0, v6, v4}, Lte;->g(Ljava/lang/Object;Landroid/content/res/TypedArray;II)V

    goto/16 :goto_1

    :pswitch_4
    iget v7, v0, Lhe;->C:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v0, Lhe;->C:I

    goto/16 :goto_1

    :pswitch_5
    iget v7, v0, Lhe;->D:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v0, Lhe;->D:I

    goto/16 :goto_1

    :pswitch_6
    iget v7, v0, Lhe;->o:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->o:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->o:I

    goto/16 :goto_1

    :pswitch_7
    iget v7, v0, Lhe;->n:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->n:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->n:I

    goto/16 :goto_1

    :pswitch_8
    invoke-virtual {p0, v6}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v0, Lhe;->Y:Ljava/lang/String;

    goto/16 :goto_1

    :pswitch_9
    iget v7, v0, Lhe;->U:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v6

    iput v6, v0, Lhe;->U:I

    goto/16 :goto_1

    :pswitch_a
    iget v7, v0, Lhe;->T:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v6

    iput v6, v0, Lhe;->T:I

    goto/16 :goto_1

    :pswitch_b
    invoke-virtual {p0, v6, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->K:I

    goto/16 :goto_1

    :pswitch_c
    invoke-virtual {p0, v6, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->J:I

    goto/16 :goto_1

    :pswitch_d
    iget v7, v0, Lhe;->I:F

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v0, Lhe;->I:F

    goto/16 :goto_1

    :pswitch_e
    iget v7, v0, Lhe;->H:F

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v0, Lhe;->H:F

    goto/16 :goto_1

    :pswitch_f
    invoke-virtual {p0, v6}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lte;->h(Lhe;Ljava/lang/String;)V

    goto/16 :goto_1

    :pswitch_10
    iget v7, v0, Lhe;->S:F

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Lhe;->S:F

    iput v9, v0, Lhe;->M:I

    goto/16 :goto_1

    :pswitch_11
    :try_start_0
    iget v7, v0, Lhe;->Q:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v7

    iput v7, v0, Lhe;->Q:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    :catch_0
    iget v7, v0, Lhe;->Q:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    if-ne v6, v10, :cond_0

    iput v10, v0, Lhe;->Q:I

    goto/16 :goto_1

    :pswitch_12
    :try_start_1
    iget v7, v0, Lhe;->O:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v7

    iput v7, v0, Lhe;->O:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_1

    :catch_1
    iget v7, v0, Lhe;->O:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    if-ne v6, v10, :cond_0

    iput v10, v0, Lhe;->O:I

    goto/16 :goto_1

    :pswitch_13
    iget v7, v0, Lhe;->R:F

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Lhe;->R:F

    iput v9, v0, Lhe;->L:I

    goto/16 :goto_1

    :pswitch_14
    :try_start_2
    iget v7, v0, Lhe;->P:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v7

    iput v7, v0, Lhe;->P:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto/16 :goto_1

    :catch_2
    iget v7, v0, Lhe;->P:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    if-ne v6, v10, :cond_0

    iput v10, v0, Lhe;->P:I

    goto/16 :goto_1

    :pswitch_15
    :try_start_3
    iget v7, v0, Lhe;->N:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v7

    iput v7, v0, Lhe;->N:I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto/16 :goto_1

    :catch_3
    iget v7, v0, Lhe;->N:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    if-ne v6, v10, :cond_0

    iput v10, v0, Lhe;->N:I

    goto/16 :goto_1

    :pswitch_16
    invoke-virtual {p0, v6, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->M:I

    if-ne v6, v3, :cond_0

    const-string v6, "layout_constraintHeight_default=\"wrap\" is deprecated.\nUse layout_height=\"WRAP_CONTENT\" and layout_constrainedHeight=\"true\" instead."

    invoke-static {v8, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    :pswitch_17
    invoke-virtual {p0, v6, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->L:I

    if-ne v6, v3, :cond_0

    const-string v6, "layout_constraintWidth_default=\"wrap\" is deprecated.\nUse layout_width=\"WRAP_CONTENT\" and layout_constrainedWidth=\"true\" instead."

    invoke-static {v8, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    :pswitch_18
    iget v7, v0, Lhe;->F:F

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v0, Lhe;->F:F

    goto/16 :goto_1

    :pswitch_19
    iget v7, v0, Lhe;->E:F

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v0, Lhe;->E:F

    goto/16 :goto_1

    :pswitch_1a
    iget-boolean v7, v0, Lhe;->X:Z

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v6

    iput-boolean v6, v0, Lhe;->X:Z

    goto/16 :goto_1

    :pswitch_1b
    iget-boolean v7, v0, Lhe;->W:Z

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v6

    iput-boolean v6, v0, Lhe;->W:Z

    goto/16 :goto_1

    :pswitch_1c
    iget v7, v0, Lhe;->B:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v0, Lhe;->B:I

    goto/16 :goto_1

    :pswitch_1d
    iget v7, v0, Lhe;->A:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v0, Lhe;->A:I

    goto/16 :goto_1

    :pswitch_1e
    iget v7, v0, Lhe;->z:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v0, Lhe;->z:I

    goto/16 :goto_1

    :pswitch_1f
    iget v7, v0, Lhe;->y:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v0, Lhe;->y:I

    goto/16 :goto_1

    :pswitch_20
    iget v7, v0, Lhe;->x:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v0, Lhe;->x:I

    goto/16 :goto_1

    :pswitch_21
    iget v7, v0, Lhe;->w:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v0, Lhe;->w:I

    goto/16 :goto_1

    :pswitch_22
    iget v7, v0, Lhe;->v:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->v:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->v:I

    goto/16 :goto_1

    :pswitch_23
    iget v7, v0, Lhe;->u:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->u:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->u:I

    goto/16 :goto_1

    :pswitch_24
    iget v7, v0, Lhe;->t:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->t:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->t:I

    goto/16 :goto_1

    :pswitch_25
    iget v7, v0, Lhe;->s:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->s:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->s:I

    goto/16 :goto_1

    :pswitch_26
    iget v7, v0, Lhe;->m:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->m:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->m:I

    goto/16 :goto_1

    :pswitch_27
    iget v7, v0, Lhe;->l:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->l:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->l:I

    goto/16 :goto_1

    :pswitch_28
    iget v7, v0, Lhe;->k:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->k:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->k:I

    goto/16 :goto_1

    :pswitch_29
    iget v7, v0, Lhe;->j:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->j:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->j:I

    goto/16 :goto_1

    :pswitch_2a
    iget v7, v0, Lhe;->i:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->i:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->i:I

    goto/16 :goto_1

    :pswitch_2b
    iget v7, v0, Lhe;->h:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->h:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->h:I

    goto/16 :goto_1

    :pswitch_2c
    iget v7, v0, Lhe;->g:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->g:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->g:I

    goto/16 :goto_1

    :pswitch_2d
    iget v7, v0, Lhe;->f:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->f:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->f:I

    goto :goto_1

    :pswitch_2e
    iget v7, v0, Lhe;->e:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->e:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->e:I

    goto :goto_1

    :pswitch_2f
    iget v7, v0, Lhe;->c:F

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v0, Lhe;->c:F

    goto :goto_1

    :pswitch_30
    iget v7, v0, Lhe;->b:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v6

    iput v6, v0, Lhe;->b:I

    goto :goto_1

    :pswitch_31
    iget v7, v0, Lhe;->a:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v6

    iput v6, v0, Lhe;->a:I

    goto :goto_1

    :pswitch_32
    iget v7, v0, Lhe;->r:F

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    const/high16 v7, 0x43b40000    # 360.0f

    rem-float/2addr v6, v7

    iput v6, v0, Lhe;->r:F

    cmpg-float v8, v6, v5

    if-gez v8, :cond_0

    sub-float v6, v7, v6

    rem-float/2addr v6, v7

    iput v6, v0, Lhe;->r:F

    goto :goto_1

    :pswitch_33
    iget v7, v0, Lhe;->q:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v0, Lhe;->q:I

    goto :goto_1

    :pswitch_34
    iget v7, v0, Lhe;->p:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v0, Lhe;->p:I

    if-ne v7, v1, :cond_0

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->p:I

    goto :goto_1

    :pswitch_35
    iget v7, v0, Lhe;->V:I

    invoke-virtual {p0, v6, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v0, Lhe;->V:I

    :cond_0
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {v0}, Lhe;->a()V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x2c
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x40
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getDesignInformation(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    if-nez p1, :cond_0

    instance-of p1, p2, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p2, Ljava/lang/String;

    iget-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDesignIds:Ljava/util/HashMap;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDesignIds:Ljava/util/HashMap;

    invoke-virtual {p0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMaxHeight()I
    .locals 0

    iget p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxHeight:I

    return p0
.end method

.method public getMaxWidth()I
    .locals 0

    iget p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxWidth:I

    return p0
.end method

.method public getMinHeight()I
    .locals 0

    iget p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinHeight:I

    return p0
.end method

.method public getMinWidth()I
    .locals 0

    iget p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinWidth:I

    return p0
.end method

.method public getOptimizationLevel()I
    .locals 0

    iget-object p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget p0, p0, Lve;->D0:I

    return p0
.end method

.method public getSceneString()Ljava/lang/String;
    .locals 10

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget-object v2, v1, Lue;->j:Ljava/lang/String;

    const/4 v3, -0x1

    if-nez v2, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    if-eq v1, v3, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iput-object v1, v2, Lue;->j:Ljava/lang/String;

    move-object v1, v2

    goto :goto_0

    :cond_0
    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    const-string v2, "parent"

    iput-object v2, v1, Lue;->j:Ljava/lang/String;

    :cond_1
    :goto_0
    iget-object v2, v1, Lue;->h0:Ljava/lang/String;

    const-string v4, " setDebugName "

    const-string v5, "ConstraintLayout"

    if-nez v2, :cond_2

    iget-object v2, v1, Lue;->j:Ljava/lang/String;

    iput-object v2, v1, Lue;->h0:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget-object v2, v2, Lue;->h0:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget-object v1, v1, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v6, 0x0

    :cond_3
    :goto_1
    if-ge v6, v2, :cond_5

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lue;

    iget-object v8, v7, Lue;->f0:Landroid/view/View;

    if-eqz v8, :cond_3

    iget-object v9, v7, Lue;->j:Ljava/lang/String;

    if-nez v9, :cond_4

    invoke-virtual {v8}, Landroid/view/View;->getId()I

    move-result v8

    if-eq v8, v3, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lue;->j:Ljava/lang/String;

    :cond_4
    iget-object v8, v7, Lue;->h0:Ljava/lang/String;

    if-nez v8, :cond_3

    iget-object v8, v7, Lue;->j:Ljava/lang/String;

    iput-object v8, v7, Lue;->h0:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v7, Lue;->h0:Ljava/lang/String;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_5
    iget-object p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    invoke-virtual {p0, v0}, Lve;->n(Ljava/lang/StringBuilder;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getViewById(I)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mChildrenByIds:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method

.method public final getViewWidget(Landroid/view/View;)Lue;
    .locals 1

    if-ne p1, p0, :cond_0

    iget-object p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    return-object p0

    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Lhe;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Lhe;

    iget-object p0, p0, Lhe;->p0:Lue;

    return-object p0

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/constraintlayout/widget/ConstraintLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    instance-of p0, p0, Lhe;

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Lhe;

    iget-object p0, p0, Lhe;->p0:Lue;

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public isRtl()Z
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v1, 0x400000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutDirection()I

    move-result p0

    const/4 v0, 0x1

    if-ne v0, p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public loadLayoutDescription(I)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    :try_start_0
    new-instance v1, Lme;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p0, p1}, Lme;-><init>(Landroid/content/Context;Landroidx/constraintlayout/widget/ConstraintLayout;I)V

    iput-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintLayoutSpec:Lme;
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintLayoutSpec:Lme;

    return-void

    :cond_0
    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintLayoutSpec:Lme;

    return-void
.end method

.method public onLayout(ZIIII)V
    .locals 4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result p2

    const/4 p3, 0x0

    move p4, p3

    :goto_0
    if-ge p4, p1, :cond_1

    invoke-virtual {p0, p4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    invoke-virtual {p5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lhe;

    iget-object v1, v0, Lhe;->p0:Lue;

    invoke-virtual {p5}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_0

    iget-boolean v2, v0, Lhe;->d0:Z

    if-nez v2, :cond_0

    iget-boolean v0, v0, Lhe;->e0:Z

    if-nez v0, :cond_0

    if-nez p2, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, Lue;->r()I

    move-result v0

    invoke-virtual {v1}, Lue;->s()I

    move-result v2

    invoke-virtual {v1}, Lue;->q()I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {v1}, Lue;->k()I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {p5, v0, v2, v3, v1}, Landroid/view/View;->layout(IIII)V

    :goto_1
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintHelpers:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_2

    :goto_2
    if-ge p3, p1, :cond_2

    iget-object p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintHelpers:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lfe;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method

.method public onMeasure(II)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v6, p1

    move/from16 v7, p2

    iget-boolean v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDirtyHierarchy:Z

    invoke-virtual/range {p0 .. p2}, Landroidx/constraintlayout/widget/ConstraintLayout;->dynamicUpdateConstraints(II)Z

    move-result v2

    or-int/2addr v1, v2

    iput-boolean v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDirtyHierarchy:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_1

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->isLayoutRequested()Z

    move-result v5

    if-eqz v5, :cond_0

    iput-boolean v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDirtyHierarchy:Z

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    iput v6, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOnMeasureWidthMeasureSpec:I

    iput v7, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOnMeasureHeightMeasureSpec:I

    iget-object v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    invoke-virtual {v0}, Landroidx/constraintlayout/widget/ConstraintLayout;->isRtl()Z

    move-result v4

    iput-boolean v4, v1, Lve;->v0:Z

    iget-boolean v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDirtyHierarchy:Z

    if-eqz v1, :cond_1c

    iput-boolean v3, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDirtyHierarchy:Z

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    move v4, v3

    :goto_2
    if-ge v4, v1, :cond_3

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->isLayoutRequested()Z

    move-result v5

    if-eqz v5, :cond_2

    move v8, v2

    goto :goto_3

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    move v8, v3

    :goto_3
    if-eqz v8, :cond_1b

    invoke-virtual {v0}, Landroid/view/View;->isInEditMode()Z

    move-result v1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    move v4, v3

    :goto_4
    if-ge v4, v9, :cond_5

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->getViewWidget(Landroid/view/View;)Lue;

    move-result-object v5

    if-nez v5, :cond_4

    goto :goto_5

    :cond_4
    invoke-virtual {v5}, Lue;->C()V

    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_5
    const/4 v4, 0x0

    const/4 v5, -0x1

    if-eqz v1, :cond_b

    move v10, v3

    :goto_6
    if-ge v10, v9, :cond_b

    invoke-virtual {v0, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    :try_start_0
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v11}, Landroid/view/View;->getId()I

    move-result v13

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11}, Landroid/view/View;->getId()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v0, v3, v12, v13}, Landroidx/constraintlayout/widget/ConstraintLayout;->setDesignInformation(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v13, 0x2f

    invoke-virtual {v12, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    if-eq v13, v5, :cond_6

    add-int/lit8 v13, v13, 0x1

    invoke-virtual {v12, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    :cond_6
    invoke-virtual {v11}, Landroid/view/View;->getId()I

    move-result v11

    if-nez v11, :cond_7

    iget-object v11, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    goto :goto_7

    :cond_7
    iget-object v13, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mChildrenByIds:Landroid/util/SparseArray;

    invoke-virtual {v13, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/view/View;

    if-nez v13, :cond_8

    invoke-virtual {v0, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    if-eqz v13, :cond_8

    if-eq v13, v0, :cond_8

    invoke-virtual {v13}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v11

    if-ne v11, v0, :cond_8

    invoke-virtual {v0, v13}, Landroidx/constraintlayout/widget/ConstraintLayout;->onViewAdded(Landroid/view/View;)V

    :cond_8
    if-ne v13, v0, :cond_9

    iget-object v11, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    goto :goto_7

    :cond_9
    if-nez v13, :cond_a

    move-object v11, v4

    goto :goto_7

    :cond_a
    invoke-virtual {v13}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Lhe;

    iget-object v11, v11, Lhe;->p0:Lue;

    :goto_7
    iput-object v12, v11, Lue;->h0:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    :cond_b
    iget v10, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintSetId:I

    if-eq v10, v5, :cond_c

    move v5, v3

    :goto_8
    if-ge v5, v9, :cond_c

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/View;->getId()I

    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    :cond_c
    iget-object v5, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintSet:Lte;

    if-eqz v5, :cond_d

    invoke-virtual {v5, v0}, Lte;->a(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    :cond_d
    iget-object v5, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget-object v5, v5, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    iget-object v5, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintHelpers:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lez v5, :cond_16

    move v10, v3

    :goto_9
    if-ge v10, v5, :cond_16

    iget-object v11, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintHelpers:Ljava/util/ArrayList;

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lfe;

    iget-object v12, v11, Lfe;->o:Ljava/util/HashMap;

    invoke-virtual {v11}, Landroid/view/View;->isInEditMode()Z

    move-result v13

    if-eqz v13, :cond_e

    iget-object v13, v11, Lfe;->i:Ljava/lang/String;

    invoke-virtual {v11, v13}, Lfe;->setIds(Ljava/lang/String;)V

    :cond_e
    iget-object v13, v11, Lfe;->g:Ldt;

    if-nez v13, :cond_f

    move/from16 v16, v2

    goto/16 :goto_d

    :cond_f
    iput v3, v13, Ldt;->r0:I

    iget-object v13, v13, Ldt;->q0:[Lue;

    invoke-static {v13, v4}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    move v13, v3

    :goto_a
    iget v14, v11, Lfe;->d:I

    if-ge v13, v14, :cond_15

    iget-object v14, v11, Lfe;->c:[I

    aget v14, v14, v13

    invoke-virtual {v0, v14}, Landroidx/constraintlayout/widget/ConstraintLayout;->getViewById(I)Landroid/view/View;

    move-result-object v15

    if-nez v15, :cond_10

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    move/from16 v16, v2

    invoke-virtual {v11, v0, v14}, Lfe;->f(Landroidx/constraintlayout/widget/ConstraintLayout;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_11

    iget-object v15, v11, Lfe;->c:[I

    aput v2, v15, v13

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v12, v15, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, v2}, Landroidx/constraintlayout/widget/ConstraintLayout;->getViewById(I)Landroid/view/View;

    move-result-object v15

    goto :goto_b

    :cond_10
    move/from16 v16, v2

    :cond_11
    :goto_b
    if-eqz v15, :cond_14

    iget-object v2, v11, Lfe;->g:Ldt;

    invoke-virtual {v0, v15}, Landroidx/constraintlayout/widget/ConstraintLayout;->getViewWidget(Landroid/view/View;)Lue;

    move-result-object v14

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eq v14, v2, :cond_14

    if-nez v14, :cond_12

    goto :goto_c

    :cond_12
    iget v15, v2, Ldt;->r0:I

    add-int/lit8 v15, v15, 0x1

    iget-object v4, v2, Ldt;->q0:[Lue;

    array-length v3, v4

    if-le v15, v3, :cond_13

    array-length v3, v4

    mul-int/lit8 v3, v3, 0x2

    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, [Lue;

    iput-object v4, v2, Ldt;->q0:[Lue;

    :cond_13
    iget v3, v2, Ldt;->r0:I

    aput-object v14, v4, v3

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Ldt;->r0:I

    :cond_14
    :goto_c
    add-int/lit8 v13, v13, 0x1

    move/from16 v2, v16

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto :goto_a

    :cond_15
    move/from16 v16, v2

    iget-object v2, v11, Lfe;->g:Ldt;

    invoke-virtual {v2}, Ldt;->S()V

    :goto_d
    add-int/lit8 v10, v10, 0x1

    move/from16 v2, v16

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto/16 :goto_9

    :cond_16
    const/4 v2, 0x0

    :goto_e
    if-ge v2, v9, :cond_17

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_17
    iget-object v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mTempMapIdToWidget:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->clear()V

    iget-object v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mTempMapIdToWidget:Landroid/util/SparseArray;

    iget-object v3, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iget-object v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mTempMapIdToWidget:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v3

    iget-object v5, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    invoke-virtual {v2, v3, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    move v2, v4

    :goto_f
    if-ge v2, v9, :cond_18

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroidx/constraintlayout/widget/ConstraintLayout;->getViewWidget(Landroid/view/View;)Lue;

    move-result-object v5

    iget-object v10, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mTempMapIdToWidget:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v10, v3, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_18
    move v10, v4

    :goto_10
    if-ge v10, v9, :cond_1b

    invoke-virtual {v0, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/constraintlayout/widget/ConstraintLayout;->getViewWidget(Landroid/view/View;)Lue;

    move-result-object v3

    if-nez v3, :cond_19

    goto :goto_11

    :cond_19
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Lhe;

    iget-object v5, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget-object v11, v5, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v11, v3, Lue;->T:Lve;

    if-eqz v11, :cond_1a

    iget-object v11, v11, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Lue;->C()V

    :cond_1a
    iput-object v5, v3, Lue;->T:Lve;

    iget-object v5, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mTempMapIdToWidget:Landroid/util/SparseArray;

    invoke-virtual/range {v0 .. v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->applyConstraintsFromLayoutParams(ZLandroid/view/View;Lue;Lhe;Landroid/util/SparseArray;)V

    :goto_11
    add-int/lit8 v10, v10, 0x1

    goto :goto_10

    :cond_1b
    if-eqz v8, :cond_1c

    iget-object v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget-object v2, v1, Lve;->r0:Ll90;

    invoke-virtual {v2, v1}, Ll90;->C(Lve;)V

    :cond_1c
    iget-object v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget-object v1, v1, Lve;->w0:Lhw;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOptimizationLevel:I

    invoke-virtual {v0, v1, v2, v6, v7}, Landroidx/constraintlayout/widget/ConstraintLayout;->resolveSystem(Lve;III)V

    iget-object v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    invoke-virtual {v1}, Lue;->q()I

    move-result v3

    iget-object v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    invoke-virtual {v1}, Lue;->k()I

    move-result v4

    iget-object v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget-boolean v5, v1, Lve;->E0:Z

    iget-boolean v1, v1, Lve;->F0:Z

    move v2, v6

    move v6, v1

    move v1, v2

    move v2, v7

    invoke-virtual/range {v0 .. v6}, Landroidx/constraintlayout/widget/ConstraintLayout;->resolveMeasuredDimension(IIIIZZ)V

    return-void
.end method

.method public onViewAdded(Landroid/view/View;)V
    .locals 3

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onViewAdded(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->getViewWidget(Landroid/view/View;)Lue;

    move-result-object v0

    instance-of v1, p1, Landroidx/constraintlayout/widget/Guideline;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    instance-of v0, v0, Lus;

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lhe;

    new-instance v1, Lus;

    invoke-direct {v1}, Lus;-><init>()V

    iput-object v1, v0, Lhe;->p0:Lue;

    iput-boolean v2, v0, Lhe;->d0:Z

    iget v0, v0, Lhe;->V:I

    invoke-virtual {v1, v0}, Lus;->S(I)V

    :cond_0
    instance-of v0, p1, Lfe;

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Lfe;

    invoke-virtual {v0}, Lfe;->i()V

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Lhe;

    iput-boolean v2, v1, Lhe;->e0:Z

    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintHelpers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintHelpers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mChildrenByIds:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDirtyHierarchy:Z

    return-void
.end method

.method public onViewRemoved(Landroid/view/View;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onViewRemoved(Landroid/view/View;)V

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mChildrenByIds:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->remove(I)V

    invoke-virtual {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->getViewWidget(Landroid/view/View;)Lue;

    move-result-object v0

    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iget-object v1, v1, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Lue;->C()V

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintHelpers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDirtyHierarchy:Z

    return-void
.end method

.method public parseLayoutDescription(I)V
    .locals 2

    new-instance v0, Lme;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0, p1}, Lme;-><init>(Landroid/content/Context;Landroidx/constraintlayout/widget/ConstraintLayout;I)V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintLayoutSpec:Lme;

    return-void
.end method

.method public removeValueModifier(Lje;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mModifiers:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public requestLayout()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDirtyHierarchy:Z

    const/4 v0, -0x1

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureWidth:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureHeight:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureWidthSize:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureHeightSize:I

    const/4 v0, 0x0

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureWidthMode:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureHeightMode:I

    invoke-super {p0}, Landroid/view/ViewGroup;->requestLayout()V

    return-void
.end method

.method public resolveMeasuredDimension(IIIIZZ)V
    .locals 2

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMeasurer:Lie;

    iget v1, v0, Lie;->e:I

    iget v0, v0, Lie;->d:I

    add-int/2addr p3, v0

    add-int/2addr p4, v1

    const/4 v0, 0x0

    invoke-static {p3, p1, v0}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result p1

    invoke-static {p4, p2, v0}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result p2

    const p3, 0xffffff

    and-int/2addr p1, p3

    and-int/2addr p2, p3

    iget p3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxWidth:I

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget p3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxHeight:I

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/high16 p3, 0x1000000

    if-eqz p5, :cond_0

    or-int/2addr p1, p3

    :cond_0
    if-eqz p6, :cond_1

    or-int/2addr p2, p3

    :cond_1
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureWidth:I

    iput p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLastMeasureHeight:I

    return-void
.end method

.method public resolveSystem(Lve;III)V
    .locals 27

    move/from16 v6, p2

    invoke-static/range {p3 .. p3}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    invoke-static/range {p3 .. p3}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-static/range {p4 .. p4}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v4

    invoke-static/range {p4 .. p4}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    const/4 v7, 0x0

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int v5, v8, v3

    invoke-direct/range {p0 .. p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->getPaddingWidth()I

    move-result v9

    move-object/from16 v10, p0

    iget-object v11, v10, Landroidx/constraintlayout/widget/ConstraintLayout;->mMeasurer:Lie;

    iput v8, v11, Lie;->b:I

    iput v3, v11, Lie;->c:I

    iput v9, v11, Lie;->d:I

    iput v5, v11, Lie;->e:I

    move/from16 v3, p3

    iput v3, v11, Lie;->f:I

    move/from16 v3, p4

    iput v3, v11, Lie;->g:I

    invoke-virtual {v10}, Landroid/view/View;->getPaddingStart()I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v10}, Landroid/view/View;->getPaddingEnd()I

    move-result v11

    invoke-static {v7, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    if-gtz v3, :cond_2

    if-lez v11, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v10}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    :cond_1
    move v11, v3

    goto :goto_1

    :cond_2
    :goto_0
    invoke-virtual {v10}, Landroidx/constraintlayout/widget/ConstraintLayout;->isRtl()Z

    move-result v12

    if-eqz v12, :cond_1

    :goto_1
    sub-int v3, v0, v9

    sub-int v5, v1, v5

    move-object/from16 v1, p1

    move-object v0, v10

    invoke-virtual/range {v0 .. v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->setSelfDimensionBehaviour(Lve;IIII)V

    iput v11, v1, Lve;->x0:I

    iget-object v0, v1, Lve;->s0:Lii;

    iput v8, v1, Lve;->y0:I

    iget-object v8, v1, Lve;->r0:Ll90;

    iget-object v9, v8, Ll90;->c:Ljava/lang/Object;

    check-cast v9, Lve;

    iget-object v10, v8, Ll90;->a:Ljava/lang/Object;

    check-cast v10, Ljava/util/ArrayList;

    iget-object v11, v1, Lve;->u0:Lie;

    iget-object v12, v1, Lue;->C:[I

    iget-object v13, v1, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    invoke-virtual {v1}, Lue;->q()I

    move-result v14

    invoke-virtual {v1}, Lue;->k()I

    move-result v15

    move/from16 v16, v7

    const/16 v7, 0x80

    invoke-static {v6, v7}, Llq0;->n(II)Z

    move-result v7

    move-object/from16 p0, v12

    const/16 p3, 0x1

    const/16 v12, 0x40

    if-nez v7, :cond_4

    invoke-static {v6, v12}, Llq0;->n(II)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_2

    :cond_3
    move/from16 v6, v16

    goto :goto_3

    :cond_4
    :goto_2
    move/from16 v6, p3

    :goto_3
    const/16 v17, 0x0

    if-eqz v6, :cond_d

    move/from16 v12, v16

    :goto_4
    if-ge v12, v13, :cond_d

    move/from16 v18, v6

    iget-object v6, v1, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lue;

    move/from16 v19, v12

    iget-object v12, v6, Lue;->p0:[I

    move-object/from16 v20, v12

    aget v12, v20, v16

    move/from16 v21, v13

    const/4 v13, 0x3

    if-ne v12, v13, :cond_5

    move/from16 v22, p3

    goto :goto_5

    :cond_5
    move/from16 v22, v16

    :goto_5
    aget v12, v20, p3

    if-ne v12, v13, :cond_6

    move/from16 v12, p3

    goto :goto_6

    :cond_6
    move/from16 v12, v16

    :goto_6
    if-eqz v22, :cond_7

    if-eqz v12, :cond_7

    iget v12, v6, Lue;->W:F

    cmpl-float v12, v12, v17

    if-lez v12, :cond_7

    move/from16 v12, p3

    goto :goto_7

    :cond_7
    move/from16 v12, v16

    :goto_7
    invoke-virtual {v6}, Lue;->x()Z

    move-result v13

    if-eqz v13, :cond_9

    if-eqz v12, :cond_9

    :cond_8
    :goto_8
    move/from16 v18, v16

    goto :goto_9

    :cond_9
    invoke-virtual {v6}, Lue;->y()Z

    move-result v13

    if-eqz v13, :cond_a

    if-eqz v12, :cond_a

    goto :goto_8

    :cond_a
    instance-of v12, v6, Lco;

    if-eqz v12, :cond_b

    goto :goto_8

    :cond_b
    invoke-virtual {v6}, Lue;->x()Z

    move-result v12

    if-nez v12, :cond_8

    invoke-virtual {v6}, Lue;->y()Z

    move-result v6

    if-eqz v6, :cond_c

    goto :goto_8

    :cond_c
    add-int/lit8 v12, v19, 0x1

    move/from16 v6, v18

    move/from16 v13, v21

    goto :goto_4

    :cond_d
    move/from16 v18, v6

    move/from16 v21, v13

    :goto_9
    const/high16 v6, 0x40000000    # 2.0f

    if-ne v2, v6, :cond_e

    if-eq v4, v6, :cond_f

    :cond_e
    if-eqz v7, :cond_10

    :cond_f
    move/from16 v12, p3

    goto :goto_a

    :cond_10
    move/from16 v12, v16

    :goto_a
    and-int v12, v18, v12

    if-eqz v12, :cond_30

    aget v13, p0, v16

    invoke-static {v13, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    aget v13, p0, p3

    invoke-static {v13, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ne v2, v6, :cond_11

    invoke-virtual {v1}, Lue;->q()I

    move-result v13

    if-eq v13, v3, :cond_11

    invoke-virtual {v1, v3}, Lue;->O(I)V

    move/from16 v3, p3

    iput-boolean v3, v0, Lii;->a:Z

    goto :goto_b

    :cond_11
    move/from16 v3, p3

    :goto_b
    if-ne v4, v6, :cond_12

    invoke-virtual {v1}, Lue;->k()I

    move-result v13

    if-eq v13, v5, :cond_12

    invoke-virtual {v1, v5}, Lue;->L(I)V

    iput-boolean v3, v0, Lii;->a:Z

    :cond_12
    if-ne v2, v6, :cond_29

    if-ne v4, v6, :cond_29

    iget-object v3, v0, Lii;->e:Ljava/util/List;

    check-cast v3, Ljava/util/ArrayList;

    iget-object v5, v0, Lii;->c:Ljava/lang/Object;

    check-cast v5, Lve;

    iget-boolean v13, v0, Lii;->a:Z

    if-nez v13, :cond_14

    iget-boolean v13, v0, Lii;->b:Z

    if-eqz v13, :cond_13

    goto :goto_c

    :cond_13
    move/from16 v20, v12

    move/from16 v12, v16

    goto :goto_e

    :cond_14
    :goto_c
    iget-object v13, v5, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v6

    move/from16 v20, v12

    move/from16 v12, v16

    :goto_d
    if-ge v12, v6, :cond_15

    invoke-virtual {v13, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v22

    add-int/lit8 v12, v12, 0x1

    move/from16 v23, v6

    move-object/from16 v6, v22

    check-cast v6, Lue;

    invoke-virtual {v6}, Lue;->h()V

    move/from16 v22, v12

    move/from16 v12, v16

    iput-boolean v12, v6, Lue;->a:Z

    iget-object v12, v6, Lue;->d:Lft;

    invoke-virtual {v12}, Lft;->n()V

    iget-object v6, v6, Lue;->e:Lxl0;

    invoke-virtual {v6}, Lxl0;->m()V

    move/from16 v12, v22

    move/from16 v6, v23

    const/16 v16, 0x0

    goto :goto_d

    :cond_15
    invoke-virtual {v5}, Lue;->h()V

    const/4 v12, 0x0

    iput-boolean v12, v5, Lue;->a:Z

    iget-object v6, v5, Lue;->d:Lft;

    invoke-virtual {v6}, Lft;->n()V

    iget-object v6, v5, Lue;->e:Lxl0;

    invoke-virtual {v6}, Lxl0;->m()V

    iput-boolean v12, v0, Lii;->b:Z

    :goto_e
    iget-object v6, v0, Lii;->d:Ljava/lang/Object;

    check-cast v6, Lve;

    invoke-virtual {v0, v6}, Lii;->b(Lve;)V

    iput v12, v5, Lue;->Y:I

    iget-object v6, v5, Lue;->p0:[I

    iput v12, v5, Lue;->Z:I

    invoke-virtual {v5, v12}, Lue;->j(I)I

    move-result v13

    move-object/from16 v22, v6

    const/4 v12, 0x1

    invoke-virtual {v5, v12}, Lue;->j(I)I

    move-result v6

    iget-boolean v12, v0, Lii;->a:Z

    if-eqz v12, :cond_16

    invoke-virtual {v0}, Lii;->c()V

    :cond_16
    invoke-virtual {v5}, Lue;->r()I

    move-result v12

    move-object/from16 v23, v11

    invoke-virtual {v5}, Lue;->s()I

    move-result v11

    move-object/from16 v24, v10

    iget-object v10, v5, Lue;->d:Lft;

    iget-object v10, v10, Lio0;->h:Lji;

    invoke-virtual {v10, v12}, Lji;->d(I)V

    iget-object v10, v5, Lue;->e:Lxl0;

    iget-object v10, v10, Lio0;->h:Lji;

    invoke-virtual {v10, v11}, Lji;->d(I)V

    invoke-virtual {v0}, Lii;->i()V

    const/4 v10, 0x2

    if-eq v13, v10, :cond_19

    if-ne v6, v10, :cond_17

    goto :goto_10

    :cond_17
    move/from16 v25, v11

    :cond_18
    const/4 v10, 0x1

    :goto_f
    const/16 v16, 0x0

    goto :goto_12

    :cond_19
    :goto_10
    if-eqz v7, :cond_1b

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v10

    move/from16 v25, v11

    const/4 v11, 0x0

    :cond_1a
    if-ge v11, v10, :cond_1c

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v26

    add-int/lit8 v11, v11, 0x1

    check-cast v26, Lio0;

    invoke-virtual/range {v26 .. v26}, Lio0;->k()Z

    move-result v26

    if-nez v26, :cond_1a

    const/4 v7, 0x0

    goto :goto_11

    :cond_1b
    move/from16 v25, v11

    :cond_1c
    :goto_11
    if-eqz v7, :cond_1d

    const/4 v10, 0x2

    if-ne v13, v10, :cond_1d

    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Lue;->M(I)V

    const/4 v10, 0x0

    invoke-virtual {v0, v5, v10}, Lii;->d(Lve;I)I

    move-result v11

    invoke-virtual {v5, v11}, Lue;->O(I)V

    iget-object v10, v5, Lue;->d:Lft;

    iget-object v10, v10, Lio0;->e:Lti;

    invoke-virtual {v5}, Lue;->q()I

    move-result v11

    invoke-virtual {v10, v11}, Lti;->d(I)V

    :cond_1d
    if-eqz v7, :cond_18

    const/4 v10, 0x2

    if-ne v6, v10, :cond_18

    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Lue;->N(I)V

    invoke-virtual {v0, v5, v10}, Lii;->d(Lve;I)I

    move-result v7

    invoke-virtual {v5, v7}, Lue;->L(I)V

    iget-object v7, v5, Lue;->e:Lxl0;

    iget-object v7, v7, Lio0;->e:Lti;

    invoke-virtual {v5}, Lue;->k()I

    move-result v11

    invoke-virtual {v7, v11}, Lti;->d(I)V

    goto :goto_f

    :goto_12
    aget v7, v22, v16

    if-eq v7, v10, :cond_1f

    const/4 v10, 0x4

    if-ne v7, v10, :cond_1e

    goto :goto_13

    :cond_1e
    const/4 v0, 0x0

    goto :goto_14

    :cond_1f
    :goto_13
    invoke-virtual {v5}, Lue;->q()I

    move-result v7

    add-int/2addr v7, v12

    iget-object v10, v5, Lue;->d:Lft;

    iget-object v10, v10, Lio0;->i:Lji;

    invoke-virtual {v10, v7}, Lji;->d(I)V

    iget-object v10, v5, Lue;->d:Lft;

    iget-object v10, v10, Lio0;->e:Lti;

    sub-int/2addr v7, v12

    invoke-virtual {v10, v7}, Lti;->d(I)V

    invoke-virtual {v0}, Lii;->i()V

    const/4 v10, 0x1

    aget v7, v22, v10

    if-eq v7, v10, :cond_20

    const/4 v10, 0x4

    if-ne v7, v10, :cond_21

    :cond_20
    invoke-virtual {v5}, Lue;->k()I

    move-result v7

    add-int v7, v7, v25

    iget-object v10, v5, Lue;->e:Lxl0;

    iget-object v10, v10, Lio0;->i:Lji;

    invoke-virtual {v10, v7}, Lji;->d(I)V

    iget-object v10, v5, Lue;->e:Lxl0;

    iget-object v10, v10, Lio0;->e:Lti;

    sub-int v7, v7, v25

    invoke-virtual {v10, v7}, Lti;->d(I)V

    :cond_21
    invoke-virtual {v0}, Lii;->i()V

    const/4 v0, 0x1

    :goto_14
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v10, 0x0

    :goto_15
    if-ge v10, v7, :cond_23

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Lio0;

    iget-object v12, v11, Lio0;->b:Lue;

    if-ne v12, v5, :cond_22

    iget-boolean v12, v11, Lio0;->g:Z

    if-nez v12, :cond_22

    goto :goto_15

    :cond_22
    invoke-virtual {v11}, Lio0;->e()V

    goto :goto_15

    :cond_23
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v10, 0x0

    :cond_24
    :goto_16
    if-ge v10, v7, :cond_28

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Lio0;

    if-nez v0, :cond_25

    iget-object v12, v11, Lio0;->b:Lue;

    if-ne v12, v5, :cond_25

    goto :goto_16

    :cond_25
    iget-object v12, v11, Lio0;->h:Lji;

    iget-boolean v12, v12, Lji;->j:Z

    if-nez v12, :cond_26

    :goto_17
    const/4 v0, 0x0

    goto :goto_18

    :cond_26
    iget-object v12, v11, Lio0;->i:Lji;

    iget-boolean v12, v12, Lji;->j:Z

    if-nez v12, :cond_27

    instance-of v12, v11, Lvs;

    if-nez v12, :cond_27

    goto :goto_17

    :cond_27
    iget-object v12, v11, Lio0;->e:Lti;

    iget-boolean v12, v12, Lji;->j:Z

    if-nez v12, :cond_24

    instance-of v12, v11, Lva;

    if-nez v12, :cond_24

    instance-of v11, v11, Lvs;

    if-nez v11, :cond_24

    goto :goto_17

    :cond_28
    const/4 v0, 0x1

    :goto_18
    invoke-virtual {v5, v13}, Lue;->M(I)V

    invoke-virtual {v5, v6}, Lue;->N(I)V

    move v3, v0

    const/high16 v0, 0x40000000    # 2.0f

    const/4 v5, 0x2

    goto/16 :goto_1c

    :cond_29
    move-object/from16 v24, v10

    move-object/from16 v23, v11

    move/from16 v20, v12

    iget-object v3, v0, Lii;->c:Ljava/lang/Object;

    check-cast v3, Lve;

    iget-boolean v5, v0, Lii;->a:Z

    if-eqz v5, :cond_2b

    iget-object v5, v3, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v10, 0x0

    :goto_19
    if-ge v10, v6, :cond_2a

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Lue;

    invoke-virtual {v11}, Lue;->h()V

    const/4 v12, 0x0

    iput-boolean v12, v11, Lue;->a:Z

    iget-object v13, v11, Lue;->d:Lft;

    move-object/from16 v16, v5

    iget-object v5, v13, Lio0;->e:Lti;

    iput-boolean v12, v5, Lji;->j:Z

    iput-boolean v12, v13, Lio0;->g:Z

    invoke-virtual {v13}, Lft;->n()V

    iget-object v5, v11, Lue;->e:Lxl0;

    iget-object v11, v5, Lio0;->e:Lti;

    iput-boolean v12, v11, Lji;->j:Z

    iput-boolean v12, v5, Lio0;->g:Z

    invoke-virtual {v5}, Lxl0;->m()V

    move-object/from16 v5, v16

    goto :goto_19

    :cond_2a
    const/4 v12, 0x0

    invoke-virtual {v3}, Lue;->h()V

    iput-boolean v12, v3, Lue;->a:Z

    iget-object v5, v3, Lue;->d:Lft;

    iget-object v6, v5, Lio0;->e:Lti;

    iput-boolean v12, v6, Lji;->j:Z

    iput-boolean v12, v5, Lio0;->g:Z

    invoke-virtual {v5}, Lft;->n()V

    iget-object v5, v3, Lue;->e:Lxl0;

    iget-object v6, v5, Lio0;->e:Lti;

    iput-boolean v12, v6, Lji;->j:Z

    iput-boolean v12, v5, Lio0;->g:Z

    invoke-virtual {v5}, Lxl0;->m()V

    invoke-virtual {v0}, Lii;->c()V

    goto :goto_1a

    :cond_2b
    const/4 v12, 0x0

    :goto_1a
    iget-object v5, v0, Lii;->d:Ljava/lang/Object;

    check-cast v5, Lve;

    invoke-virtual {v0, v5}, Lii;->b(Lve;)V

    iput v12, v3, Lue;->Y:I

    iput v12, v3, Lue;->Z:I

    iget-object v0, v3, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->h:Lji;

    invoke-virtual {v0, v12}, Lji;->d(I)V

    iget-object v0, v3, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->h:Lji;

    invoke-virtual {v0, v12}, Lji;->d(I)V

    const/high16 v0, 0x40000000    # 2.0f

    if-ne v2, v0, :cond_2c

    invoke-virtual {v1, v12, v7}, Lve;->T(IZ)Z

    move-result v3

    const/4 v5, 0x1

    goto :goto_1b

    :cond_2c
    const/4 v3, 0x1

    const/4 v5, 0x0

    :goto_1b
    if-ne v4, v0, :cond_2d

    const/4 v10, 0x1

    invoke-virtual {v1, v10, v7}, Lve;->T(IZ)Z

    move-result v6

    and-int/2addr v3, v6

    add-int/lit8 v5, v5, 0x1

    :cond_2d
    :goto_1c
    if-eqz v3, :cond_31

    if-ne v2, v0, :cond_2e

    const/4 v2, 0x1

    goto :goto_1d

    :cond_2e
    const/4 v2, 0x0

    :goto_1d
    if-ne v4, v0, :cond_2f

    const/4 v0, 0x1

    goto :goto_1e

    :cond_2f
    const/4 v0, 0x0

    :goto_1e
    invoke-virtual {v1, v2, v0}, Lve;->P(ZZ)V

    goto :goto_1f

    :cond_30
    move-object/from16 v24, v10

    move-object/from16 v23, v11

    move/from16 v20, v12

    const/4 v3, 0x0

    const/4 v5, 0x0

    :cond_31
    :goto_1f
    if-eqz v3, :cond_33

    const/4 v10, 0x2

    if-eq v5, v10, :cond_32

    goto :goto_20

    :cond_32
    return-void

    :cond_33
    :goto_20
    iget v0, v1, Lve;->D0:I

    if-lez v21, :cond_41

    iget-object v2, v1, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0x40

    invoke-virtual {v1, v3}, Lve;->W(I)Z

    move-result v3

    iget-object v4, v1, Lve;->u0:Lie;

    const/4 v12, 0x0

    :goto_21
    if-ge v12, v2, :cond_3f

    iget-object v5, v1, Lve;->q0:Ljava/util/ArrayList;

    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lue;

    instance-of v6, v5, Lus;

    if-eqz v6, :cond_34

    :goto_22
    const/4 v13, 0x3

    goto/16 :goto_25

    :cond_34
    instance-of v6, v5, Lp8;

    if-eqz v6, :cond_35

    goto :goto_22

    :cond_35
    iget-boolean v6, v5, Lue;->F:Z

    if-eqz v6, :cond_36

    goto :goto_22

    :cond_36
    if-eqz v3, :cond_37

    iget-object v6, v5, Lue;->d:Lft;

    if-eqz v6, :cond_37

    iget-object v7, v5, Lue;->e:Lxl0;

    if-eqz v7, :cond_37

    iget-object v6, v6, Lio0;->e:Lti;

    iget-boolean v6, v6, Lji;->j:Z

    if-eqz v6, :cond_37

    iget-object v6, v7, Lio0;->e:Lti;

    iget-boolean v6, v6, Lji;->j:Z

    if-eqz v6, :cond_37

    goto :goto_22

    :cond_37
    const/4 v10, 0x0

    invoke-virtual {v5, v10}, Lue;->j(I)I

    move-result v6

    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Lue;->j(I)I

    move-result v7

    const/4 v13, 0x3

    if-ne v6, v13, :cond_38

    iget v11, v5, Lue;->r:I

    if-eq v11, v10, :cond_38

    if-ne v7, v13, :cond_38

    iget v11, v5, Lue;->s:I

    if-eq v11, v10, :cond_38

    move v11, v10

    goto :goto_23

    :cond_38
    const/4 v11, 0x0

    :goto_23
    if-nez v11, :cond_3c

    invoke-virtual {v1, v10}, Lve;->W(I)Z

    move-result v13

    if-eqz v13, :cond_3c

    instance-of v10, v5, Lco;

    if-nez v10, :cond_3c

    const/4 v13, 0x3

    if-ne v6, v13, :cond_39

    iget v10, v5, Lue;->r:I

    if-nez v10, :cond_39

    if-eq v7, v13, :cond_39

    invoke-virtual {v5}, Lue;->x()Z

    move-result v10

    if-nez v10, :cond_39

    const/4 v11, 0x1

    :cond_39
    if-ne v7, v13, :cond_3a

    iget v10, v5, Lue;->s:I

    if-nez v10, :cond_3a

    if-eq v6, v13, :cond_3a

    invoke-virtual {v5}, Lue;->x()Z

    move-result v10

    if-nez v10, :cond_3a

    const/4 v11, 0x1

    :cond_3a
    if-eq v6, v13, :cond_3b

    if-ne v7, v13, :cond_3d

    :cond_3b
    iget v6, v5, Lue;->W:F

    cmpl-float v6, v6, v17

    if-lez v6, :cond_3d

    const/4 v11, 0x1

    goto :goto_24

    :cond_3c
    const/4 v13, 0x3

    :cond_3d
    :goto_24
    if-eqz v11, :cond_3e

    goto :goto_25

    :cond_3e
    const/4 v10, 0x0

    invoke-virtual {v8, v10, v4, v5}, Ll90;->x(ILie;Lue;)Z

    :goto_25
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_21

    :cond_3f
    iget-object v2, v4, Lie;->a:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    const/4 v12, 0x0

    :goto_26
    if-ge v12, v3, :cond_40

    invoke-virtual {v2, v12}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    add-int/lit8 v12, v12, 0x1

    goto :goto_26

    :cond_40
    invoke-static {v2}, Landroidx/constraintlayout/widget/ConstraintLayout;->access$200(Landroidx/constraintlayout/widget/ConstraintLayout;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_41

    const/4 v12, 0x0

    :goto_27
    if-ge v12, v3, :cond_41

    invoke-static {v2}, Landroidx/constraintlayout/widget/ConstraintLayout;->access$200(Landroidx/constraintlayout/widget/ConstraintLayout;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lfe;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v12, v12, 0x1

    goto :goto_27

    :cond_41
    invoke-virtual {v8, v1}, Ll90;->C(Lve;)V

    invoke-virtual/range {v24 .. v24}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v12, 0x0

    if-lez v21, :cond_42

    invoke-virtual {v8, v1, v12, v14, v15}, Ll90;->A(Lve;III)V

    :cond_42
    if-lez v2, :cond_58

    iget-object v3, v1, Lue;->p0:[I

    aget v4, v3, v12

    const/4 v10, 0x2

    if-ne v4, v10, :cond_43

    const/4 v4, 0x1

    :goto_28
    const/4 v5, 0x1

    goto :goto_29

    :cond_43
    move v4, v12

    goto :goto_28

    :goto_29
    aget v3, v3, v5

    if-ne v3, v10, :cond_44

    const/4 v3, 0x1

    goto :goto_2a

    :cond_44
    move v3, v12

    :goto_2a
    invoke-virtual {v1}, Lue;->q()I

    move-result v5

    iget v6, v9, Lue;->b0:I

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v1}, Lue;->k()I

    move-result v6

    iget v7, v9, Lue;->c0:I

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    move v7, v12

    move v9, v7

    :goto_2b
    if-ge v7, v2, :cond_4a

    move-object/from16 v11, v24

    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lue;

    instance-of v12, v13, Lco;

    if-nez v12, :cond_45

    move/from16 p2, v3

    move/from16 p4, v4

    move-object/from16 v3, v23

    goto/16 :goto_2c

    :cond_45
    invoke-virtual {v13}, Lue;->q()I

    move-result v12

    invoke-virtual {v13}, Lue;->k()I

    move-result v10

    move/from16 p2, v3

    move/from16 p4, v4

    move-object/from16 v3, v23

    const/4 v4, 0x1

    invoke-virtual {v8, v4, v3, v13}, Ll90;->x(ILie;Lue;)Z

    move-result v17

    or-int v4, v9, v17

    invoke-virtual {v13}, Lue;->q()I

    move-result v9

    move/from16 v17, v4

    invoke-virtual {v13}, Lue;->k()I

    move-result v4

    if-eq v9, v12, :cond_47

    invoke-virtual {v13, v9}, Lue;->O(I)V

    if-eqz p4, :cond_46

    invoke-virtual {v13}, Lue;->r()I

    move-result v9

    iget v12, v13, Lue;->U:I

    add-int/2addr v9, v12

    if-le v9, v5, :cond_46

    invoke-virtual {v13}, Lue;->r()I

    move-result v9

    iget v12, v13, Lue;->U:I

    add-int/2addr v9, v12

    const/4 v12, 0x4

    invoke-virtual {v13, v12}, Lue;->i(I)Lde;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lde;->e()I

    move-result v12

    add-int/2addr v12, v9

    invoke-static {v5, v12}, Ljava/lang/Math;->max(II)I

    move-result v5

    :cond_46
    const/16 v17, 0x1

    :cond_47
    if-eq v4, v10, :cond_49

    invoke-virtual {v13, v4}, Lue;->L(I)V

    if-eqz p2, :cond_48

    invoke-virtual {v13}, Lue;->s()I

    move-result v4

    iget v9, v13, Lue;->V:I

    add-int/2addr v4, v9

    if-le v4, v6, :cond_48

    invoke-virtual {v13}, Lue;->s()I

    move-result v4

    iget v9, v13, Lue;->V:I

    add-int/2addr v4, v9

    const/4 v9, 0x5

    invoke-virtual {v13, v9}, Lue;->i(I)Lde;

    move-result-object v9

    invoke-virtual {v9}, Lde;->e()I

    move-result v9

    add-int/2addr v9, v4

    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v6

    :cond_48
    const/16 v17, 0x1

    :cond_49
    check-cast v13, Lco;

    iget-boolean v4, v13, Lco;->y0:Z

    or-int v4, v17, v4

    move v9, v4

    :goto_2c
    add-int/lit8 v7, v7, 0x1

    move/from16 v4, p4

    move-object/from16 v23, v3

    move-object/from16 v24, v11

    const/4 v12, 0x0

    move/from16 v3, p2

    goto/16 :goto_2b

    :cond_4a
    move/from16 p2, v3

    move/from16 p4, v4

    move-object/from16 v11, v24

    const/4 v12, 0x0

    :goto_2d
    move-object/from16 v3, v23

    const/4 v10, 0x2

    if-ge v12, v10, :cond_58

    const/4 v4, 0x0

    :goto_2e
    if-ge v4, v2, :cond_57

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lue;

    instance-of v13, v7, Ldt;

    if-eqz v13, :cond_4b

    instance-of v13, v7, Lco;

    if-eqz v13, :cond_4f

    :cond_4b
    instance-of v13, v7, Lus;

    if-eqz v13, :cond_4c

    goto :goto_2f

    :cond_4c
    iget v13, v7, Lue;->g0:I

    const/16 v10, 0x8

    if-ne v13, v10, :cond_4d

    goto :goto_2f

    :cond_4d
    if-eqz v20, :cond_4e

    iget-object v10, v7, Lue;->d:Lft;

    iget-object v10, v10, Lio0;->e:Lti;

    iget-boolean v10, v10, Lji;->j:Z

    if-eqz v10, :cond_4e

    iget-object v10, v7, Lue;->e:Lxl0;

    iget-object v10, v10, Lio0;->e:Lti;

    iget-boolean v10, v10, Lji;->j:Z

    if-eqz v10, :cond_4e

    goto :goto_2f

    :cond_4e
    instance-of v10, v7, Lco;

    if-eqz v10, :cond_50

    :cond_4f
    :goto_2f
    move/from16 v17, v2

    move-object/from16 v23, v3

    move/from16 v21, v4

    const/4 v10, 0x4

    const/4 v13, 0x5

    goto/16 :goto_34

    :cond_50
    invoke-virtual {v7}, Lue;->q()I

    move-result v10

    invoke-virtual {v7}, Lue;->k()I

    move-result v13

    move/from16 v17, v2

    iget v2, v7, Lue;->a0:I

    move/from16 v21, v4

    const/4 v4, 0x1

    if-ne v12, v4, :cond_51

    const/4 v4, 0x2

    :cond_51
    invoke-virtual {v8, v4, v3, v7}, Ll90;->x(ILie;Lue;)Z

    move-result v4

    or-int/2addr v4, v9

    invoke-virtual {v7}, Lue;->q()I

    move-result v9

    move-object/from16 v23, v3

    invoke-virtual {v7}, Lue;->k()I

    move-result v3

    if-eq v9, v10, :cond_53

    invoke-virtual {v7, v9}, Lue;->O(I)V

    if-eqz p4, :cond_52

    invoke-virtual {v7}, Lue;->r()I

    move-result v4

    iget v9, v7, Lue;->U:I

    add-int/2addr v4, v9

    if-le v4, v5, :cond_52

    invoke-virtual {v7}, Lue;->r()I

    move-result v4

    iget v9, v7, Lue;->U:I

    add-int/2addr v4, v9

    const/4 v10, 0x4

    invoke-virtual {v7, v10}, Lue;->i(I)Lde;

    move-result-object v9

    invoke-virtual {v9}, Lde;->e()I

    move-result v9

    add-int/2addr v9, v4

    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v5

    goto :goto_30

    :cond_52
    const/4 v10, 0x4

    :goto_30
    const/4 v4, 0x1

    goto :goto_31

    :cond_53
    const/4 v10, 0x4

    :goto_31
    if-eq v3, v13, :cond_55

    invoke-virtual {v7, v3}, Lue;->L(I)V

    if-eqz p2, :cond_54

    invoke-virtual {v7}, Lue;->s()I

    move-result v3

    iget v4, v7, Lue;->V:I

    add-int/2addr v3, v4

    if-le v3, v6, :cond_54

    invoke-virtual {v7}, Lue;->s()I

    move-result v3

    iget v4, v7, Lue;->V:I

    add-int/2addr v3, v4

    const/4 v13, 0x5

    invoke-virtual {v7, v13}, Lue;->i(I)Lde;

    move-result-object v4

    invoke-virtual {v4}, Lde;->e()I

    move-result v4

    add-int/2addr v4, v3

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v6

    goto :goto_32

    :cond_54
    const/4 v13, 0x5

    :goto_32
    const/4 v3, 0x1

    goto :goto_33

    :cond_55
    const/4 v13, 0x5

    move v3, v4

    :goto_33
    iget-boolean v4, v7, Lue;->E:Z

    if-eqz v4, :cond_56

    iget v4, v7, Lue;->a0:I

    if-eq v2, v4, :cond_56

    const/4 v9, 0x1

    goto :goto_34

    :cond_56
    move v9, v3

    :goto_34
    add-int/lit8 v4, v21, 0x1

    move/from16 v2, v17

    move-object/from16 v3, v23

    const/4 v10, 0x2

    goto/16 :goto_2e

    :cond_57
    move/from16 v17, v2

    move-object/from16 v23, v3

    const/4 v10, 0x4

    const/4 v13, 0x5

    if-eqz v9, :cond_58

    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v8, v1, v12, v14, v15}, Ll90;->A(Lve;III)V

    move/from16 v2, v17

    const/4 v9, 0x0

    goto/16 :goto_2d

    :cond_58
    iput v0, v1, Lve;->D0:I

    const/16 v0, 0x200

    invoke-virtual {v1, v0}, Lve;->W(I)Z

    move-result v0

    sput-boolean v0, Lhw;->q:Z

    return-void
.end method

.method public setConstraintSet(Lte;)V
    .locals 0

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintSet:Lte;

    return-void
.end method

.method public setDesignInformation(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    if-nez p1, :cond_2

    instance-of p1, p2, Ljava/lang/String;

    if-eqz p1, :cond_2

    instance-of p1, p3, Ljava/lang/Integer;

    if-eqz p1, :cond_2

    iget-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDesignIds:Ljava/util/HashMap;

    if-nez p1, :cond_0

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDesignIds:Ljava/util/HashMap;

    :cond_0
    check-cast p2, Ljava/lang/String;

    const-string p1, "/"

    invoke-virtual {p2, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    :cond_1
    check-cast p3, Ljava/lang/Integer;

    iget-object p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mDesignIds:Ljava/util/HashMap;

    invoke-virtual {p0, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void
.end method

.method public setId(I)V
    .locals 2

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mChildrenByIds:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->remove(I)V

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setId(I)V

    iget-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mChildrenByIds:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {p1, v0, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public setMaxHeight(I)V
    .locals 1

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxHeight:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxHeight:I

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    return-void
.end method

.method public setMaxWidth(I)V
    .locals 1

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxWidth:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxWidth:I

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    return-void
.end method

.method public setMinHeight(I)V
    .locals 1

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinHeight:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinHeight:I

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    return-void
.end method

.method public setMinWidth(I)V
    .locals 1

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinWidth:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinWidth:I

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    return-void
.end method

.method public setOnConstraintsChanged(Lwe;)V
    .locals 0

    iget-object p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintLayoutSpec:Lme;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_0
    return-void
.end method

.method public setOptimizationLevel(I)V
    .locals 0

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mOptimizationLevel:I

    iget-object p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mLayoutWidget:Lve;

    iput p1, p0, Lve;->D0:I

    const/16 p1, 0x200

    invoke-virtual {p0, p1}, Lve;->W(I)Z

    move-result p0

    sput-boolean p0, Lhw;->q:Z

    return-void
.end method

.method public setSelfDimensionBehaviour(Lve;IIII)V
    .locals 8

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMeasurer:Lie;

    iget v1, v0, Lie;->e:I

    iget v0, v0, Lie;->d:I

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    const/high16 v4, 0x40000000    # 2.0f

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/high16 v7, -0x80000000

    if-eq p2, v7, :cond_4

    if-eqz p2, :cond_1

    if-eq p2, v4, :cond_0

    move p2, v3

    :goto_0
    move p3, v6

    goto :goto_2

    :cond_0
    iget p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxWidth:I

    sub-int/2addr p2, v0

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    move p2, v3

    goto :goto_2

    :cond_1
    if-nez v2, :cond_3

    iget p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinWidth:I

    invoke-static {v6, p2}, Ljava/lang/Math;->max(II)I

    move-result p3

    :cond_2
    :goto_1
    move p2, v5

    goto :goto_2

    :cond_3
    move p2, v5

    goto :goto_0

    :cond_4
    if-nez v2, :cond_2

    iget p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinWidth:I

    invoke-static {v6, p2}, Ljava/lang/Math;->max(II)I

    move-result p3

    goto :goto_1

    :goto_2
    if-eq p4, v7, :cond_8

    if-eqz p4, :cond_7

    if-eq p4, v4, :cond_6

    move v5, v3

    :cond_5
    move p5, v6

    goto :goto_3

    :cond_6
    iget p4, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxHeight:I

    sub-int/2addr p4, v1

    invoke-static {p4, p5}, Ljava/lang/Math;->min(II)I

    move-result p5

    move v5, v3

    goto :goto_3

    :cond_7
    if-nez v2, :cond_5

    iget p4, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinHeight:I

    invoke-static {v6, p4}, Ljava/lang/Math;->max(II)I

    move-result p5

    goto :goto_3

    :cond_8
    if-nez v2, :cond_9

    iget p4, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinHeight:I

    invoke-static {v6, p4}, Ljava/lang/Math;->max(II)I

    move-result p5

    :cond_9
    :goto_3
    invoke-virtual {p1}, Lue;->q()I

    move-result p4

    if-ne p3, p4, :cond_a

    invoke-virtual {p1}, Lue;->k()I

    move-result p4

    if-eq p5, p4, :cond_b

    :cond_a
    iget-object p4, p1, Lve;->s0:Lii;

    iput-boolean v3, p4, Lii;->b:Z

    :cond_b
    iput v6, p1, Lue;->Y:I

    iput v6, p1, Lue;->Z:I

    iget p4, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxWidth:I

    sub-int/2addr p4, v0

    iget-object v2, p1, Lue;->C:[I

    aput p4, v2, v6

    iget p4, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMaxHeight:I

    sub-int/2addr p4, v1

    aput p4, v2, v3

    iput v6, p1, Lue;->b0:I

    iput v6, p1, Lue;->c0:I

    invoke-virtual {p1, p2}, Lue;->M(I)V

    invoke-virtual {p1, p3}, Lue;->O(I)V

    invoke-virtual {p1, v5}, Lue;->N(I)V

    invoke-virtual {p1, p5}, Lue;->L(I)V

    iget p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinWidth:I

    sub-int/2addr p2, v0

    if-gez p2, :cond_c

    iput v6, p1, Lue;->b0:I

    goto :goto_4

    :cond_c
    iput p2, p1, Lue;->b0:I

    :goto_4
    iget p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mMinHeight:I

    sub-int/2addr p0, v1

    if-gez p0, :cond_d

    iput v6, p1, Lue;->c0:I

    return-void

    :cond_d
    iput p0, p1, Lue;->c0:I

    return-void
.end method

.method public setState(III)V
    .locals 7

    iget-object p0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->mConstraintLayoutSpec:Lme;

    if-eqz p0, :cond_e

    int-to-float p2, p2

    int-to-float p3, p3

    iget-object v0, p0, Lme;->a:Landroidx/constraintlayout/widget/ConstraintLayout;

    iget-object v1, p0, Lme;->d:Landroid/util/SparseArray;

    iget v2, p0, Lme;->b:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    if-ne v2, p1, :cond_8

    if-ne p1, v5, :cond_0

    invoke-virtual {v1, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lke;

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lke;

    :goto_0
    iget v1, p0, Lme;->c:I

    if-eq v1, v5, :cond_1

    iget-object v2, p1, Lke;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lle;

    invoke-virtual {v1, p2, p3}, Lle;->a(FF)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_9

    :cond_1
    iget-object v1, p1, Lke;->b:Ljava/util/ArrayList;

    :goto_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v4, v2, :cond_3

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lle;

    invoke-virtual {v2, p2, p3}, Lle;->a(FF)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    move v4, v5

    :goto_2
    iget-object p1, p1, Lke;->b:Ljava/util/ArrayList;

    iget p2, p0, Lme;->c:I

    if-ne p2, v4, :cond_4

    goto/16 :goto_9

    :cond_4
    if-ne v4, v5, :cond_5

    move-object p2, v3

    goto :goto_3

    :cond_5
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lle;

    iget-object p2, p2, Lle;->f:Lte;

    :goto_3
    if-ne v4, v5, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lle;

    iget p1, p1, Lle;->e:I

    :goto_4
    if-nez p2, :cond_7

    goto/16 :goto_9

    :cond_7
    iput v4, p0, Lme;->c:I

    invoke-virtual {p2, v0}, Lte;->a(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    invoke-virtual {v0, v3}, Landroidx/constraintlayout/widget/ConstraintLayout;->setConstraintSet(Lte;)V

    invoke-virtual {v0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    return-void

    :cond_8
    iput p1, p0, Lme;->b:I

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lke;

    iget-object v2, v1, Lke;->b:Ljava/util/ArrayList;

    :goto_5
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_a

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lle;

    invoke-virtual {v6, p2, p3}, Lle;->a(FF)Z

    move-result v6

    if-eqz v6, :cond_9

    goto :goto_6

    :cond_9
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_a
    move v4, v5

    :goto_6
    iget-object v2, v1, Lke;->b:Ljava/util/ArrayList;

    if-ne v4, v5, :cond_b

    iget-object v1, v1, Lke;->d:Lte;

    goto :goto_7

    :cond_b
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lle;

    iget-object v1, v1, Lle;->f:Lte;

    :goto_7
    if-ne v4, v5, :cond_c

    goto :goto_8

    :cond_c
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lle;

    iget v2, v2, Lle;->e:I

    :goto_8
    if-nez v1, :cond_d

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "NO Constraint set found ! id="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", dim ="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ConstraintLayoutStates"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_d
    iput v4, p0, Lme;->c:I

    invoke-virtual {v1, v0}, Lte;->a(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    invoke-virtual {v0, v3}, Landroidx/constraintlayout/widget/ConstraintLayout;->setConstraintSet(Lte;)V

    invoke-virtual {v0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    :cond_e
    :goto_9
    return-void
.end method

.method public shouldDelayChildPressedState()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
