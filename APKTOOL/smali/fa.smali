.class public final Lfa;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Landroid/graphics/Bitmap;

.field public final b:Landroid/graphics/Rect;

.field public c:Ljava/lang/String;

.field public d:Z

.field public e:I

.field public f:I

.field public final synthetic g:Lcom/fastemulator/gba/settings/CanvasView;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/settings/CanvasView;Landroid/graphics/Bitmap;Landroid/graphics/Rect;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfa;->g:Lcom/fastemulator/gba/settings/CanvasView;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lfa;->d:Z

    iput-object p2, p0, Lfa;->a:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lfa;->b:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public final a(IIII)V
    .locals 2

    iget-object v0, p0, Lfa;->b:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->left:I

    if-ne v1, p1, :cond_0

    iget v1, v0, Landroid/graphics/Rect;->top:I

    if-ne v1, p2, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-ne v1, p3, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-ne v1, p4, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lfa;->g:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v1, p0}, Lcom/fastemulator/gba/settings/CanvasView;->b(Lfa;)V

    iput p1, v0, Landroid/graphics/Rect;->left:I

    iput p2, v0, Landroid/graphics/Rect;->top:I

    add-int/2addr p1, p3

    iput p1, v0, Landroid/graphics/Rect;->right:I

    add-int/2addr p2, p4

    iput p2, v0, Landroid/graphics/Rect;->bottom:I

    iget-object p1, v1, Lcom/fastemulator/gba/settings/CanvasView;->i:Lfa;

    if-ne p1, p0, :cond_1

    iget-object p1, v1, Lcom/fastemulator/gba/settings/CanvasView;->g:Lja;

    invoke-virtual {p1}, Lja;->a()V

    :cond_1
    invoke-virtual {v1, p0}, Lcom/fastemulator/gba/settings/CanvasView;->b(Lfa;)V

    iget-object p0, v1, Lcom/fastemulator/gba/settings/CanvasView;->q:Lha;

    if-eqz p0, :cond_2

    check-cast p0, Lcom/fastemulator/gba/settings/LayoutEditor;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->c:Z

    :cond_2
    :goto_0
    return-void
.end method

.method public final b(Z)V
    .locals 5

    iput-boolean p1, p0, Lfa;->d:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lfa;->b:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v1, p0, Lfa;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    mul-int/2addr v2, v0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    div-int/2addr v2, v3

    iget-object v3, p0, Lfa;->g:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v4

    if-le v2, v4, :cond_0

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    mul-int/2addr v0, v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/2addr v0, v1

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    div-int/lit8 v4, v0, 0x2

    sub-int/2addr v1, v4

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v4

    sub-int/2addr v4, v0

    invoke-virtual {v3, v1, v4}, Lcom/fastemulator/gba/settings/CanvasView;->a(II)I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    div-int/lit8 v4, v2, 0x2

    sub-int/2addr p1, v4

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-virtual {v3, p1, v4}, Lcom/fastemulator/gba/settings/CanvasView;->a(II)I

    move-result p1

    invoke-virtual {p0, v1, p1, v0, v2}, Lfa;->a(IIII)V

    :cond_1
    return-void
.end method
