.class public final Lw30;
.super Lng0;
.source "MyBoy"

# interfaces
.implements Lir;


# instance fields
.field public i:I

.field public final synthetic j:Lx30;

.field public final synthetic o:Laj0;

.field public final synthetic p:Lwr;


# direct methods
.method public constructor <init>(Lx30;Laj0;Lwr;Lqf;)V
    .locals 0

    iput-object p1, p0, Lw30;->j:Lx30;

    iput-object p2, p0, Lw30;->o:Laj0;

    iput-object p3, p0, Lw30;->p:Lwr;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p4}, Lng0;-><init>(ILqf;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Lqf;

    new-instance v0, Lw30;

    iget-object v1, p0, Lw30;->o:Laj0;

    iget-object v2, p0, Lw30;->p:Lwr;

    iget-object p0, p0, Lw30;->j:Lx30;

    invoke-direct {v0, p0, v1, v2, p1}, Lw30;-><init>(Lx30;Laj0;Lwr;Lqf;)V

    sget-object p0, Lzk0;->a:Lzk0;

    invoke-virtual {v0, p0}, Lw30;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lw30;->i:I

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-ne v0, v1, :cond_0

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    return-object p1

    :cond_0
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iput v1, p0, Lw30;->i:I

    iget-object p1, p0, Lw30;->j:Lx30;

    iget-object v0, p0, Lw30;->o:Laj0;

    iget-object v1, p0, Lw30;->p:Lwr;

    invoke-virtual {p1, v0, v1, p0}, Lx30;->e(Laj0;Lwr;Lrf;)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, Lng;->c:Lng;

    if-ne p0, p1, :cond_2

    return-object p1

    :cond_2
    return-object p0
.end method
