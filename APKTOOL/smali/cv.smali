.class public final synthetic Lcv;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Lcom/fastemulator/gba/settings/LayoutEditor;


# direct methods
.method public synthetic constructor <init>(Lcom/fastemulator/gba/settings/LayoutEditor;I)V
    .locals 0

    iput p2, p0, Lcv;->c:I

    iput-object p1, p0, Lcv;->d:Lcom/fastemulator/gba/settings/LayoutEditor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    iget v0, p0, Lcv;->c:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object p0, p0, Lcv;->d:Lcom/fastemulator/gba/settings/LayoutEditor;

    packed-switch v0, :pswitch_data_0

    sget-object p1, Lcom/fastemulator/gba/settings/LayoutEditor;->o:Ljava/util/HashMap;

    iget-object p1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->d:Lm90;

    iget-object p2, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    iget-object v0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    iget-boolean v1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->j:Z

    iget-object p1, p1, Lm90;->f:Ljava/lang/Object;

    check-cast p1, Lx1;

    invoke-virtual {p1, p2, v0, v1}, Lx1;->t(IIZ)Ljava/util/Map;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/settings/LayoutEditor;->k(Ljava/util/Map;)V

    iput-boolean v2, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->c:Z

    iget-object p0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :pswitch_0
    sget-object p1, Lcom/fastemulator/gba/settings/LayoutEditor;->o:Ljava/util/HashMap;

    new-instance p1, Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {p2}, Lcom/fastemulator/gba/settings/CanvasView;->getAllItems()Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    :cond_0
    :goto_0
    if-ge v1, p2, :cond_1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    check-cast v0, Lfa;

    iget-object v3, v0, Lfa;->c:Ljava/lang/String;

    const-string v4, "video"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v3, v0}, Lcom/fastemulator/gba/settings/CanvasView;->b(Lfa;)V

    iget-object v4, v3, Lcom/fastemulator/gba/settings/CanvasView;->c:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v4, v3, Lcom/fastemulator/gba/settings/CanvasView;->i:Lfa;

    if-ne v4, v0, :cond_0

    const/4 v0, 0x0

    iput-object v0, v3, Lcom/fastemulator/gba/settings/CanvasView;->i:Lfa;

    iput-object v0, v3, Lcom/fastemulator/gba/settings/CanvasView;->j:Lea;

    goto :goto_0

    :cond_1
    iput-boolean v2, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->c:Z

    return-void

    :pswitch_1
    sget-object v0, Lcom/fastemulator/gba/settings/LayoutEditor;->o:Ljava/util/HashMap;

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->g:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    const v0, 0x3f99999a    # 1.2f

    mul-float/2addr v0, p2

    sget-object p2, Lcom/fastemulator/gba/settings/LayoutEditor;->o:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    float-to-int v3, v3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v0

    float-to-int v0, v4

    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4, v1, v1, v3, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    iget-object v3, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    sub-int/2addr v3, v0

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v4, v1, v3}, Landroid/graphics/Rect;->offsetTo(II)V

    invoke-virtual {p0, p1, p2, v4}, Lcom/fastemulator/gba/settings/LayoutEditor;->g(Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Lfa;

    move-result-object p1

    iget-object p2, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {p2, p1}, Lcom/fastemulator/gba/settings/CanvasView;->setCurrentItem(Lfa;)V

    iput-boolean v2, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->c:Z

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
