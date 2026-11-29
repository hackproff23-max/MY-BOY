.class public final Lvg;
.super Lng0;
.source "MyBoy"

# interfaces
.implements Lwr;


# instance fields
.field public final synthetic i:I

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic o:Lsr;


# direct methods
.method public constructor <init>(Lqf;Lir;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lvg;->i:I

    iput-object p2, p0, Lvg;->o:Lsr;

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1}, Lng0;-><init>(ILqf;)V

    return-void
.end method

.method public constructor <init>(Lwr;Lqf;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lvg;->i:I

    iput-object p1, p0, Lvg;->o:Lsr;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lng0;-><init>(ILqf;)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lvg;->i:I

    sget-object v1, Lzk0;->a:Lzk0;

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lmg;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Lvg;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lvg;

    invoke-virtual {p0, v1}, Lvg;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast p1, Ls30;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Lvg;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lvg;

    invoke-virtual {p0, v1}, Lvg;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final m(Lqf;Ljava/lang/Object;)Lqf;
    .locals 1

    iget v0, p0, Lvg;->i:I

    iget-object p0, p0, Lvg;->o:Lsr;

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lvg;

    check-cast p0, Lwr;

    invoke-direct {v0, p0, p1}, Lvg;-><init>(Lwr;Lqf;)V

    iput-object p2, v0, Lvg;->j:Ljava/lang/Object;

    return-object v0

    :pswitch_0
    new-instance v0, Lvg;

    check-cast p0, Lir;

    invoke-direct {v0, p1, p0}, Lvg;-><init>(Lqf;Lir;)V

    iput-object p2, v0, Lvg;->j:Ljava/lang/Object;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lvg;->i:I

    iget-object v1, p0, Lvg;->o:Lsr;

    packed-switch v0, :pswitch_data_0

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p0, p0, Lvg;->j:Ljava/lang/Object;

    check-cast p0, Lmg;

    invoke-interface {p0}, Lmg;->a()Ldg;

    move-result-object p0

    sget-object p1, Lk3;->f:Lk3;

    invoke-interface {p0, p1}, Ldg;->k(Lcg;)Lbg;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p0, Lgg;

    new-instance p1, Luc;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Luu;-><init>(Z)V

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Luu;->C(Luu;)V

    new-instance v3, Ll40;

    check-cast v1, Lwr;

    invoke-direct {v3, p1, v1, v2, v0}, Ll40;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    sget-object v0, Lrs;->c:Lrs;

    sget-object v1, Lpg;->f:Lpg;

    invoke-static {v0, p0, v1, v3}, Lch;->B(Lmg;Ldg;Lpg;Lwr;)Lue0;

    :catch_0
    invoke-virtual {p1}, Luu;->z()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lut;

    if-eqz v0, :cond_0

    :try_start_0
    new-instance v0, Lfa0;

    invoke-direct {v0, p1, v2}, Lfa0;-><init>(Luc;Lqf;)V

    invoke-static {p0, v0}, Llq0;->J(Ldg;Lwr;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Luu;->z()Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Lut;

    if-nez p1, :cond_2

    instance-of p1, p0, Lxc;

    if-nez p1, :cond_1

    invoke-static {p0}, Llq0;->R(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_0

    :cond_1
    check-cast p0, Lxc;

    iget-object p0, p0, Lxc;->a:Ljava/lang/Throwable;

    throw p0

    :cond_2
    const-string p0, "This job has not completed yet"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    :goto_0
    return-object v2

    :pswitch_0
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p0, p0, Lvg;->j:Ljava/lang/Object;

    check-cast p0, Ls30;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p0, Lw60;

    invoke-interface {p0}, Lw60;->c()Lia0;

    move-result-object p0

    check-cast v1, Lir;

    invoke-interface {v1, p0}, Lir;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
