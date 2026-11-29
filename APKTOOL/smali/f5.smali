.class public final Lf5;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/view/Window$Callback;


# instance fields
.field public final c:Landroid/view/Window$Callback;

.field public d:Z

.field public f:Z

.field public g:Z

.field public final synthetic i:Ll5;


# direct methods
.method public constructor <init>(Ll5;Landroid/view/Window$Callback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf5;->i:Ll5;

    if-eqz p2, :cond_0

    iput-object p2, p0, Lf5;->c:Landroid/view/Window$Callback;

    return-void

    :cond_0
    const-string p0, "Window callback may not be null"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public final a(Landroid/view/Window$Callback;)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v0, p0, Lf5;->d:Z

    invoke-interface {p1}, Landroid/view/Window$Callback;->onContentChanged()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-boolean v1, p0, Lf5;->d:Z

    return-void

    :catchall_0
    move-exception p1

    iput-boolean v1, p0, Lf5;->d:Z

    throw p1
.end method

.method public final b(ILandroid/view/Menu;)Z
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1, p2}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    move-result p0

    return p0
.end method

.method public final c(ILandroid/view/Menu;)V
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1, p2}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    return-void
.end method

.method public final d(Ljava/util/List;Landroid/view/Menu;I)V
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-static {p0, p1, p2, p3}, Llo0;->a(Landroid/view/Window$Callback;Ljava/util/List;Landroid/view/Menu;I)V

    return-void
.end method

.method public final dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    iget-boolean v0, p0, Lf5;->f:Z

    iget-object v1, p0, Lf5;->c:Landroid/view/Window$Callback;

    if-eqz v0, :cond_0

    invoke-interface {v1, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_0
    iget-object p0, p0, Lf5;->i:Ll5;

    invoke-virtual {p0, p1}, Ll5;->s(Landroid/view/KeyEvent;)Z

    move-result p0

    if-nez p0, :cond_2

    invoke-interface {v1, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public final dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z
    .locals 5

    iget-object v0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_6

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    iget-object p0, p0, Lf5;->i:Ll5;

    invoke-virtual {p0}, Ll5;->z()V

    iget-object v2, p0, Ll5;->N:Lpo0;

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    iget-object v2, v2, Lpo0;->i:Loo0;

    if-nez v2, :cond_1

    :cond_0
    move v0, v3

    goto :goto_1

    :cond_1
    iget-object v2, v2, Loo0;->g:Lfz;

    if-eqz v2, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v4

    invoke-static {v4}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/KeyCharacterMap;->getKeyboardType()I

    move-result v4

    if-eq v4, v1, :cond_2

    move v4, v1

    goto :goto_0

    :cond_2
    move v4, v3

    :goto_0
    invoke-interface {v2, v4}, Landroid/view/Menu;->setQwertyMode(Z)V

    invoke-interface {v2, v0, p1, v3}, Landroid/view/Menu;->performShortcut(ILandroid/view/KeyEvent;I)Z

    move-result v0

    :goto_1
    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    iget-object v0, p0, Ll5;->l0:Lk5;

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-virtual {p0, v0, v2, p1}, Ll5;->E(Lk5;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p0, p0, Ll5;->l0:Lk5;

    if-eqz p0, :cond_6

    iput-boolean v1, p0, Lk5;->l:Z

    return v1

    :cond_4
    iget-object v0, p0, Ll5;->l0:Lk5;

    if-nez v0, :cond_5

    invoke-virtual {p0, v3}, Ll5;->y(I)Lk5;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Ll5;->F(Lk5;Landroid/view/KeyEvent;)Z

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-virtual {p0, v0, v2, p1}, Ll5;->E(Lk5;ILandroid/view/KeyEvent;)Z

    move-result p0

    iput-boolean v3, v0, Lk5;->k:Z

    if-eqz p0, :cond_5

    goto :goto_2

    :cond_5
    return v3

    :cond_6
    :goto_2
    return v1
.end method

.method public final dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p0

    return p0
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final dispatchTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->dispatchTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final onActionModeFinished(Landroid/view/ActionMode;)V
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->onActionModeFinished(Landroid/view/ActionMode;)V

    return-void
.end method

.method public final onActionModeStarted(Landroid/view/ActionMode;)V
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->onActionModeStarted(Landroid/view/ActionMode;)V

    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0}, Landroid/view/Window$Callback;->onAttachedToWindow()V

    return-void
.end method

.method public final onContentChanged()V
    .locals 1

    iget-boolean v0, p0, Lf5;->d:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0}, Landroid/view/Window$Callback;->onContentChanged()V

    :cond_0
    return-void
.end method

.method public final onCreatePanelMenu(ILandroid/view/Menu;)Z
    .locals 1

    if-nez p1, :cond_0

    instance-of v0, p2, Lfz;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1, p2}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result p0

    return p0
