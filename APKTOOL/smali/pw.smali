.class public final Lpw;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lc00;
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public c:Landroid/content/Context;

.field public d:Landroid/view/LayoutInflater;

.field public f:Lfz;

.field public g:Landroidx/appcompat/view/menu/ExpandedMenuView;

.field public i:Lb00;

.field public j:Low;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpw;->c:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lpw;->d:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public final collapseItemActionView(Lfz;Lpz;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final expandItemActionView(Lfz;Lpz;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final flagActionItems()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final getId()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final initForMenu(Landroid/content/Context;Lfz;)V
    .locals 1

    iget-object v0, p0, Lpw;->c:Landroid/content/Context;

    if-eqz v0, :cond_0

    iput-object p1, p0, Lpw;->c:Landroid/content/Context;

    iget-object v0, p0, Lpw;->d:Landroid/view/LayoutInflater;

    if-nez v0, :cond_0

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lpw;->d:Landroid/view/LayoutInflater;

    :cond_0
    iput-object p2, p0, Lpw;->f:Lfz;

    iget-object p0, p0, Lpw;->j:Low;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Low;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method

.method public final onCloseMenu(Lfz;Z)V
    .locals 0

    iget-object p0, p0, Lpw;->i:Lb00;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lb00;->onCloseMenu(Lfz;Z)V

    :cond_0
    return-void
.end method

.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    iget-object p1, p0, Lpw;->f:Lfz;

    iget-object p2, p0, Lpw;->j:Low;

    invoke-virtual {p2, p3}, Low;->b(I)Lpz;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p0, p3}, Lfz;->performItemAction(Landroid/view/MenuItem;Lc00;I)Z

    return-void
.end method

.method public final onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    check-cast p1, Landroid/os/Bundle;

    const-string v0, "android:menu:list"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSparseParcelableArray(Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lpw;->g:Landroidx/appcompat/view/menu/ExpandedMenuView;

    invoke-virtual {p0, p1}, Landroid/view/View;->restoreHierarchyState(Landroid/util/SparseArray;)V

    :cond_0
    return-void
.end method

.method public final onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    iget-object v0, p0, Lpw;->g:Landroidx/appcompat/view/menu/ExpandedMenuView;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iget-object p0, p0, Lpw;->g:Landroidx/appcompat/view/menu/ExpandedMenuView;

    if-eqz p0, :cond_1

    invoke-virtual {p0, v1}, Landroid/view/View;->saveHierarchyState(Landroid/util/SparseArray;)V

    :cond_1
    const-string p0, "android:menu:list"

    invoke-virtual {v0, p0, v1}, Landroid/os/Bundle;->putSparseParcelableArray(Ljava/lang/String;Landroid/util/SparseArray;)V

    return-object v0
.end method

.method public final onSubMenuSelected(Lxf0;)Z
    .locals 4

    invoke-virtual {p1}, Lfz;->hasVisibleItems()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    new-instance v0, Liz;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p1, v0, Liz;->c:Lfz;

    new-instance v1, Lf3;

    invoke-virtual {p1}, Lfz;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lf3;-><init>(Landroid/content/Context;)V

    new-instance v2, Lpw;

    invoke-virtual {v1}, Lf3;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lpw;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Liz;->f:Lpw;

    iput-object v0, v2, Lpw;->i:Lb00;

    invoke-virtual {p1, v2}, Lfz;->addMenuPresenter(Lc00;)V

    iget-object v2, v0, Liz;->f:Lpw;

    iget-object v3, v2, Lpw;->j:Low;

    if-nez v3, :cond_1

    new-instance v3, Low;

    invoke-direct {v3, v2}, Low;-><init>(Lpw;)V

    iput-object v3, v2, Lpw;->j:Low;

    :cond_1
    invoke-virtual {v1, v3, v0}, Lf3;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Lf3;

    invoke-virtual {p1}, Lfz;->getHeaderView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v1, v2}, Lf3;->setCustomTitle(Landroid/view/View;)Lf3;

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lfz;->getHeaderIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lf3;->setIcon(Landroid/graphics/drawable/Drawable;)Lf3;

    invoke-virtual {p1}, Lfz;->getHeaderTitle()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Lf3;->setTitle(Ljava/lang/CharSequence;)Lf3;

    :goto_0
    invoke-virtual {v1, v0}, Lf3;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Lf3;

    invoke-virtual {v1}, Lf3;->create()Lg3;

    move-result-object v1

    iput-object v1, v0, Liz;->d:Lg3;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v1, v0, Liz;->d:Lg3;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, 0x3eb

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v3, 0x20000

    or-int/2addr v2, v3

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    iget-object v0, v0, Liz;->d:Lg3;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    iget-object p0, p0, Lpw;->i:Lb00;

    if-eqz p0, :cond_3

    invoke-interface {p0, p1}, Lb00;->o(Lfz;)Z

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method public final setCallback(Lb00;)V
    .locals 0

    const/4 p0, 0x0

    throw p0
.end method

.method public final updateMenuView(Z)V
    .locals 0

    iget-object p0, p0, Lpw;->j:Low;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Low;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
