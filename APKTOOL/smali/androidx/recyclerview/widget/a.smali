.class public final Landroidx/recyclerview/widget/a;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lw40;

.field public final b:Ljava/util/ArrayList;

.field public final c:Ljava/util/ArrayList;

.field public final d:Landroidx/recyclerview/widget/e;

.field public final e:Lx1;

.field public f:I


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/e;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lw40;

    const/16 v1, 0x1e

    invoke-direct {v0, v1}, Lw40;-><init>(I)V

    iput-object v0, p0, Landroidx/recyclerview/widget/a;->a:Lw40;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/a;->b:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/a;->c:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Landroidx/recyclerview/widget/a;->f:I

    iput-object p1, p0, Landroidx/recyclerview/widget/a;->d:Landroidx/recyclerview/widget/e;

    new-instance p1, Lx1;

    const/16 v0, 0x14

    invoke-direct {p1, p0, v0}, Lx1;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Landroidx/recyclerview/widget/a;->e:Lx1;

    return-void
.end method


# virtual methods
.method public final a(I)Z
    .locals 8

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lv2;

    iget v5, v4, Lv2;->a:I

    const/16 v6, 0x8

    const/4 v7, 0x1

    if-ne v5, v6, :cond_0

    iget v4, v4, Lv2;->d:I

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {p0, v4, v5}, Landroidx/recyclerview/widget/a;->f(II)I

    move-result v4

    if-ne v4, p1, :cond_2

    goto :goto_2

    :cond_0
    if-ne v5, v7, :cond_2

    iget v5, v4, Lv2;->b:I

    iget v4, v4, Lv2;->d:I

    add-int/2addr v4, v5

    :goto_1
    if-ge v5, v4, :cond_2

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {p0, v5, v6}, Landroidx/recyclerview/widget/a;->f(II)I

    move-result v6

    if-ne v6, p1, :cond_1

    :goto_2
    return v7

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v2
.end method

.method public final b()V
    .locals 6

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lv2;

    iget-object v5, p0, Landroidx/recyclerview/widget/a;->d:Landroidx/recyclerview/widget/e;

    invoke-virtual {v5, v4}, Landroidx/recyclerview/widget/e;->a(Lv2;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/a;->k(Ljava/util/ArrayList;)V

    iput v2, p0, Landroidx/recyclerview/widget/a;->f:I

    return-void
.end method

.method public final c()V
    .locals 10

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->d:Landroidx/recyclerview/widget/e;

    iget-object v1, v0, Landroidx/recyclerview/widget/e;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/a;->b()V

    iget-object v2, p0, Landroidx/recyclerview/widget/a;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_4

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lv2;

    iget v7, v6, Lv2;->a:I

    const/4 v8, 0x1

    if-eq v7, v8, :cond_3

    const/4 v9, 0x2

    if-eq v7, v9, :cond_2

    const/4 v9, 0x4

    if-eq v7, v9, :cond_1

    const/16 v9, 0x8

    if-eq v7, v9, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/e;->a(Lv2;)V

    iget v7, v6, Lv2;->b:I

    iget v6, v6, Lv2;->d:I

    invoke-virtual {v1, v7, v6}, Landroidx/recyclerview/widget/RecyclerView;->offsetPositionRecordsForMove(II)V

    iput-boolean v8, v1, Landroidx/recyclerview/widget/RecyclerView;->mItemsAddedOrRemoved:Z

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/e;->a(Lv2;)V

    iget v7, v6, Lv2;->b:I

    iget v9, v6, Lv2;->d:I

    iget-object v6, v6, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v1, v7, v9, v6}, Landroidx/recyclerview/widget/RecyclerView;->viewRangeUpdate(IILjava/lang/Object;)V

    iput-boolean v8, v1, Landroidx/recyclerview/widget/RecyclerView;->mItemsChanged:Z

    goto :goto_1

    :cond_2
    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/e;->a(Lv2;)V

    iget v7, v6, Lv2;->b:I

    iget v6, v6, Lv2;->d:I

    invoke-virtual {v1, v7, v6, v8}, Landroidx/recyclerview/widget/RecyclerView;->offsetPositionRecordsForRemove(IIZ)V

    iput-boolean v8, v1, Landroidx/recyclerview/widget/RecyclerView;->mItemsAddedOrRemoved:Z

    iget-object v7, v1, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    iget v8, v7, Lv70;->c:I

    add-int/2addr v8, v6

    iput v8, v7, Lv70;->c:I

    goto :goto_1

    :cond_3
    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/e;->a(Lv2;)V

    iget v7, v6, Lv2;->b:I

    iget v6, v6, Lv2;->d:I

    invoke-virtual {v1, v7, v6}, Landroidx/recyclerview/widget/RecyclerView;->offsetPositionRecordsForInsert(II)V

    iput-boolean v8, v1, Landroidx/recyclerview/widget/RecyclerView;->mItemsAddedOrRemoved:Z

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/a;->k(Ljava/util/ArrayList;)V

    iput v4, p0, Landroidx/recyclerview/widget/a;->f:I

    return-void
