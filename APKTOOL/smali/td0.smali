.class public final Ltd0;
.super Landroid/view/ViewGroup;
.source "MyBoy"


# static fields
.field public static final a0:Z


# instance fields
.field public I:Z

.field public J:I

.field public K:F

.field public L:F

.field public final M:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public N:Lqd0;

.field public final O:Ltm0;

.field public P:Z

.field public Q:Z

.field public final R:Landroid/graphics/Rect;

.field public final S:Ljava/util/ArrayList;

.field public T:I

.field public U:Lat;

.field public final V:Lx1;

.field public W:Llo;

.field public c:I

.field public d:I

.field public f:Landroid/graphics/drawable/Drawable;

.field public g:Landroid/graphics/drawable/Drawable;

.field public i:Z

.field public j:Landroid/view/View;

.field public o:F

.field public p:F

.field public q:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Ltd0;->a0:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput v1, p0, Ltd0;->c:I

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Ltd0;->o:F

    new-instance v2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v2, p0, Ltd0;->M:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v2, 0x1

    iput-boolean v2, p0, Ltd0;->Q:Z

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    iput-object v3, p0, Ltd0;->R:Landroid/graphics/Rect;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Ltd0;->S:Ljava/util/ArrayList;

    new-instance v3, Lx1;

    const/16 v4, 0x1c

    invoke-direct {v3, p0, v4}, Lx1;-><init>(Ljava/lang/Object;I)V

    iput-object v3, p0, Ltd0;->V:Lx1;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {p0, v1}, Landroid/view/View;->setWillNotDraw(Z)V

    new-instance v1, Lnd0;

    invoke-direct {v1, p0}, Lnd0;-><init>(Ltd0;)V

    invoke-static {p0, v1}, Lpm0;->o(Landroid/view/View;Lh0;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setImportantForAccessibility(I)V

    new-instance v1, Lod0;

    invoke-direct {v1, p0}, Lod0;-><init>(Ltd0;)V

    new-instance v2, Ltm0;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4, p0, v1}, Ltm0;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lsm0;)V

    iget v1, v2, Ltm0;->b:I

    int-to-float v1, v1

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v1

    float-to-int v1, v4

    iput v1, v2, Ltm0;->b:I

    iput-object v2, p0, Ltd0;->O:Ltm0;

    const/high16 v1, 0x43c80000    # 400.0f

    mul-float/2addr v3, v1

    iput v3, v2, Ltm0;->n:F

    sget v1, Lqo0;->a:I

    sget-object v1, Lso0;->H:Lro0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lgg0;

    sget v2, Lk3;->J:I

    :try_start_0
    invoke-static {}, Lxa0;->a()Landroidx/window/extensions/layout/WindowLayoutComponent;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v3, Lzm;

    invoke-direct {v3, v2}, Lzm;-><init>(Landroidx/window/extensions/layout/WindowLayoutComponent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    :goto_0
    move-object v3, v0

    :goto_1
    if-nez v3, :cond_6

    sget-object v2, Ljd0;->c:Ljd0;

    sget-object v2, Ljd0;->c:Ljd0;

    if-nez v2, :cond_5

    sget-object v2, Ljd0;->d:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_1
    sget-object v3, Ljd0;->c:Ljd0;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-nez v3, :cond_4

    :try_start_2
    invoke-static {}, Lfd0;->b()Ltl0;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_2

    :cond_1
    sget-object v4, Ltl0;->j:Ltl0;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v3, Ltl0;->i:Lvg0;

    invoke-virtual {v3}, Lvg0;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v3, Ljava/math/BigInteger;

    iget-object v4, v4, Ltl0;->i:Lvg0;

    invoke-virtual {v4}, Lvg0;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v4, Ljava/math/BigInteger;

    invoke-virtual {v3, v4}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v3

    if-ltz v3, :cond_3

    new-instance v3, Landroidx/window/layout/a;

    invoke-direct {v3, p1}, Landroidx/window/layout/a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3}, Landroidx/window/layout/a;->e()Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v4, :cond_2

    goto :goto_2

    :cond_2
    move-object v0, v3

    :catchall_1
    :cond_3
    :goto_2
    :try_start_3
    new-instance v3, Ljd0;

    invoke-direct {v3, v0}, Ljd0;-><init>(Landroidx/window/layout/a;)V

    sput-object v3, Ljd0;->c:Ljd0;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p0

    goto :goto_4

    :cond_4
    :goto_3
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_5

    :goto_4
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0

    :cond_5
    :goto_5
    sget-object v3, Ljd0;->c:Ljd0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_6
    sget v0, Lk3;->J:I

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v3, v1, Lgg0;->c:Ljava/lang/Object;

    sget-object v0, Lro0;->b:Lk3;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lkf;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object p1

    new-instance v0, Llo;

    invoke-direct {v0, v1, p1}, Llo;-><init>(Lgg0;Ljava/util/concurrent/Executor;)V

    invoke-direct {p0, v0}, Ltd0;->setFoldingFeatureObserver(Llo;)V

    return-void
.end method

