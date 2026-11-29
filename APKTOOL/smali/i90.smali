.class public final synthetic Li90;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lir;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;I)V
    .locals 0

    iput p2, p0, Li90;->c:I

    iput-object p1, p0, Li90;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    iget v0, p0, Li90;->c:I

    const-string v1, "uri"

    const-string v2, "name"

    const/4 v3, 0x1

    const/4 v4, 0x0

    iget-object p0, p0, Li90;->d:Ljava/lang/String;

    check-cast p1, Lia0;

    packed-switch v0, :pswitch_data_0

    const-string v0, "SELECT * FROM rom_patch WHERE name = ?"

    invoke-interface {p1, v0}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object p1

    :try_start_0
    invoke-interface {p1, v3, p0}, Lka0;->l(ILjava/lang/String;)V

    invoke-static {p1, v2}, Llq0;->p(Lka0;Ljava/lang/String;)I

    move-result p0

    invoke-static {p1, v1}, Llq0;->p(Lka0;Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1}, Lka0;->q()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1, p0}, Lka0;->isNull(I)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object p0, v4

    goto :goto_0

    :cond_0
    invoke-interface {p1, p0}, Lka0;->c(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-interface {p1, v0}, Lka0;->isNull(I)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v0, v4

    goto :goto_1

    :cond_1
    invoke-interface {p1, v0}, Lka0;->c(I)Ljava/lang/String;

    move-result-object v0

    :goto_1
    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    :goto_2
    new-instance v0, Ln90;

    invoke-direct {v0, p0, v4}, Ln90;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v4, v0

    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_4

    :cond_3
    :goto_3
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    return-object v4

    :goto_4
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    throw p0

    :pswitch_0
    const-string v0, "SELECT * FROM rom_list WHERE name = ?"

    invoke-interface {p1, v0}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object p1

    :try_start_1
    invoke-interface {p1, v3, p0}, Lka0;->l(ILjava/lang/String;)V

    invoke-static {p1, v2}, Llq0;->p(Lka0;Ljava/lang/String;)I

    move-result p0

    invoke-static {p1, v1}, Llq0;->p(Lka0;Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1}, Lka0;->q()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p1, p0}, Lka0;->isNull(I)Z

    move-result v1

    if-eqz v1, :cond_4

    move-object p0, v4

    goto :goto_5

    :cond_4
    invoke-interface {p1, p0}, Lka0;->c(I)Ljava/lang/String;

    move-result-object p0

    :goto_5
    new-instance v1, Ld90;

    invoke-direct {v1, p0}, Ld90;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lka0;->isNull(I)Z

    move-result p0

    if-eqz p0, :cond_5

    move-object p0, v4

    goto :goto_6

    :cond_5
    invoke-interface {p1, v0}, Lka0;->c(I)Ljava/lang/String;

    move-result-object p0

    :goto_6
    if-nez p0, :cond_6

    goto :goto_7

    :cond_6
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    :goto_7
    iput-object v4, v1, Ld90;->b:Landroid/net/Uri;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v4, v1

    goto :goto_8

    :catchall_1
    move-exception p0

    goto :goto_9

    :cond_7
    :goto_8
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    return-object v4

    :goto_9
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
