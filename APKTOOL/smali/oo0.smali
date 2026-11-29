.class public final Loo0;
.super Lf2;
.source "MyBoy"

# interfaces
.implements Ldz;


# instance fields
.field public final f:Landroid/content/Context;

.field public final g:Lfz;

.field public i:Lm90;

.field public j:Ljava/lang/ref/WeakReference;

.field public final synthetic o:Lpo0;


# direct methods
.method public constructor <init>(Lpo0;Landroid/content/Context;Lm90;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loo0;->o:Lpo0;

    iput-object p2, p0, Loo0;->f:Landroid/content/Context;

    iput-object p3, p0, Loo0;->i:Lm90;

    new-instance p1, Lfz;

    invoke-direct {p1, p2}, Lfz;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lfz;->setDefaultShowAsAction(I)Lfz;

    move-result-object p1

    iput-object p1, p0, Loo0;->g:Lfz;

    invoke-virtual {p1, p0}, Lfz;->setCallback(Ldz;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object v0, p0, Loo0;->o:Lpo0;

    iget-object v1, v0, Lpo0;->i:Loo0;

    if-eq v1, p0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, v0, Lpo0;->p:Z

    if-eqz v1, :cond_1

    iput-object p0, v0, Lpo0;->j:Loo0;

    iget-object v1, p0, Loo0;->i:Lm90;

    iput-object v1, v0, Lpo0;->k:Lm90;

    goto :goto_0

    :cond_1
    iget-object v1, p0, Loo0;->i:Lm90;

    invoke-virtual {v1, p0}, Lm90;->E(Lf2;)V

    :goto_0
    const/4 v1, 0x0

    iput-object v1, p0, Loo0;->i:Lm90;

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lpo0;->a(Z)V

    iget-object p0, v0, Lpo0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    iget-object v2, p0, Landroidx/appcompat/widget/ActionBarContextView;->J:Landroid/view/View;

    if-nez v2, :cond_2

    invoke-virtual {p0}, Landroidx/appcompat/widget/ActionBarContextView;->e()V

    :cond_2
    iget-object p0, v0, Lpo0;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    iget-boolean v2, v0, Lpo0;->u:Z

    invoke-virtual {p0, v2}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setHideOnContentScrollEnabled(Z)V

    iput-object v1, v0, Lpo0;->i:Loo0;

    return-void
.end method

.method public final b()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Loo0;->j:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final c()Lfz;
    .locals 0

    iget-object p0, p0, Loo0;->g:Lfz;

    return-object p0
.end method

.method public final d()Landroid/view/MenuInflater;
    .locals 1

    new-instance v0, Ldg0;

    iget-object p0, p0, Loo0;->f:Landroid/content/Context;

    invoke-direct {v0, p0}, Ldg0;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public final e()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Loo0;->o:Lpo0;

    iget-object p0, p0, Lpo0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0}, Landroidx/appcompat/widget/ActionBarContextView;->getSubtitle()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public final f()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Loo0;->o:Lpo0;

    iget-object p0, p0, Lpo0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0}, Landroidx/appcompat/widget/ActionBarContextView;->getTitle()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public final g()V
    .locals 2

    iget-object v0, p0, Loo0;->o:Lpo0;

    iget-object v0, v0, Lpo0;->i:Loo0;

    if-eq v0, p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Loo0;->g:Lfz;

    invoke-virtual {v0}, Lfz;->stopDispatchingItemsChanged()V

    :try_start_0
    iget-object v1, p0, Loo0;->i:Lm90;

    invoke-virtual {v1, p0, v0}, Lm90;->F(Lf2;Landroid/view/Menu;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Lfz;->startDispatchingItemsChanged()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Lfz;->startDispatchingItemsChanged()V

    throw p0
.end method

.method public final h()Z
    .locals 0

    iget-object p0, p0, Loo0;->o:Lpo0;

    iget-object p0, p0, Lpo0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    iget-boolean p0, p0, Landroidx/appcompat/widget/ActionBarContextView;->R:Z

    return p0
.end method

.method public final i(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Loo0;->o:Lpo0;

    iget-object v0, v0, Lpo0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setCustomView(Landroid/view/View;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Loo0;->j:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public final j(I)V
    .locals 1

    iget-object v0, p0, Loo0;->o:Lpo0;

    iget-object v0, v0, Lpo0;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Loo0;->k(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final k(Ljava/lang/CharSequence;)V
    .locals 0

    iget-object p0, p0, Loo0;->o:Lpo0;

    iget-object p0, p0, Lpo0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setSubtitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final l(I)V
    .locals 1

    iget-object v0, p0, Loo0;->o:Lpo0;

    iget-object v0, v0, Lpo0;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Loo0;->m(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final m(Ljava/lang/CharSequence;)V
    .locals 0

    iget-object p0, p0, Loo0;->o:Lpo0;

    iget-object p0, p0, Lpo0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final n(Z)V
    .locals 0

    iput-boolean p1, p0, Lf2;->d:Z

    iget-object p0, p0, Loo0;->o:Lpo0;

    iget-object p0, p0, Lpo0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setTitleOptional(Z)V

    return-void
.end method

.method public final onMenuItemSelected(Lfz;Landroid/view/MenuItem;)Z
    .locals 0

    iget-object p1, p0, Loo0;->i:Lm90;

    if-eqz p1, :cond_0

    iget-object p1, p1, Lm90;->d:Ljava/lang/Object;

    check-cast p1, Ll00;

    invoke-virtual {p1, p0, p2}, Ll00;->c(Lf2;Landroid/view/MenuItem;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final onMenuModeChange(Lfz;)V
    .locals 0

    iget-object p1, p0, Loo0;->i:Lm90;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Loo0;->g()V

    iget-object p0, p0, Loo0;->o:Lpo0;

    iget-object p0, p0, Lpo0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    iget-object p0, p0, Landroidx/appcompat/widget/ActionBarContextView;->g:La2;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, La2;->d()Z

    :cond_1
    :goto_0
    return-void
.end method
