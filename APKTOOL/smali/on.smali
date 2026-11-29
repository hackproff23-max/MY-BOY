.class public final Lon;
.super Lpn;
.source "MyBoy"


# virtual methods
.method public final a(Lm90;)Lpn;
    .locals 4

    invoke-static {}, Lv90;->l()Llw;

    move-result-object v0

    iget-object p0, p0, Lpn;->a:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ltg;

    invoke-virtual {v3, p1}, Ltg;->e(Lm90;)Le10;

    move-result-object v3

    invoke-virtual {v0, v3}, Llw;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lv90;->d(Llw;)Llw;

    move-result-object p0

    new-instance p1, Lon;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p1, p0}, Lpn;-><init>(Ljava/util/List;)V

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    const-string p0, "Edge"

    return-object p0
.end method
