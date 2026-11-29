.class public final Lz30;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ltd;


# instance fields
.field public final c:Lja0;

.field public final d:Ljava/lang/String;

.field public final f:Lwr;

.field public final g:Lvg0;


# direct methods
.method public constructor <init>(Lja0;Ljava/lang/String;Lwr;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz30;->c:Lja0;

    iput-object p2, p0, Lz30;->d:Ljava/lang/String;

    iput-object p3, p0, Lz30;->f:Lwr;

    new-instance p1, Lad;

    const/4 p2, 0x4

    invoke-direct {p1, p0, p2}, Lad;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lvg0;

    invoke-direct {p2, p1}, Lvg0;-><init>(Lgr;)V

    iput-object p2, p0, Lz30;->g:Lvg0;

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 2

    iget-object p0, p0, Lz30;->g:Lvg0;

    iget-object v0, p0, Lvg0;->d:Ljava/lang/Object;

    sget-object v1, Lk3;->I:Lk3;

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lvg0;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lia0;

    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V

    :cond_0
    return-void
.end method

.method public final i(ZLwr;Lrf;)Ljava/lang/Object;
    .locals 3

    invoke-interface {p3}, Lqf;->d()Ldg;

    move-result-object p1

    sget-object v0, Ly30;->d:Lk3;

    invoke-interface {p1, v0}, Ldg;->k(Lcg;)Lbg;

    move-result-object p1

    check-cast p1, Ly30;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p1, Ly30;->c:Lx30;

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_1

    invoke-interface {p2, p1, p3}, Lwr;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p1, Lx30;

    iget-object v1, p0, Lz30;->g:Lvg0;

    invoke-virtual {v1}, Lvg0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lia0;

    iget-object p0, p0, Lz30;->f:Lwr;

    invoke-direct {p1, p0, v1}, Lx30;-><init>(Lwr;Lia0;)V

    new-instance p0, Ly30;

    invoke-direct {p0, p1}, Ly30;-><init>(Lx30;)V

    new-instance v1, Lxd;

    const/4 v2, 0x3

    invoke-direct {v1, p2, p1, v0, v2}, Lxd;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lqf;I)V

    invoke-static {p0, v1, p3}, Lch;->X(Ldg;Lwr;Lqf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