.method private getSystemGestureInsets()Ldu;
    .locals 1

    sget-boolean v0, Ltd0;->a0:Z

    if-eqz v0, :cond_0

    sget-object v0, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-static {p0}, Lhm0;->a(Landroid/view/View;)Lzp0;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Lzp0;->a:Lvp0;

    invoke-virtual {p0}, Lvp0;->l()Ldu;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private setFoldingFeatureObserver(Llo;)V
    .locals 0

    iput-object p1, p0, Ltd0;->W:Llo;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Ltd0;->V:Lx1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p0, p1, Llo;->d:Lx1;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 2

    iget-boolean v0, p0, Ltd0;->i:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iput-boolean v1, p0, Ltd0;->P:Z

    :cond_0
    iget-boolean v0, p0, Ltd0;->Q:Z

    if-nez v0, :cond_2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Ltd0;->g(F)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    iput-boolean v1, p0, Ltd0;->P:Z

    const/4 p0, 0x1

    return p0
.end method

.method public final addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    new-instance v0, Lsd0;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-super {p0, v0, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final b(Landroid/view/View;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lpd0;

    iget-boolean v1, p0, Ltd0;->i:Z

    if-eqz v1, :cond_1

    iget-boolean p1, p1, Lpd0;->c:Z

    if-eqz p1, :cond_1

    iget p0, p0, Ltd0;->o:F

    const/4 p1, 0x0

    cmpl-float p0, p0, p1

    if-lez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public final c()Z
    .locals 1

    sget-object v0, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutDirection()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 1

    instance-of v0, p1, Lpd0;

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final computeScroll()V
    .locals 2

    iget-object v0, p0, Ltd0;->O:Ltm0;

    invoke-virtual {v0}, Ltm0;->h()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Ltd0;->i:Z

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ltm0;->a()V

    return-void

    :cond_0
    sget-object v0, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {p0}, Landroid/view/View;->postInvalidateOnAnimation()V

    :cond_1
    return-void
.end method

.method public final d()Z
    .locals 1

    iget-boolean v0, p0, Ltd0;->i:Z

    if-eqz v0, :cond_1

    iget p0, p0, Ltd0;->o:F

    const/4 v0, 0x0

    cmpl-float p0, p0, v0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .locals 5

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Ltd0;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ltd0;->g:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ltd0;->f:Landroid/graphics/drawable/Drawable;

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_1

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_4

    if-nez v0, :cond_2

    goto :goto_3

    :cond_2
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v4

    invoke-virtual {p0}, Ltd0;->c()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result p0

    add-int/2addr v4, p0

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result p0

    sub-int v1, p0, v4

    move v4, p0

    move p0, v1

    :goto_2
    invoke-virtual {v0, p0, v2, v4, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_4
    :goto_3
    return-void
.end method

.method public final drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    .locals 4

    invoke-virtual {p0}, Ltd0;->c()Z

    move-result v0

    invoke-virtual {p0}, Ltd0;->d()Z

    move-result v1

    xor-int/2addr v0, v1

    iget-object v1, p0, Ltd0;->O:Ltm0;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput v0, v1, Ltm0;->q:I

    invoke-direct {p0}, Ltd0;->getSystemGestureInsets()Ldu;

    move-result-object v0

    if-eqz v0, :cond_1

    iget v2, v1, Ltm0;->p:I

    iget v0, v0, Ldu;->a:I

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v1, Ltm0;->o:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    iput v0, v1, Ltm0;->q:I

    invoke-direct {p0}, Ltd0;->getSystemGestureInsets()Ldu;

    move-result-object v0

    if-eqz v0, :cond_1

    iget v2, v1, Ltm0;->p:I

    iget v0, v0, Ldu;->c:I

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v1, Ltm0;->o:I

    :cond_1
    :goto_0
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lpd0;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    iget-boolean v2, p0, Ltd0;->i:Z

    if-eqz v2, :cond_3

    iget-boolean v0, v0, Lpd0;->b:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Ltd0;->j:Landroid/view/View;

    if-eqz v0, :cond_3

    iget-object v0, p0, Ltd0;->R:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    invoke-virtual {p0}, Ltd0;->c()Z

    move-result v2

    if-eqz v2, :cond_2

    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget-object v3, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Landroid/graphics/Rect;->left:I

    goto :goto_1

    :cond_2
    iget v2, v0, Landroid/graphics/Rect;->right:I

    iget-object v3, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v0, Landroid/graphics/Rect;->right:I

    :goto_1
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    :cond_3
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    move-result p0

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return p0
.end method

.method public final e()V
    .locals 2

    iget-boolean v0, p0, Ltd0;->i:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iput-boolean v1, p0, Ltd0;->P:Z

    :cond_0
    iget-boolean v0, p0, Ltd0;->Q:Z

    if-nez v0, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ltd0;->g(F)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    :goto_0
    iput-boolean v1, p0, Ltd0;->P:Z

    return-void
.end method

.method public final f(F)V
    .locals 8

    invoke-virtual {p0}, Ltd0;->c()Z

    move-result v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    iget-object v4, p0, Ltd0;->j:Landroid/view/View;

    if-ne v3, v4, :cond_0

    goto :goto_1

    :cond_0
    iget v4, p0, Ltd0;->p:F

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v4, v5, v4

    iget v6, p0, Ltd0;->J:I

    int-to-float v7, v6

    mul-float/2addr v4, v7

    float-to-int v4, v4

    iput p1, p0, Ltd0;->p:F

    sub-float/2addr v5, p1

    int-to-float v6, v6

    mul-float/2addr v5, v6

    float-to-int v5, v5

    sub-int/2addr v4, v5

    if-eqz v0, :cond_1

    neg-int v4, v4

    :cond_1
    invoke-virtual {v3, v4}, Landroid/view/View;->offsetLeftAndRight(I)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final g(F)Z
    .locals 5

    iget-boolean v0, p0, Ltd0;->i:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Ltd0;->c()Z

    move-result v0

    iget-object v2, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Lpd0;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    iget v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v0, v2

    iget-object v2, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    int-to-float v0, v0

    iget v4, p0, Ltd0;->q:I

    int-to-float v4, v4

    mul-float/2addr p1, v4

    add-float/2addr p1, v0

    int-to-float v0, v2

    add-float/2addr p1, v0

    sub-float/2addr v3, p1

    float-to-int p1, v3

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    iget v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v0, v2

    int-to-float v0, v0

    iget v2, p0, Ltd0;->q:I

    int-to-float v2, v2

    mul-float/2addr p1, v2

    add-float/2addr p1, v0

    float-to-int p1, p1

    :goto_0
    iget-object v0, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v2

    iget-object v3, p0, Ltd0;->O:Ltm0;

    invoke-virtual {v3, v0, p1, v2}, Ltm0;->t(Landroid/view/View;II)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    move v0, v1

    :goto_1
    if-ge v0, p1, :cond_3

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_2

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    sget-object p1, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {p0}, Landroid/view/View;->postInvalidateOnAnimation()V

    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_2
    return v1
.end method

.method public final generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    new-instance p0, Lpd0;

    const/4 v0, -0x1

    invoke-direct {p0, v0, v0}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    const/4 v0, 0x0

    iput v0, p0, Lpd0;->a:F

    return-object p0
.end method

.method public final generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 3

    new-instance v0, Lpd0;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v1, 0x0

    iput v1, v0, Lpd0;->a:F

    sget-object v2, Lpd0;->d:[I

    invoke-virtual {p0, p1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p1

    iput p1, v0, Lpd0;->a:F

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return-object v0
.end method

.method public final generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    instance-of p0, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    new-instance p0, Lpd0;

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    iput v0, p0, Lpd0;->a:F

    return-object p0

    :cond_0
    new-instance p0, Lpd0;

    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    iput v0, p0, Lpd0;->a:F

    return-object p0
.end method

.method public getCoveredFadeColor()I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget p0, p0, Ltd0;->d:I

    return p0
.end method

.method public final getLockMode()I
    .locals 0

    iget p0, p0, Ltd0;->T:I

    return p0
.end method

.method public getParallaxDistance()I
    .locals 0

    iget p0, p0, Ltd0;->J:I

    return p0
.end method

.method public getSliderFadeColor()I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget p0, p0, Ltd0;->c:I

    return p0
.end method

.method public final h(Landroid/view/View;)V
    .locals 17

    move-object/from16 v0, p1

    invoke-virtual/range {p0 .. p0}, Ltd0;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    goto :goto_0

    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    goto :goto_1

    :cond_1
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    sub-int/2addr v3, v4

    :goto_1
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v6

    sub-int/2addr v5, v6

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->isOpaque()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v7

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v8

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v9

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v10

    goto :goto_2

    :cond_2
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_2
    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v11

    const/4 v12, 0x0

    :goto_3
    if-ge v12, v11, :cond_8

    move-object/from16 v13, p0

    invoke-virtual {v13, v12}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    if-ne v14, v0, :cond_3

    goto :goto_9

    :cond_3
    invoke-virtual {v14}, Landroid/view/View;->getVisibility()I

    move-result v15

    const/16 v6, 0x8

    if-ne v15, v6, :cond_4

    move/from16 v16, v1

    goto :goto_8

    :cond_4
    if-eqz v1, :cond_5

    move v6, v3

    goto :goto_4

    :cond_5
    move v6, v2

    :goto_4
    invoke-virtual {v14}, Landroid/view/View;->getLeft()I

    move-result v15

    invoke-static {v6, v15}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {v14}, Landroid/view/View;->getTop()I

    move-result v15

    invoke-static {v4, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    if-eqz v1, :cond_6

    move v0, v2

    :goto_5
    move/from16 v16, v1

    goto :goto_6

    :cond_6
    move v0, v3

    goto :goto_5

    :goto_6
    invoke-virtual {v14}, Landroid/view/View;->getRight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v14}, Landroid/view/View;->getBottom()I

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-lt v6, v7, :cond_7

    if-lt v15, v9, :cond_7

    if-gt v0, v8, :cond_7

    if-gt v1, v10, :cond_7

    const/4 v0, 0x4

    goto :goto_7

    :cond_7
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {v14, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_8
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p1

    move/from16 v1, v16

    goto :goto_3

    :cond_8
    :goto_9
    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 5

    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ltd0;->Q:Z

    iget-object v0, p0, Ltd0;->W:Llo;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :goto_0
    instance-of v1, v0, Landroid/content/ContextWrapper;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/Activity;

    goto :goto_1

    :cond_0
    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_1
    if-eqz v0, :cond_4

    iget-object p0, p0, Ltd0;->W:Llo;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Llo;->c:Lue0;

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {v1}, Lmk0;->g(Luu;)V

    :goto_2
    iget-object v1, p0, Llo;->b:Ljava/util/concurrent/Executor;

    invoke-static {v1}, Lch;->o(Ljava/util/concurrent/Executor;)Lgg;

    move-result-object v1

    new-instance v3, Lnf;

    sget-object v4, Lk3;->j:Lk3;

    invoke-virtual {v1, v4}, Lgg;->k(Lcg;)Lbg;

    move-result-object v4

    if-eqz v4, :cond_3

    goto :goto_3

    :cond_3
    new-instance v4, Lpu;

    invoke-direct {v4, v2}, Lpu;-><init>(Luu;)V

    invoke-virtual {v1, v4}, Lg;->h(Ldg;)Ldg;

    move-result-object v1

    :goto_3
    invoke-direct {v3, v1}, Lnf;-><init>(Ldg;)V

    new-instance v1, Lxd;

    const/4 v4, 0x2

    invoke-direct {v1, p0, v0, v2, v4}, Lxd;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    const/4 v0, 0x3

    invoke-static {v3, v2, v1, v0}, Lch;->C(Lmg;Lig;Lwr;I)Lue0;

    move-result-object v0

    iput-object v0, p0, Llo;->c:Lue0;

    :cond_4
    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ltd0;->Q:Z

    iget-object v0, p0, Ltd0;->W:Llo;

    if-eqz v0, :cond_1

    iget-object v0, v0, Llo;->c:Lue0;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lmk0;->g(Luu;)V

    :cond_1
    :goto_0
    iget-object p0, p0, Ltd0;->S:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_2

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void

    :cond_2
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lbv;->n()V

    return-void
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    iget-boolean v1, p0, Ltd0;->i:Z

    iget-object v2, p0, Ltd0;->O:Ltm0;

    const/4 v3, 0x1

    if-nez v1, :cond_0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-le v1, v3, :cond_0

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v4, v5}, Ltm0;->k(Landroid/view/View;II)Z

    move-result v1

    iput-boolean v1, p0, Ltd0;->P:Z

    :cond_0
    iget-boolean v1, p0, Ltd0;->i:Z

    if-eqz v1, :cond_9

    iget-boolean v1, p0, Ltd0;->I:Z

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    goto/16 :goto_4

    :cond_1
    const/4 v1, 0x3

    const/4 v4, 0x0

    if-eq v0, v1, :cond_8

    if-ne v0, v3, :cond_2

    goto :goto_3

    :cond_2
    if-eqz v0, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v5, p0, Ltd0;->K:F

    sub-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v5, p0, Ltd0;->L:F

    sub-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v5, v2, Ltm0;->b:I

    int-to-float v5, v5

    cmpl-float v5, v0, v5

    if-lez v5, :cond_5

    cmpl-float v0, v1, v0

    if-lez v0, :cond_5

    invoke-virtual {v2}, Ltm0;->b()V

    iput-boolean v3, p0, Ltd0;->I:Z

    return v4

    :cond_4
    iput-boolean v4, p0, Ltd0;->I:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v0, p0, Ltd0;->K:F

    iput v1, p0, Ltd0;->L:F

    iget-object v5, p0, Ltd0;->j:Landroid/view/View;

    float-to-int v0, v0

    float-to-int v1, v1

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5, v0, v1}, Ltm0;->k(Landroid/view/View;II)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {p0, v0}, Ltd0;->b(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_5

    move p0, v3

    goto :goto_1

    :cond_5
    :goto_0
    move p0, v4

    :goto_1
    invoke-virtual {v2, p1}, Ltm0;->s(Landroid/view/MotionEvent;)Z

    move-result p1

    if-nez p1, :cond_7

    if-eqz p0, :cond_6

    goto :goto_2

    :cond_6
    return v4

    :cond_7
    :goto_2
    return v3

    :cond_8
    :goto_3
    invoke-virtual {v2}, Ltm0;->b()V

    return v4

    :cond_9
    :goto_4
    invoke-virtual {v2}, Ltm0;->b()V

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final onLayout(ZIIII)V
    .locals 18

    move-object/from16 v0, p0

    sget-object v1, Lio;->f:Lio;

    invoke-virtual {v0}, Ltd0;->c()Z

    move-result v2

    sub-int v3, p4, p2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    :goto_0
    if-eqz v2, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    :goto_1
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v6

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    iget-boolean v8, v0, Ltd0;->Q:Z

    if-eqz v8, :cond_3

    iget-boolean v8, v0, Ltd0;->i:Z

    if-eqz v8, :cond_2

    iget-boolean v8, v0, Ltd0;->P:Z

    if-eqz v8, :cond_2

    const/4 v8, 0x0

    goto :goto_2

    :cond_2
    const/high16 v8, 0x3f800000    # 1.0f

    :goto_2
    iput v8, v0, Ltd0;->o:F

    :cond_3
    move v10, v4

    const/4 v11, 0x0

    :goto_3
    if-ge v11, v7, :cond_c

    invoke-virtual {v0, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v13

    const/16 v14, 0x8

    if-ne v13, v14, :cond_4

    move/from16 p3, v2

    const/high16 p1, 0x3f800000    # 1.0f

    goto/16 :goto_b

    :cond_4
    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    check-cast v13, Lpd0;

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v14

    iget-boolean v15, v13, Lpd0;->b:Z

    if-eqz v15, :cond_7

    iget v15, v13, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    const/high16 p1, 0x3f800000    # 1.0f

    iget v9, v13, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v15, v9

    sub-int v9, v3, v5

    invoke-static {v4, v9}, Ljava/lang/Math;->min(II)I

    move-result v16

    sub-int v16, v16, v10

    sub-int v15, v16, v15

    iput v15, v0, Ltd0;->q:I

    if-eqz v2, :cond_5

    iget v8, v13, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    goto :goto_4

    :cond_5
    iget v8, v13, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    :goto_4
    add-int v16, v10, v8

    add-int v16, v16, v15

    div-int/lit8 v17, v14, 0x2

    move/from16 p3, v2

    add-int v2, v17, v16

    if-le v2, v9, :cond_6

    const/4 v2, 0x1

    goto :goto_5

    :cond_6
    const/4 v2, 0x0

    :goto_5
    iput-boolean v2, v13, Lpd0;->c:Z

    int-to-float v2, v15

    iget v9, v0, Ltd0;->o:F

    mul-float/2addr v9, v2

    float-to-int v9, v9

    add-int/2addr v8, v9

    add-int/2addr v8, v10

    int-to-float v9, v9

    div-float/2addr v9, v2

    iput v9, v0, Ltd0;->o:F

    :goto_6
    const/4 v2, 0x0

    goto :goto_7

    :cond_7
    move/from16 p3, v2

    const/high16 p1, 0x3f800000    # 1.0f

    iget-boolean v2, v0, Ltd0;->i:Z

    if-eqz v2, :cond_8

    iget v2, v0, Ltd0;->J:I

    if-eqz v2, :cond_8

    iget v8, v0, Ltd0;->o:F

    sub-float v9, p1, v8

    int-to-float v2, v2

    mul-float/2addr v9, v2

    float-to-int v2, v9

    move v8, v4

    goto :goto_7

    :cond_8
    move v8, v4

    goto :goto_6

    :goto_7
    if-eqz p3, :cond_9

    sub-int v9, v3, v8

    add-int/2addr v9, v2

    sub-int v2, v9, v14

    goto :goto_8

    :cond_9
    sub-int v2, v8, v2

    add-int v9, v2, v14

    :goto_8
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v10

    add-int/2addr v10, v6

    invoke-virtual {v12, v2, v6, v9, v10}, Landroid/view/View;->layout(IIII)V

    iget-object v2, v0, Ltd0;->U:Lat;

    if-eqz v2, :cond_b

    iget-object v9, v2, Lat;->a:Lf9;

    iget v10, v9, Lf9;->c:I

    iget v13, v9, Lf9;->a:I

    sub-int/2addr v10, v13

    iget v13, v9, Lf9;->d:I

    iget v9, v9, Lf9;->b:I

    sub-int/2addr v13, v9

    if-le v10, v13, :cond_a

    sget-object v9, Lio;->g:Lio;

    goto :goto_9

    :cond_a
    move-object v9, v1

    :goto_9
    if-ne v9, v1, :cond_b

    invoke-virtual {v2}, Lat;->a()Z

    move-result v2

    if-eqz v2, :cond_b

    iget-object v2, v0, Ltd0;->U:Lat;

    iget-object v2, v2, Lat;->a:Lf9;

    invoke-virtual {v2}, Lf9;->a()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    goto :goto_a

    :cond_b
    const/4 v2, 0x0

    :goto_a
    invoke-virtual {v12}, Landroid/view/View;->getWidth()I

    move-result v9

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    add-int/2addr v2, v9

    add-int/2addr v2, v4

    move v4, v2

    move v10, v8

    :goto_b
    add-int/lit8 v11, v11, 0x1

    move/from16 v2, p3

    goto/16 :goto_3

    :cond_c
    iget-boolean v1, v0, Ltd0;->Q:Z

    if-eqz v1, :cond_e

    iget-boolean v1, v0, Ltd0;->i:Z

    if-eqz v1, :cond_d

    iget v1, v0, Ltd0;->J:I

    if-eqz v1, :cond_d

    iget v1, v0, Ltd0;->o:F

    invoke-virtual {v0, v1}, Ltd0;->f(F)V

    :cond_d
    iget-object v1, v0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {v0, v1}, Ltd0;->h(Landroid/view/View;)V

    :cond_e
    const/4 v1, 0x0

    iput-boolean v1, v0, Ltd0;->Q:Z

    return-void
.end method

.method public final onMeasure(II)V
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    invoke-static {v1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v4

    invoke-static {v1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v7, 0x0

    const/high16 v8, -0x80000000

    if-eq v4, v8, :cond_1

    if-eq v4, v6, :cond_0

    move v5, v7

    :goto_0
    move v9, v5

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v9

    sub-int/2addr v5, v9

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v9

    sub-int/2addr v5, v9

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v9

    sub-int/2addr v5, v9

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v9

    sub-int/2addr v5, v9

    move v9, v5

    move v5, v7

    :goto_1
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v10

    sub-int v10, v3, v10

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v11

    sub-int/2addr v10, v11

    invoke-static {v10, v7}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v11

    const/4 v12, 0x2

    if-le v11, v12, :cond_2

    const-string v13, "SlidingPaneLayout"

    const-string v14, "onMeasure: More than two child views are not supported."

    invoke-static {v13, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 v13, 0x0

    iput-object v13, v0, Ltd0;->j:Landroid/view/View;

    move v15, v7

    move/from16 v16, v15

    move v13, v10

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_2
    const/16 v14, 0x8

    if-ge v15, v11, :cond_d

    const/16 v19, 0x1

    invoke-virtual {v0, v15}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v20

    move-object/from16 v8, v20

    check-cast v8, Lpd0;

    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-ne v6, v14, :cond_3

    iput-boolean v7, v8, Lpd0;->c:Z

    goto/16 :goto_7

    :cond_3
    iget v6, v8, Lpd0;->a:F

    cmpl-float v14, v6, v18

    if-lez v14, :cond_4

    add-float v17, v17, v6

    iget v6, v8, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    if-nez v6, :cond_4

    goto/16 :goto_7

    :cond_4
    iget v6, v8, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v14, v8, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v6, v14

    sub-int v6, v10, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget v14, v8, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    const/4 v7, -0x2

    if-ne v14, v7, :cond_6

    if-nez v2, :cond_5

    move v7, v2

    goto :goto_3

    :cond_5
    const/high16 v7, -0x80000000

    :goto_3
    invoke-static {v6, v7}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    goto :goto_4

    :cond_6
    const/4 v7, -0x1

    if-ne v14, v7, :cond_7

    invoke-static {v6, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    goto :goto_4

    :cond_7
    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v14, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    move v6, v7

    :goto_4
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v14

    add-int/2addr v14, v7

    iget v7, v8, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {v1, v14, v7}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v7

    invoke-virtual {v12, v6, v7}, Landroid/view/View;->measure(II)V

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v7

    if-le v7, v5, :cond_9

    const/high16 v14, -0x80000000

    if-ne v4, v14, :cond_8

    invoke-static {v7, v9}, Ljava/lang/Math;->min(II)I

    move-result v5

    goto :goto_5

    :cond_8
    if-nez v4, :cond_9

    move v5, v7

    :cond_9
    :goto_5
    sub-int/2addr v13, v6

    if-nez v15, :cond_a

    goto :goto_7

    :cond_a
    if-gez v13, :cond_b

    move/from16 v6, v19

    goto :goto_6

    :cond_b
    const/4 v6, 0x0

    :goto_6
    iput-boolean v6, v8, Lpd0;->b:Z

    or-int v16, v16, v6

    if-eqz v6, :cond_c

    iput-object v12, v0, Ltd0;->j:Landroid/view/View;

    :cond_c
    :goto_7
    add-int/lit8 v15, v15, 0x1

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v7, 0x0

    const/high16 v8, -0x80000000

    const/4 v12, 0x2

    goto/16 :goto_2

    :cond_d
    const/16 v19, 0x1

    if-nez v16, :cond_e

    cmpl-float v2, v17, v18

    if-lez v2, :cond_16

    :cond_e
    const/4 v2, 0x0

    :goto_8
    if-ge v2, v11, :cond_16

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-ne v7, v14, :cond_f

    move/from16 v22, v2

    goto/16 :goto_d

    :cond_f
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Lpd0;

    iget v8, v7, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    if-nez v8, :cond_10

    iget v8, v7, Lpd0;->a:F

    cmpl-float v8, v8, v18

    if-lez v8, :cond_10

    const/4 v8, 0x0

    goto :goto_9

    :cond_10
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredWidth()I

    move-result v8

    :goto_9
    if-eqz v16, :cond_11

    iget v12, v7, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v7, v7, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v12, v7

    sub-int v7, v10, v12

    const/high16 v12, 0x40000000    # 2.0f

    invoke-static {v7, v12}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v15

    goto :goto_a

    :cond_11
    iget v12, v7, Lpd0;->a:F

    cmpl-float v12, v12, v18

    if-lez v12, :cond_12

    const/4 v12, 0x0

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v15

    iget v7, v7, Lpd0;->a:F

    int-to-float v12, v15

    mul-float/2addr v7, v12

    div-float v7, v7, v17

    float-to-int v7, v7

    add-int/2addr v7, v8

    const/high16 v12, 0x40000000    # 2.0f

    invoke-static {v7, v12}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v15

    goto :goto_a

    :cond_12
    move v7, v8

    const/4 v15, 0x0

    :goto_a
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v12

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v22

    add-int v12, v22, v12

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v22

    move-object/from16 v14, v22

    check-cast v14, Lpd0;

    move/from16 v22, v2

    iget v2, v14, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    if-nez v2, :cond_13

    iget v2, v14, Lpd0;->a:F

    cmpl-float v2, v2, v18

    if-lez v2, :cond_13

    iget v2, v14, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {v1, v12, v2}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v2

    goto :goto_b

    :cond_13
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    const/high16 v12, 0x40000000    # 2.0f

    invoke-static {v2, v12}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    :goto_b
    if-eq v8, v7, :cond_15

    invoke-virtual {v6, v15, v2}, Landroid/view/View;->measure(II)V

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    if-le v2, v5, :cond_15

    const/high16 v14, -0x80000000

    if-ne v4, v14, :cond_14

    invoke-static {v2, v9}, Ljava/lang/Math;->min(II)I

    move-result v2

    :goto_c
    move v5, v2

    goto :goto_d

    :cond_14
    if-nez v4, :cond_15

    goto :goto_c

    :cond_15
    :goto_d
    add-int/lit8 v2, v22, 0x1

    const/16 v14, 0x8

    goto/16 :goto_8

    :cond_16
    iget-object v1, v0, Ltd0;->U:Lat;

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Lat;->a()Z

    move-result v1

    if-nez v1, :cond_17

    goto :goto_e

    :cond_17
    iget-object v1, v0, Ltd0;->U:Lat;

    iget-object v1, v1, Lat;->a:Lf9;

    invoke-virtual {v1}, Lf9;->a()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    if-nez v1, :cond_19

    :cond_18
    :goto_e
    const/4 v13, 0x0

    goto/16 :goto_10

    :cond_19
    iget-object v1, v0, Ltd0;->U:Lat;

    iget-object v1, v1, Lat;->a:Lf9;

    invoke-virtual {v1}, Lf9;->a()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    if-nez v1, :cond_18

    iget-object v1, v0, Ltd0;->U:Lat;

    const/4 v2, 0x2

    new-array v4, v2, [I

    invoke-virtual {v0, v4}, Landroid/view/View;->getLocationInWindow([I)V

    new-instance v2, Landroid/graphics/Rect;

    const/16 v21, 0x0

    aget v6, v4, v21

    aget v7, v4, v19

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v8

    add-int/2addr v8, v6

    aget v9, v4, v19

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v12

    add-int/2addr v12, v9

    invoke-direct {v2, v6, v7, v8, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v6, Landroid/graphics/Rect;

    iget-object v1, v1, Lat;->a:Lf9;

    invoke-virtual {v1}, Lf9;->a()Landroid/graphics/Rect;

    move-result-object v1

    invoke-direct {v6, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v6, v2}, Landroid/graphics/Rect;->intersect(Landroid/graphics/Rect;)Z

    move-result v1

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v2

    if-nez v2, :cond_1a

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-eqz v2, :cond_1b

    :cond_1a
    if-nez v1, :cond_1c

    :cond_1b
    const/4 v6, 0x0

    goto :goto_f

    :cond_1c
    const/16 v21, 0x0

    aget v1, v4, v21

    neg-int v1, v1

    aget v2, v4, v19

    neg-int v2, v2

    invoke-virtual {v6, v1, v2}, Landroid/graphics/Rect;->offset(II)V

    :goto_f
    if-nez v6, :cond_1d

    goto :goto_e

    :cond_1d
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v7

    iget v8, v6, Landroid/graphics/Rect;->left:I

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v8

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v9

    sub-int/2addr v8, v9

    invoke-direct {v1, v2, v4, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    sub-int/2addr v2, v4

    new-instance v4, Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->right:I

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v8

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v9

    sub-int/2addr v8, v9

    invoke-direct {v4, v6, v7, v2, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v13, Ljava/util/ArrayList;

    const/4 v2, 0x2

    new-array v2, v2, [Landroid/graphics/Rect;

    const/16 v21, 0x0

    aput-object v1, v2, v21

    aput-object v4, v2, v19

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v13, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_10
    if-eqz v13, :cond_24

    if-nez v16, :cond_24

    const/4 v12, 0x0

    :goto_11
    if-ge v12, v11, :cond_24

    invoke-virtual {v0, v12}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v4, 0x8

    if-ne v2, v4, :cond_1e

    const/4 v4, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    const/high16 v14, -0x80000000

    goto/16 :goto_16

    :cond_1e
    invoke-virtual {v13, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Lpd0;

    iget v7, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v8, v6, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v7, v8

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v8

    const/high16 v9, 0x40000000    # 2.0f

    invoke-static {v8, v9}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v9

    const/high16 v14, -0x80000000

    invoke-static {v9, v14}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    invoke-virtual {v1, v9, v8}, Landroid/view/View;->measure(II)V

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidthAndState()I

    move-result v9

    const/high16 v15, 0x1000000

    and-int/2addr v9, v15

    move/from16 v15, v19

    if-eq v9, v15, :cond_22

    instance-of v9, v1, Lsd0;

    if-eqz v9, :cond_1f

    move-object v15, v1

    check-cast v15, Lsd0;

    const/4 v4, 0x0

    invoke-virtual {v15, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v15

    sget-object v17, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v15}, Landroid/view/View;->getMinimumWidth()I

    move-result v15

    goto :goto_12

    :cond_1f
    const/4 v4, 0x0

    sget-object v15, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v1}, Landroid/view/View;->getMinimumWidth()I

    move-result v15

    :goto_12
    if-eqz v15, :cond_21

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v15

    if-eqz v9, :cond_20

    move-object v9, v1

    check-cast v9, Lsd0;

    invoke-virtual {v9, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/View;->getMinimumWidth()I

    move-result v9

    goto :goto_13

    :cond_20
    invoke-virtual {v1}, Landroid/view/View;->getMinimumWidth()I

    move-result v9

    :goto_13
    if-ge v15, v9, :cond_21

    :goto_14
    const/high16 v9, 0x40000000    # 2.0f

    goto :goto_15

    :cond_21
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    const/high16 v9, 0x40000000    # 2.0f

    invoke-static {v2, v9}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    invoke-virtual {v1, v2, v8}, Landroid/view/View;->measure(II)V

    goto :goto_16

    :cond_22
    const/4 v4, 0x0

    goto :goto_14

    :goto_15
    sub-int v2, v10, v7

    invoke-static {v2, v9}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    invoke-virtual {v1, v2, v8}, Landroid/view/View;->measure(II)V

    if-nez v12, :cond_23

    :goto_16
    const/4 v15, 0x1

    goto :goto_17

    :cond_23
    const/4 v15, 0x1

    iput-boolean v15, v6, Lpd0;->b:Z

    iput-object v1, v0, Ltd0;->j:Landroid/view/View;

    move/from16 v16, v15

    :goto_17
    add-int/lit8 v12, v12, 0x1

    move/from16 v19, v15

    goto/16 :goto_11

    :cond_24
    move/from16 v1, v16

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    add-int/2addr v2, v5

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    add-int/2addr v4, v2

    invoke-virtual {v0, v3, v4}, Landroid/view/View;->setMeasuredDimension(II)V

    iput-boolean v1, v0, Ltd0;->i:Z

    iget-object v0, v0, Ltd0;->O:Ltm0;

    iget v2, v0, Ltm0;->a:I

    if-eqz v2, :cond_25

    if-nez v1, :cond_25

    invoke-virtual {v0}, Ltm0;->a()V

    :cond_25
    return-void
.end method

.method public final onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    instance-of v0, p1, Lrd0;

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    :cond_0
    check-cast p1, Lrd0;

    invoke-virtual {p1}, Ld;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    iget-boolean v0, p1, Lrd0;->c:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ltd0;->e()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ltd0;->a()Z

    :goto_0
    iget-boolean v0, p1, Lrd0;->c:Z

    iput-boolean v0, p0, Ltd0;->P:Z

    iget p1, p1, Lrd0;->d:I

    invoke-virtual {p0, p1}, Ltd0;->setLockMode(I)V

    return-void
.end method

.method public final onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    invoke-super {p0}, Landroid/view/ViewGroup;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    new-instance v1, Lrd0;

    invoke-direct {v1, v0}, Ld;-><init>(Landroid/os/Parcelable;)V

    iget-boolean v0, p0, Ltd0;->i:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ltd0;->d()Z

    move-result v0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Ltd0;->P:Z

    :goto_0
    iput-boolean v0, v1, Lrd0;->c:Z

    iget p0, p0, Ltd0;->T:I

    iput p0, v1, Lrd0;->d:I

    return-object v1
.end method

.method public final onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;->onSizeChanged(IIII)V

    if-eq p1, p3, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Ltd0;->Q:Z

    :cond_0
    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    iget-boolean v0, p0, Ltd0;->i:Z

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_0
    iget-object v0, p0, Ltd0;->O:Ltm0;

    invoke-virtual {v0, p1}, Ltm0;->l(Landroid/view/MotionEvent;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Ltd0;->j:Landroid/view/View;

    invoke-virtual {p0, v1}, Ltd0;->b(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v3, p0, Ltd0;->K:F

    sub-float v3, v1, v3

    iget v4, p0, Ltd0;->L:F

    sub-float v4, p1, v4

    iget v0, v0, Ltm0;->b:I

    mul-float/2addr v3, v3

    mul-float/2addr v4, v4

    add-float/2addr v4, v3

    mul-int/2addr v0, v0

    int-to-float v0, v0

    cmpg-float v0, v4, v0

    if-gez v0, :cond_2

    iget-object v0, p0, Ltd0;->j:Landroid/view/View;

    float-to-int v1, v1

    float-to-int p1, p1

    invoke-static {v0, v1, p1}, Ltm0;->k(Landroid/view/View;II)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Ltd0;->a()Z

    :cond_2
    :goto_0
    return v2

    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput v0, p0, Ltd0;->K:F

    iput p1, p0, Ltd0;->L:F

    return v2
.end method

.method public final removeView(Landroid/view/View;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Lsd0;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void

    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public final requestChildFocus(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/view/View;->isInTouchMode()Z

    move-result p2

    if-nez p2, :cond_1

    iget-boolean p2, p0, Ltd0;->i:Z

    if-nez p2, :cond_1

    iget-object p2, p0, Ltd0;->j:Landroid/view/View;

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Ltd0;->P:Z

    :cond_1
    return-void
.end method

.method public setCoveredFadeColor(I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iput p1, p0, Ltd0;->d:I

    return-void
.end method

.method public final setLockMode(I)V
    .locals 0

    iput p1, p0, Ltd0;->T:I

    return-void
.end method

.method public setPanelSlideListener(Lqd0;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Ltd0;->N:Lqd0;

    iget-object v1, p0, Ltd0;->M:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {v1, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    iput-object p1, p0, Ltd0;->N:Lqd0;

    return-void
.end method

.method public setParallaxDistance(I)V
    .locals 0

    iput p1, p0, Ltd0;->J:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setShadowDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Ltd0;->setShadowDrawableLeft(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setShadowDrawableLeft(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iput-object p1, p0, Ltd0;->f:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setShadowDrawableRight(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iput-object p1, p0, Ltd0;->g:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setShadowResource(I)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Ltd0;->setShadowDrawableLeft(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setShadowResourceLeft(I)V
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lkf;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Ltd0;->setShadowDrawableLeft(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setShadowResourceRight(I)V
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lkf;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Ltd0;->setShadowDrawableRight(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setSliderFadeColor(I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iput p1, p0, Ltd0;->c:I

    return-void
.end method
