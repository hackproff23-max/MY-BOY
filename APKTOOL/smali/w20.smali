.class public final synthetic Lw20;
.super Lfs;
.source "MyBoy"

# interfaces
.implements Lgr;


# instance fields
.field public final synthetic q:I


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    iput p7, p0, Lw20;->q:I

    invoke-direct/range {p0 .. p6}, Lfs;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 5

    iget v0, p0, Lw20;->q:I

    sget-object v1, Lzk0;->a:Lzk0;

    iget-object p0, p0, Lp9;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lt90;

    iget-object v0, p0, Lt90;->a:Lnf;

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    iget-object v3, v0, Lnf;->c:Ldg;

    sget-object v4, Lk3;->j:Lk3;

    invoke-interface {v3, v4}, Ldg;->k(Lcg;)Lbg;

    move-result-object v3

    check-cast v3, Luu;

    if-eqz v3, :cond_1

    new-instance v0, Lou;

    invoke-virtual {v3}, Luu;->p()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4, v2, v3}, Lou;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Luu;)V

    invoke-virtual {v3, v0}, Luu;->m(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lt90;->d()Lju;

    iget-object p0, p0, Lt90;->d:Lii;

    if-eqz p0, :cond_0

    iget-object v0, p0, Lii;->f:Ljava/lang/Object;

    check-cast v0, Ltd;

    invoke-interface {v0}, Ljava/lang/AutoCloseable;->close()V

    iget-object p0, p0, Lii;->g:Ljava/lang/Object;

    check-cast p0, Lhg0;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    goto :goto_0

    :cond_0
    const-string p0, "connectionManager"

    invoke-static {p0}, Lhu;->U(Ljava/lang/String;)V

    throw v2

    :cond_1
    const-string p0, "Scope cannot be cancelled because it does not have a job: "

    invoke-static {v0, p0}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, v2

    :cond_2
    :goto_0
    return-object v1

    :cond_3
    const-string p0, "coroutineScope"

    invoke-static {p0}, Lhu;->U(Ljava/lang/String;)V

    throw v2

    :pswitch_0
    check-cast p0, Lx20;

    invoke-virtual {p0}, Lx20;->d()V

    return-object v1

    :pswitch_1
    check-cast p0, Lx20;

    invoke-virtual {p0}, Lx20;->d()V

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
