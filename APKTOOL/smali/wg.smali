.class public final Lwg;
.super Lng0;
.source "MyBoy"

# interfaces
.implements Lwr;


# instance fields
.field public final synthetic I:Lt90;

.field public final synthetic J:Lir;

.field public i:Laj0;

.field public j:I

.field public synthetic o:Ljava/lang/Object;

.field public final synthetic p:Z

.field public final synthetic q:Z


# direct methods
.method public constructor <init>(Lqf;Lir;Lt90;ZZ)V
    .locals 0

    iput-boolean p4, p0, Lwg;->p:Z

    iput-boolean p5, p0, Lwg;->q:Z

    iput-object p3, p0, Lwg;->I:Lt90;

    iput-object p2, p0, Lwg;->J:Lir;

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1}, Lng0;-><init>(ILqf;)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lbj0;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Lwg;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lwg;

    sget-object p1, Lzk0;->a:Lzk0;

    invoke-virtual {p0, p1}, Lwg;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final m(Lqf;Ljava/lang/Object;)Lqf;
    .locals 6

    new-instance v0, Lwg;

    iget-object v3, p0, Lwg;->I:Lt90;

    iget-object v2, p0, Lwg;->J:Lir;

    iget-boolean v4, p0, Lwg;->p:Z

    iget-boolean v5, p0, Lwg;->q:Z

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lwg;-><init>(Lqf;Lir;Lt90;ZZ)V

    iput-object p2, v0, Lwg;->o:Ljava/lang/Object;

    return-object v0
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    iget v0, p0, Lwg;->j:I

    iget-object v1, p0, Lwg;->J:Lir;

    iget-object v2, p0, Lwg;->I:Lt90;

    iget-boolean v3, p0, Lwg;->q:Z

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x1

    sget-object v9, Lng;->c:Lng;

    if-eqz v0, :cond_4

    if-eq v0, v8, :cond_3

    if-eq v0, v6, :cond_2

    if-eq v0, v5, :cond_1

    if-ne v0, v4, :cond_0

    iget-object p0, p0, Lwg;->o:Ljava/lang/Object;

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_0
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-object v7

    :cond_1
    iget-object v0, p0, Lwg;->o:Ljava/lang/Object;

    check-cast v0, Lbj0;

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_2
    iget-object v0, p0, Lwg;->i:Laj0;

    iget-object v10, p0, Lwg;->o:Ljava/lang/Object;

    check-cast v10, Lbj0;

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_3

    :cond_3
    iget-object v0, p0, Lwg;->i:Laj0;

    iget-object v10, p0, Lwg;->o:Ljava/lang/Object;

    check-cast v10, Lbj0;

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, p0, Lwg;->o:Ljava/lang/Object;

    check-cast p1, Lbj0;

    iget-boolean v0, p0, Lwg;->p:Z

    if-eqz v0, :cond_f

    if-eqz v3, :cond_5

    sget-object v0, Laj0;->c:Laj0;

    goto :goto_0

    :cond_5
    sget-object v0, Laj0;->d:Laj0;

    :goto_0
    if-nez v3, :cond_9

    iput-object p1, p0, Lwg;->o:Ljava/lang/Object;

    iput-object v0, p0, Lwg;->i:Laj0;

    iput v8, p0, Lwg;->j:I

    invoke-interface {p1, p0}, Lbj0;->d(Lqf;)Ljava/lang/Boolean;

    move-result-object v10

    if-ne v10, v9, :cond_6

    goto :goto_6

    :cond_6
    move-object v11, v10

    move-object v10, p1

    move-object p1, v11

    :goto_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_8

    invoke-virtual {v2}, Lt90;->d()Lju;

    move-result-object p1

    iput-object v10, p0, Lwg;->o:Ljava/lang/Object;

    iput-object v0, p0, Lwg;->i:Laj0;

    iput v6, p0, Lwg;->j:I

    iget-object p1, p1, Lju;->b:Lhk0;

    invoke-virtual {p1, p0}, Lhk0;->e(Lrf;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v9, :cond_7

    goto :goto_2

    :cond_7
    sget-object p1, Lzk0;->a:Lzk0;

    :goto_2
    if-ne p1, v9, :cond_8

    goto :goto_6

    :cond_8
    :goto_3
    move-object p1, v0

    move-object v0, v10

    goto :goto_4

    :cond_9
    move-object v11, v0

    move-object v0, p1

    move-object p1, v11

    :goto_4
    new-instance v10, Lvg;

    invoke-direct {v10, v7, v1}, Lvg;-><init>(Lqf;Lir;)V

    iput-object v0, p0, Lwg;->o:Ljava/lang/Object;

    iput-object v7, p0, Lwg;->i:Laj0;

    iput v5, p0, Lwg;->j:I

    invoke-interface {v0, p1, v10, p0}, Lbj0;->a(Laj0;Lwr;Lng0;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v9, :cond_a

    goto :goto_6

    :cond_a
    :goto_5
    if-nez v3, :cond_e

    iput-object p1, p0, Lwg;->o:Ljava/lang/Object;

    iput v4, p0, Lwg;->j:I

    invoke-interface {v0, p0}, Lbj0;->d(Lqf;)Ljava/lang/Boolean;

    move-result-object p0

    if-ne p0, v9, :cond_b

    :goto_6
    return-object v9

    :cond_b
    move-object v11, p1

    move-object p1, p0

    move-object p0, v11

    :goto_7
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_d

    invoke-virtual {v2}, Lt90;->d()Lju;

    move-result-object p1

    iget-object v0, p1, Lju;->b:Lhk0;

    iget-object v1, p1, Lju;->e:Lwq;

    iget-object p1, p1, Lju;->f:Lwq;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, Lhk0;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_d

    iget-object v1, v0, Lhk0;->a:Lcom/fastemulator/gba/db/RomDatabase_Impl;

    iget-object v1, v1, Lt90;->a:Lnf;

    if-eqz v1, :cond_c

    new-instance v2, Lig;

    sget-object v3, Lig;->d:Lk3;

    invoke-direct {v2, v3}, Lg;-><init>(Lcg;)V

    new-instance v3, Lxd;

    const/4 v4, 0x5

    invoke-direct {v3, v0, p1, v7, v4}, Lxd;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    invoke-static {v1, v2, v3, v6}, Lch;->C(Lmg;Lig;Lwr;I)Lue0;

    return-object p0

    :cond_c
    const-string p0, "coroutineScope"

    invoke-static {p0}, Lhu;->U(Ljava/lang/String;)V

    throw v7

    :cond_d
    return-object p0

    :cond_e
    return-object p1

    :cond_f
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lw60;

    invoke-interface {p1}, Lw60;->c()Lia0;

    move-result-object p0

    invoke-interface {v1, p0}, Lir;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
