.class public final Lka;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lea;


# instance fields
.field public final a:Lja;

.field public final b:Lfa;

.field public final c:I

.field public d:Landroid/graphics/Rect;

.field public e:I

.field public f:I

.field public final g:Landroid/graphics/Rect;

.field public final synthetic h:Lcom/fastemulator/gba/settings/CanvasView;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/settings/CanvasView;Lja;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lka;->h:Lcom/fastemulator/gba/settings/CanvasView;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lka;->g:Landroid/graphics/Rect;

    iput-object p2, p0, Lka;->a:Lja;

    iget p1, p2, Lja;->b:I

    iput p1, p0, Lka;->c:I

    iget-object p1, p2, Lja;->a:Lfa;

    iput-object p1, p0, Lka;->b:Lfa;

    return-void
.end method


# virtual methods
.method public final a(II)V
    .locals 9

    iget-object v0, p0, Lka;->b:Lfa;

    iget-object v1, v0, Lfa;->b:Landroid/graphics/Rect;

    iget v2, p0, Lka;->e:I

    sub-int/2addr p1, v2

    iget v2, p0, Lka;->f:I

    sub-int/2addr p2, v2

    iget-object v2, p0, Lka;->d:Landroid/graphics/Rect;

    iget-object v3, p0, Lka;->g:Landroid/graphics/Rect;

    invoke-virtual {v3, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    iget v2, p0, Lka;->c:I

    and-int/lit8 v4, v2, 0x1

    iget-object v5, p0, Lka;->h:Lcom/fastemulator/gba/settings/CanvasView;

    if-nez v4, :cond_0

    iget v6, v3, Landroid/graphics/Rect;->left:I

    add-int/2addr v6, p1

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {v5, v6, p1}, Lcom/fastemulator/gba/settings/CanvasView;->a(II)I

    move-result p1

    iput p1, v3, Landroid/graphics/Rect;->left:I

    goto :goto_0

    :cond_0
    iget v6, v3, Landroid/graphics/Rect;->right:I

    add-int/2addr v6, p1

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {v5, v6, p1}, Lcom/fastemulator/gba/settings/CanvasView;->a(II)I

    move-result p1

    iput p1, v3, Landroid/graphics/Rect;->right:I

    :goto_0
    and-int/lit8 p1, v2, 0x2

    if-nez p1, :cond_1

    iget v2, v3, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, p2

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result p2

    invoke-virtual {v5, v2, p2}, Lcom/fastemulator/gba/settings/CanvasView;->a(II)I

    move-result p2

    iput p2, v3, Landroid/graphics/Rect;->top:I

    goto :goto_1

    :cond_1
    iget v2, v3, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v2, p2

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result p2

    invoke-virtual {v5, v2, p2}, Lcom/fastemulator/gba/settings/CanvasView;->a(II)I

    move-result p2

    iput p2, v3, Landroid/graphics/Rect;->bottom:I

    :goto_1
    invoke-virtual {v3, v1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    invoke-virtual {v5, v0}, Lcom/fastemulator/gba/settings/CanvasView;->b(Lfa;)V

    iget-object p2, v0, Lfa;->g:Lcom/fastemulator/gba/settings/CanvasView;

    iget-object v2, v0, Lfa;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v6

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v7

    iget v8, v0, Lfa;->e:I

    if-ge v7, v8, :cond_2

    move v7, v8

    :cond_2
    iget-boolean v8, v0, Lfa;->d:Z

    if-eqz v8, :cond_3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    mul-int/2addr v6, v7

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    div-int/2addr v6, v8

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v8

    if-le v6, v8, :cond_3

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v6

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    mul-int/2addr p2, v6

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    div-int v7, p2, v2

    :cond_3
    iget p2, v0, Lfa;->f:I

    if-ge v6, p2, :cond_4

    move v6, p2

    :cond_4
    if-nez v4, :cond_5

    iget p2, v3, Landroid/graphics/Rect;->right:I

    sub-int/2addr p2, v7

    iput p2, v3, Landroid/graphics/Rect;->left:I

    goto :goto_2

    :cond_5
    iget p2, v3, Landroid/graphics/Rect;->left:I

    add-int/2addr p2, v7

    iput p2, v3, Landroid/graphics/Rect;->right:I

    :goto_2
    if-nez p1, :cond_6

    iget p1, v3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p1, v6

    iput p1, v3, Landroid/graphics/Rect;->top:I

    goto :goto_3

    :cond_6
    iget p1, v3, Landroid/graphics/Rect;->top:I

    add-int/2addr p1, v6

    iput p1, v3, Landroid/graphics/Rect;->bottom:I

    :goto_3
    invoke-virtual {v1, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    iget-object p0, p0, Lka;->a:Lja;

    invoke-virtual {p0}, Lja;->b()V

    invoke-virtual {v5, v0}, Lcom/fastemulator/gba/settings/CanvasView;->b(Lfa;)V

    iget-object p0, v5, Lcom/fastemulator/gba/settings/CanvasView;->q:Lha;

    if-eqz p0, :cond_7

    check-cast p0, Lcom/fastemulator/gba/settings/LayoutEditor;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->c:Z

    :cond_7
    return-void
.end method

.method public final b(II)V
    .locals 2

    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lka;->b:Lfa;

    iget-object v1, v1, Lfa;->b:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lka;->d:Landroid/graphics/Rect;

    iput p1, p0, Lka;->e:I

    iput p2, p0, Lka;->f:I

    return-void
.end method

.method public final end()V
    .locals 2

    iget-object v0, p0, Lka;->h:Lcom/fastemulator/gba/settings/CanvasView;

    iget-object v1, p0, Lka;->b:Lfa;

    invoke-virtual {v0, v1}, Lcom/fastemulator/gba/settings/CanvasView;->b(Lfa;)V

    iget-object p0, p0, Lka;->a:Lja;

    invoke-virtual {p0}, Lja;->a()V

    invoke-virtual {v0, v1}, Lcom/fastemulator/gba/settings/CanvasView;->b(Lfa;)V

    return-void
.end method
