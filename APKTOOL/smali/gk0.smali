.class public final Lgk0;
.super Lng0;
.source "MyBoy"

# interfaces
.implements Lwr;


# instance fields
.field public I:I

.field public J:I

.field public final synthetic K:[Lj20;

.field public final synthetic L:Lhk0;

.field public final synthetic M:Lbj0;

.field public i:[Lj20;

.field public j:Lhk0;

.field public o:Lbj0;

.field public p:I

.field public q:I


# direct methods
.method public constructor <init>([Lj20;Lhk0;Lbj0;Lqf;)V
    .locals 0

    iput-object p1, p0, Lgk0;->K:[Lj20;

    iput-object p2, p0, Lgk0;->L:Lhk0;

    iput-object p3, p0, Lgk0;->M:Lbj0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lng0;-><init>(ILqf;)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ls30;

    check-cast p2, Lqf;

    invoke-virtual {p0, p2, p1}, Lgk0;->m(Lqf;Ljava/lang/Object;)Lqf;

    move-result-object p0

    check-cast p0, Lgk0;

    sget-object p1, Lzk0;->a:Lzk0;

    invoke-virtual {p0, p1}, Lgk0;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final m(Lqf;Ljava/lang/Object;)Lqf;
    .locals 2

    new-instance p2, Lgk0;

    iget-object v0, p0, Lgk0;->L:Lhk0;

    iget-object v1, p0, Lgk0;->M:Lbj0;

    iget-object p0, p0, Lgk0;->K:[Lj20;

    invoke-direct {p2, p0, v0, v1, p1}, Lgk0;-><init>([Lj20;Lhk0;Lbj0;Lqf;)V

    return-object p2
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, Lgk0;->J:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    if-ne v0, v1, :cond_1

    :cond_0
    iget v0, p0, Lgk0;->I:I

    iget v3, p0, Lgk0;->q:I

    iget v4, p0, Lgk0;->p:I

    iget-object v5, p0, Lgk0;->o:Lbj0;

    iget-object v6, p0, Lgk0;->j:Lhk0;

    iget-object v7, p0, Lgk0;->i:[Lj20;

    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_2
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, p0, Lgk0;->K:[Lj20;

    array-length v0, p1

    const/4 v3, 0x0

    iget-object v4, p0, Lgk0;->L:Lhk0;

    iget-object v5, p0, Lgk0;->M:Lbj0;

    move-object v7, p1

    move p1, v3

    move-object v6, v4

    :goto_0
    if-ge v3, v0, :cond_7

    aget-object v4, v7, v3

    add-int/lit8 v8, p1, 0x1

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    if-eqz v4, :cond_6

    sget-object v9, Lng;->c:Lng;

    if-eq v4, v2, :cond_5

    if-ne v4, v1, :cond_4

    iput-object v7, p0, Lgk0;->i:[Lj20;

    iput-object v6, p0, Lgk0;->j:Lhk0;

    iput-object v5, p0, Lgk0;->o:Lbj0;

    iput v8, p0, Lgk0;->p:I

    iput v3, p0, Lgk0;->q:I

    iput v0, p0, Lgk0;->I:I

    iput v1, p0, Lgk0;->J:I

    invoke-virtual {v6, v5, p1, p0}, Lhk0;->d(Lbj0;ILrf;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v9, :cond_3

    goto :goto_2

    :cond_3
    move v4, v8

    :goto_1
    move p1, v4

    goto :goto_3

    :cond_4
    new-instance p0, Lyc;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_5
    iput-object v7, p0, Lgk0;->i:[Lj20;

    iput-object v6, p0, Lgk0;->j:Lhk0;

    iput-object v5, p0, Lgk0;->o:Lbj0;

    iput v8, p0, Lgk0;->p:I

    iput v3, p0, Lgk0;->q:I

    iput v0, p0, Lgk0;->I:I

    iput v2, p0, Lgk0;->J:I

    invoke-virtual {v6, v5, p1, p0}, Lhk0;->c(Lbj0;ILrf;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v9, :cond_3

    :goto_2
    return-object v9

    :cond_6
    move p1, v8

    :goto_3
    add-int/2addr v3, v2

    goto :goto_0

    :cond_7
    sget-object p0, Lzk0;->a:Lzk0;

    return-object p0
.end method
