.class public final Lr1;
.super Lep;
.source "MyBoy"


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroidx/appcompat/view/menu/ActionMenuItemView;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lr1;->I:I

    iput-object p1, p0, Lr1;->J:Landroid/view/View;

    invoke-direct {p0, p1}, Lep;-><init>(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lw1;Lw1;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lr1;->I:I

    iput-object p1, p0, Lr1;->J:Landroid/view/View;

    invoke-direct {p0, p2}, Lep;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final b()Lwc0;
    .locals 2

    iget v0, p0, Lr1;->I:I

    const/4 v1, 0x0

    iget-object p0, p0, Lr1;->J:Landroid/view/View;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lw1;

    iget-object p0, p0, Lw1;->c:La2;

    iget-object p0, p0, La2;->Q:Lt1;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lwz;->a()Luz;

    move-result-object v1

    :goto_0
    return-object v1

    :pswitch_0
    check-cast p0, Landroidx/appcompat/view/menu/ActionMenuItemView;

    iget-object p0, p0, Landroidx/appcompat/view/menu/ActionMenuItemView;->j:Ls1;

    if-eqz p0, :cond_1

    check-cast p0, Lu1;

    iget-object p0, p0, Lu1;->a:La2;

    iget-object p0, p0, La2;->R:Lt1;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lwz;->a()Luz;

    move-result-object v1

    :cond_1
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c()Z
    .locals 3

    iget v0, p0, Lr1;->I:I

    const/4 v1, 0x1

    iget-object v2, p0, Lr1;->J:Landroid/view/View;

    packed-switch v0, :pswitch_data_0

    check-cast v2, Lw1;

    iget-object p0, v2, Lw1;->c:La2;

    invoke-virtual {p0}, La2;->d()Z

    return v1

    :pswitch_0
    check-cast v2, Landroidx/appcompat/view/menu/ActionMenuItemView;

    iget-object v0, v2, Landroidx/appcompat/view/menu/ActionMenuItemView;->g:Lez;

    if-eqz v0, :cond_0

    iget-object v2, v2, Landroidx/appcompat/view/menu/ActionMenuItemView;->c:Lpz;

    invoke-interface {v0, v2}, Lez;->a(Lpz;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lr1;->b()Lwc0;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lwc0;->a()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public d()Z
    .locals 1

    iget v0, p0, Lr1;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Lep;->d()Z

    move-result p0

    return p0

    :pswitch_0
    iget-object p0, p0, Lr1;->J:Landroid/view/View;

    check-cast p0, Lw1;

    iget-object p0, p0, Lw1;->c:La2;

    iget-object v0, p0, La2;->S:Lv1;

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, La2;->b()Z

    const/4 p0, 0x1

    :goto_0
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
