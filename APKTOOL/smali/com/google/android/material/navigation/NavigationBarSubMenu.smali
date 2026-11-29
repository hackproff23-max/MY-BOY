.class public Lcom/google/android/material/navigation/NavigationBarSubMenu;
.super Lxf0;
.source "MyBoy"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/material/navigation/NavigationBarMenu;Lpz;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lxf0;-><init>(Landroid/content/Context;Lfz;Lpz;)V

    return-void
.end method


# virtual methods
.method public onItemsChanged(Z)V
    .locals 0

    invoke-super {p0, p1}, Lfz;->onItemsChanged(Z)V

    invoke-virtual {p0}, Lxf0;->getParentMenu()Landroid/view/Menu;

    move-result-object p0

    check-cast p0, Lfz;

    invoke-virtual {p0, p1}, Lfz;->onItemsChanged(Z)V

    return-void
.end method
