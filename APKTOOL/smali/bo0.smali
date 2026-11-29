.class public final Lbo0;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MyBoy"

# interfaces
.implements Lkj0;


# instance fields
.field public final a:Landroid/view/View;

.field public final b:I

.field public final c:Landroid/view/ViewGroup;

.field public final d:Z

.field public e:Z

.field public f:Z


# direct methods
.method public constructor <init>(ILandroid/view/View;)V
    .locals 1

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lbo0;->f:Z

    iput-object p2, p0, Lbo0;->a:Landroid/view/View;

    iput p1, p0, Lbo0;->b:I

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lbo0;->c:Landroid/view/ViewGroup;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lbo0;->d:Z

    invoke-virtual {p0, p1}, Lbo0;->a(Z)V

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 1

    iget-boolean v0, p0, Lbo0;->d:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lbo0;->e:Z

    if-eq v0, p1, :cond_0

    iget-object v0, p0, Lbo0;->c:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    iput-boolean p1, p0, Lbo0;->e:Z

    invoke-static {v0, p1}, Llq0;->P(Landroid/view/ViewGroup;Z)V

    :cond_0
    return-void
.end method

.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lbo0;->f:Z

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    iget-boolean p1, p0, Lbo0;->f:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lbo0;->a:Landroid/view/View;

    iget v0, p0, Lbo0;->b:I

    invoke-static {p1, v0}, Lon0;->b(Landroid/view/View;I)V

    iget-object p1, p0, Lbo0;->c:Landroid/view/ViewGroup;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lbo0;->a(Z)V

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;Z)V
    .locals 0

    if-nez p2, :cond_1

    iget-boolean p1, p0, Lbo0;->f:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lbo0;->a:Landroid/view/View;

    iget p2, p0, Lbo0;->b:I

    invoke-static {p1, p2}, Lon0;->b(Landroid/view/View;I)V

    iget-object p1, p0, Lbo0;->c:Landroid/view/ViewGroup;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lbo0;->a(Z)V

    :cond_1
    return-void
.end method

.method public final onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;Z)V
    .locals 0

    if-eqz p2, :cond_0

    iget-object p1, p0, Lbo0;->a:Landroid/view/View;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lon0;->b(Landroid/view/View;I)V

    iget-object p0, p0, Lbo0;->c:Landroid/view/ViewGroup;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final onTransitionCancel(Lmj0;)V
    .locals 0

    return-void
.end method

.method public final onTransitionEnd(Lmj0;)V
    .locals 0

    const/4 p0, 0x0

    throw p0
.end method

.method public final onTransitionEnd(Lmj0;Z)V
    .locals 0

    invoke-virtual {p1, p0}, Lmj0;->removeListener(Lkj0;)Lmj0;

    return-void
.end method

.method public final onTransitionPause(Lmj0;)V
    .locals 0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lbo0;->a(Z)V

    iget-boolean p1, p0, Lbo0;->f:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lbo0;->a:Landroid/view/View;

    iget p0, p0, Lbo0;->b:I

    invoke-static {p1, p0}, Lon0;->b(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method public final onTransitionResume(Lmj0;)V
    .locals 0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lbo0;->a(Z)V

    iget-boolean p1, p0, Lbo0;->f:Z

    if-nez p1, :cond_0

    iget-object p0, p0, Lbo0;->a:Landroid/view/View;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lon0;->b(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method public final onTransitionStart(Lmj0;)V
    .locals 0

    const/4 p0, 0x0

    throw p0
.end method

.method public final onTransitionStart(Lmj0;Z)V
    .locals 0

    return-void
.end method
