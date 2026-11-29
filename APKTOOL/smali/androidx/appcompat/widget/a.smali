.class public final Landroidx/appcompat/widget/a;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ldz;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Landroid/view/ViewGroup;


# direct methods
.method public synthetic constructor <init>(Landroid/view/ViewGroup;I)V
    .locals 0

    iput p2, p0, Landroidx/appcompat/widget/a;->c:I

    iput-object p1, p0, Landroidx/appcompat/widget/a;->d:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMenuItemSelected(Lfz;Landroid/view/MenuItem;)Z
    .locals 3

    iget v0, p0, Landroidx/appcompat/widget/a;->c:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object p0, p0, Landroidx/appcompat/widget/a;->d:Landroid/view/ViewGroup;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Landroidx/appcompat/widget/Toolbar;

    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->mMenuBuilderCallback:Ldz;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Ldz;->onMenuItemSelected(Lfz;Landroid/view/MenuItem;)Z

    move-result p0

    if-eqz p0, :cond_0

    move v1, v2

    :cond_0
    return v1

    :pswitch_0
    check-cast p0, Landroidx/appcompat/widget/ActionMenuView;

    iget-object p0, p0, Landroidx/appcompat/widget/ActionMenuView;->K:Ld2;

    if-eqz p0, :cond_2

    check-cast p0, Lgg0;

    iget-object p0, p0, Lgg0;->c:Ljava/lang/Object;

    check-cast p0, Landroidx/appcompat/widget/Toolbar;

    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->mMenuHostHelper:Lnz;

    iget-object p0, p0, Lnz;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ld00;

    invoke-interface {p1, p2}, Ld00;->a(Landroid/view/MenuItem;)Z

    move-result p1

    if-eqz p1, :cond_1

    move v1, v2

    :cond_2
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onMenuModeChange(Lfz;)V
    .locals 2

    iget v0, p0, Landroidx/appcompat/widget/a;->c:I

    iget-object p0, p0, Landroidx/appcompat/widget/a;->d:Landroid/view/ViewGroup;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Landroidx/appcompat/widget/Toolbar;

    iget-object v0, p0, Landroidx/appcompat/widget/Toolbar;->mMenuView:Landroidx/appcompat/widget/ActionMenuView;

    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->i:La2;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La2;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Landroidx/appcompat/widget/Toolbar;->mMenuHostHelper:Lnz;

    iget-object v0, v0, Lnz;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ld00;

    invoke-interface {v1, p1}, Ld00;->d(Landroid/view/Menu;)V

    goto :goto_0

    :cond_1
    :goto_1
    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->mMenuBuilderCallback:Ldz;

    if-eqz p0, :cond_2

    invoke-interface {p0, p1}, Ldz;->onMenuModeChange(Lfz;)V

    :cond_2
    return-void

    :pswitch_0
    check-cast p0, Landroidx/appcompat/widget/ActionMenuView;

    iget-object p0, p0, Landroidx/appcompat/widget/ActionMenuView;->o:Ldz;

    if-eqz p0, :cond_3

    invoke-interface {p0, p1}, Ldz;->onMenuModeChange(Lfz;)V

    :cond_3
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
