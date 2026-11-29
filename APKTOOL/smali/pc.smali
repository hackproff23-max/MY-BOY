.class public final synthetic Lpc;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lwr;


# instance fields
.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lpc;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget p0, p0, Lpc;->c:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p0, :pswitch_data_0

    check-cast p1, Luh0;

    check-cast p2, Lbg;

    instance-of p0, p2, Lqh0;

    if-eqz p0, :cond_0

    check-cast p2, Lqh0;

    iget-object p0, p1, Luh0;->a:Ldg;

    iget-object p0, p2, Lqh0;->d:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p2, Lqh0;->c:Ljava/lang/Object;

    invoke-virtual {p0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    iget-object p0, p1, Luh0;->b:[Ljava/lang/Object;

    iget v1, p1, Luh0;->d:I

    aput-object v0, p0, v1

    iget-object p0, p1, Luh0;->c:[Lqh0;

    add-int/lit8 v0, v1, 0x1

    iput v0, p1, Luh0;->d:I

    aput-object p2, p0, v1

    :cond_0
    return-object p1

    :pswitch_0
    check-cast p1, Lqh0;

    check-cast p2, Lbg;

    if-eqz p1, :cond_1

    move-object v0, p1

    goto :goto_0

    :cond_1
    instance-of p0, p2, Lqh0;

    if-eqz p0, :cond_2

    move-object v0, p2

    check-cast v0, Lqh0;

    :cond_2
    :goto_0
    return-object v0

    :pswitch_1
    check-cast p2, Lbg;

    instance-of p0, p2, Lqh0;

    if-eqz p0, :cond_6

    instance-of p0, p1, Ljava/lang/Integer;

    if-eqz p0, :cond_3

    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    :cond_3
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_1

    :cond_4
    move p0, v1

    :goto_1
    if-nez p0, :cond_5

    move-object p1, p2

    goto :goto_2

    :cond_5
    add-int/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :cond_6
    :goto_2
    return-object p1

    :pswitch_2
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    check-cast p2, Lbg;

    add-int/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_3
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    check-cast p2, Lbg;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_4
    check-cast p1, Ldg;

    check-cast p2, Lbg;

    invoke-interface {p1, p2}, Ldg;->h(Ldg;)Ldg;

    move-result-object p0

    return-object p0

    :pswitch_5
    check-cast p1, Ldg;

    check-cast p2, Lbg;

    invoke-interface {p1, p2}, Ldg;->h(Ldg;)Ldg;

    move-result-object p0

    return-object p0

    :pswitch_6
    check-cast p1, Ldg;

    check-cast p2, Lbg;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p2}, Lbg;->getKey()Lcg;

    move-result-object p0

    invoke-interface {p1, p0}, Ldg;->o(Lcg;)Ldg;

    move-result-object p0

    sget-object p1, Lol;->c:Lol;

    if-ne p0, p1, :cond_7

    goto :goto_4

    :cond_7
    sget-object v0, Lk3;->f:Lk3;

    invoke-interface {p0, v0}, Ldg;->k(Lcg;)Lbg;

    move-result-object v1

    check-cast v1, Lgg;

    if-nez v1, :cond_8

    new-instance p1, Lqc;

    invoke-direct {p1, p2, p0}, Lqc;-><init>(Lbg;Ldg;)V

    :goto_3
    move-object p2, p1

    goto :goto_4

    :cond_8
    invoke-interface {p0, v0}, Ldg;->o(Lcg;)Ldg;

    move-result-object p0

    if-ne p0, p1, :cond_9

    new-instance p0, Lqc;

    invoke-direct {p0, v1, p2}, Lqc;-><init>(Lbg;Ldg;)V

    move-object p2, p0

    goto :goto_4

    :cond_9
    new-instance p1, Lqc;

    new-instance v0, Lqc;

    invoke-direct {v0, p2, p0}, Lqc;-><init>(Lbg;Ldg;)V

    invoke-direct {p1, v1, v0}, Lqc;-><init>(Lbg;Ldg;)V

    goto :goto_3

    :goto_4
    return-object p2

    :pswitch_7
    check-cast p1, Ljava/lang/String;

    check-cast p2, Lbg;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_a

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_5

    :cond_a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, ", "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_5
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
