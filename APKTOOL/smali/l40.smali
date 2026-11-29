.class public final Ll40;
.super Lng0;
.source "MyBoy"

# interfaces
.implements Lwr;


# instance fields
.field public final synthetic i:I

.field public j:I

.field public o:Ljava/lang/Object;

.field public synthetic p:Ljava/lang/Object;

.field public final synthetic q:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lhk0;Lqf;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Ll40;->i:I

    iput-object p1, p0, Ll40;->q:Ljava/lang/Object;

    invoke-direct {p0, v0, p2}, Lng0;-><init>(ILqf;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V
    .locals 0

    iput p4, p0, Ll40;->i:I

    iput-object p1, p0, Ll40;->p:Ljava/lang/Object;

    iput-object p2, p0, Ll40;->q:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lng0;-><init>(ILqf;)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Ll40;->i:I

    sget-object v1, Lzk0;->a:Lzk0;

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lbj0;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Ll40;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Ll40;

    invoke-virtual {p0, v1}, Ll40;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast p1, Lmg;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Ll40;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Ll40;

    invoke-virtual {p0, v1}, Ll40;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p1, Lmg;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Ll40;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Ll40;

    invoke-virtual {p0, v1}, Ll40;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final m(Lqf;Ljava/lang/Object;)Lqf;
    .locals 3

    iget v0, p0, Ll40;->i:I

    iget-object v1, p0, Ll40;->q:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    new-instance p0, Ll40;

    check-cast v1, Lhk0;

    invoke-direct {p0, v1, p1}, Ll40;-><init>(Lhk0;Lqf;)V

    iput-object p2, p0, Ll40;->p:Ljava/lang/Object;

    return-object p0

    :pswitch_0
    new-instance v0, Ll40;

    iget-object p0, p0, Ll40;->p:Ljava/lang/Object;

    check-cast p0, Luc;

    check-cast v1, Lwr;

    const/4 v2, 0x1

    invoke-direct {v0, p0, v1, p1, v2}, Ll40;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    iput-object p2, v0, Ll40;->o:Ljava/lang/Object;

    return-object v0

    :pswitch_1
    new-instance p2, Ll40;

    iget-object p0, p0, Ll40;->p:Ljava/lang/Object;

    check-cast p0, Lz70;

    check-cast v1, Lm40;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v1, p1, v0}, Ll40;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    return-object p2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    iget v1, v0, Ll40;->i:I

    const/4 v2, 0x0

    const-string v3, "call to \'resume\' before \'invoke\' with coroutine"

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch v1, :pswitch_data_0

    sget-object v1, Lzk0;->a:Lzk0;

    sget-object v6, Lng;->c:Lng;

    iget v7, v0, Ll40;->j:I

    const/4 v8, 0x2

    if-eqz v7, :cond_2

    if-eq v7, v4, :cond_1

    if-ne v7, v8, :cond_0

    iget-object v2, v0, Ll40;->o:Ljava/lang/Object;

    check-cast v2, Ljava/util/concurrent/locks/ReentrantLock;

    iget-object v0, v0, Ll40;->p:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lk20;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_8

    :catchall_0
    move-exception v0

    goto/16 :goto_9

    :cond_0
    invoke-static {v3}, Lbv;->s(Ljava/lang/String;)V

    goto/16 :goto_b

    :cond_1
    iget-object v3, v0, Ll40;->p:Ljava/lang/Object;

    check-cast v3, Lbj0;

    invoke-static/range {p1 .. p1}, Lhu;->T(Ljava/lang/Object;)V

    move-object/from16 v7, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object v3, v0, Ll40;->p:Ljava/lang/Object;

    check-cast v3, Lbj0;

    iput-object v3, v0, Ll40;->p:Ljava/lang/Object;

    iput v4, v0, Ll40;->j:I

    invoke-interface {v3, v0}, Lbj0;->d(Lqf;)Ljava/lang/Boolean;

    move-result-object v7

    if-ne v7, v6, :cond_3

    goto/16 :goto_7

    :cond_3
    :goto_0
    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_4

    :goto_1
    move-object v5, v1

    goto/16 :goto_b

    :cond_4
    iget-object v7, v0, Ll40;->q:Ljava/lang/Object;

    check-cast v7, Lhk0;

    iget-object v9, v7, Lhk0;->g:Lk20;

    iget-object v10, v9, Lk20;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v10}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_1
    iget-object v11, v9, Lk20;->a:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v11}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    iget-boolean v12, v9, Lk20;->d:Z

    if-nez v12, :cond_6

    :cond_5
    move-object v13, v5

    goto :goto_6

    :cond_6
    iput-boolean v2, v9, Lk20;->d:Z

    iget-object v12, v9, Lk20;->b:[J

    array-length v12, v12

    new-array v13, v12, [Lj20;

    move v14, v2

    move v15, v14

    :goto_2
    if-ge v14, v12, :cond_a

    iget-object v2, v9, Lk20;->b:[J

    aget-wide v16, v2, v14

    const-wide/16 v18, 0x0

    cmp-long v2, v16, v18

    if-lez v2, :cond_7

    move v2, v4

    goto :goto_3

    :cond_7
    const/4 v2, 0x0

    :goto_3
    iget-object v4, v9, Lk20;->c:[Z

    aget-boolean v8, v4, v14

    if-eq v2, v8, :cond_9

    aput-boolean v2, v4, v14

    if-eqz v2, :cond_8

    sget-object v2, Lj20;->d:Lj20;

    :goto_4
    const/4 v15, 0x1

    goto :goto_5

    :catchall_1
    move-exception v0

    goto :goto_c

    :cond_8
    sget-object v2, Lj20;->f:Lj20;

    goto :goto_4

    :cond_9
    sget-object v2, Lj20;->c:Lj20;

    :goto_5
    aput-object v2, v13, v14
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    add-int/lit8 v14, v14, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/4 v8, 0x2

    goto :goto_2

    :cond_a
    if-eqz v15, :cond_5

    :goto_6
    :try_start_3
    invoke-virtual {v11}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz v13, :cond_d

    :try_start_4
    array-length v2, v13

    if-nez v2, :cond_b

    goto :goto_a

    :cond_b
    sget-object v2, Laj0;->d:Laj0;

    new-instance v4, Lgk0;

    invoke-direct {v4, v13, v7, v3, v5}, Lgk0;-><init>([Lj20;Lhk0;Lbj0;Lqf;)V

    iput-object v9, v0, Ll40;->p:Ljava/lang/Object;

    iput-object v10, v0, Ll40;->o:Ljava/lang/Object;

    const/4 v5, 0x2

    iput v5, v0, Ll40;->j:I

    invoke-interface {v3, v2, v4, v0}, Lbj0;->a(Laj0;Lwr;Lng0;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-ne v0, v6, :cond_c

    :goto_7
    move-object v5, v6

    goto :goto_b

    :cond_c
    move-object v3, v9

    move-object v2, v10

    :goto_8
    move-object v10, v2

    move-object v9, v3

    goto :goto_a

    :catchall_2
    move-exception v0

    move-object v3, v9

    move-object v2, v10

    :goto_9
    :try_start_5
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    move-exception v0

    move-object v10, v2

    goto :goto_d

    :cond_d
    :goto_a
    :try_start_6
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    invoke-virtual {v10}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto/16 :goto_1

    :goto_b
    return-object v5

    :catchall_4
    move-exception v0

    goto :goto_d

    :goto_c
    :try_start_7
    invoke-virtual {v11}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :goto_d
    invoke-virtual {v10}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :pswitch_0
    sget-object v1, Llq0;->e:Lio;

    sget-object v2, Llq0;->d:Lio;

    sget-object v4, Llq0;->c:Lio;

    sget-object v6, Lng;->c:Lng;

    iget v7, v0, Ll40;->j:I

    if-eqz v7, :cond_f

    const/4 v8, 0x1

    if-ne v7, v8, :cond_e

    iget-object v0, v0, Ll40;->o:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Luc;

    :try_start_8
    invoke-static/range {p1 .. p1}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    move-object/from16 v0, p1

    goto :goto_e

    :catchall_5
    move-exception v0

    goto :goto_f

    :cond_e
    invoke-static {v3}, Lbv;->s(Ljava/lang/String;)V

    goto :goto_12

    :cond_f
    invoke-static/range {p1 .. p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object v3, v0, Ll40;->o:Ljava/lang/Object;

    check-cast v3, Lmg;

    iget-object v5, v0, Ll40;->p:Ljava/lang/Object;

    check-cast v5, Luc;

    iget-object v7, v0, Ll40;->q:Ljava/lang/Object;

    check-cast v7, Lwr;

    :try_start_9
    iput-object v5, v0, Ll40;->o:Ljava/lang/Object;

    const/4 v8, 0x1

    iput v8, v0, Ll40;->j:I

    invoke-interface {v7, v3, v0}, Lwr;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    if-ne v0, v6, :cond_10

    move-object v5, v6

    goto :goto_12

    :cond_10
    move-object v3, v5

    :goto_e
    move-object v6, v3

    goto :goto_10

    :catchall_6
    move-exception v0

    move-object v3, v5

    :goto_f
    new-instance v5, Lx80;

    invoke-direct {v5, v0}, Lx80;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v5

    goto :goto_e

    :goto_10
    invoke-static {v0}, Ly80;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v3

    if-nez v3, :cond_14

    :cond_11
    invoke-virtual {v6}, Luu;->z()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v6, v3, v0}, Luu;->Q(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v4, :cond_12

    goto :goto_11

    :cond_12
    if-ne v3, v2, :cond_13

    goto :goto_11

    :cond_13
    if-eq v3, v1, :cond_11

    goto :goto_11

    :cond_14
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Lxc;

    const/4 v5, 0x0

    invoke-direct {v7, v5, v3}, Lxc;-><init>(ZLjava/lang/Throwable;)V

    :cond_15
    invoke-virtual {v6}, Luu;->z()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v6, v0, v7}, Luu;->Q(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_16

    goto :goto_11

    :cond_16
    if-ne v0, v2, :cond_17

    goto :goto_11

    :cond_17
    if-eq v0, v1, :cond_15

    :goto_11
    sget-object v5, Lzk0;->a:Lzk0;

    :goto_12
    return-object v5

    :pswitch_1
    sget-object v1, Lng;->c:Lng;

    iget v2, v0, Ll40;->j:I

    if-eqz v2, :cond_19

    const/4 v8, 0x1

    if-ne v2, v8, :cond_18

    iget-object v0, v0, Ll40;->o:Ljava/lang/Object;

    check-cast v0, Lz70;

    invoke-static/range {p1 .. p1}, Lhu;->T(Ljava/lang/Object;)V

    move-object v2, v0

    move-object/from16 v0, p1

    goto :goto_13

    :cond_18
    invoke-static {v3}, Lbv;->s(Ljava/lang/String;)V

    goto :goto_14

    :cond_19
    invoke-static/range {p1 .. p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object v2, v0, Ll40;->p:Ljava/lang/Object;

    check-cast v2, Lz70;

    iget-object v3, v0, Ll40;->q:Ljava/lang/Object;

    check-cast v3, Lm40;

    iput-object v2, v0, Ll40;->o:Ljava/lang/Object;

    const/4 v8, 0x1

    iput v8, v0, Ll40;->j:I

    invoke-virtual {v3, v0}, Lm40;->a(Lrf;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_1a

    move-object v5, v1

    goto :goto_14

    :cond_1a
    :goto_13
    iput-object v0, v2, Lz70;->c:Ljava/lang/Object;

    sget-object v5, Lzk0;->a:Lzk0;

    :goto_14
    return-object v5

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
