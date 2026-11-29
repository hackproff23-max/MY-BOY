.class public final Lyd;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ltd;


# instance fields
.field public final c:Lm40;

.field public final d:Lm40;

.field public final f:Lk3;

.field public final g:Ljava/lang/ThreadLocal;

.field public volatile i:Z

.field public final j:J


# direct methods
.method public constructor <init>(Lm90;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lk3;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    iput-object v0, p0, Lyd;->f:Lk3;

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object v0, p0, Lyd;->g:Ljava/lang/ThreadLocal;

    sget v0, Ldk;->f:I

    sget-object v0, Lfk;->g:Lfk;

    invoke-virtual {v0, v0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    if-gtz v1, :cond_0

    sget v0, Lek;->a:I

    const-wide v0, 0xdf8475800L

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x1e

    invoke-static {v1, v2, v0}, Lv90;->V(JLfk;)J

    move-result-wide v0

    :goto_0
    iput-wide v0, p0, Lyd;->j:J

    new-instance v0, Lm40;

    new-instance v1, Lad;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lad;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v2, v1}, Lm40;-><init>(ILgr;)V

    iput-object v0, p0, Lyd;->c:Lm40;

    iput-object v0, p0, Lyd;->d:Lm40;

    return-void
.end method

.method public constructor <init>(Lm90;Ljava/lang/String;I)V
    .locals 3

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lk3;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    iput-object v0, p0, Lyd;->f:Lk3;

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object v0, p0, Lyd;->g:Ljava/lang/ThreadLocal;

    sget v0, Ldk;->f:I

    sget-object v0, Lfk;->g:Lfk;

    invoke-virtual {v0, v0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    if-gtz v1, :cond_0

    sget v0, Lek;->a:I

    const-wide v0, 0xdf8475800L

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x1e

    invoke-static {v1, v2, v0}, Lv90;->V(JLfk;)J

    move-result-wide v0

    :goto_0
    iput-wide v0, p0, Lyd;->j:J

    if-lez p3, :cond_1

    new-instance v0, Lm40;

    new-instance v1, Lud;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, v2}, Lud;-><init>(Lm90;Ljava/lang/String;I)V

    invoke-direct {v0, p3, v1}, Lm40;-><init>(ILgr;)V

    iput-object v0, p0, Lyd;->c:Lm40;

    new-instance p3, Lm40;

    new-instance v0, Lud;

    const/4 v1, 0x1

    invoke-direct {v0, p1, p2, v1}, Lud;-><init>(Lm90;Ljava/lang/String;I)V

    invoke-direct {p3, v1, v0}, Lm40;-><init>(ILgr;)V

    iput-object p3, p0, Lyd;->d:Lm40;

    return-void

    :cond_1
    const-string p0, "Maximum number of readers must be greater than 0"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public final close()V
    .locals 1

    iget-boolean v0, p0, Lyd;->i:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lyd;->i:Z

    iget-object v0, p0, Lyd;->c:Lm40;

    invoke-virtual {v0}, Lm40;->c()V

    iget-object p0, p0, Lyd;->d:Lm40;

    invoke-virtual {p0}, Lm40;->c()V

    :cond_0
    return-void
.end method

.method public final i(ZLwr;Lrf;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    instance-of v4, v3, Lwd;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, Lwd;

    iget v5, v4, Lwd;->L:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, Lwd;->L:I

    goto :goto_0

    :cond_0
    new-instance v4, Lwd;

    invoke-direct {v4, v0, v3}, Lwd;-><init>(Lyd;Lrf;)V

    :goto_0
    iget-object v3, v4, Lwd;->J:Ljava/lang/Object;

    sget-object v5, Lng;->c:Lng;

    iget v6, v4, Lwd;->L:I

    const/4 v7, 0x0

    const-string v8, "ROLLBACK TRANSACTION"

    const/4 v9, 0x4

    const/4 v10, 0x3

    const/4 v11, 0x2

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-eqz v6, :cond_5

    if-eq v6, v12, :cond_4

    if-eq v6, v11, :cond_3

    if-eq v6, v10, :cond_2

    if-ne v6, v9, :cond_1

    iget-object v0, v4, Lwd;->j:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lz70;

    iget-object v0, v4, Lwd;->i:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lm40;

    :try_start_0
    invoke-static {v3}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 p3, v8

    goto/16 :goto_8

    :catchall_0
    move-exception v0

    move-object v6, v1

    move-object v4, v8

    move-object v1, v0

    goto/16 :goto_b

    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {v0}, Lbv;->s(Ljava/lang/String;)V

    return-object v13

    :cond_2
    iget-boolean v1, v4, Lwd;->g:Z

    iget-object v2, v4, Lwd;->I:Lk3;

    iget-object v6, v4, Lwd;->q:Lz70;

    iget-object v10, v4, Lwd;->p:Ldg;

    iget-object v11, v4, Lwd;->o:Lz70;

    iget-object v14, v4, Lwd;->j:Ljava/lang/Object;

    check-cast v14, Lm40;

    iget-object v15, v4, Lwd;->i:Ljava/lang/Object;

    check-cast v15, Lwr;

    :try_start_1
    invoke-static {v3}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v7, v6

    move-object/from16 p3, v8

    move-object v6, v11

    goto/16 :goto_5

    :catchall_1
    move-exception v0

    move-object v1, v0

    move-object v4, v8

    move-object v6, v11

    :goto_1
    move-object v2, v14

    goto/16 :goto_b

    :cond_3
    invoke-static {v3}, Lhu;->T(Ljava/lang/Object;)V

    return-object v3

    :cond_4
    invoke-static {v3}, Lhu;->T(Ljava/lang/Object;)V

    return-object v3

    :cond_5
    invoke-static {v3}, Lhu;->T(Ljava/lang/Object;)V

    iget-boolean v3, v0, Lyd;->i:Z

    if-nez v3, :cond_17

    iget-object v3, v0, Lyd;->g:Ljava/lang/ThreadLocal;

    invoke-virtual {v3}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lu40;

    if-nez v3, :cond_7

    iget-object v3, v4, Lrf;->d:Ldg;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v6, v0, Lyd;->f:Lk3;

    invoke-interface {v3, v6}, Ldg;->k(Lcg;)Lbg;

    move-result-object v3

    check-cast v3, Lsd;

    if-eqz v3, :cond_6

    iget-object v3, v3, Lsd;->d:Lu40;

    goto :goto_2

    :cond_6
    move-object v3, v13

    :cond_7
    :goto_2
    if-eqz v3, :cond_d

    if-nez v1, :cond_9

    iget-boolean v1, v3, Lu40;->c:Z

    if-nez v1, :cond_8

    goto :goto_3

    :cond_8
    const-string v0, "Cannot upgrade connection from reader to writer"

    invoke-static {v12, v0}, Lmk0;->U(ILjava/lang/String;)V

    throw v13

    :cond_9
    :goto_3
    iget-object v1, v4, Lrf;->d:Ldg;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v6, v0, Lyd;->f:Lk3;

    invoke-interface {v1, v6}, Ldg;->k(Lcg;)Lbg;

    move-result-object v1

    if-nez v1, :cond_b

    new-instance v1, Lsd;

    iget-object v6, v0, Lyd;->f:Lk3;

    invoke-direct {v1, v6, v3}, Lsd;-><init>(Lcg;Lu40;)V

    iget-object v0, v0, Lyd;->g:Ljava/lang/ThreadLocal;

    new-instance v6, Lqh0;

    invoke-direct {v6, v3, v0}, Lqh0;-><init>(Ljava/lang/Object;Ljava/lang/ThreadLocal;)V

    invoke-static {v1, v6}, Lhu;->w(Ldg;Ldg;)Ldg;

    move-result-object v0

    new-instance v1, Lxd;

    invoke-direct {v1, v2, v3, v13, v7}, Lxd;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    iput v12, v4, Lwd;->L:I

    invoke-static {v0, v1, v4}, Lch;->X(Ldg;Lwr;Lqf;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_a

    goto/16 :goto_7

    :cond_a
    return-object v0

    :cond_b
    iput v11, v4, Lwd;->L:I

    invoke-interface {v2, v3, v4}, Lwr;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_c

    goto/16 :goto_7

    :cond_c
    return-object v0

    :cond_d
    if-eqz v1, :cond_e

    iget-object v3, v0, Lyd;->c:Lm40;

    goto :goto_4

    :cond_e
    iget-object v3, v0, Lyd;->d:Lm40;

    :goto_4
    new-instance v6, Lz70;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    :try_start_2
    iget-object v11, v4, Lrf;->d:Ldg;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v14, v0, Lyd;->f:Lk3;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    move-object/from16 p3, v8

    :try_start_3
    iget-wide v7, v0, Lyd;->j:J

    new-instance v15, Lvd;

    invoke-direct {v15, v0, v1}, Lvd;-><init>(Lyd;Z)V

    iput-object v2, v4, Lwd;->i:Ljava/lang/Object;

    iput-object v3, v4, Lwd;->j:Ljava/lang/Object;

    iput-object v6, v4, Lwd;->o:Lz70;

    iput-object v11, v4, Lwd;->p:Ldg;

    iput-object v6, v4, Lwd;->q:Lz70;

    iput-object v14, v4, Lwd;->I:Lk3;

    iput-boolean v1, v4, Lwd;->g:Z

    iput v10, v4, Lwd;->L:I

    invoke-virtual {v3, v7, v8, v15, v4}, Lm40;->b(JLvd;Lrf;)Ljava/lang/Object;

    move-result-object v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-ne v7, v5, :cond_f

    goto :goto_7

    :cond_f
    move-object v15, v2

    move-object v10, v11

    move-object v2, v14

    move-object v14, v3

    move-object v3, v7

    move-object v7, v6

    :goto_5
    :try_start_4
    check-cast v3, Lbe;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v10, v3, Lbe;->f:Ldg;

    new-instance v8, Ljava/lang/Throwable;

    invoke-direct {v8}, Ljava/lang/Throwable;-><init>()V

    iput-object v8, v3, Lbe;->g:Ljava/lang/Throwable;

    iget-object v8, v0, Lyd;->c:Lm40;

    iget-object v10, v0, Lyd;->d:Lm40;

    if-eq v8, v10, :cond_10

    if-eqz v1, :cond_10

    move v1, v12

    goto :goto_6

    :cond_10
    const/4 v1, 0x0

    :goto_6
    new-instance v8, Lu40;

    invoke-direct {v8, v2, v3, v1}, Lu40;-><init>(Lk3;Lbe;Z)V

    iput-object v8, v7, Lz70;->c:Ljava/lang/Object;

    iget-object v1, v6, Lz70;->c:Ljava/lang/Object;

    if-eqz v1, :cond_14

    check-cast v1, Lu40;

    new-instance v2, Lsd;

    iget-object v3, v0, Lyd;->f:Lk3;

    invoke-direct {v2, v3, v1}, Lsd;-><init>(Lcg;Lu40;)V

    iget-object v0, v0, Lyd;->g:Ljava/lang/ThreadLocal;

    new-instance v3, Lqh0;

    invoke-direct {v3, v1, v0}, Lqh0;-><init>(Ljava/lang/Object;Ljava/lang/ThreadLocal;)V

    invoke-static {v2, v3}, Lhu;->w(Ldg;Ldg;)Ldg;

    move-result-object v0

    new-instance v1, Lxd;

    invoke-direct {v1, v15, v6, v13, v12}, Lxd;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    iput-object v14, v4, Lwd;->i:Ljava/lang/Object;

    iput-object v6, v4, Lwd;->j:Ljava/lang/Object;

    iput-object v13, v4, Lwd;->o:Lz70;

    iput-object v13, v4, Lwd;->p:Ldg;

    iput-object v13, v4, Lwd;->q:Lz70;

    iput-object v13, v4, Lwd;->I:Lk3;

    iput v9, v4, Lwd;->L:I

    invoke-static {v0, v1, v4}, Lch;->X(Ldg;Lwr;Lqf;)Ljava/lang/Object;

    move-result-object v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-ne v3, v5, :cond_11

    :goto_7
    return-object v5

    :cond_11
    move-object v1, v6

    move-object v2, v14

    :goto_8
    iget-object v0, v1, Lz70;->c:Ljava/lang/Object;

    check-cast v0, Lu40;

    if-eqz v0, :cond_13

    iget-boolean v1, v0, Lu40;->e:Z

    if-nez v1, :cond_12

    iput-boolean v12, v0, Lu40;->e:Z

    iget-object v1, v0, Lu40;->b:Lbe;

    iget-object v1, v1, Lbe;->c:Lia0;

    invoke-interface {v1}, Lia0;->j()Z

    move-result v1

    if-eqz v1, :cond_12

    iget-object v1, v0, Lu40;->b:Lbe;

    move-object/from16 v4, p3

    invoke-static {v1, v4}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    :cond_12
    iget-object v0, v0, Lu40;->b:Lbe;

    iput-object v13, v0, Lbe;->f:Ldg;

    iput-object v13, v0, Lbe;->g:Ljava/lang/Throwable;

    invoke-virtual {v2, v0}, Lm40;->e(Lbe;)V

    :cond_13
    return-object v3

    :catchall_2
    move-exception v0

    move-object/from16 v4, p3

    :goto_9
    move-object v1, v0

    goto/16 :goto_1

    :cond_14
    move-object/from16 v4, p3

    :try_start_5
    const-string v0, "Required value was null."

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    move-exception v0

    goto :goto_9

    :catchall_4
    move-exception v0

    move-object/from16 v4, p3

    :goto_a
    move-object v1, v0

    move-object v2, v3

    goto :goto_b

    :catchall_5
    move-exception v0

    move-object v4, v8

    goto :goto_a

    :goto_b
    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    :catchall_6
    move-exception v0

    move-object v3, v0

    :try_start_7
    iget-object v0, v6, Lz70;->c:Ljava/lang/Object;

    check-cast v0, Lu40;

    if-eqz v0, :cond_16

    iget-boolean v5, v0, Lu40;->e:Z

    if-nez v5, :cond_15

    iput-boolean v12, v0, Lu40;->e:Z

    iget-object v5, v0, Lu40;->b:Lbe;

    iget-object v5, v5, Lbe;->c:Lia0;

    invoke-interface {v5}, Lia0;->j()Z

    move-result v5

    if-eqz v5, :cond_15

    iget-object v5, v0, Lu40;->b:Lbe;

    invoke-static {v5, v4}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    :cond_15
    iget-object v0, v0, Lu40;->b:Lbe;

    iput-object v13, v0, Lbe;->f:Ldg;

    iput-object v13, v0, Lbe;->g:Ljava/lang/Throwable;

    invoke-virtual {v2, v0}, Lm40;->e(Lbe;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_c

    :catchall_7
    move-exception v0

    invoke-static {v1, v0}, Llq0;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_16
    :goto_c
    throw v3

    :cond_17
    const/16 v0, 0x15

    const-string v1, "Connection pool is closed"

    invoke-static {v0, v1}, Lmk0;->U(ILjava/lang/String;)V

    throw v13
.end method
