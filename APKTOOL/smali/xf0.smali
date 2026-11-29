.class public Lxf0;
.super Lfz;
.source "MyBoy"

# interfaces
.implements Landroid/view/SubMenu;


# instance fields
.field private mItem:Lpz;

.field private mParentMenu:Lfz;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lfz;Lpz;)V
    .locals 0

    invoke-direct {p0, p1}, Lfz;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lxf0;->mParentMenu:Lfz;

    iput-object p3, p0, Lxf0;->mItem:Lpz;

    return-void
.end method


# virtual methods
.method public collapseItemActionView(Lpz;)Z
    .locals 0

    iget-object p0, p0, Lxf0;->mParentMenu:Lfz;

    invoke-virtual {p0, p1}, Lfz;->collapseItemActionView(Lpz;)Z

    move-result p0

    return p0
.end method

.method public dispatchMenuItemSelected(Lfz;Landroid/view/MenuItem;)Z
    .locals 1

    invoke-super {p0, p1, p2}, Lfz;->dispatchMenuItemSelected(Lfz;Landroid/view/MenuItem;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lxf0;->mParentMenu:Lfz;

    invoke-virtual {p0, p1, p2}, Lfz;->dispatchMenuItemSelected(Lfz;Landroid/view/MenuItem;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public expandItemActionView(Lpz;)Z
    .locals 0

    iget-object p0, p0, Lxf0;->mParentMenu:Lfz;

    invoke-virtual {p0, p1}, Lfz;->expandItemActionView(Lpz;)Z

    move-result p0

    return p0
.end method

.method public getActionViewStatesKey()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lxf0;->mItem:Lpz;

    if-eqz v0, :cond_0

    iget v0, v0, Lpz;->a:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lfz;->getActionViewStatesKey()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getItem()Landroid/view/MenuItem;
    .locals 0

    iget-object p0, p0, Lxf0;->mItem:Lpz;

    return-object p0
.end method

.method public getParentMenu()Landroid/view/Menu;
    .locals 0

    iget-object p0, p0, Lxf0;->mParentMenu:Lfz;

    return-object p0
.end method

.method public getRootMenu()Lfz;
    .locals 0

    iget-object p0, p0, Lxf0;->mParentMenu:Lfz;

    invoke-virtual {p0}, Lfz;->getRootMenu()Lfz;

    move-result-object p0

    return-object p0
.end method

.method public isGroupDividerEnabled()Z
    .locals 0

    iget-object p0, p0, Lxf0;->mParentMenu:Lfz;

    invoke-virtual {p0}, Lfz;->isGroupDividerEnabled()Z

    move-result p0

    return p0
.end method

.method public isQwertyMode()Z
    .locals 0

    iget-object p0, p0, Lxf0;->mParentMenu:Lfz;

    invoke-virtual {p0}, Lfz;->isQwertyMode()Z

    move-result p0

    return p0
.end method

.method public isShortcutsVisible()Z
    .locals 0

    iget-object p0, p0, Lxf0;->mParentMenu:Lfz;

    invoke-virtual {p0}, Lfz;->isShortcutsVisible()Z

    move-result p0

    return p0
.end method

.method public setCallback(Ldz;)V
    .locals 0

    iget-object p0, p0, Lxf0;->mParentMenu:Lfz;

    invoke-virtual {p0, p1}, Lfz;->setCallback(Ldz;)V

    return-void
.end method

.method public setGroupDividerEnabled(Z)V
    .locals 0

    iget-object p0, p0, Lxf0;->mParentMenu:Lfz;

    invoke-virtual {p0, p1}, Lfz;->setGroupDividerEnabled(Z)V

    return-void
.end method

.method public setHeaderIcon(I)Landroid/view/SubMenu;
    .locals 0

    invoke-super {p0, p1}, Lfz;->setHeaderIconInt(I)Lfz;

    move-result-object p0

    check-cast p0, Landroid/view/SubMenu;

    return-object p0
.end method

.method public setHeaderIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/SubMenu;
    .locals 0

    invoke-super {p0, p1}, Lfz;->setHeaderIconInt(Landroid/graphics/drawable/Drawable;)Lfz;

    move-result-object p0

    check-cast p0, Landroid/view/SubMenu;

    return-object p0
.end method

.method public setHeaderTitle(I)Landroid/view/SubMenu;
    .locals 0

    invoke-super {p0, p1}, Lfz;->setHeaderTitleInt(I)Lfz;

    move-result-object p0

    check-cast p0, Landroid/view/SubMenu;

    return-object p0
.end method

.method public setHeaderTitle(Ljava/lang/CharSequence;)Landroid/view/SubMenu;
    .locals 0

    invoke-super {p0, p1}, Lfz;->setHeaderTitleInt(Ljava/lang/CharSequence;)Lfz;

    move-result-object p0

    check-cast p0, Landroid/view/SubMenu;

    return-object p0
.end method

.method public setHeaderView(Landroid/view/View;)Landroid/view/SubMenu;
    .locals 0

    invoke-super {p0, p1}, Lfz;->setHeaderViewInt(Landroid/view/View;)Lfz;

    move-result-object p0

    check-cast p0, Landroid/view/SubMenu;

    return-object p0
.end method

.method public setIcon(I)Landroid/view/SubMenu;
    .locals 1

    iget-object v0, p0, Lxf0;->mItem:Lpz;

    invoke-virtual {v0, p1}, Lpz;->setIcon(I)Landroid/view/MenuItem;

    return-object p0
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/SubMenu;
    .locals 1

    iget-object v0, p0, Lxf0;->mItem:Lpz;

    invoke-virtual {v0, p1}, Lpz;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    return-object p0
.end method

.method public setQwertyMode(Z)V
    .locals 0

    iget-object p0, p0, Lxf0;->mParentMenu:Lfz;

    invoke-virtual {p0, p1}, Lfz;->setQwertyMode(Z)V

    return-void
.end method

.method public setShortcutsVisible(Z)V
    .locals 0

    iget-object p0, p0, Lxf0;->mParentMenu:Lfz;

    invoke-virtual {p0, p1}, Lfz;->setShortcutsVisible(Z)V

    return-void
.end method
