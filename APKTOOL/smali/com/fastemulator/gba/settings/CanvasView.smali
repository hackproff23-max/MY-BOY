.class public final Lcom/fastemulator/gba/settings/CanvasView;
.super Landroid/view/View;
.source "MyBoy"


# instance fields
.field public final c:Ljava/util/ArrayList;

.field public final d:Landroid/graphics/Paint;

.field public final f:Landroid/graphics/Bitmap;

.field public g:Lja;

.field public i:Lfa;

.field public j:Lea;

.field public o:I

.field public p:Lia;

.field public q:Lha;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/fastemulator/gba/settings/CanvasView;->c:Ljava/util/ArrayList;

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/fastemulator/gba/settings/CanvasView;->d:Landroid/graphics/Paint;

    const/16 v0, 0x10

    iput v0, p0, Lcom/fastemulator/gba/settings/CanvasView;->o:I

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v0, -0xff0100

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f080144

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/fastemulator/gba/settings/CanvasView;->f:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final a(II)I
    .locals 1

    if-gez p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    if-le p1, p2, :cond_1

    move p1, p2

    :cond_1
    iget p0, p0, Lcom/fastemulator/gba/settings/CanvasView;->o:I

    rem-int v0, p1, p0

    sub-int/2addr p1, v0

    sub-int p0, p2, p0

    if-le p1, p0, :cond_2

    return p2

    :cond_2
    return p1
.end method

.method public final b(Lfa;)V
    .locals 1

    iget-object v0, p1, Lfa;->b:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Landroid/view/View;->invalidate(Landroid/graphics/Rect;)V

    iget-object v0, p0, Lcom/fastemulator/gba/settings/CanvasView;->i:Lfa;

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/fastemulator/gba/settings/CanvasView;->g:Lja;

    iget-object p1, p1, Lja;->d:Landroid/graphics/Rect;

    invoke-virtual {p0, p1}, Landroid/view/View;->invalidate(Landroid/graphics/Rect;)V

    :cond_0
    return-void
.end method

.method public getAllItems()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lfa;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/fastemulator/gba/settings/CanvasView;->c:Ljava/util/ArrayList;

    return-object p0
.end method

.method public getContextMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;
    .locals 1

    new-instance v0, Lda;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object p0, p0, Lcom/fastemulator/gba/settings/CanvasView;->i:Lfa;

    iput-object p0, v0, Lda;->a:Lfa;

    return-object v0
.end method

