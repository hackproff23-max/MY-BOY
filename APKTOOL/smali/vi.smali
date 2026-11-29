.class public final Lvi;
.super Lxi;
.source "MyBoy"

# interfaces
.implements Log;
.implements Lqf;


# static fields
.field public static final synthetic p:J


# instance fields
.field private volatile synthetic _reusableCancellableContinuation$volatile:Ljava/lang/Object;

.field public final g:Lgg;

.field public final i:Lrf;

.field public j:Ljava/lang/Object;

.field public final o:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    const-class v1, Lvi;

    const-string v2, "_reusableCancellableContinuation$volatile"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v0

    sput-wide v0, Lvi;->p:J

    return-void
.end method

.method public constructor <init>(Lgg;Lrf;)V
    .locals 1

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lxi;-><init>(I)V

    iput-object p1, p0, Lvi;->g:Lgg;

    iput-object p2, p0, Lvi;->i:Lrf;

    sget-object p1, Lch;->c:Lio;

    iput-object p1, p0, Lvi;->j:Ljava/lang/Object;

    invoke-interface {p2}, Lqf;->d()Ldg;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    sget-object v0, Lv90;->m:Lpc;

    invoke-interface {p1, p2, v0}, Ldg;->f(Ljava/lang/Object;Lwr;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lvi;->o:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final c()Log;
    .locals 0

    iget-object p0, p0, Lvi;->i:Lrf;

    return-object p0
.end method

.method public final d()Ldg;
    .locals 0

    iget-object p0, p0, Lvi;->i:Lrf;

    invoke-interface {p0}, Lqf;->d()Ldg;

    move-result-object p0

    return-object p0
.end method

.method public final e(Ljava/lang/Object;)V
    .locals 8

    invoke-static {p1}, Ly80;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v2, p1

    goto :goto_0

    :cond_0
    new-instance v2, Lxc;

    invoke-direct {v2, v1, v0}, Lxc;-><init>(ZLjava/lang/Throwable;)V

    :goto_0
    iget-object v0, p0, Lvi;->i:Lrf;

    invoke-interface {v0}, Lqf;->d()Ldg;

    move-result-object v3

    iget-object v4, p0, Lvi;->g:Lgg;

    invoke-virtual {v4, v3}, Lgg;->u(Ldg;)Z

    move-result v3

    if-eqz v3, :cond_1

    iput-object v2, p0, Lvi;->j:Ljava/lang/Object;

    iput v1, p0, Lxi;->f:I

    invoke-interface {v0}, Lqf;->d()Ldg;

    move-result-object p1

    invoke-virtual {v4, p1, p0}, Lgg;->t(Ldg;Ljava/lang/Runnable;)V

    return-void

    :cond_1
    invoke-static {}, Lrh0;->a()Llm;

    move-result-object v3

    iget-wide v4, v3, Llm;->f:J

    const-wide v6, 0x100000000L

    cmp-long v4, v4, v6

    if-ltz v4, :cond_3

    iput-object v2, p0, Lvi;->j:Ljava/lang/Object;

    iput v1, p0, Lxi;->f:I

    iget-object p1, v3, Llm;->i:Ls7;

    if-nez p1, :cond_2

    new-instance p1, Ls7;

    invoke-direct {p1}, Ls7;-><init>()V

    iput-object p1, v3, Llm;->i:Ls7;

    :cond_2
    invoke-virtual {p1, p0}, Ls7;->addLast(Ljava/lang/Object;)V

    return-void

    :cond_3
    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Llm;->x(Z)V

    :try_start_0
    invoke-interface {v0}, Lqf;->d()Ldg;

    move-result-object v2

    iget-object v4, p0, Lvi;->o:Ljava/lang/Object;

    invoke-static {v2, v4}, Lv90;->W(Ldg;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v0, p1}, Lrf;->e(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {v2, v4}, Lv90;->Q(Ldg;Ljava/lang/Object;)V

    :cond_4
    invoke-virtual {v3}, Llm;->z()Z

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez p1, :cond_4

    :goto_1
    invoke-virtual {v3, v1}, Llm;->w(Z)V

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_3
    invoke-static {v2, v4}, Lv90;->Q(Ldg;Ljava/lang/Object;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_2
    :try_start_4
    invoke-virtual {p0, p1}, Lxi;->k(Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :goto_3
    return-void

    :catchall_2
    move-exception p0

    invoke-virtual {v3, v1}, Llm;->w(Z)V

    throw p0
.end method

.method public final f()Lqf;
    .locals 0

    return-object p0
.end method

.method public final m()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lvi;->j:Ljava/lang/Object;

    sget-object v1, Lch;->c:Lio;

    iput-object v1, p0, Lvi;->j:Ljava/lang/Object;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DispatchedContinuation["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lvi;->g:Lgg;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lvi;->i:Lrf;

    invoke-static {p0}, Lch;->U(Lqf;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
