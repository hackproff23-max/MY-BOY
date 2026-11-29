.class public final Lyg;
.super Lng0;
.source "MyBoy"

# interfaces
.implements Lwr;


# instance fields
.field public final synthetic I:Lir;

.field public i:I

.field public final synthetic j:Ldg;

.field public final synthetic o:Lt90;

.field public final synthetic p:Z

.field public final synthetic q:Z


# direct methods
.method public constructor <init>(Ldg;Lt90;ZZLir;Lqf;)V
    .locals 0

    iput-object p1, p0, Lyg;->j:Ldg;

    iput-object p2, p0, Lyg;->o:Lt90;

    iput-boolean p3, p0, Lyg;->p:Z

    iput-boolean p4, p0, Lyg;->q:Z

    iput-object p5, p0, Lyg;->I:Lir;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lng0;-><init>(ILqf;)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lmg;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Lyg;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lyg;

    sget-object p1, Lzk0;->a:Lzk0;

    invoke-virtual {p0, p1}, Lyg;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final m(Lqf;Ljava/lang/Object;)Lqf;
    .locals 7

    new-instance v0, Lyg;

    iget-boolean v4, p0, Lyg;->q:Z

    iget-object v5, p0, Lyg;->I:Lir;

    iget-object v1, p0, Lyg;->j:Ldg;

    iget-object v2, p0, Lyg;->o:Lt90;

    iget-boolean v3, p0, Lyg;->p:Z

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lyg;-><init>(Ldg;Lt90;ZZLir;Lqf;)V

    return-object v0
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget v0, p0, Lyg;->i:I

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

    new-instance v2, Lxg;

    iget-object v4, p0, Lyg;->I:Lir;

    const/4 v3, 0x0

    iget-object v5, p0, Lyg;->o:Lt90;

    iget-boolean v6, p0, Lyg;->p:Z

    iget-boolean v7, p0, Lyg;->q:Z

    invoke-direct/range {v2 .. v7}, Lxg;-><init>(Lqf;Lir;Lt90;ZZ)V

    iput v1, p0, Lyg;->i:I

    iget-object p1, p0, Lyg;->j:Ldg;

    invoke-static {p1, v2, p0}, Lch;->X(Ldg;Lwr;Lqf;)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, Lng;->c:Lng;

    if-ne p0, p1, :cond_2

    return-object p1

    :cond_2
    return-object p0
.end method