.end method

.method public final d(Lv2;)V
    .locals 13

    iget v0, p1, Lv2;->a:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    const/16 v2, 0x8

    if-eq v0, v2, :cond_8

    iget v2, p1, Lv2;->b:I

    invoke-virtual {p0, v2, v0}, Landroidx/recyclerview/widget/a;->l(II)I

    move-result v0

    iget v2, p1, Lv2;->b:I

    iget v3, p1, Lv2;->a:I

    const/4 v4, 0x2

    const/4 v5, 0x4

    if-eq v3, v4, :cond_1

    if-ne v3, v5, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    const-string p0, "op should be remove or update."

    invoke-static {p1, p0}, Lq;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v3, 0x0

    :goto_0
    move v6, v1

    move v7, v6

    :goto_1
    iget v8, p1, Lv2;->d:I

    iget-object v9, p0, Landroidx/recyclerview/widget/a;->a:Lw40;

    const/4 v10, 0x0

    if-ge v6, v8, :cond_6

    iget v8, p1, Lv2;->b:I

    mul-int v11, v3, v6

    add-int/2addr v11, v8

    iget v8, p1, Lv2;->a:I

    invoke-virtual {p0, v11, v8}, Landroidx/recyclerview/widget/a;->l(II)I

    move-result v8

    iget v11, p1, Lv2;->a:I

    if-eq v11, v4, :cond_3

    if-eq v11, v5, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v12, v0, 0x1

    if-ne v8, v12, :cond_4

    goto :goto_2

    :cond_3
    if-ne v8, v0, :cond_4

    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_4
    :goto_3
    iget-object v12, p1, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {p0, v11, v12, v0, v7}, Landroidx/recyclerview/widget/a;->h(ILjava/lang/Object;II)Lv2;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Landroidx/recyclerview/widget/a;->e(Lv2;I)V

    iput-object v10, v0, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v9, v0}, Lw40;->a(Ljava/lang/Object;)Z

    iget v0, p1, Lv2;->a:I

    if-ne v0, v5, :cond_5

    add-int/2addr v2, v7

    :cond_5
    move v7, v1

    move v0, v8

    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_6
    iget-object v1, p1, Lv2;->c:Ljava/lang/Object;

    iput-object v10, p1, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v9, p1}, Lw40;->a(Ljava/lang/Object;)Z

    if-lez v7, :cond_7

    iget p1, p1, Lv2;->a:I

    invoke-virtual {p0, p1, v1, v0, v7}, Landroidx/recyclerview/widget/a;->h(ILjava/lang/Object;II)Lv2;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Landroidx/recyclerview/widget/a;->e(Lv2;I)V

    iput-object v10, p1, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v9, p1}, Lw40;->a(Ljava/lang/Object;)Z

    :cond_7
    return-void

    :cond_8
    const-string p0, "should not dispatch add or move for pre layout"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-void
.end method

.method public final e(Lv2;I)V
    .locals 3

    iget-object p0, p0, Landroidx/recyclerview/widget/a;->d:Landroidx/recyclerview/widget/e;

    iget-object v0, p0, Landroidx/recyclerview/widget/e;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/e;->a(Lv2;)V

    iget p0, p1, Lv2;->a:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p0, v1, :cond_1

    const/4 v1, 0x4

    if-ne p0, v1, :cond_0

    iget p0, p1, Lv2;->d:I

    iget-object p1, p1, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v0, p2, p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->viewRangeUpdate(IILjava/lang/Object;)V

    iput-boolean v2, v0, Landroidx/recyclerview/widget/RecyclerView;->mItemsChanged:Z

    return-void

    :cond_0
    const-string p0, "only remove and update ops can be dispatched in first pass"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-void

    :cond_1
    iget p0, p1, Lv2;->d:I

    invoke-virtual {v0, p2, p0, v2}, Landroidx/recyclerview/widget/RecyclerView;->offsetPositionRecordsForRemove(IIZ)V

    iput-boolean v2, v0, Landroidx/recyclerview/widget/RecyclerView;->mItemsAddedOrRemoved:Z

    iget-object p1, v0, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    iget p2, p1, Lv70;->c:I

    add-int/2addr p2, p0

    iput p2, p1, Lv70;->c:I

    return-void
