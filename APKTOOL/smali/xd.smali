.class public final Lxd;
.super Lng0;
.source "MyBoy"

# interfaces
.implements Lwr;


# instance fields
.field public final synthetic i:I

.field public j:I

.field public synthetic o:Ljava/lang/Object;

.field public final synthetic p:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V
    .locals 0

    iput p4, p0, Lxd;->i:I

    iput-object p1, p0, Lxd;->o:Ljava/lang/Object;

    iput-object p2, p0, Lxd;->p:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lng0;-><init>(ILqf;)V

    return-void
.end method

.method public constructor <init>(Lqf;Lir;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lxd;->i:I

    iput-object p2, p0, Lxd;->p:Ljava/lang/Object;

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1}, Lng0;-><init>(ILqf;)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lxd;->i:I

    sget-object v1, Lzk0;->a:Lzk0;

    check-cast p1, Lmg;

    check-cast p2, Lqf;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0, p2, p1}, Lxd;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lxd;

    invoke-virtual {p0, v1}, Lxd;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_0
    invoke-virtual {p0, p2, p1}, Lxd;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lxd;

    invoke-virtual {p0, v1}, Lxd;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_1
    invoke-virtual {p0, p2, p1}, Lxd;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lxd;

    invoke-virtual {p0, v1}, Lxd;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_2
    invoke-virtual {p0, p2, p1}, Lxd;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lxd;

    invoke-virtual {p0, v1}, Lxd;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_3
    invoke-virtual {p0, p2, p1}, Lxd;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lxd;

    invoke-virtual {p0, v1}, Lxd;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_4
    invoke-virtual {p0, p2, p1}, Lxd;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lxd;

    invoke-virtual {p0, v1}, Lxd;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final m(Lqf;Ljava/lang/Object;)Lqf;
    .locals 2

    iget v0, p0, Lxd;->i:I

    iget-object v1, p0, Lxd;->p:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    new-instance p2, Lxd;

    iget-object p0, p0, Lxd;->o:Ljava/lang/Object;

    check-cast p0, Lhk0;

    check-cast v1, Lgr;

    const/4 v0, 0x5

    invoke-direct {p2, p0, v1, p1, v0}, Lxd;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    return-object p2

    :pswitch_0
    new-instance p0, Lxd;

    check-cast v1, Lir;

    invoke-direct {p0, p1, v1}, Lxd;-><init>(Lqf;Lir;)V

    iput-object p2, p0, Lxd;->o:Ljava/lang/Object;

    return-object p0

    :pswitch_1
    new-instance p2, Lxd;

    iget-object p0, p0, Lxd;->o:Ljava/lang/Object;

    check-cast p0, Lwr;

    check-cast v1, Lx30;

    const/4 v0, 0x3

    invoke-direct {p2, p0, v1, p1, v0}, Lxd;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    return-object p2

    :pswitch_2
    new-instance p2, Lxd;

    iget-object p0, p0, Lxd;->o:Ljava/lang/Object;

    check-cast p0, Llo;

    check-cast v1, Landroid/app/Activity;

    const/4 v0, 0x2

    invoke-direct {p2, p0, v1, p1, v0}, Lxd;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    return-object p2

    :pswitch_3
    new-instance p2, Lxd;

    iget-object p0, p0, Lxd;->o:Ljava/lang/Object;

    check-cast p0, Lwr;

    check-cast v1, Lz70;

    const/4 v0, 0x1

    invoke-direct {p2, p0, v1, p1, v0}, Lxd;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    return-object p2

    :pswitch_4
    new-instance p2, Lxd;

    iget-object p0, p0, Lxd;->o:Ljava/lang/Object;

    check-cast p0, Lwr;

    check-cast v1, Lu40;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v1, p1, v0}, Lxd;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    return-object p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget v0, p0, Lxd;->i:I

    sget-object v1, Lzk0;->a:Lzk0;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    sget-object v3, Lng;->c:Lng;

    const/4 v4, 0x1

    iget-object v5, p0, Lxd;->p:Ljava/lang/Object;

    const/4 v6, 0x0

    packed-switch v0, :pswitch_data_0

    check-cast v5, Lgr;

    iget v0, p0, Lxd;->j:I

    if-eqz v0, :cond_1

    if-ne v0, v4, :cond_0

    :try_start_0
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_0
    invoke-static {v2}, Lbv;->s(Ljava/lang/String;)V

    move-object v1, v6

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    :try_start_1
    iget-object p1, p0, Lxd;->o:Ljava/lang/Object;

    check-cast p1, Lhk0;

    iput v4, p0, Lxd;->j:I

    invoke-virtual {p1, p0}, Lhk0;->b(Lrf;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_2

    move-object v1, v3

    goto :goto_1

    :cond_2
    :goto_0
    check-cast p1, Ljava/util/Set;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-interface {v5}, Lgr;->a()Ljava/lang/Object;

    :goto_1
    return-object v1

    :goto_2
    invoke-interface {v5}, Lgr;->a()Ljava/lang/Object;

    throw p0

    :pswitch_0
    iget v0, p0, Lxd;->j:I

    if-eqz v0, :cond_4

    if-ne v0, v4, :cond_3

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_4

    :cond_3
    invoke-static {v2}, Lbv;->s(Ljava/lang/String;)V

    :goto_3
    move-object p1, v6

    goto :goto_4

    :cond_4
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, p0, Lxd;->o:Ljava/lang/Object;

    check-cast p1, Lmg;

    invoke-interface {p1}, Lmg;->a()Ldg;

    move-result-object p1

    sget-object v0, Lzi0;->d:Lb60;

    invoke-interface {p1, v0}, Ldg;->k(Lcg;)Lbg;

    move-result-object p1

    if-eqz p1, :cond_5

    check-cast v5, Lir;

    iput v4, p0, Lxd;->j:I

    invoke-interface {v5, p0}, Lir;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_6

    move-object p1, v3

    goto :goto_4

    :cond_5
    const-string p0, "Expected a TransactionElement in the CoroutineContext but none was found."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    :goto_4
    return-object p1

    :pswitch_1
    iget v0, p0, Lxd;->j:I

    if-eqz v0, :cond_8

    if-ne v0, v4, :cond_7

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_5

    :cond_7
    invoke-static {v2}, Lbv;->s(Ljava/lang/String;)V

    move-object p1, v6

    goto :goto_5

    :cond_8
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, p0, Lxd;->o:Ljava/lang/Object;

    check-cast p1, Lwr;

    check-cast v5, Lx30;

    iput v4, p0, Lxd;->j:I

    invoke-interface {p1, v5, p0}, Lwr;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_9

    move-object p1, v3

    :cond_9
    :goto_5
    return-object p1

    :pswitch_2
    iget-object v0, p0, Lxd;->o:Ljava/lang/Object;

    check-cast v0, Llo;

    iget v7, p0, Lxd;->j:I

    if-eqz v7, :cond_b

    if-ne v7, v4, :cond_a

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_6

    :cond_a
    invoke-static {v2}, Lbv;->s(Ljava/lang/String;)V

    move-object v1, v6

    goto :goto_6

    :cond_b
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, v0, Llo;->a:Lgg0;

    check-cast v5, Landroid/app/Activity;

    new-instance v2, Lto0;

    invoke-direct {v2, p1, v5, v6}, Lto0;-><init>(Lgg0;Landroid/app/Activity;Lqf;)V

    new-instance p1, Lx1;

    const/16 v5, 0x1a

    invoke-direct {p1, v2, v5}, Lx1;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Lm90;

    const/16 v5, 0xd

    const/4 v6, 0x0

    invoke-direct {v2, p1, v5, v0, v6}, Lm90;-><init>(Ljava/lang/Object;ILjava/lang/Object;Z)V

    new-instance p1, Ljj;

    invoke-direct {p1, v2}, Ljj;-><init>(Lm90;)V

    new-instance v2, Ljo;

    invoke-direct {v2, v0}, Ljo;-><init>(Llo;)V

    iput v4, p0, Lxd;->j:I

    invoke-interface {p1, v2, p0}, Lbo;->a(Leo;Lqf;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v3, :cond_c

    move-object v1, v3

    :cond_c
    :goto_6
    return-object v1

    :pswitch_3
    iget v0, p0, Lxd;->j:I

    if-eqz v0, :cond_e

    if-ne v0, v4, :cond_d

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_7

    :cond_d
    invoke-static {v2}, Lbv;->s(Ljava/lang/String;)V

    move-object p1, v6

    goto :goto_7

    :cond_e
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, p0, Lxd;->o:Ljava/lang/Object;

    check-cast p1, Lwr;

    check-cast v5, Lz70;

    iget-object v0, v5, Lz70;->c:Ljava/lang/Object;

    iput v4, p0, Lxd;->j:I

    invoke-interface {p1, v0, p0}, Lwr;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_f

    move-object p1, v3

    :cond_f
    :goto_7
    return-object p1

    :pswitch_4
    iget v0, p0, Lxd;->j:I

    if-eqz v0, :cond_11

    if-ne v0, v4, :cond_10

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_8

    :cond_10
    invoke-static {v2}, Lbv;->s(Ljava/lang/String;)V

    move-object p1, v6

    goto :goto_8

    :cond_11
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, p0, Lxd;->o:Ljava/lang/Object;

    check-cast p1, Lwr;

    check-cast v5, Lu40;

    iput v4, p0, Lxd;->j:I

    invoke-interface {p1, v5, p0}, Lwr;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_12

    move-object p1, v3

    :cond_12
    :goto_8
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
