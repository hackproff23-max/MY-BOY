.class public final Lz80;
.super Lqu;
.source "MyBoy"


# instance fields
.field public final i:Lru;


# direct methods
.method public constructor <init>(Lru;)V
    .locals 0

    invoke-direct {p0}, Lux;-><init>()V

    iput-object p1, p0, Lz80;->i:Lru;

    return-void
.end method


# virtual methods
.method public final l()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final m(Ljava/lang/Throwable;)V
    .locals 1

    invoke-virtual {p0}, Lqu;->k()Luu;

    move-result-object p1

    invoke-virtual {p1}, Luu;->z()Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Lxc;

    iget-object p0, p0, Lz80;->i:Lru;

    if-eqz v0, :cond_0

    check-cast p1, Lxc;

    iget-object p1, p1, Lxc;->a:Ljava/lang/Throwable;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lx80;

    invoke-direct {v0, p1}, Lx80;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0, v0}, Ly9;->e(Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {p1}, Llq0;->R(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ly9;->e(Ljava/lang/Object;)V

    return-void
.end method
