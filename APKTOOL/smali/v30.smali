.class public final Lv30;
.super Lng0;
.source "MyBoy"

# interfaces
.implements Lir;


# instance fields
.field public final synthetic i:Lx30;

.field public final synthetic j:Ljava/lang/String;

.field public final synthetic o:Lir;


# direct methods
.method public constructor <init>(Lx30;Ljava/lang/String;Lir;Lqf;)V
    .locals 0

    iput-object p1, p0, Lv30;->i:Lx30;

    iput-object p2, p0, Lv30;->j:Ljava/lang/String;

    iput-object p3, p0, Lv30;->o:Lir;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p4}, Lng0;-><init>(ILqf;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Lqf;

    new-instance v0, Lv30;

    iget-object v1, p0, Lv30;->j:Ljava/lang/String;

    iget-object v2, p0, Lv30;->o:Lir;

    iget-object p0, p0, Lv30;->i:Lx30;

    invoke-direct {v0, p0, v1, v2, p1}, Lv30;-><init>(Lx30;Ljava/lang/String;Lir;Lqf;)V

    sget-object p0, Lzk0;->a:Lzk0;

    invoke-virtual {v0, p0}, Lv30;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, p0, Lv30;->i:Lx30;

    iget-object p1, p1, Lx30;->b:Lia0;

    iget-object v0, p0, Lv30;->j:Ljava/lang/String;

    invoke-interface {p1, v0}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object p1

    iget-object p0, p0, Lv30;->o:Lir;

    :try_start_0
    invoke-interface {p0, p1}, Lir;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {p1, p0}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    throw v0
.end method
