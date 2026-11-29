.class public abstract Landroidx/recyclerview/widget/g;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public a:Lf70;

.field public b:Ljava/util/ArrayList;

.field public c:J

.field public d:J

.field public e:J

.field public f:J


# direct methods
.method public static b(Landroidx/recyclerview/widget/n;)V
    .locals 2

    iget v0, p0, Landroidx/recyclerview/widget/n;->mFlags:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/n;->isInvalid()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    and-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/n;->getOldPosition()I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/n;->getAbsoluteAdapterPosition()I

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public abstract a(Landroidx/recyclerview/widget/n;Landroidx/recyclerview/widget/n;Lg70;Lg70;)Z
.end method

.method public final c(Landroidx/recyclerview/widget/n;)V
    .locals 2

    iget-object p0, p0, Landroidx/recyclerview/widget/g;->a:Lf70;

    if-eqz p0, :cond_1

    check-cast p0, Lz60;

    iget-object p0, p0, Lz60;->a:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/n;->setIsRecyclable(Z)V

    iget-object v0, p1, Landroidx/recyclerview/widget/n;->mShadowedHolder:Landroidx/recyclerview/widget/n;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p1, Landroidx/recyclerview/widget/n;->mShadowingHolder:Landroidx/recyclerview/widget/n;

    if-nez v0, :cond_0

    iput-object v1, p1, Landroidx/recyclerview/widget/n;->mShadowedHolder:Landroidx/recyclerview/widget/n;

    :cond_0
    iput-object v1, p1, Landroidx/recyclerview/widget/n;->mShadowingHolder:Landroidx/recyclerview/widget/n;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->shouldBeKeptAsChild()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->removeAnimatingView(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/n;->isTmpDetached()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p1, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->removeDetachedView(Landroid/view/View;Z)V

    :cond_1
    return-void
.end method

.method public abstract d(Landroidx/recyclerview/widget/n;)V
.end method

.method public abstract e()V
.end method

.method public abstract f()Z
.end method
