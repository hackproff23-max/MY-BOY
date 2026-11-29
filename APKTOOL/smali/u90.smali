.class public final Lu90;
.super Lng0;
.source "MyBoy"

# interfaces
.implements Lwr;


# instance fields
.field public i:I

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic o:Lt90;

.field public final synthetic p:Ly9;

.field public final synthetic q:Lxd;


# direct methods
.method public constructor <init>(Lt90;Ly9;Lxd;Lqf;)V
    .locals 0

    iput-object p1, p0, Lu90;->o:Lt90;

    iput-object p2, p0, Lu90;->p:Ly9;

    iput-object p3, p0, Lu90;->q:Lxd;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lng0;-><init>(ILqf;)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lmg;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Lu90;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lu90;

    sget-object p1, Lzk0;->a:Lzk0;

    invoke-virtual {p0, p1}, Lu90;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final m(Lqf;Ljava/lang/Object;)Lqf;
    .locals 3

    new-instance v0, Lu90;

    iget-object v1, p0, Lu90;->p:Ly9;

    iget-object v2, p0, Lu90;->q:Lxd;

    iget-object p0, p0, Lu90;->o:Lt90;

    invoke-direct {v0, p0, v1, v2, p1}, Lu90;-><init>(Lt90;Ly9;Lxd;Lqf;)V

    iput-object p2, v0, Lu90;->j:Ljava/lang/Object;

    return-object v0
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lu90;->i:I

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lu90;->j:Ljava/lang/Object;

    check-cast p0, Lqf;

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, p0, Lu90;->j:Ljava/lang/Object;

    check-cast p1, Lmg;

    invoke-interface {p1}, Lmg;->a()Ldg;

    move-result-object p1

    sget-object v0, Lk3;->f:Lk3;

    invoke-interface {p1, v0}, Ldg;->k(Lcg;)Lbg;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lgg;

    new-instance v0, Lzi0;

    invoke-direct {v0, p1}, Lzi0;-><init>(Lgg;)V

    check-cast p1, Lg;

    invoke-static {p1, v0}, Lhu;->w(Ldg;Ldg;)Ldg;

    move-result-object p1

    iget-object v0, p0, Lu90;->o:Lt90;

    iget-object v0, v0, Lt90;->h:Ljava/lang/ThreadLocal;

    new-instance v2, Lqh0;

    invoke-direct {v2, p1, v0}, Lqh0;-><init>(Ljava/lang/Object;Ljava/lang/ThreadLocal;)V

    invoke-interface {p1, v2}, Ldg;->h(Ldg;)Ldg;

    move-result-object p1

    iget-object v0, p0, Lu90;->p:Ly9;

    iput-object v0, p0, Lu90;->j:Ljava/lang/Object;

    iput v1, p0, Lu90;->i:I

    iget-object v1, p0, Lu90;->q:Lxd;

    invoke-static {p1, v1, p0}, Lch;->X(Ldg;Lwr;Lqf;)Ljava/lang/Object;

    move-result-object p1

    sget-object p0, Lng;->c:Lng;

    if-ne p1, p0, :cond_2

    return-object p0

    :cond_2
    move-object p0, v0

    :goto_0
    invoke-interface {p0, p1}, Lqf;->e(Ljava/lang/Object;)V

    sget-object p0, Lzk0;->a:Lzk0;

    return-object p0
.end method
