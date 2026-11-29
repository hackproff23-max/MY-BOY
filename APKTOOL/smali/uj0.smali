.class public Luj0;
.super Lmj0;
.source "MyBoy"


# instance fields
.field public c:Ljava/util/ArrayList;

.field public d:Z

.field public f:I

.field public g:Z

.field public i:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lmj0;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    const/4 v0, 0x1

    iput-boolean v0, p0, Luj0;->d:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Luj0;->g:Z

    iput v0, p0, Luj0;->i:I

    return-void
.end method


# virtual methods
.method public final addListener(Lkj0;)Lmj0;
    .locals 0

    invoke-super {p0, p1}, Lmj0;->addListener(Lkj0;)Lmj0;

    move-result-object p0

    check-cast p0, Luj0;

    return-object p0
.end method

.method public final addTarget(I)Lmj0;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    invoke-virtual {v1, p1}, Lmj0;->addTarget(I)Lmj0;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Lmj0;->addTarget(I)Lmj0;

    move-result-object p0

    check-cast p0, Luj0;

    return-object p0
.end method

.method public final addTarget(Landroid/view/View;)Lmj0;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    invoke-virtual {v1, p1}, Lmj0;->addTarget(Landroid/view/View;)Lmj0;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Lmj0;->addTarget(Landroid/view/View;)Lmj0;

    move-result-object p0

    check-cast p0, Luj0;

    return-object p0
.end method

.method public final addTarget(Ljava/lang/Class;)Lmj0;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    invoke-virtual {v1, p1}, Lmj0;->addTarget(Ljava/lang/Class;)Lmj0;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Lmj0;->addTarget(Ljava/lang/Class;)Lmj0;

    move-result-object p0

    check-cast p0, Luj0;

    return-object p0
.end method

.method public final addTarget(Ljava/lang/String;)Lmj0;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    invoke-virtual {v1, p1}, Lmj0;->addTarget(Ljava/lang/String;)Lmj0;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Lmj0;->addTarget(Ljava/lang/String;)Lmj0;

    move-result-object p0

    check-cast p0, Luj0;

    return-object p0
.end method