.method public getCurrentItem()Lfa;
    .locals 0

    iget-object p0, p0, Lcom/fastemulator/gba/settings/CanvasView;->i:Lfa;

    return-object p0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    iget-object v2, p0, Lcom/fastemulator/gba/settings/CanvasView;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    const/4 v7, 0x0

    iget-object v6, p0, Lcom/fastemulator/gba/settings/CanvasView;->d:Landroid/graphics/Paint;

    if-ge v4, v3, :cond_0

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lfa;

    iget-object v8, v5, Lfa;->a:Landroid/graphics/Bitmap;

    iget-object v5, v5, Lfa;->b:Landroid/graphics/Rect;

    invoke-virtual {p1, v8, v7, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/fastemulator/gba/settings/CanvasView;->i:Lfa;

    if-eqz v2, :cond_1

    iget-object v2, v2, Lfa;->b:Landroid/graphics/Rect;

    iget v3, v2, Landroid/graphics/Rect;->left:I

    add-int/lit8 v3, v3, 0x1

    int-to-float v3, v3

    iget v4, v2, Landroid/graphics/Rect;->top:I

    add-int/lit8 v4, v4, 0x1

    int-to-float v4, v4

    iget v5, v2, Landroid/graphics/Rect;->right:I

    add-int/lit8 v5, v5, -0x1

    int-to-float v5, v5

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v2, v2, -0x1

    int-to-float v2, v2

    move v1, v5

    move v5, v2

    move v2, v3

    move v3, v4

    move v4, v1

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/fastemulator/gba/settings/CanvasView;->g:Lja;

    iget-object v2, v0, Lja;->c:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lja;->d:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    iget v5, v3, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    invoke-virtual {p1, v2, v4, v5, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iget v2, v3, Landroid/graphics/Rect;->left:I

    add-int/lit8 v2, v2, 0x1

    int-to-float v2, v2

    iget v4, v3, Landroid/graphics/Rect;->top:I

    add-int/lit8 v4, v4, 0x1

    int-to-float v4, v4

    iget v5, v3, Landroid/graphics/Rect;->right:I

    add-int/lit8 v5, v5, -0x1

    int-to-float v5, v5

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v3, v3, -0x1

    int-to-float v3, v3

    iget-object v0, v0, Lja;->e:Lcom/fastemulator/gba/settings/CanvasView;

    iget-object v0, v0, Lcom/fastemulator/gba/settings/CanvasView;->d:Landroid/graphics/Paint;

    move v1, v2

    move v2, v4

    move v4, v3

    move v3, v5

    move-object v5, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method public final onSizeChanged(IIII)V
    .locals 0

    iget-object p0, p0, Lcom/fastemulator/gba/settings/CanvasView;->p:Lia;

    if-eqz p0, :cond_1

    check-cast p0, Lcom/fastemulator/gba/settings/LayoutEditor;

    if-eqz p3, :cond_0

    if-eqz p4, :cond_0

    invoke-virtual {p0, p3, p4}, Lcom/fastemulator/gba/settings/LayoutEditor;->i(II)V

    :cond_0
    iget-object p3, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->d:Lm90;

    iget-boolean p4, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->j:Z

    invoke-virtual {p3, p1, p2, p4}, Lm90;->z(IIZ)Ljava/util/Map;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/settings/LayoutEditor;->k(Ljava/util/Map;)V

    :cond_1
    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    goto/16 :goto_1

    :cond_0
    iget-object v0, p0, Lcom/fastemulator/gba/settings/CanvasView;->j:Lea;

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-interface {v0, v1, v2}, Lea;->a(II)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/fastemulator/gba/settings/CanvasView;->j:Lea;

    if-eqz v0, :cond_8

    invoke-interface {v0}, Lea;->end()V

    iput-object v1, p0, Lcom/fastemulator/gba/settings/CanvasView;->j:Lea;

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    float-to-int v3, v3

    iget-object v4, p0, Lcom/fastemulator/gba/settings/CanvasView;->g:Lja;

    if-eqz v4, :cond_3

    iget-object v4, v4, Lja;->d:Landroid/graphics/Rect;

    invoke-virtual {v4, v0, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v4

    if-eqz v4, :cond_3

    new-instance v1, Lka;

    iget-object v4, p0, Lcom/fastemulator/gba/settings/CanvasView;->g:Lja;

    invoke-direct {v1, p0, v4}, Lka;-><init>(Lcom/fastemulator/gba/settings/CanvasView;Lja;)V

    iput-object v1, p0, Lcom/fastemulator/gba/settings/CanvasView;->j:Lea;

    goto :goto_0

    :cond_3
    iget-object v4, p0, Lcom/fastemulator/gba/settings/CanvasView;->c:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    :cond_4
    add-int/lit8 v5, v5, -0x1

    if-ltz v5, :cond_5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lfa;

    iget-object v7, v6, Lfa;->b:Landroid/graphics/Rect;

    invoke-virtual {v7, v0, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v7

    if-eqz v7, :cond_4

    move-object v1, v6

    :cond_5
    invoke-virtual {p0, v1}, Lcom/fastemulator/gba/settings/CanvasView;->setCurrentItem(Lfa;)V

    iget-object v1, p0, Lcom/fastemulator/gba/settings/CanvasView;->i:Lfa;

    if-eqz v1, :cond_6

    new-instance v4, Lga;

    invoke-direct {v4, p0, v1}, Lga;-><init>(Lcom/fastemulator/gba/settings/CanvasView;Lfa;)V

    iput-object v4, p0, Lcom/fastemulator/gba/settings/CanvasView;->j:Lea;

    :cond_6
    :goto_0
    iget-object v1, p0, Lcom/fastemulator/gba/settings/CanvasView;->j:Lea;

    if-eqz v1, :cond_7

    invoke-interface {v1, v0, v3}, Lea;->b(II)V

    :cond_7
    iget-object v0, p0, Lcom/fastemulator/gba/settings/CanvasView;->j:Lea;

    instance-of v0, v0, Lga;

    if-nez v0, :cond_8

    return v2

    :cond_8
    :goto_1
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public setCurrentItem(Lfa;)V
    .locals 2

    iget-object v0, p0, Lcom/fastemulator/gba/settings/CanvasView;->i:Lfa;

    if-eq v0, p1, :cond_1

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/settings/CanvasView;->b(Lfa;)V

    :cond_0
    iput-object p1, p0, Lcom/fastemulator/gba/settings/CanvasView;->i:Lfa;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fastemulator/gba/settings/CanvasView;->g:Lja;

    if-eqz p1, :cond_1

    new-instance v0, Lja;

    iget-object v1, p0, Lcom/fastemulator/gba/settings/CanvasView;->f:Landroid/graphics/Bitmap;

    invoke-direct {v0, p0, v1, p1}, Lja;-><init>(Lcom/fastemulator/gba/settings/CanvasView;Landroid/graphics/Bitmap;Lfa;)V

    iput-object v0, p0, Lcom/fastemulator/gba/settings/CanvasView;->g:Lja;

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/settings/CanvasView;->b(Lfa;)V

    :cond_1
    return-void
.end method

.method public setGridSize(I)V
    .locals 0

    iput p1, p0, Lcom/fastemulator/gba/settings/CanvasView;->o:I

    return-void
.end method

.method public setOnItemChangeListener(Lha;)V
    .locals 0

    iput-object p1, p0, Lcom/fastemulator/gba/settings/CanvasView;->q:Lha;

    return-void
.end method

.method public setOnSizeChangeListener(Lia;)V
    .locals 0

    iput-object p1, p0, Lcom/fastemulator/gba/settings/CanvasView;->p:Lia;

    return-void
.end method
