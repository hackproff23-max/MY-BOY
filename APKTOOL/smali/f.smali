.class public abstract Lf;
.super Luu;
.source "MyBoy"

# interfaces
.implements Lqf;
.implements Lmg;


# instance fields
.field public final f:Ldg;


# direct methods
.method public constructor <init>(Ldg;Z)V
    .locals 0

    invoke-direct {p0, p2}, Luu;-><init>(Z)V

    sget-object p2, Lk3;->j:Lk3;

    invoke-interface {p1, p2}, Ldg;->k(Lcg;)Lbg;

    move-result-object p2

    check-cast p2, Luu;

    invoke-virtual {p0, p2}, Luu;->C(Luu;)V

    invoke-interface {p1, p0}, Ldg;->h(Ldg;)Ldg;

    move-result-object p1

    iput-object p1, p0, Lf;->f:Ldg;

    return-void
.end method


# virtual methods
.method public final B(Lyc;)V
    .locals 0

    iget-object p0, p0, Lf;->f:Ldg;

    invoke-static {p0, p1}, Lch;->y(Ldg;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final K(Ljava/lang/Object;)V
    .locals 2

    instance-of p0, p1, Lxc;

    if-eqz p0, :cond_0

    check-cast p1, Lxc;

    sget-object p0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v0, Lxc;->b:J

    invoke-virtual {p0, p1, v0, v1}, Lsun/misc/Unsafe;->getIntVolatile(Ljava/lang/Object;J)I

    :cond_0
    return-void
.end method

.method public final S(Lpg;Lf;Lwr;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    sget-object v0, Lzk0;->a:Lzk0;

    if-eqz p1, :cond_3

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    :try_start_0
    iget-object p1, p0, Lf;->f:Ldg;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lv90;->W(Ldg;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-static {v1, p3}, Lmk0;->b(ILjava/lang/Object;)V

    invoke-interface {p3, p2, p0}, Lwr;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {p1, v0}, Lv90;->Q(Ldg;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    sget-object p1, Lng;->c:Lng;

    if-eq p2, p1, :cond_2

    invoke-virtual {p0, p2}, Lf;->e(Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p2

    :try_start_3
    invoke-static {p1, v0}, Lv90;->Q(Ldg;Ljava/lang/Object;)V

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    new-instance p2, Lx80;

    invoke-direct {p2, p1}, Lx80;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0, p2}, Lf;->e(Ljava/lang/Object;)V

    return-void

    :cond_0
    new-instance p0, Lyc;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_1
    check-cast p3, Lrf;

    invoke-virtual {p3, p0, p2}, Lrf;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    invoke-static {p0}, Lv90;->A(Lqf;)Lqf;

    move-result-object p0

    invoke-interface {p0, v0}, Lqf;->e(Ljava/lang/Object;)V

    :cond_2
    return-void

    :cond_3
    :try_start_4
    check-cast p3, Lrf;

    invoke-virtual {p3, p0, p2}, Lrf;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p1

    invoke-static {p1}, Lv90;->A(Lqf;)Lqf;

    move-result-object p1

    invoke-static {p1, v0}, Lch;->N(Lqf;Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return-void

    :catchall_2
    move-exception p1

    new-instance p2, Lx80;

    invoke-direct {p2, p1}, Lx80;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0, p2}, Lf;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public final a()Ldg;
    .locals 0

    iget-object p0, p0, Lf;->f:Ldg;

    return-object p0
.end method

.method public final d()Ldg;
    .locals 0

    iget-object p0, p0, Lf;->f:Ldg;

    return-object p0
.end method

.method public final e(Ljava/lang/Object;)V
    .locals 2

    invoke-static {p1}, Ly80;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Lxc;

    const/4 v1, 0x0

    invoke-direct {p1, v1, v0}, Lxc;-><init>(ZLjava/lang/Throwable;)V

    :goto_0
    invoke-virtual {p0, p1}, Luu;->G(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Llq0;->d:Lio;

    if-ne p1, v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0, p1}, Lf;->g(Ljava/lang/Object;)V

    return-void
.end method

.method public final p()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v0, " was cancelled"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
