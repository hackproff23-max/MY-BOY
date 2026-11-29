.class public final Lru;
.super Ly9;
.source "MyBoy"


# instance fields
.field public final q:Luu;


# direct methods
.method public constructor <init>(Lqf;Luu;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Ly9;-><init>(ILqf;)V

    iput-object p2, p0, Lru;->q:Luu;

    return-void
.end method


# virtual methods
.method public final A()Ljava/lang/String;
    .locals 0

    const-string p0, "AwaitContinuation"

    return-object p0
.end method

.method public final t(Luu;)Ljava/lang/Throwable;
    .locals 1

    iget-object p0, p0, Lru;->q:Luu;

    invoke-virtual {p0}, Luu;->z()Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ltu;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Ltu;

    invoke-virtual {v0}, Ltu;->b()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    instance-of v0, p0, Lxc;

    if-eqz v0, :cond_1

    check-cast p0, Lxc;

    iget-object p0, p0, Lxc;->a:Ljava/lang/Throwable;

    return-object p0

    :cond_1
    invoke-virtual {p1}, Luu;->u()Ljava/util/concurrent/CancellationException;

    move-result-object p0

    return-object p0
.end method
