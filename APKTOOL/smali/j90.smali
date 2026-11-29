.class public final synthetic Lj90;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lir;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ll90;

.field public final synthetic f:Ld90;


# direct methods
.method public synthetic constructor <init>(Ll90;Ld90;I)V
    .locals 0

    iput p3, p0, Lj90;->c:I

    iput-object p1, p0, Lj90;->d:Ll90;

    iput-object p2, p0, Lj90;->f:Ld90;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lj90;->c:I

    const/4 v1, 0x0

    iget-object v2, p0, Lj90;->f:Ld90;

    iget-object p0, p0, Lj90;->d:Ll90;

    check-cast p1, Lia0;

    packed-switch v0, :pswitch_data_0

    iget-object p0, p0, Ll90;->c:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    const-string p0, "DELETE FROM `rom_list` WHERE `name` = ?"

    invoke-interface {p1, p0}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object p0

    :try_start_0
    iget-object v0, v2, Ld90;->a:Ljava/lang/String;

    const/4 v2, 0x1

    if-nez v0, :cond_1

    invoke-interface {p0, v2}, Lka0;->a(I)V

    goto :goto_0

    :cond_1
    invoke-interface {p0, v2, v0}, Lka0;->l(ILjava/lang/String;)V

    :goto_0
    invoke-interface {p0}, Lka0;->q()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    invoke-static {p0, v1}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    const-string p0, "SELECT changes()"

    invoke-interface {p1, p0}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object p0

    :try_start_1
    invoke-interface {p0}, Lka0;->q()Z

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Lka0;->getLong(I)J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {p0, v1}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    :goto_1
    return-object v1

    :catchall_0
    move-exception p1

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {p0, p1}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    throw v0

    :catchall_2
    move-exception p1

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    move-exception v0

    invoke-static {p0, p1}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    throw v0

    :pswitch_0
    iget-object p0, p0, Ll90;->b:Ljava/lang/Object;

    check-cast p0, Lk90;

    invoke-virtual {p0, p1, v2}, Lmk0;->I(Lia0;Ljava/lang/Object;)V

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
