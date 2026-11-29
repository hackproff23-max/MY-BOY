.class public final Lij;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Leo;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Leo;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Leo;Llo;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lij;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lij;->d:Leo;

    iput-object p2, p0, Lij;->f:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljj;Lz70;Leo;)V
    .locals 0

    const/4 p1, 0x0

    iput p1, p0, Lij;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lij;->f:Ljava/lang/Object;

    iput-object p3, p0, Lij;->d:Leo;

    return-void
.end method


# virtual methods
.method public final k(Ljava/lang/Object;Lqf;)Ljava/lang/Object;
    .locals 11

    iget v0, p0, Lij;->c:I

    sget-object v1, Lzk0;->a:Lzk0;

    iget-object v2, p0, Lij;->f:Ljava/lang/Object;

    iget-object v3, p0, Lij;->d:Leo;

    const-string v4, "call to \'resume\' before \'invoke\' with coroutine"

    sget-object v5, Lng;->c:Lng;

    const/high16 v6, -0x80000000

    const/4 v7, 0x1

    const/4 v8, 0x0

    packed-switch v0, :pswitch_data_0

    instance-of v0, p2, Lko;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lko;

    iget v9, v0, Lko;->i:I

    and-int v10, v9, v6

    if-eqz v10, :cond_0

    sub-int/2addr v9, v6

    iput v9, v0, Lko;->i:I

    goto :goto_0

    :cond_0
    new-instance v0, Lko;

    invoke-direct {v0, p0, p2}, Lko;-><init>(Lij;Lqf;)V

    :goto_0
    iget-object p0, v0, Lko;->g:Ljava/lang/Object;

    iget p2, v0, Lko;->i:I

    if-eqz p2, :cond_2

    if-ne p2, v7, :cond_1

    invoke-static {p0}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    invoke-static {v4}, Lbv;->s(Ljava/lang/String;)V

    move-object v1, v8

    goto :goto_2

    :cond_2
    invoke-static {p0}, Lhu;->T(Ljava/lang/Object;)V

    check-cast p1, Lgq0;

    check-cast v2, Llo;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p1, Lgq0;->a:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Lat;

    instance-of p2, p2, Lat;

    if-eqz p2, :cond_3

    goto :goto_1

    :cond_4
    move-object p1, v8

    :goto_1
    instance-of p0, p1, Lat;

    if-eqz p0, :cond_5

    move-object v8, p1

    check-cast v8, Lat;

    :cond_5
    if-nez v8, :cond_6

    goto :goto_2

    :cond_6
    iput v7, v0, Lko;->i:I

    invoke-interface {v3, v8, v0}, Leo;->k(Ljava/lang/Object;Lqf;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v5, :cond_7

    move-object v1, v5

    :cond_7
    :goto_2
    return-object v1

    :pswitch_0
    check-cast v2, Lz70;

    instance-of v0, p2, Lhj;

    if-eqz v0, :cond_8

    move-object v0, p2

    check-cast v0, Lhj;

    iget v9, v0, Lhj;->j:I

    and-int v10, v9, v6

    if-eqz v10, :cond_8

    sub-int/2addr v9, v6

    iput v9, v0, Lhj;->j:I

    goto :goto_3

    :cond_8
    new-instance v0, Lhj;

    invoke-direct {v0, p0, p2}, Lhj;-><init>(Lij;Lqf;)V

    :goto_3
    iget-object p0, v0, Lhj;->g:Ljava/lang/Object;

    iget p2, v0, Lhj;->j:I

    if-eqz p2, :cond_a

    if-ne p2, v7, :cond_9

    invoke-static {p0}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_4

    :cond_9
    invoke-static {v4}, Lbv;->s(Ljava/lang/String;)V

    move-object v1, v8

    goto :goto_4

    :cond_a
    invoke-static {p0}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p0, v2, Lz70;->c:Ljava/lang/Object;

    sget-object p2, Lmk0;->i:Lio;

    if-eq p0, p2, :cond_b

    invoke-static {p0, p1}, Lhu;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    :cond_b
    iput-object p1, v2, Lz70;->c:Ljava/lang/Object;

    iput v7, v0, Lhj;->j:I

    invoke-interface {v3, p1, v0}, Leo;->k(Ljava/lang/Object;Lqf;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v5, :cond_c

    move-object v1, v5

    :cond_c
    :goto_4
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