.method public final cancel()V
    .locals 3

    invoke-super {p0}, Lmj0;->cancel()V

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmj0;

    invoke-virtual {v2}, Lmj0;->cancel()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final captureEndValues(Lxj0;)V
    .locals 4

    iget-object v0, p1, Lxj0;->b:Landroid/view/View;

    invoke-virtual {p0, v0}, Lmj0;->isValidTarget(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Lmj0;

    iget-object v3, p1, Lxj0;->b:Landroid/view/View;

    invoke-virtual {v2, v3}, Lmj0;->isValidTarget(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2, p1}, Lmj0;->captureEndValues(Lxj0;)V

    iget-object v3, p1, Lxj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final capturePropagationValues(Lxj0;)V
    .locals 3

    invoke-super {p0, p1}, Lmj0;->capturePropagationValues(Lxj0;)V

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmj0;

    invoke-virtual {v2, p1}, Lmj0;->capturePropagationValues(Lxj0;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final captureStartValues(Lxj0;)V
    .locals 4

    iget-object v0, p1, Lxj0;->b:Landroid/view/View;

    invoke-virtual {p0, v0}, Lmj0;->isValidTarget(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Lmj0;

    iget-object v3, p1, Lxj0;->b:Landroid/view/View;

    invoke-virtual {v2, v3}, Lmj0;->isValidTarget(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2, p1}, Lmj0;->captureStartValues(Lxj0;)V

    iget-object v3, p1, Lxj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final bridge synthetic clone()Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Luj0;->clone()Lmj0;

    move-result-object p0

    return-object p0
.end method

.method public final clone()Lmj0;
    .locals 5

    invoke-super {p0}, Lmj0;->clone()Lmj0;

    move-result-object v0

    check-cast v0, Luj0;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Luj0;->c:Ljava/util/ArrayList;

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    iget-object v3, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmj0;

    invoke-virtual {v3}, Lmj0;->clone()Lmj0;

    move-result-object v3

    iget-object v4, v0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v0, v3, Lmj0;->mParent:Luj0;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public final createAnimators(Landroid/view/ViewGroup;Lyj0;Lyj0;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 11

    invoke-virtual {p0}, Lmj0;->getStartDelay()J

    move-result-wide v0

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    iget-object v4, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lmj0;

    const-wide/16 v6, 0x0

    cmp-long v4, v0, v6

    if-lez v4, :cond_0

    iget-boolean v4, p0, Luj0;->d:Z

    if-nez v4, :cond_1

    if-nez v3, :cond_0

    goto :goto_2

    :cond_0
    :goto_1
    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    move-object v9, p4

    move-object/from16 v10, p5

    goto :goto_3

    :cond_1
    :goto_2
    invoke-virtual {v5}, Lmj0;->getStartDelay()J

    move-result-wide v8

    cmp-long v4, v8, v6

    if-lez v4, :cond_2

    add-long/2addr v8, v0

    invoke-virtual {v5, v8, v9}, Lmj0;->setStartDelay(J)Lmj0;

    goto :goto_1

    :cond_2
    invoke-virtual {v5, v0, v1}, Lmj0;->setStartDelay(J)Lmj0;

    goto :goto_1

    :goto_3
    invoke-virtual/range {v5 .. v10}, Lmj0;->createAnimators(Landroid/view/ViewGroup;Lyj0;Lyj0;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final excludeTarget(IZ)Lmj0;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    invoke-virtual {v1, p1, p2}, Lmj0;->excludeTarget(IZ)Lmj0;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1, p2}, Lmj0;->excludeTarget(IZ)Lmj0;

    move-result-object p0

    return-object p0
.end method

.method public final excludeTarget(Landroid/view/View;Z)Lmj0;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    invoke-virtual {v1, p1, p2}, Lmj0;->excludeTarget(Landroid/view/View;Z)Lmj0;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1, p2}, Lmj0;->excludeTarget(Landroid/view/View;Z)Lmj0;

    move-result-object p0

    return-object p0
.end method

.method public final excludeTarget(Ljava/lang/Class;Z)Lmj0;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    invoke-virtual {v1, p1, p2}, Lmj0;->excludeTarget(Ljava/lang/Class;Z)Lmj0;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1, p2}, Lmj0;->excludeTarget(Ljava/lang/Class;Z)Lmj0;

    move-result-object p0

    return-object p0
.end method

.method public final excludeTarget(Ljava/lang/String;Z)Lmj0;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    invoke-virtual {v1, p1, p2}, Lmj0;->excludeTarget(Ljava/lang/String;Z)Lmj0;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1, p2}, Lmj0;->excludeTarget(Ljava/lang/String;Z)Lmj0;

    move-result-object p0

    return-object p0
.end method

.method public final f(Lmj0;)V
    .locals 4

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object p0, p1, Lmj0;->mParent:Luj0;

    iget-wide v0, p0, Lmj0;->mDuration:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    invoke-virtual {p1, v0, v1}, Lmj0;->setDuration(J)Lmj0;

    :cond_0
    iget v0, p0, Luj0;->i:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lmj0;->getInterpolator()Landroid/animation/TimeInterpolator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lmj0;->setInterpolator(Landroid/animation/TimeInterpolator;)Lmj0;

    :cond_1
    iget v0, p0, Luj0;->i:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lmj0;->getPropagation()Lrj0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lmj0;->setPropagation(Lrj0;)V

    :cond_2
    iget v0, p0, Luj0;->i:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lmj0;->getPathMotion()La40;

    move-result-object v0

    invoke-virtual {p1, v0}, Lmj0;->setPathMotion(La40;)V

    :cond_3
    iget v0, p0, Luj0;->i:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lmj0;->getEpicenterCallback()Lfj0;

    move-result-object p0

    invoke-virtual {p1, p0}, Lmj0;->setEpicenterCallback(Lfj0;)V

    :cond_4
    return-void
.end method

.method public final forceToEnd(Landroid/view/ViewGroup;)V
    .locals 3

    invoke-super {p0, p1}, Lmj0;->forceToEnd(Landroid/view/ViewGroup;)V

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmj0;

    invoke-virtual {v2, p1}, Lmj0;->forceToEnd(Landroid/view/ViewGroup;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final g(I)Lmj0;
    .locals 1

    if-ltz p1, :cond_1

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmj0;

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final h(Lmj0;)V
    .locals 0

    iget-object p0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    iput-object p0, p1, Lmj0;->mParent:Luj0;

    return-void
.end method

.method public final hasAnimators()Z
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmj0;

    invoke-virtual {v2}, Lmj0;->hasAnimators()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public final i(J)V
    .locals 4

    invoke-super {p0, p1, p2}, Lmj0;->setDuration(J)Lmj0;

    iget-wide v0, p0, Lmj0;->mDuration:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmj0;

    invoke-virtual {v2, p1, p2}, Lmj0;->setDuration(J)Lmj0;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final isSeekingSupported()Z
    .locals 4

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    iget-object v3, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmj0;

    invoke-virtual {v3}, Lmj0;->isSeekingSupported()Z

    move-result v3

    if-nez v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public final j(Landroid/animation/TimeInterpolator;)Luj0;
    .locals 3

    iget v0, p0, Luj0;->i:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Luj0;->i:I

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmj0;

    invoke-virtual {v2, p1}, Lmj0;->setInterpolator(Landroid/animation/TimeInterpolator;)Lmj0;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Lmj0;->setInterpolator(Landroid/animation/TimeInterpolator;)Lmj0;

    move-result-object p0

    check-cast p0, Luj0;

    return-object p0
.end method

.method public final k(I)V
    .locals 1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Luj0;->d:Z

    return-void

    :cond_0
    new-instance p0, Landroid/util/AndroidRuntimeException;

    const-string v0, "Invalid parameter for TransitionSet ordering: "

    invoke-static {p1, v0}, Lae0;->d(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iput-boolean v0, p0, Luj0;->d:Z

    return-void
.end method

.method public final pause(Landroid/view/View;)V
    .locals 3

    invoke-super {p0, p1}, Lmj0;->pause(Landroid/view/View;)V

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmj0;

    invoke-virtual {v2, p1}, Lmj0;->pause(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final prepareAnimatorsForSeeking()V
    .locals 8

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lmj0;->mTotalDuration:J

    new-instance v0, Ltj0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ltj0;-><init>(Lmj0;I)V

    :goto_0
    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmj0;

    invoke-virtual {v2, v0}, Lmj0;->addListener(Lkj0;)Lmj0;

    invoke-virtual {v2}, Lmj0;->prepareAnimatorsForSeeking()V

    invoke-virtual {v2}, Lmj0;->getTotalDurationMillis()J

    move-result-wide v3

    iget-boolean v5, p0, Luj0;->d:Z

    iget-wide v6, p0, Lmj0;->mTotalDuration:J

    if-eqz v5, :cond_0

    invoke-static {v6, v7, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Lmj0;->mTotalDuration:J

    goto :goto_1

    :cond_0
    iput-wide v6, v2, Lmj0;->mSeekOffsetInParent:J

    add-long/2addr v6, v3

    iput-wide v6, p0, Lmj0;->mTotalDuration:J

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final removeListener(Lkj0;)Lmj0;
    .locals 0

    invoke-super {p0, p1}, Lmj0;->removeListener(Lkj0;)Lmj0;

    move-result-object p0

    check-cast p0, Luj0;

    return-object p0
.end method

.method public final removeTarget(I)Lmj0;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    invoke-virtual {v1, p1}, Lmj0;->removeTarget(I)Lmj0;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Lmj0;->removeTarget(I)Lmj0;

    move-result-object p0

    check-cast p0, Luj0;

    return-object p0
.end method

.method public final removeTarget(Landroid/view/View;)Lmj0;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    invoke-virtual {v1, p1}, Lmj0;->removeTarget(Landroid/view/View;)Lmj0;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Lmj0;->removeTarget(Landroid/view/View;)Lmj0;

    move-result-object p0

    check-cast p0, Luj0;

    return-object p0
.end method

.method public final removeTarget(Ljava/lang/Class;)Lmj0;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    invoke-virtual {v1, p1}, Lmj0;->removeTarget(Ljava/lang/Class;)Lmj0;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Lmj0;->removeTarget(Ljava/lang/Class;)Lmj0;

    move-result-object p0

    check-cast p0, Luj0;

    return-object p0
.end method

.method public final removeTarget(Ljava/lang/String;)Lmj0;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    invoke-virtual {v1, p1}, Lmj0;->removeTarget(Ljava/lang/String;)Lmj0;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Lmj0;->removeTarget(Ljava/lang/String;)Lmj0;

    move-result-object p0

    check-cast p0, Luj0;

    return-object p0
.end method

.method public final resume(Landroid/view/View;)V
    .locals 3

    invoke-super {p0, p1}, Lmj0;->resume(Landroid/view/View;)V

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmj0;

    invoke-virtual {v2, p1}, Lmj0;->resume(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final runAnimators()V
    .locals 6

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lmj0;->start()V

    invoke-virtual {p0}, Lmj0;->end()V

    return-void

    :cond_0
    new-instance v0, Ltj0;

    invoke-direct {v0}, Ltj0;-><init>()V

    iput-object p0, v0, Ltj0;->b:Lmj0;

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lmj0;

    invoke-virtual {v5, v0}, Lmj0;->addListener(Lkj0;)Lmj0;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, p0, Luj0;->f:I

    iget-boolean v0, p0, Luj0;->d:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    :goto_1
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    if-ge v0, v1, :cond_2

    add-int/lit8 v1, v0, -0x1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmj0;

    new-instance v4, Ltj0;

    const/4 v5, 0x2

    invoke-direct {v4, v2, v5}, Ltj0;-><init>(Lmj0;I)V

    invoke-virtual {v1, v4}, Lmj0;->addListener(Lkj0;)Lmj0;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmj0;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lmj0;->runAnimators()V

    return-void

    :cond_3
    iget-object p0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_2
    if-ge v3, v0, :cond_4

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v3, v3, 0x1

    check-cast v1, Lmj0;

    invoke-virtual {v1}, Lmj0;->runAnimators()V

    goto :goto_2

    :cond_4
    return-void
.end method

.method public final setCanRemoveViews(Z)V
    .locals 3

    invoke-super {p0, p1}, Lmj0;->setCanRemoveViews(Z)V

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmj0;

    invoke-virtual {v2, p1}, Lmj0;->setCanRemoveViews(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final setCurrentPlayTimeMillis(JJ)V
    .locals 19

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    invoke-virtual {v0}, Lmj0;->getTotalDurationMillis()J

    move-result-wide v5

    iget-object v7, v0, Lmj0;->mParent:Luj0;

    const-wide/16 v8, 0x0

    if-eqz v7, :cond_1

    cmp-long v7, v1, v8

    if-gez v7, :cond_0

    cmp-long v7, v3, v8

    if-ltz v7, :cond_11

    :cond_0
    cmp-long v7, v1, v5

    if-lez v7, :cond_1

    cmp-long v7, v3, v5

    if-lez v7, :cond_1

    goto/16 :goto_8

    :cond_1
    cmp-long v7, v1, v3

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-gez v7, :cond_2

    move v12, v11

    goto :goto_0

    :cond_2
    move v12, v10

    :goto_0
    cmp-long v13, v1, v8

    if-ltz v13, :cond_3

    cmp-long v14, v3, v8

    if-ltz v14, :cond_4

    :cond_3
    cmp-long v14, v1, v5

    if-gtz v14, :cond_5

    cmp-long v14, v3, v5

    if-lez v14, :cond_5

    :cond_4
    iput-boolean v10, v0, Lmj0;->mEnded:Z

    sget-object v14, Llj0;->C:Lbv;

    invoke-virtual {v0, v14, v12}, Lmj0;->notifyListeners(Llj0;Z)V

    :cond_5
    iget-boolean v14, v0, Luj0;->d:Z

    if-eqz v14, :cond_7

    :goto_1
    iget-object v7, v0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v10, v7, :cond_6

    iget-object v7, v0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lmj0;

    invoke-virtual {v7, v1, v2, v3, v4}, Lmj0;->setCurrentPlayTimeMillis(JJ)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_6
    move-wide/from16 v16, v8

    goto/16 :goto_7

    :cond_7
    move v10, v11

    :goto_2
    iget-object v14, v0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v14

    iget-object v15, v0, Luj0;->c:Ljava/util/ArrayList;

    if-ge v10, v14, :cond_9

    invoke-virtual {v15, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lmj0;

    iget-wide v14, v14, Lmj0;->mSeekOffsetInParent:J

    cmp-long v14, v14, v3

    if-lez v14, :cond_8

    :goto_3
    sub-int/2addr v10, v11

    goto :goto_4

    :cond_8
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_9
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v10

    goto :goto_3

    :goto_4
    if-ltz v7, :cond_b

    :goto_5
    iget-object v7, v0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v10, v7, :cond_6

    iget-object v7, v0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lmj0;

    iget-wide v14, v7, Lmj0;->mSeekOffsetInParent:J

    move-wide/from16 v16, v8

    sub-long v8, v1, v14

    cmp-long v18, v8, v16

    if-gez v18, :cond_a

    goto :goto_7

    :cond_a
    sub-long v14, v3, v14

    invoke-virtual {v7, v8, v9, v14, v15}, Lmj0;->setCurrentPlayTimeMillis(JJ)V

    add-int/lit8 v10, v10, 0x1

    move-wide/from16 v8, v16

    goto :goto_5

    :cond_b
    move-wide/from16 v16, v8

    :goto_6
    if-ltz v10, :cond_d

    iget-object v7, v0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lmj0;

    iget-wide v8, v7, Lmj0;->mSeekOffsetInParent:J

    sub-long v14, v1, v8

    sub-long v8, v3, v8

    invoke-virtual {v7, v14, v15, v8, v9}, Lmj0;->setCurrentPlayTimeMillis(JJ)V

    cmp-long v7, v14, v16

    if-ltz v7, :cond_c

    goto :goto_7

    :cond_c
    add-int/lit8 v10, v10, -0x1

    goto :goto_6

    :cond_d
    :goto_7
    iget-object v7, v0, Lmj0;->mParent:Luj0;

    if-eqz v7, :cond_11

    cmp-long v1, v1, v5

    if-lez v1, :cond_e

    cmp-long v2, v3, v5

    if-lez v2, :cond_f

    :cond_e
    if-gez v13, :cond_11

    cmp-long v2, v3, v16

    if-ltz v2, :cond_11

    :cond_f
    if-lez v1, :cond_10

    iput-boolean v11, v0, Lmj0;->mEnded:Z

    :cond_10
    sget-object v1, Llj0;->D:Lbv;

    invoke-virtual {v0, v1, v12}, Lmj0;->notifyListeners(Llj0;Z)V

    :cond_11
    :goto_8
    return-void
.end method

.method public final bridge synthetic setDuration(J)Lmj0;
    .locals 0

    invoke-virtual {p0, p1, p2}, Luj0;->i(J)V

    return-object p0
.end method

.method public final setEpicenterCallback(Lfj0;)V
    .locals 3

    invoke-super {p0, p1}, Lmj0;->setEpicenterCallback(Lfj0;)V

    iget v0, p0, Luj0;->i:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Luj0;->i:I

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmj0;

    invoke-virtual {v2, p1}, Lmj0;->setEpicenterCallback(Lfj0;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final bridge synthetic setInterpolator(Landroid/animation/TimeInterpolator;)Lmj0;
    .locals 0

    invoke-virtual {p0, p1}, Luj0;->j(Landroid/animation/TimeInterpolator;)Luj0;

    move-result-object p0

    return-object p0
.end method

.method public final setPathMotion(La40;)V
    .locals 2

    invoke-super {p0, p1}, Lmj0;->setPathMotion(La40;)V

    iget v0, p0, Luj0;->i:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Luj0;->i:I

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmj0;

    invoke-virtual {v1, p1}, Lmj0;->setPathMotion(La40;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final setPropagation(Lrj0;)V
    .locals 3

    const/4 p1, 0x0

    invoke-super {p0, p1}, Lmj0;->setPropagation(Lrj0;)V

    iget v0, p0, Luj0;->i:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Luj0;->i:I

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmj0;

    invoke-virtual {v2, p1}, Lmj0;->setPropagation(Lrj0;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final setStartDelay(J)Lmj0;
    .locals 0

    invoke-super {p0, p1, p2}, Lmj0;->setStartDelay(J)Lmj0;

    move-result-object p0

    check-cast p0, Luj0;

    return-object p0
.end method

.method public final toString(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    invoke-super {p0, p1}, Lmj0;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Luj0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmj0;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lmj0;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method
