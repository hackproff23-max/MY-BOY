.class public final Lm80;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public d:Ljava/lang/Object;

.field public f:Ljava/lang/Object;

.field public g:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lm80;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ly9;Lt90;Lxd;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lm80;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm80;->d:Ljava/lang/Object;

    iput-object p2, p0, Lm80;->f:Ljava/lang/Object;

    iput-object p3, p0, Lm80;->g:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget v0, p0, Lm80;->c:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lm80;->d:Ljava/lang/Object;

    check-cast v0, Ly9;

    :try_start_0
    iget-object v2, v0, Ly9;->i:Ldg;

    sget-object v3, Lk3;->f:Lk3;

    invoke-interface {v2, v3}, Ldg;->o(Lcg;)Ldg;

    move-result-object v2

    new-instance v3, Lu90;

    iget-object v4, p0, Lm80;->f:Ljava/lang/Object;

    check-cast v4, Lt90;

    iget-object p0, p0, Lm80;->g:Ljava/lang/Object;

    check-cast p0, Lxd;

    invoke-direct {v3, v4, v0, p0, v1}, Lu90;-><init>(Lt90;Ly9;Lxd;Lqf;)V

    invoke-static {v2, v3}, Llq0;->J(Ldg;Lwr;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {v0, p0}, Ly9;->q(Ljava/lang/Throwable;)Z

    :goto_0
    return-void

    :pswitch_0
    :try_start_1
    iget-object v0, p0, Lm80;->d:Ljava/lang/Object;

    check-cast v0, Lto;

    invoke-virtual {v0}, Lto;->call()Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    iget-object v0, p0, Lm80;->f:Ljava/lang/Object;

    check-cast v0, Luo;

    iget-object p0, p0, Lm80;->g:Ljava/lang/Object;

    check-cast p0, Landroid/os/Handler;

    new-instance v2, Lv1;

    const/4 v3, 0x7

    const/4 v4, 0x0

    invoke-direct {v2, v0, v3, v1, v4}, Lv1;-><init>(Ljava/lang/Object;ILjava/lang/Object;Z)V

    invoke-virtual {p0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
