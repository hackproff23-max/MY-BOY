.class public final Lxg0;
.super Lvo0;
.source "MyBoy"


# instance fields
.field public final a:Ljava/util/HashMap;

.field public final synthetic b:Lyg0;


# direct methods
.method public constructor <init>(Lyg0;)V
    .locals 0

    iput-object p1, p0, Lxg0;->b:Lyg0;

    invoke-direct {p0}, Lvo0;-><init>()V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lxg0;->a:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final onEnd(Lcp0;)V
    .locals 4

    iget-object v0, p0, Lxg0;->b:Lyg0;

    iget-object v0, v0, Lyg0;->b:Ljava/util/ArrayList;

    iget-object v1, p1, Lcp0;->a:Lbp0;

    invoke-virtual {v1}, Lbp0;->d()I

    move-result v1

    and-int/lit16 v1, v1, 0x207

    if-eqz v1, :cond_2

    iget-object p0, p0, Lxg0;->a:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 p1, 0x1

    sub-int/2addr p0, p1

    :goto_0
    if-ltz p0, :cond_2

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj60;

    iget v2, v1, Lj60;->e:I

    if-lez v2, :cond_0

    move v3, p1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    add-int/lit8 v2, v2, -0x1

    iput v2, v1, Lj60;->e:I

    if-eqz v3, :cond_1

    if-nez v2, :cond_1

    invoke-virtual {v1}, Lj60;->c()V

    :cond_1
    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final onPrepare(Lcp0;)V
    .locals 2

    iget-object p0, p0, Lxg0;->b:Lyg0;

    iget-object p0, p0, Lyg0;->b:Ljava/util/ArrayList;

    iget-object p1, p1, Lcp0;->a:Lbp0;

    invoke-virtual {p1}, Lbp0;->d()I

    move-result p1

    and-int/lit16 p1, p1, 0x207

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_0

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj60;

    iget v1, v0, Lj60;->e:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lj60;->e:I

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final onProgress(Lzp0;Ljava/util/List;)Lzp0;
    .locals 11

    iget-object v0, p0, Lxg0;->b:Lyg0;

    iget-object v0, v0, Lyg0;->b:Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/RectF;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v2, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ltz v2, :cond_5

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcp0;

    iget-object v7, p0, Lxg0;->a:Ljava/util/HashMap;

    invoke-virtual {v7, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iget-object v6, v6, Lcp0;->a:Lbp0;

    invoke-virtual {v6}, Lbp0;->a()F

    move-result v6

    and-int/lit8 v8, v7, 0x1

    if-eqz v8, :cond_0

    iput v6, v1, Landroid/graphics/RectF;->left:F

    :cond_0
    and-int/lit8 v8, v7, 0x2

    if-eqz v8, :cond_1

    iput v6, v1, Landroid/graphics/RectF;->top:F

    :cond_1
    and-int/lit8 v8, v7, 0x4

    if-eqz v8, :cond_2

    iput v6, v1, Landroid/graphics/RectF;->right:F

    :cond_2
    and-int/lit8 v8, v7, 0x8

    if-eqz v8, :cond_3

    iput v6, v1, Landroid/graphics/RectF;->bottom:F

    :cond_3
    or-int/2addr v5, v7

    :cond_4
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_5
    const/16 p0, 0x207

    iget-object p2, p1, Lzp0;->a:Lvp0;

    invoke-virtual {p2, p0}, Lvp0;->h(I)Ldu;

    move-result-object p0

    const/16 p2, 0x40

    iget-object v2, p1, Lzp0;->a:Lvp0;

    invoke-virtual {v2, p2}, Lvp0;->h(I)Ldu;

    move-result-object p2

    invoke-static {p0, p2}, Ldu;->b(Ldu;Ldu;)Ldu;

    move-result-object p0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    sub-int/2addr p2, v3

    :goto_1
    if-ltz p2, :cond_a

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lj60;

    iget-object v6, v2, Lj60;->d:Ldu;

    iget-object v2, v2, Lj60;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v7

    sub-int/2addr v7, v3

    :goto_2
    if-ltz v7, :cond_9

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Li60;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v9, 0x8

    and-int/2addr v9, v5

    if-nez v9, :cond_6

    goto :goto_3

    :cond_6
    iget-object v9, v8, Li60;->a:Lh60;

    iget-boolean v10, v9, Lh60;->c:Z

    if-eq v10, v3, :cond_7

    iput-boolean v3, v9, Lh60;->c:Z

    iget-object v9, v9, Lh60;->h:Lm90;

    if-eqz v9, :cond_7

    iget-object v9, v9, Lm90;->f:Ljava/lang/Object;

    check-cast v9, Landroid/view/View;

    invoke-virtual {v9, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_7
    iget v9, v6, Ldu;->d:I

    if-lez v9, :cond_8

    iget v10, p0, Ldu;->d:I

    int-to-float v10, v10

    int-to-float v9, v9

    div-float/2addr v10, v9

    invoke-virtual {v8, v10}, Li60;->b(F)V

    :cond_8
    iget v9, v1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v8, v9}, Li60;->a(F)V

    :goto_3
    add-int/lit8 v7, v7, -0x1

    goto :goto_2

    :cond_9
    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    :cond_a
    return-object p1
.end method

.method public final onStart(Lcp0;Luo0;)Luo0;
    .locals 5

    iget-object v0, p1, Lcp0;->a:Lbp0;

    invoke-virtual {v0}, Lbp0;->d()I

    move-result v0

    and-int/lit16 v0, v0, 0x207

    if-eqz v0, :cond_4

    iget-object v0, p2, Luo0;->b:Ldu;

    iget-object v1, p2, Luo0;->a:Ldu;

    iget v2, v0, Ldu;->a:I

    iget v3, v1, Ldu;->a:I

    if-eq v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iget v3, v0, Ldu;->b:I

    iget v4, v1, Ldu;->b:I

    if-eq v3, v4, :cond_1

    or-int/lit8 v2, v2, 0x2

    :cond_1
    iget v3, v0, Ldu;->c:I

    iget v4, v1, Ldu;->c:I

    if-eq v3, v4, :cond_2

    or-int/lit8 v2, v2, 0x4

    :cond_2
    iget v0, v0, Ldu;->d:I

    iget v1, v1, Ldu;->d:I

    if-eq v0, v1, :cond_3

    or-int/lit8 v2, v2, 0x8

    :cond_3
    iget-object p0, p0, Lxg0;->a:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    return-object p2
.end method
