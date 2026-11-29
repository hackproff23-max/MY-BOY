.class public final Lto0;
.super Lng0;
.source "MyBoy"

# interfaces
.implements Lwr;


# instance fields
.field public final synthetic I:Landroid/app/Activity;

.field public i:Lxe;

.field public j:Lh9;

.field public o:I

.field public synthetic p:Ljava/lang/Object;

.field public final synthetic q:Lgg0;


# direct methods
.method public constructor <init>(Lgg0;Landroid/app/Activity;Lqf;)V
    .locals 0

    iput-object p1, p0, Lto0;->q:Lgg0;

    iput-object p2, p0, Lto0;->I:Landroid/app/Activity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lng0;-><init>(ILqf;)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Leo;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Lto0;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lto0;

    sget-object p1, Lzk0;->a:Lzk0;

    invoke-virtual {p0, p1}, Lto0;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final m(Lqf;Ljava/lang/Object;)Lqf;
    .locals 2

    new-instance v0, Lto0;

    iget-object v1, p0, Lto0;->q:Lgg0;

    iget-object p0, p0, Lto0;->I:Landroid/app/Activity;

    invoke-direct {v0, v1, p0, p1}, Lto0;-><init>(Lgg0;Landroid/app/Activity;Lqf;)V

    iput-object p2, v0, Lto0;->p:Ljava/lang/Object;

    return-object v0
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    iget-object v0, p0, Lto0;->q:Lgg0;

    iget-object v0, v0, Lgg0;->c:Ljava/lang/Object;

    check-cast v0, Ljo0;

    iget v1, p0, Lto0;->o:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    sget-object v4, Lng;->c:Lng;

    if-eqz v1, :cond_3

    if-eq v1, v3, :cond_2

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lto0;->j:Lh9;

    iget-object v5, p0, Lto0;->i:Lxe;

    iget-object v6, p0, Lto0;->p:Ljava/lang/Object;

    check-cast v6, Leo;

    :try_start_0
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    move-object p1, v6

    move-object v6, v1

    goto :goto_0

    :catchall_0
    move-exception p0

    goto/16 :goto_3

    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_2
    iget-object v1, p0, Lto0;->j:Lh9;

    iget-object v5, p0, Lto0;->i:Lxe;

    iget-object v6, p0, Lto0;->p:Ljava/lang/Object;

    check-cast v6, Leo;

    :try_start_1
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :cond_3
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, p0, Lto0;->p:Ljava/lang/Object;

    check-cast p1, Leo;

    new-instance v1, Lrd;

    const/16 v5, 0xa

    sget-object v6, Lg9;->d:Lg9;

    invoke-direct {v1, v5, v6}, Lrd;-><init>(ILg9;)V

    new-instance v5, Lpp;

    const/4 v6, 0x4

    invoke-direct {v5, v1, v6}, Lpp;-><init>(Ljava/lang/Object;I)V

    new-instance v6, Lo7;

    invoke-direct {v6, v3}, Lo7;-><init>(I)V

    iget-object v7, p0, Lto0;->I:Landroid/app/Activity;

    invoke-interface {v0, v7, v6, v5}, Ljo0;->b(Landroid/app/Activity;Lo7;Lpp;)V

    :try_start_2
    new-instance v6, Lh9;

    invoke-direct {v6, v1}, Lh9;-><init>(Lrd;)V

    :goto_0
    iput-object p1, p0, Lto0;->p:Ljava/lang/Object;

    iput-object v5, p0, Lto0;->i:Lxe;

    iput-object v6, p0, Lto0;->j:Lh9;

    iput v3, p0, Lto0;->o:I

    invoke-virtual {v6, p0}, Lh9;->b(Lto0;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_4

    goto :goto_2

    :cond_4
    move-object v8, v6

    move-object v6, p1

    move-object p1, v1

    move-object v1, v8

    :goto_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, v1, Lh9;->c:Ljava/lang/Object;

    sget-object v7, Lk9;->p:Lio;

    if-eq p1, v7, :cond_7

    iput-object v7, v1, Lh9;->c:Ljava/lang/Object;

    sget-object v7, Lk9;->l:Lio;

    if-eq p1, v7, :cond_5

    check-cast p1, Lgq0;

    iput-object v6, p0, Lto0;->p:Ljava/lang/Object;

    iput-object v5, p0, Lto0;->i:Lxe;

    iput-object v1, p0, Lto0;->j:Lh9;

    iput v2, p0, Lto0;->o:I

    invoke-interface {v6, p1, p0}, Leo;->k(Ljava/lang/Object;Lqf;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_0

    :goto_2
    return-object v4

    :cond_5
    iget-object p0, v1, Lh9;->f:Lrd;

    sget-object p1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v1, Li9;->g:J

    invoke-virtual {p1, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Throwable;

    if-nez p0, :cond_6

    new-instance p0, Ltb;

    const-string p1, "Channel was closed"

    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    :cond_6
    sget p1, Lne0;->a:I

    throw p0

    :cond_7
    const-string p0, "`hasNext()` has not been invoked"

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_8
    invoke-interface {v0, v5}, Ljo0;->a(Lxe;)V

    sget-object p0, Lzk0;->a:Lzk0;

    return-object p0

    :goto_3
    invoke-interface {v0, v5}, Ljo0;->a(Lxe;)V

    throw p0
.end method
