.class public final Lxg;
.super Lng0;
.source "MyBoy"

# interfaces
.implements Lwr;


# instance fields
.field public i:I

.field public final synthetic j:Lt90;

.field public final synthetic o:Z

.field public final synthetic p:Z

.field public final synthetic q:Lir;


# direct methods
.method public constructor <init>(Lqf;Lir;Lt90;ZZ)V
    .locals 0

    iput-object p3, p0, Lxg;->j:Lt90;

    iput-boolean p4, p0, Lxg;->o:Z

    iput-boolean p5, p0, Lxg;->p:Z

    iput-object p2, p0, Lxg;->q:Lir;

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1}, Lng0;-><init>(ILqf;)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lmg;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Lxg;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lxg;

    sget-object p1, Lzk0;->a:Lzk0;

    invoke-virtual {p0, p1}, Lxg;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final m(Lqf;Ljava/lang/Object;)Lqf;
    .locals 6

    new-instance v0, Lxg;

    iget-boolean v5, p0, Lxg;->p:Z

    iget-object v2, p0, Lxg;->q:Lir;

    iget-object v3, p0, Lxg;->j:Lt90;

    iget-boolean v4, p0, Lxg;->o:Z

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lxg;-><init>(Lqf;Lir;Lt90;ZZ)V

    return-object v0
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget v0, p0, Lxg;->i:I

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

    iget-object p1, p0, Lxg;->j:Lt90;

    invoke-virtual {p1}, Lt90;->g()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lt90;->h()Z

    move-result p1

    if-nez p1, :cond_3

    :cond_2
    iget-boolean p1, p0, Lxg;->o:Z

    if-eqz p1, :cond_3

    move v6, v1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    move v6, p1

    :goto_0
    new-instance v2, Lwg;

    const/4 v3, 0x0

    iget-object v4, p0, Lxg;->q:Lir;

    iget-object v5, p0, Lxg;->j:Lt90;

    iget-boolean v7, p0, Lxg;->p:Z

    invoke-direct/range {v2 .. v7}, Lwg;-><init>(Lqf;Lir;Lt90;ZZ)V

    iput v1, p0, Lxg;->i:I

    invoke-virtual {v5, v7, v2, p0}, Lt90;->j(ZLwr;Lrf;)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, Lng;->c:Lng;

    if-ne p0, p1, :cond_4

    return-object p1

    :cond_4
    return-object p0
.end method
