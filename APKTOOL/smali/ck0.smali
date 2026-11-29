.class public final Lck0;
.super Lng0;
.source "MyBoy"

# interfaces
.implements Lwr;


# instance fields
.field public final synthetic i:I

.field public j:I

.field public synthetic o:Ljava/lang/Object;

.field public final synthetic p:Lhk0;


# direct methods
.method public synthetic constructor <init>(Lhk0;Lqf;I)V
    .locals 0

    iput p3, p0, Lck0;->i:I

    iput-object p1, p0, Lck0;->p:Lhk0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lng0;-><init>(ILqf;)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lck0;->i:I

    sget-object v1, Lzk0;->a:Lzk0;

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lbj0;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Lck0;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lck0;

    invoke-virtual {p0, v1}, Lck0;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast p1, Ls30;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Lck0;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lck0;

    invoke-virtual {p0, v1}, Lck0;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final m(Lqf;Ljava/lang/Object;)Lqf;
    .locals 2

    iget v0, p0, Lck0;->i:I

    iget-object p0, p0, Lck0;->p:Lhk0;

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lck0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lck0;-><init>(Lhk0;Lqf;I)V

    iput-object p2, v0, Lck0;->o:Ljava/lang/Object;

    return-object v0

    :pswitch_0
    new-instance v0, Lck0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lck0;-><init>(Lhk0;Lqf;I)V

    iput-object p2, v0, Lck0;->o:Ljava/lang/Object;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, Lck0;->i:I

    iget-object v1, p0, Lck0;->p:Lhk0;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    sget-object v3, Lng;->c:Lng;

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch v0, :pswitch_data_0

    iget v0, p0, Lck0;->j:I

    const/4 v6, 0x2

    if-eqz v0, :cond_2

    if-eq v0, v4, :cond_1

    if-ne v0, v6, :cond_0

    :try_start_0
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_0
    invoke-static {v2}, Lbv;->s(Ljava/lang/String;)V

    move-object v3, v5

    goto :goto_3

    :cond_1
    iget-object v0, p0, Lck0;->o:Ljava/lang/Object;

    check-cast v0, Lbj0;

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, p0, Lck0;->o:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Lbj0;

    iput-object v0, p0, Lck0;->o:Ljava/lang/Object;

    iput v4, p0, Lck0;->j:I

    invoke-interface {v0, p0}, Lbj0;->d(Lqf;)Ljava/lang/Boolean;

    move-result-object p1

    if-ne p1, v3, :cond_3

    goto :goto_3

    :cond_3
    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    :try_start_1
    sget-object p1, Laj0;->d:Laj0;

    new-instance v2, Lck0;

    const/4 v4, 0x0

    invoke-direct {v2, v1, v5, v4}, Lck0;-><init>(Lhk0;Lqf;I)V

    iput-object v5, p0, Lck0;->o:Ljava/lang/Object;

    iput v6, p0, Lck0;->j:I

    invoke-interface {v0, p1, v2, p0}, Lbj0;->a(Laj0;Lwr;Lng0;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_5

    goto :goto_3

    :cond_5
    :goto_1
    move-object v3, p1

    check-cast v3, Ljava/util/Set;
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    :goto_2
    sget-object v3, Lsl;->c:Lsl;

    :goto_3
    return-object v3

    :pswitch_0
    iget v0, p0, Lck0;->j:I

    if-eqz v0, :cond_7

    if-ne v0, v4, :cond_6

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_4

    :cond_6
    invoke-static {v2}, Lbv;->s(Ljava/lang/String;)V

    move-object p1, v5

    goto :goto_4

    :cond_7
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, p0, Lck0;->o:Ljava/lang/Object;

    check-cast p1, Ls30;

    iput v4, p0, Lck0;->j:I

    invoke-virtual {v1, p1, p0}, Lhk0;->a(Ln40;Lrf;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_8

    move-object p1, v3

    :cond_8
    :goto_4
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
