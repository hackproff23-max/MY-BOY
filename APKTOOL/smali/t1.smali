.class public final Lt1;
.super Lwz;
.source "MyBoy"


# instance fields
.field public final synthetic m:I

.field public final synthetic n:La2;


# direct methods
.method public constructor <init>(La2;Landroid/content/Context;Lfz;Landroid/view/View;)V
    .locals 8

    const/4 v0, 0x1

    iput v0, p0, Lt1;->m:I

    iput-object p1, p0, Lt1;->n:La2;

    const v2, 0x7f040022

    const/4 v3, 0x0

    const/4 v7, 0x1

    move-object v1, p0

    move-object v5, p2

    move-object v4, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v7}, Lwz;-><init>(IILfz;Landroid/content/Context;Landroid/view/View;Z)V

    const p0, 0x800005

    iput p0, v1, Lwz;->g:I

    iget-object p0, p1, La2;->U:Lx1;

    iput-object p0, v1, Lwz;->i:Lb00;

    iget-object p1, v1, Lwz;->j:Luz;

    if-eqz p1, :cond_0

    invoke-interface {p1, p0}, Lc00;->setCallback(Lb00;)V

    :cond_0
    return-void
.end method

.method public constructor <init>(La2;Landroid/content/Context;Lxf0;Landroid/view/View;)V
    .locals 8

    const/4 v0, 0x0

    iput v0, p0, Lt1;->m:I

    iput-object p1, p0, Lt1;->n:La2;

    const v2, 0x7f040022

    const/4 v3, 0x0

    const/4 v7, 0x0

    move-object v1, p0

    move-object v5, p2

    move-object v4, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v7}, Lwz;-><init>(IILfz;Landroid/content/Context;Landroid/view/View;Z)V

    invoke-virtual {v4}, Lxf0;->getItem()Landroid/view/MenuItem;

    move-result-object p0

    check-cast p0, Lpz;

    iget p0, p0, Lpz;->x:I

    const/16 p2, 0x20

    and-int/2addr p0, p2

    if-ne p0, p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p1, La2;->p:Lw1;

    if-nez p0, :cond_1

    iget-object p0, p1, La2;->j:Lf00;

    check-cast p0, Landroid/view/View;

    :cond_1
    iput-object p0, v1, Lwz;->f:Landroid/view/View;

    :goto_0
    iget-object p0, p1, La2;->U:Lx1;

    iput-object p0, v1, Lwz;->i:Lb00;

    iget-object p1, v1, Lwz;->j:Luz;

    if-eqz p1, :cond_2

    invoke-interface {p1, p0}, Lc00;->setCallback(Lb00;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public final c()V
    .locals 3

    iget v0, p0, Lt1;->m:I

    const/4 v1, 0x0

    iget-object v2, p0, Lt1;->n:La2;

    packed-switch v0, :pswitch_data_0

    iget-object v0, v2, La2;->f:Lfz;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lfz;->close()V

    :cond_0
    iput-object v1, v2, La2;->Q:Lt1;

    invoke-super {p0}, Lwz;->c()V

    return-void

    :pswitch_0
    iput-object v1, v2, La2;->R:Lt1;

    const/4 v0, 0x0

    iput v0, v2, La2;->V:I

    invoke-super {p0}, Lwz;->c()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
