.class public final Lj60;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:Lyg0;

.field public c:Ldu;

.field public d:Ldu;

.field public e:I

.field public f:Z


# direct methods
.method public constructor <init>(Lyg0;Ljava/util/ArrayList;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lj60;->a:Ljava/util/ArrayList;

    sget-object v0, Ldu;->e:Ldu;

    iput-object v0, p0, Lj60;->c:Ldu;

    iput-object v0, p0, Lj60;->d:Ldu;

    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0}, Lj60;->a(Ljava/util/List;Z)V

    const/4 v0, 0x1

    invoke-virtual {p0, p2, v0}, Lj60;->a(Ljava/util/List;Z)V

    iget-object p2, p1, Lyg0;->b:Ljava/util/ArrayList;

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, p1, Lyg0;->c:Ldu;

    iget-object v0, p1, Lyg0;->d:Ldu;

    iput-object p2, p0, Lj60;->c:Ldu;

    iput-object v0, p0, Lj60;->d:Ldu;

    invoke-virtual {p0}, Lj60;->c()V

    iget p2, p1, Lyg0;->e:I

    invoke-virtual {p0, p2}, Lj60;->b(I)V

    :goto_0
    iput-object p1, p0, Lj60;->b:Lyg0;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;Z)V
    .locals 4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li60;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p2, :cond_0

    goto :goto_1

    :cond_0
    iget-object v3, v2, Li60;->d:Lj60;

    if-nez v3, :cond_1

    iput-object p0, v2, Li60;->d:Lj60;

    iget-object v3, p0, Lj60;->a:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    const-string v2, " ("

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") is already controlled by "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " but is still added to "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    return-void
.end method

.method public final b(I)V
    .locals 3

    iget-object p0, p0, Lj60;->a:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li60;

    check-cast v1, Lss;

    iget-boolean v2, v1, Lss;->g:Z

    if-nez v2, :cond_0

    invoke-virtual {v1, p1}, Lss;->c(I)V

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final c()V
    .locals 13

    iget-object v0, p0, Lj60;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    sget-object v3, Ldu;->e:Ldu;

    :goto_0
    iget v4, v3, Ldu;->d:I

    iget v5, v3, Ldu;->c:I

    iget v6, v3, Ldu;->b:I

    iget v7, v3, Ldu;->a:I

    if-ltz v1, :cond_7

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Li60;

    iget-object v9, p0, Lj60;->c:Ldu;

    iget-object v10, p0, Lj60;->d:Ldu;

    iput-object v9, v8, Li60;->b:Ldu;

    iget-object v9, v8, Li60;->a:Lh60;

    iput-object v10, v8, Li60;->c:Ldu;

    iget-object v10, v9, Lh60;->b:Ldu;

    invoke-virtual {v10, v3}, Ldu;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_0

    iput-object v3, v9, Lh60;->b:Ldu;

    iget-object v3, v9, Lh60;->h:Lm90;

    if-eqz v3, :cond_0

    iget-object v10, v3, Lm90;->d:Ljava/lang/Object;

    check-cast v10, Landroid/widget/FrameLayout$LayoutParams;

    iput v7, v10, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v6, v10, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v5, v10, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iput v4, v10, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v3, v3, Lm90;->f:Ljava/lang/Object;

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    iget-object v3, v8, Li60;->b:Ldu;

    iget v3, v3, Ldu;->d:I

    iget-object v10, v8, Li60;->c:Ldu;

    iget v10, v10, Ldu;->d:I

    move-object v11, v8

    check-cast v11, Lss;

    iget v11, v11, Lss;->i:F

    int-to-float v10, v10

    mul-float/2addr v11, v10

    float-to-int v10, v11

    iget v11, v9, Lh60;->a:I

    if-eq v11, v10, :cond_1

    iput v10, v9, Lh60;->a:I

    iget-object v11, v9, Lh60;->h:Lm90;

    if-eqz v11, :cond_1

    iget-object v12, v11, Lm90;->d:Ljava/lang/Object;

    check-cast v12, Landroid/widget/FrameLayout$LayoutParams;

    iput v10, v12, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget-object v10, v11, Lm90;->f:Ljava/lang/Object;

    check-cast v10, Landroid/view/View;

    invoke-virtual {v10, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    const/4 v10, 0x0

    if-lez v3, :cond_2

    move v11, v2

    goto :goto_1

    :cond_2
    move v11, v10

    :goto_1
    iget-boolean v12, v9, Lh60;->c:Z

    if-eq v12, v11, :cond_4

    iput-boolean v11, v9, Lh60;->c:Z

    iget-object v9, v9, Lh60;->h:Lm90;

    if-eqz v9, :cond_4

    iget-object v9, v9, Lm90;->f:Ljava/lang/Object;

    check-cast v9, Landroid/view/View;

    if-eqz v11, :cond_3

    move v11, v10

    goto :goto_2

    :cond_3
    const/16 v11, 0x8

    :goto_2
    invoke-virtual {v9, v11}, Landroid/view/View;->setVisibility(I)V

    :cond_4
    const/4 v9, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    if-lez v3, :cond_5

    move v12, v11

    goto :goto_3

    :cond_5
    move v12, v9

    :goto_3
    invoke-virtual {v8, v12}, Li60;->a(F)V

    if-lez v3, :cond_6

    move v9, v11

    :cond_6
    invoke-virtual {v8, v9}, Li60;->b(F)V

    invoke-static {v7, v10}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v6, v10}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v5, v10}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v4, v10}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v3, v6, v5, v4}, Ldu;->c(IIII)Ldu;

    move-result-object v3

    add-int/lit8 v1, v1, -0x1

    goto/16 :goto_0

    :cond_7
    return-void
.end method
