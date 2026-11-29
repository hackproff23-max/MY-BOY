.class public final Lfa0;
.super Lng0;
.source "MyBoy"

# interfaces
.implements Lwr;


# instance fields
.field public i:I

.field public final synthetic j:Luc;


# direct methods
.method public constructor <init>(Luc;Lqf;)V
    .locals 0

    iput-object p1, p0, Lfa0;->j:Luc;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lng0;-><init>(ILqf;)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lmg;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Lfa0;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lfa0;

    sget-object p1, Lzk0;->a:Lzk0;

    invoke-virtual {p0, p1}, Lfa0;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final m(Lqf;Ljava/lang/Object;)Lqf;
    .locals 0

    new-instance p2, Lfa0;

    iget-object p0, p0, Lfa0;->j:Luc;

    invoke-direct {p2, p0, p1}, Lfa0;-><init>(Luc;Lqf;)V

    return-object p2
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lfa0;->i:I

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-ne v0, v1, :cond_0

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    return-object p1

    :cond_0
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iput v1, p0, Lfa0;->i:I

    :cond_2
    iget-object p1, p0, Lfa0;->j:Luc;

    invoke-virtual {p1}, Luu;->z()Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Lut;

    if-nez v2, :cond_4

    instance-of p0, v0, Lxc;

    if-nez p0, :cond_3

    invoke-static {v0}, Llq0;->R(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_3
    check-cast v0, Lxc;

    iget-object p0, v0, Lxc;->a:Ljava/lang/Throwable;

    throw p0

    :cond_4
    invoke-virtual {p1, v0}, Luu;->O(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_2

    new-instance v0, Lru;

    invoke-static {p0}, Lv90;->A(Lqf;)Lqf;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lru;-><init>(Lqf;Luu;)V

    invoke-virtual {v0}, Ly9;->v()V

    new-instance p0, Lz80;

    invoke-direct {p0, v0}, Lz80;-><init>(Lru;)V

    invoke-static {p1, v1, p0}, Llq0;->x(Luu;ZLqu;)Lej;

    move-result-object p0

    new-instance p1, Lfj;

    invoke-direct {p1, p0}, Lfj;-><init>(Lej;)V

    invoke-virtual {v0, p1}, Ly9;->x(Lb20;)V

    invoke-virtual {v0}, Ly9;->u()Ljava/lang/Object;

    move-result-object p0

    :goto_0
    sget-object p1, Lng;->c:Lng;

    if-ne p0, p1, :cond_5

    return-object p1

    :cond_5
    return-object p0
.end method