.end method

.method public final onCreatePanelView(I)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->onCreatePanelView(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final onDetachedFromWindow()V
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0}, Landroid/view/Window$Callback;->onDetachedFromWindow()V

    return-void
.end method

.method public final onMenuItemSelected(ILandroid/view/MenuItem;)Z
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1, p2}, Landroid/view/Window$Callback;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public final onMenuOpened(ILandroid/view/Menu;)Z
    .locals 1

    invoke-virtual {p0, p1, p2}, Lf5;->b(ILandroid/view/Menu;)Z

    const/16 p2, 0x6c

    const/4 v0, 0x1

    if-ne p1, p2, :cond_2

    iget-object p0, p0, Lf5;->i:Ll5;

    invoke-virtual {p0}, Ll5;->z()V

    iget-object p0, p0, Ll5;->N:Lpo0;

    if-eqz p0, :cond_2

    iget-object p1, p0, Lpo0;->m:Ljava/util/ArrayList;

    iget-boolean p2, p0, Lpo0;->l:Z

    if-ne v0, p2, :cond_0

    goto :goto_0

    :cond_0
    iput-boolean v0, p0, Lpo0;->l:Z

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-gtz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lbv;->n()V

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method public final onPanelClosed(ILandroid/view/Menu;)V
    .locals 1

    iget-boolean v0, p0, Lf5;->g:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1, p2}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    return-void

    :cond_0
    invoke-virtual {p0, p1, p2}, Lf5;->c(ILandroid/view/Menu;)V

    const/16 p2, 0x6c

    const/4 v0, 0x0

    iget-object p0, p0, Lf5;->i:Ll5;

    if-ne p1, p2, :cond_3

    invoke-virtual {p0}, Ll5;->z()V

    iget-object p0, p0, Ll5;->N:Lpo0;

    if-eqz p0, :cond_4

    iget-object p1, p0, Lpo0;->m:Ljava/util/ArrayList;

    iget-boolean p2, p0, Lpo0;->l:Z

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    iput-boolean v0, p0, Lpo0;->l:Z

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-gtz p0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lbv;->n()V

    return-void

    :cond_3
    if-nez p1, :cond_4

    invoke-virtual {p0, p1}, Ll5;->y(I)Lk5;

    move-result-object p1

    iget-boolean p2, p1, Lk5;->m:Z

    if-eqz p2, :cond_4

    invoke-virtual {p0, p1, v0}, Ll5;->q(Lk5;Z)V

    :cond_4
    :goto_0
    return-void
.end method

.method public final onPointerCaptureChanged(Z)V
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-static {p0, p1}, Lmo0;->a(Landroid/view/Window$Callback;Z)V

    return-void
.end method

.method public final onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z
    .locals 3

    instance-of v0, p3, Lfz;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lfz;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    if-nez v0, :cond_1

    return v1

    :cond_1
    if-eqz v0, :cond_2

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lfz;->setOverrideVisibleItems(Z)V

    :cond_2
    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1, p2, p3}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result p0

    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Lfz;->setOverrideVisibleItems(Z)V

    :cond_3
    return p0
.end method

