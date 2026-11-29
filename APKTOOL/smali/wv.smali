.class public final Lwv;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public a:Lov;

.field public b:Lsv;


# virtual methods
.method public final a(Luv;Lnv;)V
    .locals 3

    invoke-virtual {p2}, Lnv;->a()Lov;

    move-result-object v0

    iget-object v1, p0, Lwv;->a:Lov;

    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2

    if-gez v2, :cond_0

    move-object v1, v0

    :cond_0
    iput-object v1, p0, Lwv;->a:Lov;

    iget-object v1, p0, Lwv;->b:Lsv;

    invoke-interface {v1, p1, p2}, Lsv;->d(Luv;Lnv;)V

    iput-object v0, p0, Lwv;->a:Lov;

    return-void
.end method
