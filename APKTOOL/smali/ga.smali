.class public final Lga;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lea;


# instance fields
.field public final a:Lfa;

.field public b:I

.field public c:I

.field public final synthetic d:Lcom/fastemulator/gba/settings/CanvasView;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/settings/CanvasView;Lfa;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lga;->d:Lcom/fastemulator/gba/settings/CanvasView;

    iput-object p2, p0, Lga;->a:Lfa;

    return-void
.end method


# virtual methods
.method public final a(II)V
    .locals 5

    iget-object v0, p0, Lga;->a:Lfa;

    iget-object v1, v0, Lfa;->b:Landroid/graphics/Rect;

    iget v2, p0, Lga;->b:I

    sub-int/2addr p1, v2

    iget-object v2, p0, Lga;->d:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {v2, p1, v3}, Lcom/fastemulator/gba/settings/CanvasView;->a(II)I

    move-result p1

    iget p0, p0, Lga;->c:I

    sub-int/2addr p2, p0

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result p0

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    sub-int/2addr p0, v3

    invoke-virtual {v2, p2, p0}, Lcom/fastemulator/gba/settings/CanvasView;->a(II)I

    move-result p0

    iget p2, v1, Landroid/graphics/Rect;->left:I

    if-ne p1, p2, :cond_1

    iget p2, v1, Landroid/graphics/Rect;->top:I

    if-eq p0, p2, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    invoke-virtual {v2, v0}, Lcom/fastemulator/gba/settings/CanvasView;->b(Lfa;)V

    invoke-virtual {v1, p1, p0}, Landroid/graphics/Rect;->offsetTo(II)V

    iget-object p0, v2, Lcom/fastemulator/gba/settings/CanvasView;->g:Lja;

    invoke-virtual {p0}, Lja;->a()V

    invoke-virtual {v2, v0}, Lcom/fastemulator/gba/settings/CanvasView;->b(Lfa;)V

    iget-object p0, v2, Lcom/fastemulator/gba/settings/CanvasView;->q:Lha;

    if-eqz p0, :cond_2

    check-cast p0, Lcom/fastemulator/gba/settings/LayoutEditor;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->c:Z

    :cond_2
    invoke-virtual {v2}, Landroid/view/View;->cancelLongPress()V

    return-void
.end method

.method public final b(II)V
    .locals 2

    iget-object v0, p0, Lga;->a:Lfa;

    iget-object v0, v0, Lfa;->b:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr p1, v1

    iput p1, p0, Lga;->b:I

    iget p1, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr p2, p1

    iput p2, p0, Lga;->c:I

    return-void
.end method

.method public final end()V
    .locals 0

    return-void
.end method