.method public final onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V
    .locals 2

    iget-object v0, p0, Lf5;->i:Ll5;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ll5;->y(I)Lk5;

    move-result-object v0

    iget-object v0, v0, Lk5;->h:Lfz;

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, v0, p3}, Lf5;->d(Ljava/util/List;Landroid/view/Menu;I)V

    return-void

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lf5;->d(Ljava/util/List;Landroid/view/Menu;I)V

    return-void
.end method

.method public final onSearchRequested()Z
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0}, Landroid/view/Window$Callback;->onSearchRequested()Z

    move-result p0

    return p0
.end method

.method public final onSearchRequested(Landroid/view/SearchEvent;)Z
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-static {p0, p1}, Lko0;->a(Landroid/view/Window$Callback;Landroid/view/SearchEvent;)Z

    move-result p0

    return p0
.end method

.method public final onWindowAttributesChanged(Landroid/view/WindowManager$LayoutParams;)V
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->onWindowAttributesChanged(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->onWindowFocusChanged(Z)V

    return-void
.end method

.method public final onWindowStartingActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final onWindowStartingActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;
    .locals 9

    iget-object v0, p0, Lf5;->i:Ll5;

    iget-object v1, v0, Ll5;->J:Landroid/content/Context;

    if-eqz p2, :cond_0

    iget-object p0, p0, Lf5;->c:Landroid/view/Window$Callback;

    invoke-static {p0, p1, p2}, Lko0;->b(Landroid/view/Window$Callback;Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ll00;

    invoke-direct {p0, v1, p1}, Ll00;-><init>(Landroid/content/Context;Landroid/view/ActionMode$Callback;)V

    iget-object p1, v0, Ll5;->M:Lm4;

    iget-object p2, v0, Ll5;->T:Lf2;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lf2;->a()V

    :cond_1
    new-instance p2, Lm90;

    const/4 v2, 0x5

    invoke-direct {p2, v2, v0, p0}, Lm90;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0}, Ll5;->z()V

    iget-object v2, v0, Ll5;->N:Lpo0;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_4

    iget-object v6, v2, Lpo0;->i:Loo0;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Loo0;->a()V

    :cond_2
    iget-object v6, v2, Lpo0;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {v6, v3}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setHideOnContentScrollEnabled(Z)V

    iget-object v6, v2, Lpo0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v6}, Landroidx/appcompat/widget/ActionBarContextView;->e()V

    new-instance v6, Loo0;

    iget-object v7, v2, Lpo0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v2, v7, p2}, Loo0;-><init>(Lpo0;Landroid/content/Context;Lm90;)V

    iget-object v7, v6, Loo0;->g:Lfz;

    invoke-virtual {v7}, Lfz;->stopDispatchingItemsChanged()V

    :try_start_0
    iget-object v8, v6, Loo0;->i:Lm90;

    iget-object v8, v8, Lm90;->d:Ljava/lang/Object;

    check-cast v8, Ll00;

    invoke-virtual {v8, v6, v7}, Ll00;->d(Lf2;Landroid/view/Menu;)Z

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v7}, Lfz;->startDispatchingItemsChanged()V

    if-eqz v8, :cond_3

    iput-object v6, v2, Lpo0;->i:Loo0;

    invoke-virtual {v6}, Loo0;->g()V

    iget-object v7, v2, Lpo0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v7, v6}, Landroidx/appcompat/widget/ActionBarContextView;->c(Lf2;)V

    invoke-virtual {v2, v4}, Lpo0;->a(Z)V

    goto :goto_0

    :cond_3
    move-object v6, v5

    :goto_0
    iput-object v6, v0, Ll5;->T:Lf2;

    if-eqz v6, :cond_4

    invoke-interface {p1, v6}, Lm4;->onSupportActionModeStarted(Lf2;)V

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-virtual {v7}, Lfz;->startDispatchingItemsChanged()V

    throw p0

    :cond_4
    :goto_1
    iget-object v2, v0, Ll5;->T:Lf2;

    if-nez v2, :cond_15

    iget-object v2, v0, Ll5;->X:Lin0;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lin0;->b()V

    :cond_5
    iget-object v2, v0, Ll5;->T:Lf2;

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lf2;->a()V

    :cond_6
    iget-boolean v2, v0, Ll5;->p0:Z

    if-nez v2, :cond_7

    :try_start_1
    invoke-interface {p1, p2}, Lm4;->onWindowStartingSupportActionMode(Le2;)Lf2;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/AbstractMethodError; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    :cond_7
    move-object v2, v5

    :goto_2
    if-eqz v2, :cond_8

    iput-object v2, v0, Ll5;->T:Lf2;

    goto/16 :goto_8

    :cond_8
    iget-object v2, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    if-nez v2, :cond_d

    iget-boolean v2, v0, Ll5;->h0:Z

    if-eqz v2, :cond_a

    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v6

    const v7, 0x7f04000b

    invoke-virtual {v6, v7, v2, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v7, v2, Landroid/util/TypedValue;->resourceId:I

    if-eqz v7, :cond_9

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    iget v6, v2, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v7, v6, v4}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    new-instance v6, Lof;

    invoke-direct {v6, v1, v3}, Lof;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v6}, Lof;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    move-object v1, v6

    :cond_9
    new-instance v6, Landroidx/appcompat/widget/ActionBarContextView;

    invoke-direct {v6, v1, v5}, Landroidx/appcompat/widget/ActionBarContextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v6, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    new-instance v6, Landroid/widget/PopupWindow;

    const v7, 0x7f04001a

    invoke-direct {v6, v1, v5, v7}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v6, v0, Ll5;->V:Landroid/widget/PopupWindow;

    const/4 v7, 0x2

    invoke-virtual {v6, v7}, Landroid/widget/PopupWindow;->setWindowLayoutType(I)V

    iget-object v6, v0, Ll5;->V:Landroid/widget/PopupWindow;

    iget-object v7, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v6, v7}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    iget-object v6, v0, Ll5;->V:Landroid/widget/PopupWindow;

    const/4 v7, -0x1

    invoke-virtual {v6, v7}, Landroid/widget/PopupWindow;->setWidth(I)V

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v6

    const v7, 0x7f040005

    invoke-virtual {v6, v7, v2, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v2, v2, Landroid/util/TypedValue;->data:I

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result v1

    iget-object v2, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v2, v1}, Landroidx/appcompat/widget/ActionBarContextView;->setContentHeight(I)V

    iget-object v1, v0, Ll5;->V:Landroid/widget/PopupWindow;

    const/4 v2, -0x2

    invoke-virtual {v1, v2}, Landroid/widget/PopupWindow;->setHeight(I)V

    new-instance v1, Ly4;

    invoke-direct {v1, v0, v4}, Ly4;-><init>(Ll5;I)V

    iput-object v1, v0, Ll5;->W:Ly4;

    goto :goto_5

    :cond_a
    iget-object v2, v0, Ll5;->Z:Landroid/view/ViewGroup;

    const v6, 0x7f090042

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/appcompat/widget/ViewStubCompat;

    if-eqz v2, :cond_d

    invoke-virtual {v0}, Ll5;->z()V

    iget-object v6, v0, Ll5;->N:Lpo0;

    if-eqz v6, :cond_b

    invoke-virtual {v6}, Lpo0;->b()Landroid/content/Context;

    move-result-object v6

    goto :goto_3

    :cond_b
    move-object v6, v5

    :goto_3
    if-nez v6, :cond_c

    goto :goto_4

    :cond_c
    move-object v1, v6

    :goto_4
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroidx/appcompat/widget/ViewStubCompat;->setLayoutInflater(Landroid/view/LayoutInflater;)V

    invoke-virtual {v2}, Landroidx/appcompat/widget/ViewStubCompat;->a()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/appcompat/widget/ActionBarContextView;

    iput-object v1, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    :cond_d
    :goto_5
    iget-object v1, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    if-eqz v1, :cond_13

    iget-object v1, v0, Ll5;->X:Lin0;

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Lin0;->b()V

    :cond_e
    iget-object v1, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v1}, Landroidx/appcompat/widget/ActionBarContextView;->e()V

    new-instance v1, Lte0;

    iget-object v2, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v6, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v2, v1, Lte0;->f:Landroid/content/Context;

    iput-object v6, v1, Lte0;->g:Landroidx/appcompat/widget/ActionBarContextView;

    iput-object p2, v1, Lte0;->i:Lm90;

    new-instance v2, Lfz;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v2, v6}, Lfz;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Lfz;->setDefaultShowAsAction(I)Lfz;

    move-result-object v2

    iput-object v2, v1, Lte0;->p:Lfz;

    invoke-virtual {v2, v1}, Lfz;->setCallback(Ldz;)V

    iget-object p2, p2, Lm90;->d:Ljava/lang/Object;

    check-cast p2, Ll00;

    invoke-virtual {p2, v1, v2}, Ll00;->d(Lf2;Landroid/view/Menu;)Z

    move-result p2

    if-eqz p2, :cond_12

    invoke-virtual {v1}, Lte0;->g()V

    iget-object p2, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p2, v1}, Landroidx/appcompat/widget/ActionBarContextView;->c(Lf2;)V

    iput-object v1, v0, Ll5;->T:Lf2;

    iget-boolean p2, v0, Ll5;->Y:Z

    if-eqz p2, :cond_f

    iget-object p2, v0, Ll5;->Z:Landroid/view/ViewGroup;

    if-eqz p2, :cond_f

    invoke-virtual {p2}, Landroid/view/View;->isLaidOut()Z

    move-result p2

    if-eqz p2, :cond_f

    move p2, v4

    goto :goto_6

    :cond_f
    move p2, v3

    :goto_6
    iget-object v1, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz p2, :cond_10

    const/4 p2, 0x0

    invoke-virtual {v1, p2}, Landroid/view/View;->setAlpha(F)V

    iget-object p2, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-static {p2}, Lpm0;->a(Landroid/view/View;)Lin0;

    move-result-object p2

    invoke-virtual {p2, v2}, Lin0;->a(F)V

    iput-object p2, v0, Ll5;->X:Lin0;

    new-instance v1, La5;

    invoke-direct {v1, v0, v4}, La5;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p2, v1}, Lin0;->d(Lkn0;)V

    goto :goto_7

    :cond_10
    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object p2, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p2, v3}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    iget-object p2, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    instance-of p2, p2, Landroid/view/View;

    if-eqz p2, :cond_11

    iget-object p2, v0, Ll5;->U:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    sget-object v1, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {p2}, Landroid/view/View;->requestApplyInsets()V

    :cond_11
    :goto_7
    iget-object p2, v0, Ll5;->V:Landroid/widget/PopupWindow;

    if-eqz p2, :cond_13

    iget-object p2, v0, Ll5;->K:Landroid/view/Window;

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    iget-object v1, v0, Ll5;->W:Ly4;

    invoke-virtual {p2, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_8

    :cond_12
    iput-object v5, v0, Ll5;->T:Lf2;

    :cond_13
    :goto_8
    iget-object p2, v0, Ll5;->T:Lf2;

    if-eqz p2, :cond_14

    invoke-interface {p1, p2}, Lm4;->onSupportActionModeStarted(Lf2;)V

    :cond_14
    invoke-virtual {v0}, Ll5;->H()V

    iget-object p1, v0, Ll5;->T:Lf2;

    iput-object p1, v0, Ll5;->T:Lf2;

    :cond_15
    invoke-virtual {v0}, Ll5;->H()V

    iget-object p1, v0, Ll5;->T:Lf2;

    if-eqz p1, :cond_16

    invoke-virtual {p0, p1}, Ll00;->a(Lf2;)Lag0;

    move-result-object v5

    :cond_16
    return-object v5
.end method
