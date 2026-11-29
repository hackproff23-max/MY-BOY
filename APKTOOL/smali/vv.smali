.class public final synthetic Lvv;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lir;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lvv;->c:I

    iput-object p2, p0, Lvv;->d:Ljava/lang/Object;

    iput-object p3, p0, Lvv;->f:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    iget v0, p0, Lvv;->c:I

    sget-object v1, Lzk0;->a:Lzk0;

    const/4 v2, 0x3

    const/4 v3, 0x2

    iget-object v4, p0, Lvv;->f:Ljava/lang/Object;

    iget-object p0, p0, Lvv;->d:Ljava/lang/Object;

    const/4 v5, 0x0

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lm90;

    check-cast v4, Ln90;

    check-cast p1, Lia0;

    iget-object p0, p0, Lm90;->f:Ljava/lang/Object;

    check-cast p0, Lk90;

    invoke-virtual {p0, p1, v4}, Lmk0;->I(Lia0;Ljava/lang/Object;)V

    return-object v5

    :pswitch_0
    check-cast p0, Lxv;

    check-cast v4, Luv;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltv;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lwv;

    :goto_0
    iget-object v6, p1, Lwv;->a:Lov;

    iget-object v7, p0, Lxv;->g:Lov;

    iget-object v8, p0, Lxv;->f:Ljava/util/ArrayList;

    invoke-virtual {v6, v7}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v6

    if-gez v6, :cond_4

    iget-boolean v6, p0, Lxv;->e:Z

    if-nez v6, :cond_4

    iget-object v6, p0, Lxv;->a:Ll90;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v6, v6, Ll90;->a:Ljava/lang/Object;

    check-cast v6, Lh10;

    invoke-virtual {v6, v0}, Lh10;->a(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    iget-object v6, p1, Lwv;->a:Lov;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v6, Lnv;->Companion:Llv;

    iget-object v7, p1, Lwv;->a:Lov;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    const/4 v7, 0x1

    if-eq v6, v7, :cond_2

    if-eq v6, v3, :cond_1

    if-eq v6, v2, :cond_0

    move-object v6, v5

    goto :goto_1

    :cond_0
    sget-object v6, Lnv;->ON_RESUME:Lnv;

    goto :goto_1

    :cond_1
    sget-object v6, Lnv;->ON_START:Lnv;

    goto :goto_1

    :cond_2
    sget-object v6, Lnv;->ON_CREATE:Lnv;

    :goto_1
    if-eqz v6, :cond_3

    invoke-virtual {p1, v4, v6}, Lwv;->a(Luv;Lnv;)V

    invoke-static {v8}, Llc;->d0(Ljava/util/ArrayList;)V

    goto :goto_0

    :cond_3
    iget-object p0, p1, Lwv;->a:Lov;

    const-string p1, "no event up from "

    invoke-static {p0, p1}, Lbv;->o(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, v5

    :cond_4
    return-object v1

    :pswitch_1
    check-cast p0, Lxv;

    check-cast v4, Luv;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltv;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lwv;

    :goto_2
    iget-object v6, p1, Lwv;->a:Lov;

    iget-object v7, p0, Lxv;->g:Lov;

    iget-object v8, p0, Lxv;->f:Ljava/util/ArrayList;

    invoke-virtual {v6, v7}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v6

    if-lez v6, :cond_9

    iget-boolean v6, p0, Lxv;->e:Z

    if-nez v6, :cond_9

    iget-object v6, p0, Lxv;->a:Ll90;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v6, v6, Ll90;->a:Ljava/lang/Object;

    check-cast v6, Lh10;

    invoke-virtual {v6, v0}, Lh10;->a(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    sget-object v6, Lnv;->Companion:Llv;

    iget-object v7, p1, Lwv;->a:Lov;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    if-eq v6, v3, :cond_7

    if-eq v6, v2, :cond_6

    const/4 v7, 0x4

    if-eq v6, v7, :cond_5

    move-object v6, v5

    goto :goto_3

    :cond_5
    sget-object v6, Lnv;->ON_PAUSE:Lnv;

    goto :goto_3

    :cond_6
    sget-object v6, Lnv;->ON_STOP:Lnv;

    goto :goto_3

    :cond_7
    sget-object v6, Lnv;->ON_DESTROY:Lnv;

    :goto_3
    if-eqz v6, :cond_8

    invoke-virtual {v6}, Lnv;->a()Lov;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1, v4, v6}, Lwv;->a(Luv;Lnv;)V

    invoke-static {v8}, Llc;->d0(Ljava/util/ArrayList;)V

    goto :goto_2

    :cond_8
    iget-object p0, p1, Lwv;->a:Lov;

    const-string p1, "no event down from "

    invoke-static {p0, p1}, Lbv;->o(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, v5

    :cond_9
    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
