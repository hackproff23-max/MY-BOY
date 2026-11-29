.class public final Lve0;
.super Luz;
.source "MyBoy"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final I:Lg6;

.field public final J:Lqa;

.field public K:Landroid/widget/PopupWindow$OnDismissListener;

.field public L:Landroid/view/View;

.field public M:Landroid/view/View;

.field public N:Lb00;

.field public O:Landroid/view/ViewTreeObserver;

.field public P:Z

.field public Q:Z

.field public R:I

.field public S:I

.field public T:Z

.field public final d:Landroid/content/Context;

.field public final f:Lfz;

.field public final g:Lcz;

.field public final i:Z

.field public final j:I

.field public final o:I

.field public final p:I

.field public final q:La00;


# direct methods
.method public constructor <init>(IILfz;Landroid/content/Context;Landroid/view/View;Z)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lg6;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lg6;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lve0;->I:Lg6;

    new-instance v0, Lqa;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lqa;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lve0;->J:Lqa;

    const/4 v0, 0x0

    iput v0, p0, Lve0;->S:I

    iput-object p4, p0, Lve0;->d:Landroid/content/Context;

    iput-object p3, p0, Lve0;->f:Lfz;

    iput-boolean p6, p0, Lve0;->i:Z

    invoke-static {p4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    new-instance v2, Lcz;

    const v3, 0x7f0c0013

    invoke-direct {v2, p3, v0, p6, v3}, Lcz;-><init>(Lfz;Landroid/view/LayoutInflater;ZI)V

    iput-object v2, p0, Lve0;->g:Lcz;

    iput p1, p0, Lve0;->o:I

    iput p2, p0, Lve0;->p:I

    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p6

    invoke-virtual {p6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/2addr v0, v1

    const v1, 0x7f070017

    invoke-virtual {p6, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p6

    invoke-static {v0, p6}, Ljava/lang/Math;->max(II)I

    move-result p6

    iput p6, p0, Lve0;->j:I

    iput-object p5, p0, Lve0;->L:Landroid/view/View;

    new-instance p5, La00;

    const/4 p6, 0x0

    invoke-direct {p5, p4, p6, p1, p2}, Lww;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    iput-object p5, p0, Lve0;->q:La00;

    invoke-virtual {p3, p0, p4}, Lfz;->addMenuPresenter(Lc00;Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    iget-boolean v0, p0, Lve0;->P:Z

    if-nez v0, :cond_0

    iget-object p0, p0, Lve0;->q:La00;

    iget-object p0, p0, Lww;->Y:Lz5;

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final b(Lfz;)V
    .locals 0

    return-void
.end method

.method public final d(Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lve0;->L:Landroid/view/View;

    return-void
.end method

.method public final dismiss()V
    .locals 1

    invoke-virtual {p0}, Lve0;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lve0;->q:La00;

    invoke-virtual {p0}, Lww;->dismiss()V

    :cond_0
    return-void
.end method

.method public final e()Lbk;
    .locals 0

    iget-object p0, p0, Lve0;->q:La00;

    iget-object p0, p0, Lww;->f:Lbk;

    return-object p0
.end method

.method public final f(Z)V
    .locals 0

    iget-object p0, p0, Lve0;->g:Lcz;

    iput-boolean p1, p0, Lcz;->c:Z

    return-void
.end method

.method public final flagActionItems()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final g(I)V
    .locals 0

    iput p1, p0, Lve0;->S:I

    return-void
.end method

.method public final h(I)V
    .locals 0

    iget-object p0, p0, Lve0;->q:La00;

    iput p1, p0, Lww;->j:I

    return-void
.end method

.method public final i(Landroid/widget/PopupWindow$OnDismissListener;)V
    .locals 0

    iput-object p1, p0, Lve0;->K:Landroid/widget/PopupWindow$OnDismissListener;

    return-void
.end method

.method public final j(Z)V
    .locals 0

    iput-boolean p1, p0, Lve0;->T:Z

    return-void
.end method

.method public final k(I)V
    .locals 0

    iget-object p0, p0, Lve0;->q:La00;

    invoke-virtual {p0, p1}, Lww;->h(I)V

    return-void
.end method

.method public final onCloseMenu(Lfz;Z)V
    .locals 1

    iget-object v0, p0, Lve0;->f:Lfz;

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lve0;->dismiss()V

    iget-object p0, p0, Lve0;->N:Lb00;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1, p2}, Lb00;->onCloseMenu(Lfz;Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final onDismiss()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lve0;->P:Z

    iget-object v0, p0, Lve0;->f:Lfz;

    invoke-virtual {v0}, Lfz;->close()V

    iget-object v0, p0, Lve0;->O:Landroid/view/ViewTreeObserver;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lve0;->M:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iput-object v0, p0, Lve0;->O:Landroid/view/ViewTreeObserver;

    :cond_0
    iget-object v0, p0, Lve0;->O:Landroid/view/ViewTreeObserver;

    iget-object v1, p0, Lve0;->I:Lg6;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lve0;->O:Landroid/view/ViewTreeObserver;

    :cond_1
    iget-object v0, p0, Lve0;->M:Landroid/view/View;

    iget-object v1, p0, Lve0;->J:Lqa;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p0, p0, Lve0;->K:Landroid/widget/PopupWindow$OnDismissListener;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Landroid/widget/PopupWindow$OnDismissListener;->onDismiss()V

    :cond_2
    return-void
.end method

.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    const/16 p1, 0x52

    if-ne p2, p1, :cond_0

    invoke-virtual {p0}, Lve0;->dismiss()V

    return p3

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 0

    return-void
.end method

.method public final onSaveInstanceState()Landroid/os/Parcelable;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final onSubMenuSelected(Lxf0;)Z
    .locals 9

    invoke-virtual {p1}, Lfz;->hasVisibleItems()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    new-instance v2, Lwz;

    iget-object v7, p0, Lve0;->M:Landroid/view/View;

    iget v3, p0, Lve0;->o:I

    iget v4, p0, Lve0;->p:I

    iget-object v6, p0, Lve0;->d:Landroid/content/Context;

    iget-boolean v8, p0, Lve0;->i:Z

    move-object v5, p1

    invoke-direct/range {v2 .. v8}, Lwz;-><init>(IILfz;Landroid/content/Context;Landroid/view/View;Z)V

    iget-object p1, p0, Lve0;->N:Lb00;

    iput-object p1, v2, Lwz;->i:Lb00;

    iget-object v0, v2, Lwz;->j:Luz;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lc00;->setCallback(Lb00;)V

    :cond_0
    invoke-virtual {v5}, Lfz;->size()I

    move-result p1

    move v0, v1

    :goto_0
    const/4 v3, 0x1

    if-ge v0, p1, :cond_2

    invoke-virtual {v5, v0}, Lfz;->getItem(I)Landroid/view/MenuItem;

    move-result-object v4

    invoke-interface {v4}, Landroid/view/MenuItem;->isVisible()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v4}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_1

    move p1, v3

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    move p1, v1

    :goto_1
    iput-boolean p1, v2, Lwz;->h:Z

    iget-object v0, v2, Lwz;->j:Luz;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Luz;->f(Z)V

    :cond_3
    iget-object p1, p0, Lve0;->K:Landroid/widget/PopupWindow$OnDismissListener;

    iput-object p1, v2, Lwz;->k:Landroid/widget/PopupWindow$OnDismissListener;

    const/4 p1, 0x0

    iput-object p1, p0, Lve0;->K:Landroid/widget/PopupWindow$OnDismissListener;

    iget-object p1, p0, Lve0;->f:Lfz;

    invoke-virtual {p1, v1}, Lfz;->close(Z)V

    iget-object p1, p0, Lve0;->q:La00;

    iget v0, p1, Lww;->j:I

    invoke-virtual {p1}, Lww;->l()I

    move-result p1

    iget v4, p0, Lve0;->S:I

    iget-object v6, p0, Lve0;->L:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getLayoutDirection()I

    move-result v6

    invoke-static {v4, v6}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result v4

    and-int/lit8 v4, v4, 0x7

    const/4 v6, 0x5

    if-ne v4, v6, :cond_4

    iget-object v4, p0, Lve0;->L:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v0, v4

    :cond_4
    invoke-virtual {v2}, Lwz;->b()Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_2

    :cond_5
    iget-object v4, v2, Lwz;->f:Landroid/view/View;

    if-nez v4, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {v2, v0, p1, v3, v3}, Lwz;->d(IIZZ)V

    :goto_2
    iget-object p0, p0, Lve0;->N:Lb00;

    if-eqz p0, :cond_7

    invoke-interface {p0, v5}, Lb00;->o(Lfz;)Z

    :cond_7
    return v3

    :cond_8
    :goto_3
    return v1
.end method

.method public final setCallback(Lb00;)V
    .locals 0

    iput-object p1, p0, Lve0;->N:Lb00;

    return-void
.end method

.method public final show()V
    .locals 7

    invoke-virtual {p0}, Lve0;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lve0;->P:Z

    if-nez v0, :cond_7

    iget-object v0, p0, Lve0;->L:Landroid/view/View;

    if-eqz v0, :cond_7

    iput-object v0, p0, Lve0;->M:Landroid/view/View;

    iget-object v0, p0, Lve0;->q:La00;

    iget-object v1, v0, Lww;->Y:Lz5;

    iget-object v2, v0, Lww;->Y:Lz5;

    invoke-virtual {v1, p0}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    iput-object p0, v0, Lww;->O:Landroid/widget/AdapterView$OnItemClickListener;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lww;->X:Z

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    iget-object v3, p0, Lve0;->M:Landroid/view/View;

    iget-object v4, p0, Lve0;->O:Landroid/view/ViewTreeObserver;

    const/4 v5, 0x0

    if-nez v4, :cond_1

    move v4, v1

    goto :goto_0

    :cond_1
    move v4, v5

    :goto_0
    invoke-virtual {v3}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v6

    iput-object v6, p0, Lve0;->O:Landroid/view/ViewTreeObserver;

    if-eqz v4, :cond_2

    iget-object v4, p0, Lve0;->I:Lg6;

    invoke-virtual {v6, v4}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_2
    iget-object v4, p0, Lve0;->J:Lqa;

    invoke-virtual {v3, v4}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iput-object v3, v0, Lww;->N:Landroid/view/View;

    iget v3, p0, Lve0;->S:I

    iput v3, v0, Lww;->K:I

    iget-boolean v3, p0, Lve0;->Q:Z

    iget-object v4, p0, Lve0;->d:Landroid/content/Context;

    iget-object v6, p0, Lve0;->g:Lcz;

    if-nez v3, :cond_3

    iget v3, p0, Lve0;->j:I

    invoke-static {v6, v4, v3}, Luz;->c(Landroid/widget/ListAdapter;Landroid/content/Context;I)I

    move-result v3

    iput v3, p0, Lve0;->R:I

    iput-boolean v1, p0, Lve0;->Q:Z

    :cond_3
    iget v1, p0, Lve0;->R:I

    invoke-virtual {v0, v1}, Lww;->p(I)V

    const/4 v1, 0x2

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    iget-object v1, p0, Luz;->c:Landroid/graphics/Rect;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    goto :goto_1

    :cond_4
    move-object v3, v2

    :goto_1
    iput-object v3, v0, Lww;->W:Landroid/graphics/Rect;

    invoke-virtual {v0}, Lww;->show()V

    iget-object v1, v0, Lww;->f:Lbk;

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-boolean v3, p0, Lve0;->T:Z

    if-eqz v3, :cond_6

    iget-object p0, p0, Lve0;->f:Lfz;

    invoke-virtual {p0}, Lfz;->getHeaderTitle()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    const v4, 0x7f0c0012

    invoke-virtual {v3, v4, v1, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    const v4, 0x1020016

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    if-eqz v4, :cond_5

    invoke-virtual {p0}, Lfz;->getHeaderTitle()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {v4, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    invoke-virtual {v3, v5}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v1, v3, v2, v5}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    :cond_6
    invoke-virtual {v0, v6}, Lww;->n(Landroid/widget/ListAdapter;)V

    invoke-virtual {v0}, Lww;->show()V

    return-void

    :cond_7
    const-string p0, "StandardMenuPopup cannot be used without an anchor"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void
.end method

.method public final updateMenuView(Z)V
    .locals 0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lve0;->Q:Z

    iget-object p0, p0, Lve0;->g:Lcz;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcz;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
