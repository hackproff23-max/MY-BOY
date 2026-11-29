.class public final synthetic Lpp;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lxe;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Lpp;->a:I

    iput-object p1, p0, Lpp;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget v0, p0, Lpp;->a:I

    const/4 v1, 0x0

    iget-object p0, p0, Lpp;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lrd;

    check-cast p1, Lgq0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, p1}, Lrd;->u(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_0
    check-cast p0, Landroidx/fragment/app/y;

    check-cast p1, Lg40;

    invoke-virtual {p0}, Landroidx/fragment/app/y;->N()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean p1, p1, Lg40;->a:Z

    invoke-virtual {p0, p1, v1}, Landroidx/fragment/app/y;->s(ZZ)V

    :cond_0
    return-void

    :pswitch_1
    check-cast p0, Landroidx/fragment/app/y;

    check-cast p1, Lc10;

    invoke-virtual {p0}, Landroidx/fragment/app/y;->N()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean p1, p1, Lc10;->a:Z

    invoke-virtual {p0, p1, v1}, Landroidx/fragment/app/y;->n(ZZ)V

    :cond_1
    return-void

    :pswitch_2
    check-cast p0, Landroidx/fragment/app/y;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0}, Landroidx/fragment/app/y;->N()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 v0, 0x50

    if-ne p1, v0, :cond_2

    invoke-virtual {p0, v1}, Landroidx/fragment/app/y;->m(Z)V

    :cond_2
    return-void

    :pswitch_3
    check-cast p0, Landroidx/fragment/app/y;

    check-cast p1, Landroid/content/res/Configuration;

    invoke-virtual {p0}, Landroidx/fragment/app/y;->N()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0, v1, p1}, Landroidx/fragment/app/y;->i(ZLandroid/content/res/Configuration;)V

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