.end method

.method public final f(II)I
    .locals 5

    iget-object p0, p0, Landroidx/recyclerview/widget/a;->c:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_0
    if-ge p2, v0, :cond_6

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv2;

    iget v2, v1, Lv2;->a:I

    iget v3, v1, Lv2;->b:I

    const/16 v4, 0x8

    if-ne v2, v4, :cond_2

    if-ne v3, p1, :cond_0

    iget p1, v1, Lv2;->d:I

    goto :goto_1

    :cond_0
    if-ge v3, p1, :cond_1

    add-int/lit8 p1, p1, -0x1

    :cond_1
    iget v1, v1, Lv2;->d:I

    if-gt v1, p1, :cond_5

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_2
    if-gt v3, p1, :cond_5

    const/4 v4, 0x2

    if-ne v2, v4, :cond_4

    iget v1, v1, Lv2;->d:I

    add-int/2addr v3, v1

    if-ge p1, v3, :cond_3

    const/4 p0, -0x1

    return p0

    :cond_3
    sub-int/2addr p1, v1

    goto :goto_1

    :cond_4
    const/4 v3, 0x1

    if-ne v2, v3, :cond_5

    iget v1, v1, Lv2;->d:I

    add-int/2addr p1, v1

    :cond_5
    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_6
    return p1
.end method

.method public final g()Z
    .locals 0

    iget-object p0, p0, Landroidx/recyclerview/widget/a;->b:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final h(ILjava/lang/Object;II)Lv2;
    .locals 0

    iget-object p0, p0, Landroidx/recyclerview/widget/a;->a:Lw40;

    invoke-virtual {p0}, Lw40;->b()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lv2;

    if-nez p0, :cond_0

    new-instance p0, Lv2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lv2;->a:I

    iput p3, p0, Lv2;->b:I

    iput p4, p0, Lv2;->d:I

    iput-object p2, p0, Lv2;->c:Ljava/lang/Object;

    return-object p0

    :cond_0
    iput p1, p0, Lv2;->a:I

    iput p3, p0, Lv2;->b:I

    iput p4, p0, Lv2;->d:I

    iput-object p2, p0, Lv2;->c:Ljava/lang/Object;

    return-object p0
.end method

