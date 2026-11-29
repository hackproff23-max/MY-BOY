.class public abstract Lkp0;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lzp0;

.field public b:[Ldu;

.field public final c:[[Landroid/graphics/Rect;

.field public final d:[[Landroid/graphics/Rect;


# direct methods
.method public constructor <init>()V
    .locals 1

    new-instance v0, Lzp0;

    invoke-direct {v0}, Lzp0;-><init>()V

    invoke-direct {p0, v0}, Lkp0;-><init>(Lzp0;)V

    return-void
.end method

.method public constructor <init>(Lzp0;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    new-array v1, v0, [[Landroid/graphics/Rect;

    iput-object v1, p0, Lkp0;->c:[[Landroid/graphics/Rect;

    new-array v0, v0, [[Landroid/graphics/Rect;

    iput-object v0, p0, Lkp0;->d:[[Landroid/graphics/Rect;

    iput-object p1, p0, Lkp0;->a:Lzp0;

    invoke-virtual {p0, p1}, Lkp0;->c(Lzp0;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget-object v0, p0, Lkp0;->b:[Ldu;

    if-eqz v0, :cond_4

    const/4 v1, 0x0

    aget-object v1, v0, v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    iget-object v3, p0, Lkp0;->a:Lzp0;

    if-nez v0, :cond_0

    const/4 v0, 0x2

    iget-object v4, v3, Lzp0;->a:Lvp0;

    invoke-virtual {v4, v0}, Lvp0;->h(I)Ldu;

    move-result-object v0

    :cond_0
    if-nez v1, :cond_1

    iget-object v1, v3, Lzp0;->a:Lvp0;

    invoke-virtual {v1, v2}, Lvp0;->h(I)Ldu;

    move-result-object v1

    :cond_1
    invoke-static {v1, v0}, Ldu;->a(Ldu;Ldu;)Ldu;

    move-result-object v0

    invoke-virtual {p0, v0}, Lkp0;->h(Ldu;)V

    iget-object v0, p0, Lkp0;->b:[Ldu;

    const/16 v1, 0x10

    invoke-static {v1}, Lwp0;->b(I)I

    move-result v1

    aget-object v0, v0, v1

    if-eqz v0, :cond_2

    invoke-virtual {p0, v0}, Lkp0;->g(Ldu;)V

    :cond_2
    iget-object v0, p0, Lkp0;->b:[Ldu;

    const/16 v1, 0x20

    invoke-static {v1}, Lwp0;->b(I)I

    move-result v1

    aget-object v0, v0, v1

    if-eqz v0, :cond_3

    invoke-virtual {p0, v0}, Lkp0;->e(Ldu;)V

    :cond_3
    iget-object v0, p0, Lkp0;->b:[Ldu;

    const/16 v1, 0x40

    invoke-static {v1}, Lwp0;->b(I)I

    move-result v1

    aget-object v0, v0, v1

    if-eqz v0, :cond_4

    invoke-virtual {p0, v0}, Lkp0;->i(Ldu;)V

    :cond_4
    return-void
.end method

.method public abstract b()Lzp0;
.end method

.method public c(Lzp0;)V
    .locals 4

    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0x200

    if-gt v0, v1, :cond_1

    iget-object v1, p1, Lzp0;->a:Lvp0;

    invoke-virtual {v1, v0}, Lvp0;->e(I)Ljava/util/List;

    move-result-object v1

    invoke-static {v0}, Lwp0;->b(I)I

    move-result v2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Landroid/graphics/Rect;

    invoke-interface {v1, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/graphics/Rect;

    iget-object v3, p0, Lkp0;->c:[[Landroid/graphics/Rect;

    aput-object v1, v3, v2

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    iget-object v1, p1, Lzp0;->a:Lvp0;

    invoke-virtual {v1, v0}, Lvp0;->f(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Landroid/graphics/Rect;

    invoke-interface {v1, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/graphics/Rect;

    iget-object v3, p0, Lkp0;->d:[[Landroid/graphics/Rect;

    aput-object v1, v3, v2

    :cond_0
    shl-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public d(ILdu;)V
    .locals 3

    iget-object v0, p0, Lkp0;->b:[Ldu;

    if-nez v0, :cond_0

    const/16 v0, 0xa

    new-array v0, v0, [Ldu;

    iput-object v0, p0, Lkp0;->b:[Ldu;

    :cond_0
    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0x200

    if-gt v0, v1, :cond_2

    and-int v1, p1, v0

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lkp0;->b:[Ldu;

    invoke-static {v0}, Lwp0;->b(I)I

    move-result v2

    aput-object p2, v1, v2

    :goto_1
    shl-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public e(Ldu;)V
    .locals 0

    return-void
.end method

.method public abstract f(Ldu;)V
.end method

.method public g(Ldu;)V
    .locals 0

    return-void
.end method

.method public abstract h(Ldu;)V
.end method

.method public i(Ldu;)V
    .locals 0

    return-void
.end method
