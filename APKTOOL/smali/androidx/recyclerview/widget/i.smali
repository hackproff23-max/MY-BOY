.class public final Landroidx/recyclerview/widget/i;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public b:Ljava/util/ArrayList;

.field public final c:Ljava/util/ArrayList;

.field public final d:Ljava/util/List;

.field public e:I

.field public f:I

.field public g:Lr70;

.field public final synthetic h:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/recyclerview/widget/i;->h:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/recyclerview/widget/i;->a:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/recyclerview/widget/i;->b:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/i;->c:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Landroidx/recyclerview/widget/i;->d:Ljava/util/List;

    const/4 p1, 0x2

    iput p1, p0, Landroidx/recyclerview/widget/i;->e:I

    iput p1, p0, Landroidx/recyclerview/widget/i;->f:I

    return-void
.end method

.method public static e(Landroid/view/ViewGroup;Z)V
    .locals 4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_0
    if-ltz v0, :cond_1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_0

    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2, v1}, Landroidx/recyclerview/widget/i;->e(Landroid/view/ViewGroup;Z)V

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    if-nez p1, :cond_2

    return-void

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p1

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/n;Z)V
    .locals 5

    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->clearNestedRecyclerViewIfNotNested(Landroidx/recyclerview/widget/n;)V

    iget-object v0, p1, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    iget-object v1, p0, Landroidx/recyclerview/widget/i;->h:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, v1, Landroidx/recyclerview/widget/RecyclerView;->mAccessibilityDelegate:Ly70;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ly70;->getItemDelegate()Lh0;

    move-result-object v2

    instance-of v4, v2, Lx70;

    if-eqz v4, :cond_0

    check-cast v2, Lx70;

    iget-object v2, v2, Lx70;->b:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lh0;

    goto :goto_0

    :cond_0
    move-object v2, v3

    :goto_0
    invoke-static {v0, v2}, Lpm0;->o(Landroid/view/View;Lh0;)V

    :cond_1
    if-eqz p2, :cond_4

    iget-object p2, v1, Landroidx/recyclerview/widget/RecyclerView;->mRecyclerListeners:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-gtz p2, :cond_3

    iget-object p2, v1, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    if-eqz p2, :cond_2

    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/f;->onViewRecycled(Landroidx/recyclerview/widget/n;)V

    :cond_2
    iget-object p2, v1, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    if-eqz p2, :cond_4

    iget-object p2, v1, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Lzm0;

    invoke-virtual {p2, p1}, Lzm0;->d(Landroidx/recyclerview/widget/n;)V

    goto :goto_1

    :cond_3
    iget-object p0, v1, Landroidx/recyclerview/widget/RecyclerView;->mRecyclerListeners:Ljava/util/List;

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lbv;->n()V

    return-void

    :cond_4
    :goto_1
    iput-object v3, p1, Landroidx/recyclerview/widget/n;->mBindingAdapter:Landroidx/recyclerview/widget/f;

    iput-object v3, p1, Landroidx/recyclerview/widget/n;->mOwnerRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/i;->c()Lr70;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->getItemViewType()I

    move-result p2

    invoke-virtual {p0, p2}, Lr70;->a(I)Lq70;

    move-result-object v0

    iget-object v0, v0, Lq70;->a:Ljava/util/ArrayList;

    iget-object p0, p0, Lr70;->a:Landroid/util/SparseArray;

    invoke-virtual {p0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lq70;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x5

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-gt p0, p2, :cond_5

    return-void

    :cond_5
    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->resetInternal()V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final b(I)I
    .locals 4

    iget-object p0, p0, Landroidx/recyclerview/widget/i;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-ltz p1, :cond_1

    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    invoke-virtual {v0}, Lv70;->b()I

    move-result v0

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    iget-boolean v0, v0, Lv70;->g:Z

    if-nez v0, :cond_0

    return p1

    :cond_0
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/a;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroidx/recyclerview/widget/a;->f(II)I

    move-result p0

    return p0

    :cond_1
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    invoke-virtual {v1}, Lv70;->b()I

    move-result v1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "invalid position "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ". State item count is "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final c()Lr70;
    .locals 2

    iget-object v0, p0, Landroidx/recyclerview/widget/i;->g:Lr70;

    if-nez v0, :cond_0

    new-instance v0, Lr70;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, v0, Lr70;->a:Landroid/util/SparseArray;

    const/4 v1, 0x0

    iput v1, v0, Lr70;->b:I

    iput-object v0, p0, Landroidx/recyclerview/widget/i;->g:Lr70;

    :cond_0
    return-object v0
.end method

.method public final d(I)Landroid/view/View;
    .locals 2

    const-wide v0, 0x7fffffffffffffffL

    invoke-virtual {p0, p1, v0, v1}, Landroidx/recyclerview/widget/i;->k(IJ)Landroidx/recyclerview/widget/n;

    move-result-object p0

    iget-object p0, p0, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    return-object p0
.end method

.method public final f()V
    .locals 2

    iget-object v0, p0, Landroidx/recyclerview/widget/i;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_0

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/i;->g(I)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    sget-boolean v0, Landroidx/recyclerview/widget/RecyclerView;->ALLOW_THREAD_GAP_WORK:Z

    if-eqz v0, :cond_2

    iget-object p0, p0, Landroidx/recyclerview/widget/i;->h:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPrefetchRegistry:Landroidx/recyclerview/widget/b;

    iget-object v0, p0, Landroidx/recyclerview/widget/b;->c:[I

    if-eqz v0, :cond_1

    const/4 v1, -0x1

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Landroidx/recyclerview/widget/b;->d:I

    :cond_2
    return-void
.end method

.method public final g(I)V
    .locals 3

    iget-object v0, p0, Landroidx/recyclerview/widget/i;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/n;

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Landroidx/recyclerview/widget/i;->a(Landroidx/recyclerview/widget/n;Z)V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    return-void
.end method

.method public final h(Landroid/view/View;)V
    .locals 3

    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/n;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/n;->isTmpDetached()Z

    move-result v1

    iget-object v2, p0, Landroidx/recyclerview/widget/i;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v2, p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->removeDetachedView(Landroid/view/View;Z)V

    :cond_0
    invoke-virtual {v0}, Landroidx/recyclerview/widget/n;->isScrap()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {v0}, Landroidx/recyclerview/widget/n;->unScrap()V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroidx/recyclerview/widget/n;->wasReturnedFromScrap()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {v0}, Landroidx/recyclerview/widget/n;->clearReturnedFromScrapFlag()V

    :cond_2
    :goto_0
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/i;->i(Landroidx/recyclerview/widget/n;)V

    iget-object p0, v2, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/g;

    if-eqz p0, :cond_3

    invoke-virtual {v0}, Landroidx/recyclerview/widget/n;->isRecyclable()Z

    move-result p0

    if-nez p0, :cond_3

    iget-object p0, v2, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/g;

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/g;->d(Landroidx/recyclerview/widget/n;)V

    :cond_3
    return-void
.end method

.method public final i(Landroidx/recyclerview/widget/n;)V
    .locals 11

    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->isScrap()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object v3, p0, Landroidx/recyclerview/widget/i;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_e

    iget-object v0, p1, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    goto/16 :goto_8

    :cond_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->isTmpDetached()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->shouldIgnore()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->doesTransientStatePreventRecycling()Z

    move-result v0

    iget-object v4, v3, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    if-eqz v4, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v4, p1}, Landroidx/recyclerview/widget/f;->onFailedToRecycleView(Landroidx/recyclerview/widget/n;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->isRecyclable()Z

    move-result v4

    if-eqz v4, :cond_a

    :goto_0
    iget v4, p0, Landroidx/recyclerview/widget/i;->f:I

    if-lez v4, :cond_8

    const/16 v4, 0x20e

    invoke-virtual {p1, v4}, Landroidx/recyclerview/widget/n;->hasAnyOfTheFlags(I)Z

    move-result v4

    if-nez v4, :cond_8

    iget-object v4, p0, Landroidx/recyclerview/widget/i;->c:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    iget v6, p0, Landroidx/recyclerview/widget/i;->f:I

    if-lt v5, v6, :cond_2

    if-lez v5, :cond_2

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/i;->g(I)V

    add-int/lit8 v5, v5, -0x1

    :cond_2
    sget-boolean v6, Landroidx/recyclerview/widget/RecyclerView;->ALLOW_THREAD_GAP_WORK:Z

    if-eqz v6, :cond_7

    if-lez v5, :cond_7

    iget-object v6, v3, Landroidx/recyclerview/widget/RecyclerView;->mPrefetchRegistry:Landroidx/recyclerview/widget/b;

    iget v7, p1, Landroidx/recyclerview/widget/n;->mPosition:I

    iget-object v8, v6, Landroidx/recyclerview/widget/b;->c:[I

    if-eqz v8, :cond_4

    iget v8, v6, Landroidx/recyclerview/widget/b;->d:I

    mul-int/lit8 v8, v8, 0x2

    move v9, v1

    :goto_1
    if-ge v9, v8, :cond_4

    iget-object v10, v6, Landroidx/recyclerview/widget/b;->c:[I

    aget v10, v10, v9

    if-ne v10, v7, :cond_3

    goto :goto_4

    :cond_3
    add-int/lit8 v9, v9, 0x2

    goto :goto_1

    :cond_4
    add-int/lit8 v5, v5, -0x1

    :goto_2
    if-ltz v5, :cond_6

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/recyclerview/widget/n;

    iget v6, v6, Landroidx/recyclerview/widget/n;->mPosition:I

    iget-object v7, v3, Landroidx/recyclerview/widget/RecyclerView;->mPrefetchRegistry:Landroidx/recyclerview/widget/b;

    iget-object v8, v7, Landroidx/recyclerview/widget/b;->c:[I

    if-eqz v8, :cond_6

    iget v8, v7, Landroidx/recyclerview/widget/b;->d:I

    mul-int/lit8 v8, v8, 0x2

    move v9, v1

    :goto_3
    if-ge v9, v8, :cond_6

    iget-object v10, v7, Landroidx/recyclerview/widget/b;->c:[I

    aget v10, v10, v9

    if-ne v10, v6, :cond_5

    add-int/lit8 v5, v5, -0x1

    goto :goto_2

    :cond_5
    add-int/lit8 v9, v9, 0x2

    goto :goto_3

    :cond_6
    add-int/2addr v5, v2

    :cond_7
    :goto_4
    invoke-virtual {v4, v5, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move v4, v2

    goto :goto_5

    :cond_8
    move v4, v1

    :goto_5
    if-nez v4, :cond_9

    invoke-virtual {p0, p1, v2}, Landroidx/recyclerview/widget/i;->a(Landroidx/recyclerview/widget/n;Z)V

    :goto_6
    move v1, v4

    goto :goto_7

    :cond_9
    move v2, v1

    goto :goto_6

    :cond_a
    move v2, v1

    :goto_7
    iget-object p0, v3, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Lzm0;

    invoke-virtual {p0, p1}, Lzm0;->d(Landroidx/recyclerview/widget/n;)V

    if-nez v1, :cond_b

    if-nez v2, :cond_b

    if-eqz v0, :cond_b

    const/4 p0, 0x0

    iput-object p0, p1, Landroidx/recyclerview/widget/n;->mBindingAdapter:Landroidx/recyclerview/widget/f;

    iput-object p0, p1, Landroidx/recyclerview/widget/n;->mOwnerRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    :cond_b
    return-void

    :cond_c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Trying to recycle an ignored view holder. You should first call stopIgnoringView(view) before calling recycle."

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3, p0}, Lae0;->f(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-void

    :cond_d
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Tmp detached view should be removed from RecyclerView before it can be recycled: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-static {v3, p0}, Lae0;->f(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-void

    :cond_e
    :goto_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Scrapped or attached views may not be recycled. isScrap:"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->isScrap()Z

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " isAttached:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_f

    move v1, v2

    :cond_f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final j(Landroid/view/View;)V
    .locals 2

    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/n;

    move-result-object p1

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/n;->hasAnyOfTheFlags(I)Z

    move-result v0

    iget-object v1, p0, Landroidx/recyclerview/widget/i;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->isUpdated()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v1, p1}, Landroidx/recyclerview/widget/RecyclerView;->canReuseUpdatedViewHolder(Landroidx/recyclerview/widget/n;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Landroidx/recyclerview/widget/i;->b:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/i;->b:Ljava/util/ArrayList;

    :cond_1
    const/4 v0, 0x1

    invoke-virtual {p1, p0, v0}, Landroidx/recyclerview/widget/n;->setScrapContainer(Landroidx/recyclerview/widget/i;Z)V

    iget-object p0, p0, Landroidx/recyclerview/widget/i;->b:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_2
    :goto_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->isInvalid()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, v1, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/f;->hasStableIds()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Called scrap view with an invalid view. Invalid views cannot be reused from scrap, they should rebound from recycler pool."

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p0}, Lae0;->f(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-void

    :cond_4
    :goto_1
    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroidx/recyclerview/widget/n;->setScrapContainer(Landroidx/recyclerview/widget/i;Z)V

    iget-object p0, p0, Landroidx/recyclerview/widget/i;->a:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final k(IJ)Landroidx/recyclerview/widget/n;
    .locals 28

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Landroidx/recyclerview/widget/i;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-ltz v1, :cond_3f

    iget-object v3, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    invoke-virtual {v3}, Lv70;->b()I

    move-result v3

    if-ge v1, v3, :cond_3f

    iget-object v3, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    iget-boolean v3, v3, Lv70;->g:Z

    const/16 v4, 0x20

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v3, :cond_5

    iget-object v3, v0, Landroidx/recyclerview/widget/i;->b:Ljava/util/ArrayList;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_0

    goto :goto_2

    :cond_0
    move v8, v7

    :goto_0
    if-ge v8, v3, :cond_2

    iget-object v9, v0, Landroidx/recyclerview/widget/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/recyclerview/widget/n;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->wasReturnedFromScrap()Z

    move-result v10

    if-nez v10, :cond_1

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->getLayoutPosition()I

    move-result v10

    if-ne v10, v1, :cond_1

    invoke-virtual {v9, v4}, Landroidx/recyclerview/widget/n;->addFlags(I)V

    goto :goto_3

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_2
    iget-object v8, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    invoke-virtual {v8}, Landroidx/recyclerview/widget/f;->hasStableIds()Z

    move-result v8

    if-eqz v8, :cond_4

    iget-object v8, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/a;

    invoke-virtual {v8, v1, v7}, Landroidx/recyclerview/widget/a;->f(II)I

    move-result v8

    if-lez v8, :cond_4

    iget-object v9, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/f;->getItemCount()I

    move-result v9

    if-ge v8, v9, :cond_4

    iget-object v9, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    invoke-virtual {v9, v8}, Landroidx/recyclerview/widget/f;->getItemId(I)J

    move-result-wide v8

    move v10, v7

    :goto_1
    if-ge v10, v3, :cond_4

    iget-object v11, v0, Landroidx/recyclerview/widget/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroidx/recyclerview/widget/n;

    invoke-virtual {v11}, Landroidx/recyclerview/widget/n;->wasReturnedFromScrap()Z

    move-result v12

    if-nez v12, :cond_3

    invoke-virtual {v11}, Landroidx/recyclerview/widget/n;->getItemId()J

    move-result-wide v12

    cmp-long v12, v12, v8

    if-nez v12, :cond_3

    invoke-virtual {v11, v4}, Landroidx/recyclerview/widget/n;->addFlags(I)V

    move-object v9, v11

    goto :goto_3

    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    move-object v9, v5

    :goto_3
    if-eqz v9, :cond_6

    move v3, v6

    goto :goto_4

    :cond_5
    move-object v9, v5

    :cond_6
    move v3, v7

    :goto_4
    iget-object v8, v0, Landroidx/recyclerview/widget/i;->a:Ljava/util/ArrayList;

    iget-object v10, v0, Landroidx/recyclerview/widget/i;->c:Ljava/util/ArrayList;

    if-nez v9, :cond_1a

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    move v11, v7

    :goto_5
    if-ge v11, v9, :cond_9

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroidx/recyclerview/widget/n;

    invoke-virtual {v12}, Landroidx/recyclerview/widget/n;->wasReturnedFromScrap()Z

    move-result v13

    if-nez v13, :cond_8

    invoke-virtual {v12}, Landroidx/recyclerview/widget/n;->getLayoutPosition()I

    move-result v13

    if-ne v13, v1, :cond_8

    invoke-virtual {v12}, Landroidx/recyclerview/widget/n;->isInvalid()Z

    move-result v13

    if-nez v13, :cond_8

    iget-object v13, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    iget-boolean v13, v13, Lv70;->g:Z

    if-nez v13, :cond_7

    invoke-virtual {v12}, Landroidx/recyclerview/widget/n;->isRemoved()Z

    move-result v13

    if-nez v13, :cond_8

    :cond_7
    invoke-virtual {v12, v4}, Landroidx/recyclerview/widget/n;->addFlags(I)V

    :goto_6
    move-object v9, v12

    goto/16 :goto_a

    :cond_8
    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    :cond_9
    iget-object v9, v2, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Llb;

    iget-object v9, v9, Llb;->c:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v11

    move v12, v7

    :goto_7
    if-ge v12, v11, :cond_b

    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/view/View;

    invoke-static {v13}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/n;

    move-result-object v14

    invoke-virtual {v14}, Landroidx/recyclerview/widget/n;->getLayoutPosition()I

    move-result v15

    if-ne v15, v1, :cond_a

    invoke-virtual {v14}, Landroidx/recyclerview/widget/n;->isInvalid()Z

    move-result v15

    if-nez v15, :cond_a

    invoke-virtual {v14}, Landroidx/recyclerview/widget/n;->isRemoved()Z

    move-result v14

    if-nez v14, :cond_a

    goto :goto_8

    :cond_a
    add-int/lit8 v12, v12, 0x1

    goto :goto_7

    :cond_b
    move-object v13, v5

    :goto_8
    if-eqz v13, :cond_f

    invoke-static {v13}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/n;

    move-result-object v9

    iget-object v11, v2, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Llb;

    iget-object v12, v11, Llb;->b:Lkb;

    iget-object v14, v11, Llb;->a:Lz60;

    iget-object v14, v14, Lz60;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v14, v13}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v14

    if-ltz v14, :cond_e

    invoke-virtual {v12, v14}, Lkb;->d(I)Z

    move-result v15

    if-eqz v15, :cond_d

    invoke-virtual {v12, v14}, Lkb;->a(I)V

    invoke-virtual {v11, v13}, Llb;->k(Landroid/view/View;)V

    iget-object v11, v2, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Llb;

    invoke-virtual {v11, v13}, Llb;->j(Landroid/view/View;)I

    move-result v11

    const/4 v12, -0x1

    if-eq v11, v12, :cond_c

    iget-object v12, v2, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Llb;

    invoke-virtual {v12, v11}, Llb;->c(I)V

    invoke-virtual {v0, v13}, Landroidx/recyclerview/widget/i;->j(Landroid/view/View;)V

    const/16 v11, 0x2020

    invoke-virtual {v9, v11}, Landroidx/recyclerview/widget/n;->addFlags(I)V

    goto :goto_a

    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "layout index should not be -1 after unhiding a view:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-static {v2, v0}, Lae0;->f(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lbv;->s(Ljava/lang/String;)V

    return-object v5

    :cond_d
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "trying to unhide a view that was not hidden"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    const-string v0, "view is not a child, cannot hide "

    invoke-static {v13, v0}, Lq;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v5

    :cond_f
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v9

    move v11, v7

    :goto_9
    if-ge v11, v9, :cond_11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroidx/recyclerview/widget/n;

    invoke-virtual {v12}, Landroidx/recyclerview/widget/n;->isInvalid()Z

    move-result v13

    if-nez v13, :cond_10

    invoke-virtual {v12}, Landroidx/recyclerview/widget/n;->getLayoutPosition()I

    move-result v13

    if-ne v13, v1, :cond_10

    invoke-virtual {v12}, Landroidx/recyclerview/widget/n;->isAttachedToTransitionOverlay()Z

    move-result v13

    if-nez v13, :cond_10

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto/16 :goto_6

    :cond_10
    add-int/lit8 v11, v11, 0x1

    goto :goto_9

    :cond_11
    move-object v9, v5

    :goto_a
    if-eqz v9, :cond_1a

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->isRemoved()Z

    move-result v11

    if-eqz v11, :cond_12

    iget-object v11, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    iget-boolean v11, v11, Lv70;->g:Z

    goto :goto_b

    :cond_12
    iget v11, v9, Landroidx/recyclerview/widget/n;->mPosition:I

    if-ltz v11, :cond_19

    iget-object v12, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    invoke-virtual {v12}, Landroidx/recyclerview/widget/f;->getItemCount()I

    move-result v12

    if-ge v11, v12, :cond_19

    iget-object v11, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    iget-boolean v11, v11, Lv70;->g:Z

    if-nez v11, :cond_14

    iget-object v11, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    iget v12, v9, Landroidx/recyclerview/widget/n;->mPosition:I

    invoke-virtual {v11, v12}, Landroidx/recyclerview/widget/f;->getItemViewType(I)I

    move-result v11

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->getItemViewType()I

    move-result v12

    if-eq v11, v12, :cond_14

    :cond_13
    move v11, v7

    goto :goto_b

    :cond_14
    iget-object v11, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    invoke-virtual {v11}, Landroidx/recyclerview/widget/f;->hasStableIds()Z

    move-result v11

    if-eqz v11, :cond_15

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->getItemId()J

    move-result-wide v11

    iget-object v13, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    iget v14, v9, Landroidx/recyclerview/widget/n;->mPosition:I

    invoke-virtual {v13, v14}, Landroidx/recyclerview/widget/f;->getItemId(I)J

    move-result-wide v13

    cmp-long v11, v11, v13

    if-nez v11, :cond_13

    :cond_15
    move v11, v6

    :goto_b
    if-nez v11, :cond_18

    const/4 v11, 0x4

    invoke-virtual {v9, v11}, Landroidx/recyclerview/widget/n;->addFlags(I)V

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->isScrap()Z

    move-result v11

    if-eqz v11, :cond_16

    iget-object v11, v9, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    invoke-virtual {v2, v11, v7}, Landroidx/recyclerview/widget/RecyclerView;->removeDetachedView(Landroid/view/View;Z)V

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->unScrap()V

    goto :goto_c

    :cond_16
    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->wasReturnedFromScrap()Z

    move-result v11

    if-eqz v11, :cond_17

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->clearReturnedFromScrapFlag()V

    :cond_17
    :goto_c
    invoke-virtual {v0, v9}, Landroidx/recyclerview/widget/i;->i(Landroidx/recyclerview/widget/n;)V

    move-object v9, v5

    goto :goto_d

    :cond_18
    move v3, v6

    goto :goto_d

    :cond_19
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Inconsistency detected. Invalid view holder adapter position"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-static {v2, v0}, Lae0;->f(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lq;->s(Ljava/lang/String;)V

    return-object v5

    :cond_1a
    :goto_d
    const-wide v17, 0x7fffffffffffffffL

    if-nez v9, :cond_2d

    const-wide/16 v19, 0x3

    iget-object v11, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/a;

    invoke-virtual {v11, v1, v7}, Landroidx/recyclerview/widget/a;->f(II)I

    move-result v11

    if-ltz v11, :cond_2c

    iget-object v12, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    invoke-virtual {v12}, Landroidx/recyclerview/widget/f;->getItemCount()I

    move-result v12

    if-ge v11, v12, :cond_2c

    iget-object v12, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    invoke-virtual {v12, v11}, Landroidx/recyclerview/widget/f;->getItemViewType(I)I

    move-result v12

    const-wide/16 v21, 0x4

    iget-object v13, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    invoke-virtual {v13}, Landroidx/recyclerview/widget/f;->hasStableIds()Z

    move-result v13

    if-eqz v13, :cond_22

    iget-object v9, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    invoke-virtual {v9, v11}, Landroidx/recyclerview/widget/f;->getItemId(I)J

    move-result-wide v13

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v6

    :goto_e
    if-ltz v9, :cond_1e

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v23

    const-wide/16 v24, 0x0

    move-object/from16 v15, v23

    check-cast v15, Landroidx/recyclerview/widget/n;

    invoke-virtual {v15}, Landroidx/recyclerview/widget/n;->getItemId()J

    move-result-wide v26

    cmp-long v16, v26, v13

    if-nez v16, :cond_1d

    invoke-virtual {v15}, Landroidx/recyclerview/widget/n;->wasReturnedFromScrap()Z

    move-result v16

    if-nez v16, :cond_1d

    move/from16 v16, v6

    invoke-virtual {v15}, Landroidx/recyclerview/widget/n;->getItemViewType()I

    move-result v6

    if-ne v12, v6, :cond_1c

    invoke-virtual {v15, v4}, Landroidx/recyclerview/widget/n;->addFlags(I)V

    invoke-virtual {v15}, Landroidx/recyclerview/widget/n;->isRemoved()Z

    move-result v4

    if-eqz v4, :cond_1b

    iget-object v4, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    iget-boolean v4, v4, Lv70;->g:Z

    if-nez v4, :cond_1b

    const/4 v4, 0x2

    const/16 v6, 0xe

    invoke-virtual {v15, v4, v6}, Landroidx/recyclerview/widget/n;->setFlags(II)V

    :cond_1b
    move-object v9, v15

    goto :goto_11

    :cond_1c
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object v6, v15, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    invoke-virtual {v2, v6, v7}, Landroidx/recyclerview/widget/RecyclerView;->removeDetachedView(Landroid/view/View;Z)V

    iget-object v6, v15, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    invoke-static {v6}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/n;

    move-result-object v6

    iput-object v5, v6, Landroidx/recyclerview/widget/n;->mScrapContainer:Landroidx/recyclerview/widget/i;

    iput-boolean v7, v6, Landroidx/recyclerview/widget/n;->mInChangeScrap:Z

    invoke-virtual {v6}, Landroidx/recyclerview/widget/n;->clearReturnedFromScrapFlag()V

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/i;->i(Landroidx/recyclerview/widget/n;)V

    goto :goto_f

    :cond_1d
    move/from16 v16, v6

    :goto_f
    add-int/lit8 v9, v9, -0x1

    move/from16 v6, v16

    goto :goto_e

    :cond_1e
    move/from16 v16, v6

    const-wide/16 v24, 0x0

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    :goto_10
    if-ltz v4, :cond_20

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/recyclerview/widget/n;

    invoke-virtual {v6}, Landroidx/recyclerview/widget/n;->getItemId()J

    move-result-wide v8

    cmp-long v8, v8, v13

    if-nez v8, :cond_21

    invoke-virtual {v6}, Landroidx/recyclerview/widget/n;->isAttachedToTransitionOverlay()Z

    move-result v8

    if-nez v8, :cond_21

    invoke-virtual {v6}, Landroidx/recyclerview/widget/n;->getItemViewType()I

    move-result v8

    if-ne v12, v8, :cond_1f

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-object v9, v6

    goto :goto_11

    :cond_1f
    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/i;->g(I)V

    :cond_20
    move-object v9, v5

    goto :goto_11

    :cond_21
    add-int/lit8 v4, v4, -0x1

    goto :goto_10

    :goto_11
    if-eqz v9, :cond_23

    iput v11, v9, Landroidx/recyclerview/widget/n;->mPosition:I

    move/from16 v3, v16

    goto :goto_12

    :cond_22
    move/from16 v16, v6

    const-wide/16 v24, 0x0

    :cond_23
    :goto_12
    if-nez v9, :cond_27

    invoke-virtual {v0}, Landroidx/recyclerview/widget/i;->c()Lr70;

    move-result-object v4

    iget-object v4, v4, Lr70;->a:Landroid/util/SparseArray;

    invoke-virtual {v4, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lq70;

    if-eqz v4, :cond_25

    iget-object v4, v4, Lq70;->a:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_25

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    :goto_13
    if-ltz v6, :cond_25

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/recyclerview/widget/n;

    invoke-virtual {v8}, Landroidx/recyclerview/widget/n;->isAttachedToTransitionOverlay()Z

    move-result v8

    if-nez v8, :cond_24

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/n;

    goto :goto_14

    :cond_24
    add-int/lit8 v6, v6, -0x1

    goto :goto_13

    :cond_25
    move-object v4, v5

    :goto_14
    if-eqz v4, :cond_26

    invoke-virtual {v4}, Landroidx/recyclerview/widget/n;->resetInternal()V

    sget-boolean v6, Landroidx/recyclerview/widget/RecyclerView;->FORCE_INVALIDATE_DISPLAY_LIST:Z

    if-eqz v6, :cond_26

    iget-object v6, v4, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    instance-of v8, v6, Landroid/view/ViewGroup;

    if-eqz v8, :cond_26

    check-cast v6, Landroid/view/ViewGroup;

    invoke-static {v6, v7}, Landroidx/recyclerview/widget/i;->e(Landroid/view/ViewGroup;Z)V

    :cond_26
    move-object v9, v4

    :cond_27
    if-nez v9, :cond_2e

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J

    move-result-wide v8

    cmp-long v4, p2, v17

    if-eqz v4, :cond_29

    iget-object v4, v0, Landroidx/recyclerview/widget/i;->g:Lr70;

    invoke-virtual {v4, v12}, Lr70;->a(I)Lq70;

    move-result-object v4

    iget-wide v10, v4, Lq70;->b:J

    cmp-long v4, v10, v24

    if-eqz v4, :cond_29

    add-long/2addr v10, v8

    cmp-long v4, v10, p2

    if-gez v4, :cond_28

    goto :goto_15

    :cond_28
    return-object v5

    :cond_29
    :goto_15
    iget-object v4, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    invoke-virtual {v4, v2, v12}, Landroidx/recyclerview/widget/f;->createViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/n;

    move-result-object v4

    sget-boolean v6, Landroidx/recyclerview/widget/RecyclerView;->ALLOW_THREAD_GAP_WORK:Z

    if-eqz v6, :cond_2a

    iget-object v6, v4, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    invoke-static {v6}, Landroidx/recyclerview/widget/RecyclerView;->findNestedRecyclerView(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v6

    if-eqz v6, :cond_2a

    new-instance v10, Ljava/lang/ref/WeakReference;

    invoke-direct {v10, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v10, v4, Landroidx/recyclerview/widget/n;->mNestedRecyclerView:Ljava/lang/ref/WeakReference;

    :cond_2a
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J

    move-result-wide v10

    iget-object v6, v0, Landroidx/recyclerview/widget/i;->g:Lr70;

    sub-long/2addr v10, v8

    invoke-virtual {v6, v12}, Lr70;->a(I)Lq70;

    move-result-object v6

    iget-wide v8, v6, Lq70;->b:J

    cmp-long v12, v8, v24

    if-nez v12, :cond_2b

    goto :goto_16

    :cond_2b
    div-long v8, v8, v21

    mul-long v8, v8, v19

    div-long v10, v10, v21

    add-long/2addr v10, v8

    :goto_16
    iput-wide v10, v6, Lq70;->b:J

    move-object v9, v4

    goto :goto_17

    :cond_2c
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    iget-object v3, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    invoke-virtual {v3}, Lv70;->b()I

    move-result v3

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Inconsistency detected. Invalid item position "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "(offset:"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ").state:"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2d
    move/from16 v16, v6

    const-wide/16 v19, 0x3

    const-wide/16 v21, 0x4

    const-wide/16 v24, 0x0

    :cond_2e
    :goto_17
    if-eqz v3, :cond_2f

    iget-object v4, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    iget-boolean v4, v4, Lv70;->g:Z

    if-nez v4, :cond_2f

    const/16 v4, 0x2000

    invoke-virtual {v9, v4}, Landroidx/recyclerview/widget/n;->hasAnyOfTheFlags(I)Z

    move-result v6

    if-eqz v6, :cond_2f

    invoke-virtual {v9, v7, v4}, Landroidx/recyclerview/widget/n;->setFlags(II)V

    iget-object v4, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    iget-boolean v4, v4, Lv70;->j:Z

    if-eqz v4, :cond_2f

    invoke-static {v9}, Landroidx/recyclerview/widget/g;->b(Landroidx/recyclerview/widget/n;)V

    iget-object v4, v2, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/g;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->getUnmodifiedPayloads()Ljava/util/List;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Lg70;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v4, v9}, Lg70;->a(Landroidx/recyclerview/widget/n;)V

    invoke-virtual {v2, v9, v4}, Landroidx/recyclerview/widget/RecyclerView;->recordAnimationInfoIfBouncedHiddenView(Landroidx/recyclerview/widget/n;Lg70;)V

    :cond_2f
    iget-object v4, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    iget-boolean v4, v4, Lv70;->g:Z

    if-eqz v4, :cond_30

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->isBound()Z

    move-result v4

    if-eqz v4, :cond_30

    iput v1, v9, Landroidx/recyclerview/widget/n;->mPreLayoutPosition:I

    goto :goto_18

    :cond_30
    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->isBound()Z

    move-result v4

    if-eqz v4, :cond_32

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->needsUpdate()Z

    move-result v4

    if-nez v4, :cond_32

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->isInvalid()Z

    move-result v4

    if-eqz v4, :cond_31

    goto :goto_19

    :cond_31
    :goto_18
    move v0, v7

    move/from16 v4, v16

    goto/16 :goto_1e

    :cond_32
    :goto_19
    iget-object v4, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/a;

    invoke-virtual {v4, v1, v7}, Landroidx/recyclerview/widget/a;->f(II)I

    move-result v4

    iput-object v5, v9, Landroidx/recyclerview/widget/n;->mBindingAdapter:Landroidx/recyclerview/widget/f;

    iput-object v2, v9, Landroidx/recyclerview/widget/n;->mOwnerRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->getItemViewType()I

    move-result v6

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J

    move-result-wide v10

    cmp-long v8, p2, v17

    if-eqz v8, :cond_33

    iget-object v8, v0, Landroidx/recyclerview/widget/i;->g:Lr70;

    invoke-virtual {v8, v6}, Lr70;->a(I)Lq70;

    move-result-object v6

    iget-wide v12, v6, Lq70;->c:J

    cmp-long v6, v12, v24

    if-eqz v6, :cond_33

    add-long/2addr v12, v10

    cmp-long v6, v12, p2

    if-gez v6, :cond_31

    :cond_33
    iget-object v6, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/f;

    invoke-virtual {v6, v9, v4}, Landroidx/recyclerview/widget/f;->bindViewHolder(Landroidx/recyclerview/widget/n;I)V

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J

    move-result-wide v12

    iget-object v0, v0, Landroidx/recyclerview/widget/i;->g:Lr70;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/n;->getItemViewType()I

    move-result v4

    sub-long/2addr v12, v10

    invoke-virtual {v0, v4}, Lr70;->a(I)Lq70;

    move-result-object v0

    iget-wide v10, v0, Lq70;->c:J

    cmp-long v4, v10, v24

    if-nez v4, :cond_34

    goto :goto_1a

    :cond_34
    div-long v10, v10, v21

    mul-long v10, v10, v19

    div-long v12, v12, v21

    add-long/2addr v12, v10

    :goto_1a
    iput-wide v12, v0, Lq70;->c:J

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->isAccessibilityEnabled()Z

    move-result v0

    if-eqz v0, :cond_3a

    iget-object v0, v9, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    sget-object v4, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Landroid/view/View;->getImportantForAccessibility()I

    move-result v4

    if-nez v4, :cond_35

    move/from16 v4, v16

    invoke-virtual {v0, v4}, Landroid/view/View;->setImportantForAccessibility(I)V

    goto :goto_1b

    :cond_35
    move/from16 v4, v16

    :goto_1b
    iget-object v6, v2, Landroidx/recyclerview/widget/RecyclerView;->mAccessibilityDelegate:Ly70;

    if-nez v6, :cond_36

    goto :goto_1d

    :cond_36
    invoke-virtual {v6}, Ly70;->getItemDelegate()Lh0;

    move-result-object v6

    instance-of v8, v6, Lx70;

    if-eqz v8, :cond_39

    move-object v8, v6

    check-cast v8, Lx70;

    invoke-static {v0}, Lpm0;->e(Landroid/view/View;)Landroid/view/View$AccessibilityDelegate;

    move-result-object v10

    if-nez v10, :cond_37

    goto :goto_1c

    :cond_37
    instance-of v5, v10, Lg0;

    if-eqz v5, :cond_38

    check-cast v10, Lg0;

    iget-object v5, v10, Lg0;->a:Lh0;

    goto :goto_1c

    :cond_38
    new-instance v5, Lh0;

    invoke-direct {v5, v10}, Lh0;-><init>(Landroid/view/View$AccessibilityDelegate;)V

    :goto_1c
    if-eqz v5, :cond_39

    if-eq v5, v8, :cond_39

    iget-object v8, v8, Lx70;->b:Ljava/util/WeakHashMap;

    invoke-virtual {v8, v0, v5}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_39
    invoke-static {v0, v6}, Lpm0;->o(Landroid/view/View;Lh0;)V

    goto :goto_1d

    :cond_3a
    move/from16 v4, v16

    :goto_1d
    iget-object v0, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    iget-boolean v0, v0, Lv70;->g:Z

    if-eqz v0, :cond_3b

    iput v1, v9, Landroidx/recyclerview/widget/n;->mPreLayoutPosition:I

    :cond_3b
    move v0, v4

    :goto_1e
    iget-object v1, v9, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-nez v1, :cond_3c

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Ll70;

    iget-object v2, v9, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1f

    :cond_3c
    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z

    move-result v5

    if-nez v5, :cond_3d

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Ll70;

    iget-object v2, v9, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1f

    :cond_3d
    check-cast v1, Ll70;

    :goto_1f
    iput-object v9, v1, Ll70;->a:Landroidx/recyclerview/widget/n;

    if-eqz v3, :cond_3e

    if-eqz v0, :cond_3e

    move v6, v4

    goto :goto_20

    :cond_3e
    move v6, v7

    :goto_20
    iput-boolean v6, v1, Ll70;->d:Z

    return-object v9

    :cond_3f
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    iget-object v3, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Lv70;

    invoke-virtual {v3}, Lv70;->b()I

    move-result v3

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Invalid item position "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "). Item count:"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final l(Landroidx/recyclerview/widget/n;)V
    .locals 1

    iget-boolean v0, p1, Landroidx/recyclerview/widget/n;->mInChangeScrap:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/i;->b:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/recyclerview/widget/i;->a:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :goto_0
    const/4 p0, 0x0

    iput-object p0, p1, Landroidx/recyclerview/widget/n;->mScrapContainer:Landroidx/recyclerview/widget/i;

    const/4 p0, 0x0

    iput-boolean p0, p1, Landroidx/recyclerview/widget/n;->mInChangeScrap:Z

    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->clearReturnedFromScrapFlag()V

    return-void
.end method

.method public final m()V
    .locals 4

    iget-object v0, p0, Landroidx/recyclerview/widget/i;->h:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/h;

    if-eqz v0, :cond_0

    iget v0, v0, Landroidx/recyclerview/widget/h;->mPrefetchMaxCountObserved:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Landroidx/recyclerview/widget/i;->e:I

    add-int/2addr v1, v0

    iput v1, p0, Landroidx/recyclerview/widget/i;->f:I

    iget-object v0, p0, Landroidx/recyclerview/widget/i;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_1
    if-ltz v1, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    iget v3, p0, Landroidx/recyclerview/widget/i;->f:I

    if-le v2, v3, :cond_1

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/i;->g(I)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    :cond_1
    return-void
.end method