.method public final i(Lv2;)V
    .locals 3

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->d:Landroidx/recyclerview/widget/e;

    iget-object v0, v0, Landroidx/recyclerview/widget/e;->a:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p0, p0, Landroidx/recyclerview/widget/a;->c:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget p0, p1, Lv2;->a:I

    const/4 v1, 0x1

    if-eq p0, v1, :cond_3

    const/4 v2, 0x2

    if-eq p0, v2, :cond_2

    const/4 v2, 0x4

    if-eq p0, v2, :cond_1

    const/16 v2, 0x8

    if-ne p0, v2, :cond_0

    iget p0, p1, Lv2;->b:I

    iget p1, p1, Lv2;->d:I

    invoke-virtual {v0, p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->offsetPositionRecordsForMove(II)V

    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mItemsAddedOrRemoved:Z

    return-void

    :cond_0
    const-string p0, "Unknown update op type for "

    invoke-static {p1, p0}, Lq;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_1
    iget p0, p1, Lv2;->b:I

    iget v2, p1, Lv2;->d:I

    iget-object p1, p1, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v0, p0, v2, p1}, Landroidx/recyclerview/widget/RecyclerView;->viewRangeUpdate(IILjava/lang/Object;)V

    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mItemsChanged:Z

    return-void

    :cond_2
    iget p0, p1, Lv2;->b:I

    iget p1, p1, Lv2;->d:I

    const/4 v2, 0x0

    invoke-virtual {v0, p0, p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->offsetPositionRecordsForRemove(IIZ)V

    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mItemsAddedOrRemoved:Z

    return-void

    :cond_3
    iget p0, p1, Lv2;->b:I

    iget p1, p1, Lv2;->d:I

    invoke-virtual {v0, p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->offsetPositionRecordsForInsert(II)V

    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mItemsAddedOrRemoved:Z

    return-void
.end method

.method public final j()V
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/recyclerview/widget/a;->d:Landroidx/recyclerview/widget/e;

    iget-object v1, v1, Landroidx/recyclerview/widget/e;->a:Landroidx/recyclerview/widget/RecyclerView;

    :cond_0
    :goto_0
    iget-object v2, v0, Landroidx/recyclerview/widget/a;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    const/4 v6, 0x0

    :goto_1
    const/16 v7, 0x8

    const/4 v8, -0x1

    if-ltz v3, :cond_3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lv2;

    iget v9, v9, Lv2;->a:I

    if-ne v9, v7, :cond_1

    if-eqz v6, :cond_2

    goto :goto_2

    :cond_1
    move v6, v4

    :cond_2
    add-int/lit8 v3, v3, -0x1

    goto :goto_1

    :cond_3
    move v3, v8

    :goto_2
    const/4 v6, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x4

    if-eq v3, v8, :cond_22

    add-int/lit8 v7, v3, 0x1

    iget-object v11, v0, Landroidx/recyclerview/widget/a;->e:Lx1;

    iget-object v11, v11, Lx1;->d:Ljava/lang/Object;

    check-cast v11, Landroidx/recyclerview/widget/a;

    iget-object v12, v11, Landroidx/recyclerview/widget/a;->a:Lw40;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lv2;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lv2;

    iget v15, v14, Lv2;->a:I

    if-eq v15, v4, :cond_1d

    if-eq v15, v9, :cond_b

    if-eq v15, v10, :cond_4

    goto :goto_0

    :cond_4
    iget v5, v13, Lv2;->d:I

    iget v8, v14, Lv2;->b:I

    if-ge v5, v8, :cond_5

    add-int/lit8 v8, v8, -0x1

    iput v8, v14, Lv2;->b:I

    goto :goto_3

    :cond_5
    iget v9, v14, Lv2;->d:I

    add-int/2addr v8, v9

    if-ge v5, v8, :cond_6

    add-int/lit8 v9, v9, -0x1

    iput v9, v14, Lv2;->d:I

    iget v5, v13, Lv2;->b:I

    iget-object v8, v14, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v11, v10, v8, v5, v4}, Landroidx/recyclerview/widget/a;->h(ILjava/lang/Object;II)Lv2;

    move-result-object v4

    goto :goto_4

    :cond_6
    :goto_3
    move-object v4, v6

    :goto_4
    iget v5, v13, Lv2;->b:I

    iget v8, v14, Lv2;->b:I

    if-gt v5, v8, :cond_7

    add-int/lit8 v8, v8, 0x1

    iput v8, v14, Lv2;->b:I

    goto :goto_5

    :cond_7
    iget v9, v14, Lv2;->d:I

    add-int/2addr v8, v9

    if-ge v5, v8, :cond_8

    sub-int/2addr v8, v5

    add-int/lit8 v5, v5, 0x1

    iget-object v9, v14, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v11, v10, v9, v5, v8}, Landroidx/recyclerview/widget/a;->h(ILjava/lang/Object;II)Lv2;

    move-result-object v5

    iget v9, v14, Lv2;->d:I

    sub-int/2addr v9, v8

    iput v9, v14, Lv2;->d:I

    goto :goto_6

    :cond_8
    :goto_5
    move-object v5, v6

    :goto_6
    invoke-virtual {v2, v7, v13}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iget v7, v14, Lv2;->d:I

    if-lez v7, :cond_9

    invoke-virtual {v2, v3, v14}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    :cond_9
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iput-object v6, v14, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v12, v14}, Lw40;->a(Ljava/lang/Object;)Z

    :goto_7
    if-eqz v4, :cond_a

    invoke-virtual {v2, v3, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_a
    if-eqz v5, :cond_0

    invoke-virtual {v2, v3, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto/16 :goto_0

    :cond_b
    iget v8, v13, Lv2;->b:I

    iget v10, v13, Lv2;->d:I

    iget v15, v14, Lv2;->b:I

    if-ge v8, v10, :cond_d

    if-ne v15, v8, :cond_c

    iget v5, v14, Lv2;->d:I

    sub-int v8, v10, v8

    if-ne v5, v8, :cond_c

    move v5, v4

    :goto_8
    const/16 v16, 0x0

    goto :goto_9

    :cond_c
    const/4 v5, 0x0

    goto :goto_8

    :cond_d
    add-int/lit8 v5, v10, 0x1

    if-ne v15, v5, :cond_e

    iget v5, v14, Lv2;->d:I

    sub-int/2addr v8, v10

    if-ne v5, v8, :cond_e

    move v5, v4

    move/from16 v16, v5

    goto :goto_9

    :cond_e
    move/from16 v16, v4

    const/4 v5, 0x0

    :goto_9
    if-ge v10, v15, :cond_f

    add-int/lit8 v15, v15, -0x1

    iput v15, v14, Lv2;->b:I

    goto :goto_a

    :cond_f
    iget v8, v14, Lv2;->d:I

    add-int v6, v15, v8

    if-ge v10, v6, :cond_10

    add-int/lit8 v8, v8, -0x1

    iput v8, v14, Lv2;->d:I

    iput v9, v13, Lv2;->a:I

    iput v4, v13, Lv2;->d:I

    iget v3, v14, Lv2;->d:I

    if-nez v3, :cond_0

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    const/4 v2, 0x0

    iput-object v2, v14, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v12, v14}, Lw40;->a(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_10
    :goto_a
    iget v4, v13, Lv2;->b:I

    if-gt v4, v15, :cond_12

    add-int/lit8 v15, v15, 0x1

    iput v15, v14, Lv2;->b:I

    :cond_11
    const/4 v6, 0x0

    goto :goto_b

    :cond_12
    iget v6, v14, Lv2;->d:I

    add-int/2addr v15, v6

    if-ge v4, v15, :cond_11

    sub-int/2addr v15, v4

    add-int/lit8 v4, v4, 0x1

    const/4 v6, 0x0

    invoke-virtual {v11, v9, v6, v4, v15}, Landroidx/recyclerview/widget/a;->h(ILjava/lang/Object;II)Lv2;

    move-result-object v17

    iget v4, v13, Lv2;->b:I

    iget v8, v14, Lv2;->b:I

    sub-int/2addr v4, v8

    iput v4, v14, Lv2;->d:I

    move-object/from16 v4, v17

    goto :goto_c

    :goto_b
    move-object v4, v6

    :goto_c
    if-eqz v5, :cond_13

    invoke-virtual {v2, v3, v14}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iput-object v6, v13, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v12, v13}, Lw40;->a(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_13
    if-eqz v16, :cond_17

    if-eqz v4, :cond_15

    iget v5, v13, Lv2;->b:I

    iget v6, v4, Lv2;->b:I

    if-le v5, v6, :cond_14

    iget v6, v4, Lv2;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Lv2;->b:I

    :cond_14
    iget v5, v13, Lv2;->d:I

    iget v6, v4, Lv2;->b:I

    if-le v5, v6, :cond_15

    iget v6, v4, Lv2;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Lv2;->d:I

    :cond_15
    iget v5, v13, Lv2;->b:I

    iget v6, v14, Lv2;->b:I

    if-le v5, v6, :cond_16

    iget v6, v14, Lv2;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Lv2;->b:I

    :cond_16
    iget v5, v13, Lv2;->d:I

    iget v6, v14, Lv2;->b:I

    if-le v5, v6, :cond_1b

    iget v6, v14, Lv2;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Lv2;->d:I

    goto :goto_d

    :cond_17
    if-eqz v4, :cond_19

    iget v5, v13, Lv2;->b:I

    iget v6, v4, Lv2;->b:I

    if-lt v5, v6, :cond_18

    iget v6, v4, Lv2;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Lv2;->b:I

    :cond_18
    iget v5, v13, Lv2;->d:I

    iget v6, v4, Lv2;->b:I

    if-lt v5, v6, :cond_19

    iget v6, v4, Lv2;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Lv2;->d:I

    :cond_19
    iget v5, v13, Lv2;->b:I

    iget v6, v14, Lv2;->b:I

    if-lt v5, v6, :cond_1a

    iget v6, v14, Lv2;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Lv2;->b:I

    :cond_1a
    iget v5, v13, Lv2;->d:I

    iget v6, v14, Lv2;->b:I

    if-lt v5, v6, :cond_1b

    iget v6, v14, Lv2;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Lv2;->d:I

    :cond_1b
    :goto_d
    invoke-virtual {v2, v3, v14}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iget v5, v13, Lv2;->b:I

    iget v6, v13, Lv2;->d:I

    if-eq v5, v6, :cond_1c

    invoke-virtual {v2, v7, v13}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    :cond_1c
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :goto_e
    if-eqz v4, :cond_0

    invoke-virtual {v2, v3, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto/16 :goto_0

    :cond_1d
    iget v4, v13, Lv2;->d:I

    iget v5, v14, Lv2;->b:I

    if-ge v4, v5, :cond_1e

    move/from16 v16, v8

    goto :goto_f

    :cond_1e
    const/16 v16, 0x0

    :goto_f
    iget v6, v13, Lv2;->b:I

    if-ge v6, v5, :cond_1f

    add-int/lit8 v16, v16, 0x1

    :cond_1f
    if-gt v5, v6, :cond_20

    iget v5, v14, Lv2;->d:I

    add-int/2addr v6, v5

    iput v6, v13, Lv2;->b:I

    :cond_20
    iget v5, v14, Lv2;->b:I

    if-gt v5, v4, :cond_21

    iget v6, v14, Lv2;->d:I

    add-int/2addr v4, v6

    iput v4, v13, Lv2;->d:I

    :cond_21
    add-int v5, v5, v16

    iput v5, v14, Lv2;->b:I

    invoke-virtual {v2, v3, v14}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v7, v13}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_22
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_10
    if-ge v5, v3, :cond_3a

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lv2;

    iget v11, v6, Lv2;->a:I

    if-eq v11, v4, :cond_39

    iget-object v12, v0, Landroidx/recyclerview/widget/a;->a:Lw40;

    if-eq v11, v9, :cond_2e

    if-eq v11, v10, :cond_24

    if-eq v11, v7, :cond_23

    :goto_11
    move v14, v9

    const/4 v9, 0x0

    goto/16 :goto_21

    :cond_23
    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/a;->i(Lv2;)V

    goto :goto_11

    :cond_24
    iget v11, v6, Lv2;->b:I

    iget v13, v6, Lv2;->d:I

    add-int/2addr v13, v11

    move v7, v8

    move v14, v11

    const/4 v15, 0x0

    :goto_12
    if-ge v11, v13, :cond_2b

    invoke-virtual {v1, v11, v4}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForPosition(IZ)Landroidx/recyclerview/widget/n;

    move-result-object v8

    if-nez v8, :cond_25

    goto :goto_13

    :cond_25
    iget-object v9, v1, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Llb;

    iget-object v10, v8, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    iget-object v9, v9, Llb;->c:Ljava/util/ArrayList;

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_26

    :goto_13
    const/4 v8, 0x0

    :cond_26
    if-nez v8, :cond_27

    invoke-virtual {v0, v11}, Landroidx/recyclerview/widget/a;->a(I)Z

    move-result v8

    if-eqz v8, :cond_28

    :cond_27
    const/4 v8, 0x4

    goto :goto_15

    :cond_28
    if-ne v7, v4, :cond_29

    iget-object v7, v6, Lv2;->c:Ljava/lang/Object;

    const/4 v8, 0x4

    invoke-virtual {v0, v8, v7, v14, v15}, Landroidx/recyclerview/widget/a;->h(ILjava/lang/Object;II)Lv2;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroidx/recyclerview/widget/a;->i(Lv2;)V

    move v14, v11

    const/4 v15, 0x0

    goto :goto_14

    :cond_29
    const/4 v8, 0x4

    :goto_14
    const/4 v7, 0x0

    goto :goto_16

    :goto_15
    if-nez v7, :cond_2a

    iget-object v7, v6, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v0, v8, v7, v14, v15}, Landroidx/recyclerview/widget/a;->h(ILjava/lang/Object;II)Lv2;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroidx/recyclerview/widget/a;->d(Lv2;)V

    move v14, v11

    const/4 v15, 0x0

    :cond_2a
    move v7, v4

    :goto_16
    add-int/2addr v15, v4

    add-int/lit8 v11, v11, 0x1

    const/4 v8, -0x1

    const/4 v9, 0x2

    const/4 v10, 0x4

    goto :goto_12

    :cond_2b
    iget v8, v6, Lv2;->d:I

    if-eq v15, v8, :cond_2c

    iget-object v8, v6, Lv2;->c:Ljava/lang/Object;

    const/4 v9, 0x0

    iput-object v9, v6, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v12, v6}, Lw40;->a(Ljava/lang/Object;)Z

    const/4 v9, 0x4

    invoke-virtual {v0, v9, v8, v14, v15}, Landroidx/recyclerview/widget/a;->h(ILjava/lang/Object;II)Lv2;

    move-result-object v6

    goto :goto_17

    :cond_2c
    const/4 v9, 0x4

    :goto_17
    if-nez v7, :cond_2d

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/a;->d(Lv2;)V

    goto :goto_18

    :cond_2d
    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/a;->i(Lv2;)V

    :goto_18
    const/4 v9, 0x0

    const/4 v14, 0x2

    goto/16 :goto_21

    :cond_2e
    move v9, v10

    iget v7, v6, Lv2;->b:I

    iget v8, v6, Lv2;->d:I

    add-int/2addr v8, v7

    move v10, v7

    const/4 v11, 0x0

    const/4 v13, -0x1

    :goto_19
    if-ge v10, v8, :cond_36

    invoke-virtual {v1, v10, v4}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForPosition(IZ)Landroidx/recyclerview/widget/n;

    move-result-object v14

    if-nez v14, :cond_2f

    goto :goto_1a

    :cond_2f
    iget-object v15, v1, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Llb;

    iget-object v9, v14, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    iget-object v15, v15, Llb;->c:Ljava/util/ArrayList;

    invoke-virtual {v15, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_30

    :goto_1a
    const/4 v14, 0x0

    :cond_30
    if-nez v14, :cond_31

    invoke-virtual {v0, v10}, Landroidx/recyclerview/widget/a;->a(I)Z

    move-result v9

    if-eqz v9, :cond_32

    :cond_31
    const/4 v9, 0x0

    const/4 v14, 0x2

    goto :goto_1c

    :cond_32
    const/4 v9, 0x0

    const/4 v14, 0x2

    if-ne v13, v4, :cond_33

    invoke-virtual {v0, v14, v9, v7, v11}, Landroidx/recyclerview/widget/a;->h(ILjava/lang/Object;II)Lv2;

    move-result-object v13

    invoke-virtual {v0, v13}, Landroidx/recyclerview/widget/a;->i(Lv2;)V

    move v13, v4

    goto :goto_1b

    :cond_33
    const/4 v13, 0x0

    :goto_1b
    const/4 v9, 0x0

    goto :goto_1e

    :goto_1c
    if-nez v13, :cond_34

    invoke-virtual {v0, v14, v9, v7, v11}, Landroidx/recyclerview/widget/a;->h(ILjava/lang/Object;II)Lv2;

    move-result-object v13

    invoke-virtual {v0, v13}, Landroidx/recyclerview/widget/a;->d(Lv2;)V

    move v13, v4

    goto :goto_1d

    :cond_34
    const/4 v13, 0x0

    :goto_1d
    move v9, v4

    :goto_1e
    if-eqz v13, :cond_35

    sub-int/2addr v10, v11

    sub-int/2addr v8, v11

    move v11, v4

    goto :goto_1f

    :cond_35
    add-int/lit8 v11, v11, 0x1

    :goto_1f
    add-int/2addr v10, v4

    move v13, v9

    const/4 v9, 0x4

    goto :goto_19

    :cond_36
    iget v8, v6, Lv2;->d:I

    const/4 v9, 0x0

    if-eq v11, v8, :cond_37

    iput-object v9, v6, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v12, v6}, Lw40;->a(Ljava/lang/Object;)Z

    const/4 v14, 0x2

    invoke-virtual {v0, v14, v9, v7, v11}, Landroidx/recyclerview/widget/a;->h(ILjava/lang/Object;II)Lv2;

    move-result-object v6

    goto :goto_20

    :cond_37
    const/4 v14, 0x2

    :goto_20
    if-nez v13, :cond_38

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/a;->d(Lv2;)V

    goto :goto_21

    :cond_38
    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/a;->i(Lv2;)V

    goto :goto_21

    :cond_39
    move v14, v9

    const/4 v9, 0x0

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/a;->i(Lv2;)V

    :goto_21
    add-int/lit8 v5, v5, 0x1

    move v9, v14

    const/16 v7, 0x8

    const/4 v8, -0x1

    const/4 v10, 0x4

    goto/16 :goto_10

    :cond_3a
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final k(Ljava/util/ArrayList;)V
    .locals 4

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv2;

    const/4 v3, 0x0

    iput-object v3, v2, Lv2;->c:Ljava/lang/Object;

    iget-object v3, p0, Landroidx/recyclerview/widget/a;->a:Lw40;

    invoke-virtual {v3, v2}, Lw40;->a(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final l(II)I
    .locals 9

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_0
    const/16 v3, 0x8

    if-ltz v1, :cond_d

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lv2;

    iget v5, v4, Lv2;->a:I

    iget v6, v4, Lv2;->b:I

    const/4 v7, 0x2

    if-ne v5, v3, :cond_8

    iget v3, v4, Lv2;->d:I

    if-ge v6, v3, :cond_0

    move v8, v3

    move v5, v6

    goto :goto_1

    :cond_0
    move v5, v3

    move v8, v6

    :goto_1
    if-lt p1, v5, :cond_6

    if-gt p1, v8, :cond_6

    if-ne v5, v6, :cond_3

    if-ne p2, v2, :cond_1

    add-int/lit8 v3, v3, 0x1

    iput v3, v4, Lv2;->d:I

    goto :goto_2

    :cond_1
    if-ne p2, v7, :cond_2

    add-int/lit8 v3, v3, -0x1

    iput v3, v4, Lv2;->d:I

    :cond_2
    :goto_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_3
    if-ne p2, v2, :cond_4

    add-int/lit8 v6, v6, 0x1

    iput v6, v4, Lv2;->b:I

    goto :goto_3

    :cond_4
    if-ne p2, v7, :cond_5

    add-int/lit8 v6, v6, -0x1

    iput v6, v4, Lv2;->b:I

    :cond_5
    :goto_3
    add-int/lit8 p1, p1, -0x1

    goto :goto_4

    :cond_6
    if-ge p1, v6, :cond_c

    if-ne p2, v2, :cond_7

    add-int/lit8 v6, v6, 0x1

    iput v6, v4, Lv2;->b:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v4, Lv2;->d:I

    goto :goto_4

    :cond_7
    if-ne p2, v7, :cond_c

    add-int/lit8 v6, v6, -0x1

    iput v6, v4, Lv2;->b:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v4, Lv2;->d:I

    goto :goto_4

    :cond_8
    if-gt v6, p1, :cond_a

    if-ne v5, v2, :cond_9

    iget v3, v4, Lv2;->d:I

    sub-int/2addr p1, v3

    goto :goto_4

    :cond_9
    if-ne v5, v7, :cond_c

    iget v3, v4, Lv2;->d:I

    add-int/2addr p1, v3

    goto :goto_4

    :cond_a
    if-ne p2, v2, :cond_b

    add-int/lit8 v6, v6, 0x1

    iput v6, v4, Lv2;->b:I

    goto :goto_4

    :cond_b
    if-ne p2, v7, :cond_c

    add-int/lit8 v6, v6, -0x1

    iput v6, v4, Lv2;->b:I

    :cond_c
    :goto_4
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_d
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    sub-int/2addr p2, v2

    :goto_5
    if-ltz p2, :cond_11

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv2;

    iget v2, v1, Lv2;->a:I

    iget v4, v1, Lv2;->d:I

    iget-object v5, p0, Landroidx/recyclerview/widget/a;->a:Lw40;

    const/4 v6, 0x0

    if-ne v2, v3, :cond_f

    iget v2, v1, Lv2;->b:I

    if-eq v4, v2, :cond_e

    if-gez v4, :cond_10

    :cond_e
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iput-object v6, v1, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v5, v1}, Lw40;->a(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_f
    if-gtz v4, :cond_10

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iput-object v6, v1, Lv2;->c:Ljava/lang/Object;

    invoke-virtual {v5, v1}, Lw40;->a(Ljava/lang/Object;)Z

    :cond_10
    :goto_6
    add-int/lit8 p2, p2, -0x1

    goto :goto_5

    :cond_11
    return p1
.end method
