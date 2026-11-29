.class public abstract Lhy;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public c:I

.field public d:I

.field public f:I

.field public g:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object p0, Lb60;->d:Lb60;

    if-nez p0, :cond_0

    new-instance p0, Lb60;

    const/16 v0, 0xf

    invoke-direct {p0, v0}, Lb60;-><init>(I)V

    sput-object p0, Lb60;->d:Lb60;

    :cond_0
    return-void
.end method


# virtual methods
.method public a(I)I
    .locals 1

    iget v0, p0, Lhy;->f:I

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lhy;->g:Ljava/lang/Object;

    check-cast v0, Ljava/nio/ByteBuffer;

    iget p0, p0, Lhy;->d:I

    add-int/2addr p0, p1

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public b()V
    .locals 1

    iget-object v0, p0, Lhy;->g:Ljava/lang/Object;

    check-cast v0, Liy;

    iget v0, v0, Liy;->p:I

    iget p0, p0, Lhy;->f:I

    if-ne v0, p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lq;->b()V

    return-void
.end method

.method public abstract c(Landroid/view/View;)Ljava/lang/Object;
.end method

.method public abstract d(Landroid/view/View;Ljava/lang/Object;)V
.end method

.method public e()V
    .locals 3

    :goto_0
    iget v0, p0, Lhy;->c:I

    iget-object v1, p0, Lhy;->g:Ljava/lang/Object;

    check-cast v1, Liy;

    iget v2, v1, Liy;->j:I

    if-ge v0, v2, :cond_0

    iget-object v1, v1, Liy;->f:[I

    aget v1, v1, v0

    if-gez v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lhy;->c:I

    goto :goto_0

    :cond_0
    return-void
.end method

.method public f(Landroid/view/View;Ljava/lang/Object;)V
    .locals 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    iget v1, p0, Lhy;->d:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0, p1, p2}, Lhy;->d(Landroid/view/View;Ljava/lang/Object;)V

    return-void

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    iget v1, p0, Lhy;->d:I

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    invoke-virtual {p0, p1}, Lhy;->c(Landroid/view/View;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget v0, p0, Lhy;->c:I

    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lhy;->g:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Class;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    move-object v0, v2

    :goto_0
    invoke-virtual {p0, v0, p2}, Lhy;->g(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {p1}, Lpm0;->e(Landroid/view/View;)Landroid/view/View$AccessibilityDelegate;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    instance-of v1, v0, Lg0;

    if-eqz v1, :cond_4

    check-cast v0, Lg0;

    iget-object v2, v0, Lg0;->a:Lh0;

    goto :goto_1

    :cond_4
    new-instance v2, Lh0;

    invoke-direct {v2, v0}, Lh0;-><init>(Landroid/view/View$AccessibilityDelegate;)V

    :goto_1
    if-nez v2, :cond_5

    new-instance v2, Lh0;

    invoke-direct {v2}, Lh0;-><init>()V

    :cond_5
    invoke-static {p1, v2}, Lpm0;->o(Landroid/view/View;Lh0;)V

    iget v0, p0, Lhy;->c:I

    invoke-virtual {p1, v0, p2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    iget p0, p0, Lhy;->f:I

    invoke-static {p0, p1}, Lpm0;->j(ILandroid/view/View;)V

    :cond_6
    return-void
.end method

.method public abstract g(Ljava/lang/Object;Ljava/lang/Object;)Z
.end method

.method public hasNext()Z
    .locals 1

    iget v0, p0, Lhy;->c:I

    iget-object p0, p0, Lhy;->g:Ljava/lang/Object;

    check-cast p0, Liy;

    iget p0, p0, Liy;->j:I

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public remove()V
    .locals 3

    iget-object v0, p0, Lhy;->g:Ljava/lang/Object;

    check-cast v0, Liy;

    invoke-virtual {p0}, Lhy;->b()V

    iget v1, p0, Lhy;->d:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    invoke-virtual {v0}, Liy;->c()V

    iget v1, p0, Lhy;->d:I

    invoke-virtual {v0, v1}, Liy;->k(I)V

    iput v2, p0, Lhy;->d:I

    iget v0, v0, Liy;->p:I

    iput v0, p0, Lhy;->f:I

    return-void

    :cond_0
    const-string p0, "Call next() before removing element from the iterator."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void
.end method
