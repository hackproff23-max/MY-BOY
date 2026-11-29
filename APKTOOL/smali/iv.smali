.class public final Liv;
.super Lue0;
.source "MyBoy"


# instance fields
.field public final g:Lqf;


# direct methods
.method public constructor <init>(Ldg;Lwr;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lf;-><init>(Ldg;Z)V

    check-cast p2, Lrf;

    invoke-virtual {p2, p0, p0}, Lrf;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p1

    iput-object p1, p0, Liv;->g:Lqf;

    return-void
.end method


# virtual methods
.method public final L()V
    .locals 2

    iget-object v0, p0, Liv;->g:Lqf;

    :try_start_0
    invoke-static {v0}, Lv90;->A(Lqf;)Lqf;

    move-result-object v0

    sget-object v1, Lzk0;->a:Lzk0;

    invoke-static {v0, v1}, Lch;->N(Lqf;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    new-instance v1, Lx80;

    invoke-direct {v1, v0}, Lx80;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lf;->e(Ljava/lang/Object;)V

    throw v0
.end method
