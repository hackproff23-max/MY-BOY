.class public final synthetic Leg;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lir;


# instance fields
.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Leg;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lt90;)V
    .locals 0

    const/4 p1, 0x2

    iput p1, p0, Leg;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    iget p0, p0, Leg;->c:I

    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_0

    check-cast p1, Lka0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lsc0;

    invoke-direct {p0}, Lsc0;-><init>()V

    :goto_0
    invoke-interface {p1}, Lka0;->q()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lka0;->getLong(I)J

    move-result-wide v0

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lsc0;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lhu;->d(Lsc0;)Lsc0;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast p1, Lka0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Lka0;->q()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p1, Lzg;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lc20;

    invoke-direct {p0}, Lc20;-><init>()V

    throw p0

    :pswitch_2
    check-cast p1, Lia0;

    const-string p0, "SELECT * FROM rom_list"

    invoke-interface {p1, p0}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object p0

    :try_start_0
    const-string p1, "name"

    invoke-static {p0, p1}, Llq0;->p(Lka0;Ljava/lang/String;)I

    move-result p1

    const-string v1, "uri"

    invoke-static {p0, v1}, Llq0;->p(Lka0;Ljava/lang/String;)I

    move-result v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_1
    invoke-interface {p0}, Lka0;->q()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p0, p1}, Lka0;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object v3, v0

    goto :goto_2

    :cond_1
    invoke-interface {p0, p1}, Lka0;->c(I)Ljava/lang/String;

    move-result-object v3

    :goto_2
    new-instance v4, Ld90;

    invoke-direct {v4, v3}, Ld90;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v1}, Lka0;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_2

    move-object v3, v0

    goto :goto_3

    :cond_2
    invoke-interface {p0, v1}, Lka0;->c(I)Ljava/lang/String;

    move-result-object v3

    :goto_3
    if-nez v3, :cond_3

    move-object v3, v0

    goto :goto_4

    :cond_3
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    :goto_4
    iput-object v3, v4, Ld90;->b:Landroid/net/Uri;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_5

    :cond_4
    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V

    return-object v2

    :goto_5
    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V

    throw p1

    :pswitch_3
    check-cast p1, Lbg;

    instance-of p0, p1, Lgg;

    if-eqz p0, :cond_5

    move-object v0, p1

    check-cast v0, Lgg;

    :cond_5
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
