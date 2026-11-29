.class public final Lta;
.super Luz;
.source "MyBoy"

# interfaces
.implements Landroid/view/View$OnKeyListener;
.implements Landroid/widget/PopupWindow$OnDismissListener;


# instance fields
.field public final I:Lg6;

.field public final J:Lqa;

.field public final K:Lx1;

.field public L:I

.field public M:I

.field public N:Landroid/view/View;

.field public O:Landroid/view/View;

.field public P:I

.field public Q:Z

.field public R:Z

.field public S:I

.field public T:I

.field public U:Z

.field public V:Z

.field public W:Lb00;

.field public X:Landroid/view/ViewTreeObserver;

.field public Y:Landroid/widget/PopupWindow$OnDismissListener;

.field public Z:Z

.field public final d:Landroid/content/Context;

.field public final f:I

.field public final g:I

.field public final i:I

.field public final j:Z

.field public final o:Landroid/os/Handler;

.field public final p:Ljava/util/ArrayList;

.field public final q:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;IIZ)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lta;->p:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lta;->q:Ljava/util/ArrayList;

    new-instance v0, Lg6;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lg6;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lta;->I:Lg6;

    new-instance v0, Lqa;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lqa;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lta;->J:Lqa;

    new-instance v0, Lx1;

    const/4 v3, 0x3

    invoke-direct {v0, p0, v3}, Lx1;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lta;->K:Lx1;

    iput v2, p0, Lta;->L:I

    iput v2, p0, Lta;->M:I

    iput-object p1, p0, Lta;->d:Landroid/content/Context;

    iput-object p2, p0, Lta;->N:Landroid/view/View;

    iput p3, p0, Lta;->g:I

    iput p4, p0, Lta;->i:I

    iput-boolean p5, p0, Lta;->j:Z

    iput-boolean v2, p0, Lta;->U:Z

    invoke-virtual {p2}, Landroid/view/View;->getLayoutDirection()I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_0

    goto :goto_0

    :cond_0
    move v2, p3

    :goto_0
    iput v2, p0, Lta;->P:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/2addr p2, v1

    const p3, 0x7f070017

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lta;->f:I

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lta;->o:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 2

    iget-object p0, p0, Lta;->q:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lsa;

    iget-object p0, p0, Lsa;->a:La00;

    iget-object p0, p0, Lww;->Y:Lz5;

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method public final b(Lfz;)V
    .locals 1

    iget-object v0, p0, Lta;->d:Landroid/content/Context;

    invoke-virtual {p1, p0, v0}, Lfz;->addMenuPresenter(Lc00;Landroid/content/Context;)V

    invoke-virtual {p0}, Lta;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lta;->l(Lfz;)V

    return-void

    :cond_0
    iget-object p0, p0, Lta;->p:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final d(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lta;->N:Landroid/view/View;

    if-eq v0, p1, :cond_0

    iput-object p1, p0, Lta;->N:Landroid/view/View;

    iget v0, p0, Lta;->L:I

    invoke-virtual {p1}, Landroid/view/View;->getLayoutDirection()I

    move-result p1

    invoke-static {v0, p1}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result p1

    iput p1, p0, Lta;->M:I

    :cond_0
    return-void
.end method

.method public final dismiss()V
    .locals 3

    iget-object p0, p0, Lta;->q:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    new-array v1, v0, [Lsa;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lsa;

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    aget-object v1, p0, v0

    iget-object v2, v1, Lsa;->a:La00;

    iget-object v2, v2, Lww;->Y:Lz5;

    invoke-virtual {v2}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v1, v1, Lsa;->a:La00;

    invoke-virtual {v1}, Lww;->dismiss()V

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final e()Lbk;
    .locals 1

    iget-object p0, p0, Lta;->q:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lsa;

    iget-object p0, p0, Lsa;->a:La00;

    iget-object p0, p0, Lww;->f:Lbk;

    return-object p0
.end method

.method public final f(Z)V
    .locals 0

    iput-boolean p1, p0, Lta;->U:Z

    return-void
.end method

.method public final flagActionItems()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final g(I)V
    .locals 1

    iget v0, p0, Lta;->L:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lta;->L:I

    iget-object v0, p0, Lta;->N:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    invoke-static {p1, v0}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result p1

    iput p1, p0, Lta;->M:I

    :cond_0
    return-void
.end method

.method public final h(I)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lta;->Q:Z

    iput p1, p0, Lta;->S:I

    return-void
.end method

.method public final i(Landroid/widget/PopupWindow$OnDismissListener;)V
    .locals 0

    iput-object p1, p0, Lta;->Y:Landroid/widget/PopupWindow$OnDismissListener;

    return-void
.end method

.method public final j(Z)V
    .locals 0

    iput-boolean p1, p0, Lta;->V:Z

    return-void
.end method

.method public final k(I)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lta;->R:Z

    iput p1, p0, Lta;->T:I

    return-void
.end method

.method public final l(Lfz;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lta;->d:Landroid/content/Context;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    new-instance v4, Lcz;

    iget-boolean v5, v0, Lta;->j:Z

    const v6, 0x7f0c000b

    invoke-direct {v4, v1, v3, v5, v6}, Lcz;-><init>(Lfz;Landroid/view/LayoutInflater;ZI)V

    invoke-virtual {v0}, Lta;->a()Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_0

    iget-boolean v5, v0, Lta;->U:Z

    if-eqz v5, :cond_0

    iput-boolean v6, v4, Lcz;->c:Z

    goto :goto_2

    :cond_0
    invoke-virtual {v0}, Lta;->a()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v1}, Lfz;->size()I

    move-result v5

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v5, :cond_2

    invoke-virtual {v1, v8}, Lfz;->getItem(I)Landroid/view/MenuItem;

    move-result-object v9

    invoke-interface {v9}, Landroid/view/MenuItem;->isVisible()Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-interface {v9}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    if-eqz v9, :cond_1

    move v5, v6

    goto :goto_1

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    :goto_1
    iput-boolean v5, v4, Lcz;->c:Z

    :cond_3
    :goto_2
    iget v5, v0, Lta;->f:I

    invoke-static {v4, v2, v5}, Luz;->c(Landroid/widget/ListAdapter;Landroid/content/Context;I)I

    move-result v5

    new-instance v8, La00;

    iget v9, v0, Lta;->g:I

    iget v10, v0, Lta;->i:I

    const/4 v11, 0x0

    invoke-direct {v8, v2, v11, v9, v10}, Lww;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    iget-object v2, v0, Lta;->K:Lx1;

    iput-object v2, v8, La00;->c0:Lx1;

    iput-object v0, v8, Lww;->O:Landroid/widget/AdapterView$OnItemClickListener;

    iget-object v2, v8, Lww;->Y:Lz5;

    invoke-virtual {v2, v0}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    iget-object v9, v0, Lta;->N:Landroid/view/View;

    iput-object v9, v8, Lww;->N:Landroid/view/View;

    iget v9, v0, Lta;->M:I

    iput v9, v8, Lww;->K:I

    iput-boolean v6, v8, Lww;->X:Z

    invoke-virtual {v2, v6}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    const/4 v9, 0x2

    invoke-virtual {v2, v9}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    invoke-virtual {v8, v4}, Lww;->n(Landroid/widget/ListAdapter;)V

    invoke-virtual {v8, v5}, Lww;->p(I)V

    iget v4, v0, Lta;->M:I

    iput v4, v8, Lww;->K:I

    iget-object v4, v0, Lta;->q:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-lez v10, :cond_d

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v10

    sub-int/2addr v10, v6

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lsa;

    iget-object v12, v10, Lsa;->b:Lfz;

    invoke-virtual {v12}, Lfz;->size()I

    move-result v13

    const/4 v14, 0x0

    :goto_3
    if-ge v14, v13, :cond_5

    invoke-virtual {v12, v14}, Lfz;->getItem(I)Landroid/view/MenuItem;

    move-result-object v15

    invoke-interface {v15}, Landroid/view/MenuItem;->hasSubMenu()Z

    move-result v16

    if-eqz v16, :cond_4

    invoke-interface {v15}, Landroid/view/MenuItem;->getSubMenu()Landroid/view/SubMenu;

    move-result-object v9

    if-ne v1, v9, :cond_4

    goto :goto_4

    :cond_4
    add-int/lit8 v14, v14, 0x1

    const/4 v9, 0x2

    goto :goto_3

    :cond_5
    move-object v15, v11

    :goto_4
    if-nez v15, :cond_6

    move-object v6, v11

    const/16 v17, 0x0

    goto :goto_9

    :cond_6
    iget-object v9, v10, Lsa;->a:La00;

    iget-object v9, v9, Lww;->f:Lbk;

    invoke-virtual {v9}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v12

    instance-of v13, v12, Landroid/widget/HeaderViewListAdapter;

    if-eqz v13, :cond_7

    check-cast v12, Landroid/widget/HeaderViewListAdapter;

    invoke-virtual {v12}, Landroid/widget/HeaderViewListAdapter;->getHeadersCount()I

    move-result v13

    invoke-virtual {v12}, Landroid/widget/HeaderViewListAdapter;->getWrappedAdapter()Landroid/widget/ListAdapter;

    move-result-object v12

    check-cast v12, Lcz;

    goto :goto_5

    :cond_7
    check-cast v12, Lcz;

    const/4 v13, 0x0

    :goto_5
    invoke-virtual {v12}, Lcz;->getCount()I

    move-result v14

    const/4 v11, 0x0

    const/16 v17, 0x0

    :goto_6
    const/4 v7, -0x1

    if-ge v11, v14, :cond_9

    invoke-virtual {v12, v11}, Lcz;->b(I)Lpz;

    move-result-object v6

    if-ne v15, v6, :cond_8

    goto :goto_7

    :cond_8
    add-int/lit8 v11, v11, 0x1

    const/4 v6, 0x1

    goto :goto_6

    :cond_9
    move v11, v7

    :goto_7
    if-ne v11, v7, :cond_b

    :cond_a
    :goto_8
    const/4 v6, 0x0

    goto :goto_9

    :cond_b
    add-int/2addr v11, v13

    invoke-virtual {v9}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v6

    sub-int/2addr v11, v6

    if-ltz v11, :cond_a

    invoke-virtual {v9}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-lt v11, v6, :cond_c

    goto :goto_8

    :cond_c
    invoke-virtual {v9, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    goto :goto_9

    :cond_d
    const/16 v17, 0x0

    const/4 v6, 0x0

    const/4 v10, 0x0

    :goto_9
    if-eqz v6, :cond_19

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1c

    if-gt v7, v9, :cond_f

    sget-object v7, La00;->d0:Ljava/lang/reflect/Method;

    if-eqz v7, :cond_e

    const/4 v9, 0x1

    :try_start_0
    new-array v11, v9, [Ljava/lang/Object;

    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v9, v11, v17

    invoke-virtual {v7, v2, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_e
    :goto_a
    const/4 v7, 0x0

    goto :goto_b

    :catch_0
    const-string v7, "MenuPopupWindow"

    const-string v9, "Could not invoke setTouchModal() on PopupWindow. Oh well."

    invoke-static {v7, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a

    :cond_f
    move/from16 v7, v17

    invoke-static {v2, v7}, Lyz;->a(Landroid/widget/PopupWindow;Z)V

    goto :goto_a

    :goto_b
    invoke-static {v2, v7}, Lxz;->a(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v18, 0x1

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lsa;

    iget-object v2, v2, Lsa;->a:La00;

    iget-object v2, v2, Lww;->f:Lbk;

    const/4 v7, 0x2

    new-array v9, v7, [I

    invoke-virtual {v2, v9}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    iget-object v11, v0, Lta;->O:Landroid/view/View;

    invoke-virtual {v11, v7}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    iget v11, v0, Lta;->P:I

    const/4 v12, 0x1

    if-ne v11, v12, :cond_11

    const/16 v17, 0x0

    aget v9, v9, v17

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    add-int/2addr v2, v9

    add-int/2addr v2, v5

    iget v7, v7, Landroid/graphics/Rect;->right:I

    if-le v2, v7, :cond_10

    move/from16 v2, v17

    :goto_c
    const/4 v9, 0x1

    goto :goto_e

    :cond_10
    :goto_d
    const/4 v2, 0x1

    goto :goto_c

    :cond_11
    const/16 v17, 0x0

    aget v2, v9, v17

    sub-int/2addr v2, v5

    if-gez v2, :cond_12

    goto :goto_d

    :cond_12
    const/4 v2, 0x0

    goto :goto_c

    :goto_e
    if-ne v2, v9, :cond_13

    const/4 v9, 0x1

    goto :goto_f

    :cond_13
    const/4 v9, 0x0

    :goto_f
    iput v2, v0, Lta;->P:I

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1a

    const/4 v11, 0x5

    if-lt v2, v7, :cond_14

    iput-object v6, v8, Lww;->N:Landroid/view/View;

    const/4 v2, 0x0

    const/4 v7, 0x0

    goto :goto_10

    :cond_14
    const/4 v7, 0x2

    new-array v2, v7, [I

    iget-object v12, v0, Lta;->N:Landroid/view/View;

    invoke-virtual {v12, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    new-array v7, v7, [I

    invoke-virtual {v6, v7}, Landroid/view/View;->getLocationOnScreen([I)V

    iget v12, v0, Lta;->M:I

    and-int/lit8 v12, v12, 0x7

    const/16 v17, 0x0

    if-ne v12, v11, :cond_15

    aget v12, v2, v17

    iget-object v13, v0, Lta;->N:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getWidth()I

    move-result v13

    add-int/2addr v13, v12

    aput v13, v2, v17

    aget v12, v7, v17

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v13

    add-int/2addr v13, v12

    aput v13, v7, v17

    :cond_15
    aget v12, v7, v17

    aget v13, v2, v17

    sub-int/2addr v12, v13

    const/16 v18, 0x1

    aget v7, v7, v18

    aget v2, v2, v18

    sub-int/2addr v7, v2

    move v2, v7

    move v7, v12

    :goto_10
    iget v12, v0, Lta;->M:I

    and-int/2addr v12, v11

    if-ne v12, v11, :cond_18

    if-eqz v9, :cond_16

    add-int/2addr v7, v5

    goto :goto_11

    :cond_16
    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v5

    :cond_17
    sub-int/2addr v7, v5

    goto :goto_11

    :cond_18
    if-eqz v9, :cond_17

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v5

    add-int/2addr v7, v5

    :goto_11
    iput v7, v8, Lww;->j:I

    const/4 v9, 0x1

    iput-boolean v9, v8, Lww;->J:Z

    iput-boolean v9, v8, Lww;->I:Z

    invoke-virtual {v8, v2}, Lww;->h(I)V

    goto :goto_13

    :cond_19
    iget-boolean v2, v0, Lta;->Q:Z

    if-eqz v2, :cond_1a

    iget v2, v0, Lta;->S:I

    iput v2, v8, Lww;->j:I

    :cond_1a
    iget-boolean v2, v0, Lta;->R:Z

    if-eqz v2, :cond_1b

    iget v2, v0, Lta;->T:I

    invoke-virtual {v8, v2}, Lww;->h(I)V

    :cond_1b
    iget-object v2, v0, Luz;->c:Landroid/graphics/Rect;

    if-eqz v2, :cond_1c

    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    goto :goto_12

    :cond_1c
    const/4 v7, 0x0

    :goto_12
    iput-object v7, v8, Lww;->W:Landroid/graphics/Rect;

    :goto_13
    new-instance v2, Lsa;

    iget v5, v0, Lta;->P:I

    invoke-direct {v2, v8, v1, v5}, Lsa;-><init>(La00;Lfz;I)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Lww;->show()V

    iget-object v2, v8, Lww;->f:Lbk;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    if-nez v10, :cond_1d

    iget-boolean v0, v0, Lta;->V:Z

    if-eqz v0, :cond_1d

    invoke-virtual {v1}, Lfz;->getHeaderTitle()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1d

    const v0, 0x7f0c0012

    const/4 v7, 0x0

    invoke-virtual {v3, v0, v2, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    const v3, 0x1020016

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v1}, Lfz;->getHeaderTitle()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    invoke-virtual {v2, v0, v1, v7}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    invoke-virtual {v8}, Lww;->show()V

    :cond_1d
    return-void
.end method

.method public final onCloseMenu(Lfz;Z)V
    .locals 6

    iget-object v0, p0, Lta;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lsa;

    iget-object v4, v4, Lsa;->b:Lfz;

    if-ne p1, v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, -0x1

    :goto_1
    if-gez v3, :cond_2

    goto/16 :goto_4

    :cond_2
    add-int/lit8 v1, v3, 0x1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_3

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lsa;

    iget-object v1, v1, Lsa;->b:Lfz;

    invoke-virtual {v1, v2}, Lfz;->close(Z)V

    :cond_3
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lsa;

    iget-object v3, v1, Lsa;->b:Lfz;

    iget-object v1, v1, Lsa;->a:La00;

    iget-object v4, v1, Lww;->Y:Lz5;

    invoke-virtual {v3, p0}, Lfz;->removeMenuPresenter(Lc00;)V

    iget-boolean v3, p0, Lta;->Z:Z

    const/4 v5, 0x0

    if-eqz v3, :cond_4

    invoke-static {v4, v5}, Lxz;->b(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    invoke-virtual {v4, v2}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    :cond_4
    invoke-virtual {v1}, Lww;->dismiss()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x1

    if-lez v1, :cond_5

    add-int/lit8 v4, v1, -0x1

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lsa;

    iget v4, v4, Lsa;->c:I

    iput v4, p0, Lta;->P:I

    goto :goto_3

    :cond_5
    iget-object v4, p0, Lta;->N:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLayoutDirection()I

    move-result v4

    if-ne v4, v3, :cond_6

    move v4, v2

    goto :goto_2

    :cond_6
    move v4, v3

    :goto_2
    iput v4, p0, Lta;->P:I

    :goto_3
    if-nez v1, :cond_a

    invoke-virtual {p0}, Lta;->dismiss()V

    iget-object p2, p0, Lta;->W:Lb00;

    if-eqz p2, :cond_7

    invoke-interface {p2, p1, v3}, Lb00;->onCloseMenu(Lfz;Z)V

    :cond_7
    iget-object p1, p0, Lta;->X:Landroid/view/ViewTreeObserver;

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lta;->X:Landroid/view/ViewTreeObserver;

    iget-object p2, p0, Lta;->I:Lg6;

    invoke-virtual {p1, p2}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_8
    iput-object v5, p0, Lta;->X:Landroid/view/ViewTreeObserver;

    :cond_9
    iget-object p1, p0, Lta;->O:Landroid/view/View;

    iget-object p2, p0, Lta;->J:Lqa;

    invoke-virtual {p1, p2}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p0, p0, Lta;->Y:Landroid/widget/PopupWindow$OnDismissListener;

    invoke-interface {p0}, Landroid/widget/PopupWindow$OnDismissListener;->onDismiss()V

    return-void

    :cond_a
    if-eqz p2, :cond_b

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lsa;

    iget-object p0, p0, Lsa;->b:Lfz;

    invoke-virtual {p0, v2}, Lfz;->close(Z)V

    :cond_b
    :goto_4
    return-void
.end method

.method public final onDismiss()V
    .locals 5

    iget-object p0, p0, Lta;->q:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lsa;

    iget-object v4, v3, Lsa;->a:La00;

    iget-object v4, v4, Lww;->Y:Lz5;

    invoke-virtual {v4}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_2

    iget-object p0, v3, Lsa;->b:Lfz;

    invoke-virtual {p0, v1}, Lfz;->close(Z)V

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

    invoke-virtual {p0}, Lta;->dismiss()V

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
    .locals 7

    iget-object v0, p0, Lta;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :cond_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Lsa;

    iget-object v6, v5, Lsa;->b:Lfz;

    if-ne p1, v6, :cond_0

    iget-object p0, v5, Lsa;->a:La00;

    iget-object p0, p0, Lww;->f:Lbk;

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return v4

    :cond_1
    invoke-virtual {p1}, Lfz;->hasVisibleItems()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0, p1}, Lta;->b(Lfz;)V

    iget-object p0, p0, Lta;->W:Lb00;

    if-eqz p0, :cond_2

    invoke-interface {p0, p1}, Lb00;->o(Lfz;)Z

    :cond_2
    return v4

    :cond_3
    return v2
.end method

.method public final setCallback(Lb00;)V
    .locals 0

    iput-object p1, p0, Lta;->W:Lb00;

    return-void
.end method

.method public final show()V
    .locals 5

    invoke-virtual {p0}, Lta;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lta;->p:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lfz;

    invoke-virtual {p0, v4}, Lta;->l(Lfz;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lta;->N:Landroid/view/View;

    iput-object v0, p0, Lta;->O:Landroid/view/View;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lta;->X:Landroid/view/ViewTreeObserver;

    if-nez v1, :cond_2

    const/4 v2, 0x1

    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iput-object v0, p0, Lta;->X:Landroid/view/ViewTreeObserver;

    if-eqz v2, :cond_3

    iget-object v1, p0, Lta;->I:Lg6;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_3
    iget-object v0, p0, Lta;->O:Landroid/view/View;

    iget-object p0, p0, Lta;->J:Lqa;

    invoke-virtual {v0, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public final updateMenuView(Z)V
    .locals 3

    iget-object p0, p0, Lta;->q:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    check-cast v1, Lsa;

    iget-object v1, v1, Lsa;->a:La00;

    iget-object v1, v1, Lww;->f:Lbk;

    invoke-virtual {v1}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/HeaderViewListAdapter;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/widget/HeaderViewListAdapter;

    invoke-virtual {v1}, Landroid/widget/HeaderViewListAdapter;->getWrappedAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    check-cast v1, Lcz;

    goto :goto_1

    :cond_0
    check-cast v1, Lcz;

    :goto_1
    invoke-virtual {v1}, Lcz;->notifyDataSetChanged()V

    goto :goto_0

    :cond_1
    return-void
.end method
