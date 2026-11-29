.class public final Lzm0;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lkd0;

.field public final b:Lzx;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lkd0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkd0;-><init>(I)V

    iput-object v0, p0, Lzm0;->a:Lkd0;

    new-instance v0, Lzx;

    invoke-direct {v0}, Lzx;-><init>()V

    iput-object v0, p0, Lzm0;->b:Lzx;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/n;Lg70;)V
    .locals 1

    iget-object p0, p0, Lzm0;->a:Lkd0;

    invoke-virtual {p0, p1}, Lkd0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lxm0;

    if-nez v0, :cond_0

    invoke-static {}, Lxm0;->a()Lxm0;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lkd0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    iput-object p2, v0, Lxm0;->c:Lg70;

    iget p0, v0, Lxm0;->a:I

    or-int/lit8 p0, p0, 0x8

    iput p0, v0, Lxm0;->a:I

    return-void
.end method

.method public final b(Landroidx/recyclerview/widget/n;I)Lg70;
    .locals 4

    iget-object p0, p0, Lzm0;->a:Lkd0;

    invoke-virtual {p0, p1}, Lkd0;->d(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, 0x0

    if-gez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0, p1}, Lkd0;->i(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lxm0;

    if-eqz v1, :cond_4

    iget v2, v1, Lxm0;->a:I

    and-int v3, v2, p2

    if-eqz v3, :cond_4

    not-int v3, p2

    and-int/2addr v2, v3

    iput v2, v1, Lxm0;->a:I

    const/4 v3, 0x4

    if-ne p2, v3, :cond_1

    iget-object p2, v1, Lxm0;->b:Lg70;

    goto :goto_0

    :cond_1
    const/16 v3, 0x8

    if-ne p2, v3, :cond_3

    iget-object p2, v1, Lxm0;->c:Lg70;

    :goto_0
    and-int/lit8 v2, v2, 0xc

    if-nez v2, :cond_2

    invoke-virtual {p0, p1}, Lkd0;->g(I)Ljava/lang/Object;

    const/4 p0, 0x0

    iput p0, v1, Lxm0;->a:I

    iput-object v0, v1, Lxm0;->b:Lg70;

    iput-object v0, v1, Lxm0;->c:Lg70;

    sget-object p0, Lxm0;->d:Lw40;

    invoke-virtual {p0, v1}, Lw40;->a(Ljava/lang/Object;)Z

    :cond_2
    return-object p2

    :cond_3
    const-string p0, "Must provide flag PRE or POST"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    :cond_4
    :goto_1
    return-object v0
.end method

.method public final c(Landroidx/recyclerview/widget/n;)V
    .locals 0

    iget-object p0, p0, Lzm0;->a:Lkd0;

    invoke-virtual {p0, p1}, Lkd0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lxm0;

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget p1, p0, Lxm0;->a:I

    and-int/lit8 p1, p1, -0x2

    iput p1, p0, Lxm0;->a:I

    return-void
.end method

.method public final d(Landroidx/recyclerview/widget/n;)V
    .locals 6

    iget-object v0, p0, Lzm0;->b:Lzx;

    invoke-virtual {v0}, Lzx;->h()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_0
    if-ltz v1, :cond_1

    invoke-virtual {v0, v1}, Lzx;->i(I)Ljava/lang/Object;

    move-result-object v3

    if-ne p1, v3, :cond_0

    iget-object v3, v0, Lzx;->f:[Ljava/lang/Object;

    aget-object v4, v3, v1

    sget-object v5, Lch;->e:Ljava/lang/Object;

    if-eq v4, v5, :cond_1

    aput-object v5, v3, v1

    iput-boolean v2, v0, Lzx;->c:Z

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    :goto_1
    iget-object p0, p0, Lzm0;->a:Lkd0;

    invoke-virtual {p0, p1}, Lkd0;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lxm0;

    if-eqz p0, :cond_2

    const/4 p1, 0x0

    iput p1, p0, Lxm0;->a:I

    const/4 p1, 0x0

    iput-object p1, p0, Lxm0;->b:Lg70;

    iput-object p1, p0, Lxm0;->c:Lg70;

    sget-object p1, Lxm0;->d:Lw40;

    invoke-virtual {p1, p0}, Lw40;->a(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method
