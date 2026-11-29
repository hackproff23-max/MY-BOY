.class public final Lja;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lfa;

.field public b:I

.field public final c:Landroid/graphics/Bitmap;

.field public final d:Landroid/graphics/Rect;

.field public final synthetic e:Lcom/fastemulator/gba/settings/CanvasView;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/settings/CanvasView;Landroid/graphics/Bitmap;Lfa;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lja;->e:Lcom/fastemulator/gba/settings/CanvasView;

    iput-object p2, p0, Lja;->c:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lja;->a:Lfa;

    new-instance p1, Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0, p3, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p1, p0, Lja;->d:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lja;->a()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    iget-object v0, p0, Lja;->a:Lfa;

    iget-object v0, v0, Lfa;->b:Landroid/graphics/Rect;

    const/4 v1, 0x0

    iput v1, p0, Lja;->b:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    iget-object v2, p0, Lja;->e:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    if-gt v1, v3, :cond_0

    iget v1, p0, Lja;->b:I

    or-int/lit8 v1, v1, 0x1

    iput v1, p0, Lja;->b:I

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-gt v0, v1, :cond_1

    iget v0, p0, Lja;->b:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lja;->b:I

    :cond_1
    invoke-virtual {p0}, Lja;->b()V

    return-void
.end method

.method public final b()V
    .locals 7

    iget-object v0, p0, Lja;->a:Lfa;

    iget-object v0, v0, Lfa;->b:Landroid/graphics/Rect;

    iget-object v1, p0, Lja;->d:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    iget v4, p0, Lja;->b:I

    and-int/lit8 v4, v4, 0x1

    iget-object v5, p0, Lja;->e:Lcom/fastemulator/gba/settings/CanvasView;

    if-nez v4, :cond_1

    iget v4, v0, Landroid/graphics/Rect;->left:I

    sub-int v2, v4, v2

    if-gez v2, :cond_0

    goto :goto_0

    :cond_0
    move v4, v2

    goto :goto_0

    :cond_1
    iget v4, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v6

    sub-int/2addr v6, v2

    if-le v4, v6, :cond_2

    iget v4, v0, Landroid/graphics/Rect;->right:I

    sub-int/2addr v4, v2

    :cond_2
    :goto_0
    iget p0, p0, Lja;->b:I

    and-int/lit8 p0, p0, 0x2

    if-nez p0, :cond_4

    iget p0, v0, Landroid/graphics/Rect;->top:I

    sub-int v0, p0, v3

    if-gez v0, :cond_3

    goto :goto_1

    :cond_3
    move p0, v0

    goto :goto_1

    :cond_4
    iget p0, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v2

    sub-int/2addr v2, v3

    if-le p0, v2, :cond_5

    iget p0, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p0, v3

    :cond_5
    :goto_1
    invoke-virtual {v1, v4, p0}, Landroid/graphics/Rect;->offsetTo(II)V

    return-void
.end method
