.class public final Ljw;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/util/ListIterator;


# instance fields
.field public final synthetic c:I

.field public d:I

.field public f:I

.field public g:I

.field public final i:Lo;


# direct methods
.method public constructor <init>(Lkw;I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ljw;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljw;->i:Lo;

    iput p2, p0, Ljw;->d:I

    const/4 p2, -0x1

    iput p2, p0, Ljw;->f:I

    invoke-static {p1}, Lkw;->c(Lkw;)I

    move-result p1

    iput p1, p0, Ljw;->g:I

    return-void
.end method

.method public constructor <init>(Llw;I)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Ljw;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljw;->i:Lo;

    iput p2, p0, Ljw;->d:I

    const/4 p2, -0x1

    iput p2, p0, Ljw;->f:I

    invoke-static {p1}, Llw;->c(Llw;)I

    move-result p1

    iput p1, p0, Ljw;->g:I

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget v0, p0, Ljw;->c:I

    iget-object v1, p0, Ljw;->i:Lo;

    packed-switch v0, :pswitch_data_0

    check-cast v1, Llw;

    invoke-static {v1}, Llw;->c(Llw;)I

    move-result v0

    iget p0, p0, Ljw;->g:I

    if-ne v0, p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lq;->b()V

    :goto_0
    return-void

    :pswitch_0
    check-cast v1, Lkw;

    iget-object v0, v1, Lkw;->i:Llw;

    invoke-static {v0}, Llw;->c(Llw;)I

    move-result v0

    iget p0, p0, Ljw;->g:I

    if-ne v0, p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {}, Lq;->b()V

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final add(Ljava/lang/Object;)V
    .locals 4

    iget v0, p0, Ljw;->c:I

    const/4 v1, -0x1

    iget-object v2, p0, Ljw;->i:Lo;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Ljw;->a()V

    check-cast v2, Llw;

    iget v0, p0, Ljw;->d:I

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Ljw;->d:I

    invoke-virtual {v2, v0, p1}, Llw;->add(ILjava/lang/Object;)V

    iput v1, p0, Ljw;->f:I

    invoke-static {v2}, Llw;->c(Llw;)I

    move-result p1

    iput p1, p0, Ljw;->g:I

    return-void

    :pswitch_0
    invoke-virtual {p0}, Ljw;->a()V

    check-cast v2, Lkw;

    iget v0, p0, Ljw;->d:I

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Ljw;->d:I

    invoke-virtual {v2, v0, p1}, Lkw;->add(ILjava/lang/Object;)V

    iput v1, p0, Ljw;->f:I

    invoke-static {v2}, Lkw;->c(Lkw;)I

    move-result p1

    iput p1, p0, Ljw;->g:I

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final hasNext()Z
    .locals 4

    iget v0, p0, Ljw;->c:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object v3, p0, Ljw;->i:Lo;

    packed-switch v0, :pswitch_data_0

    iget p0, p0, Ljw;->d:I

    check-cast v3, Llw;

    iget v0, v3, Llw;->d:I

    if-ge p0, v0, :cond_0

    move v1, v2

    :cond_0
    return v1

    :pswitch_0
    iget p0, p0, Ljw;->d:I

    check-cast v3, Lkw;

    iget v0, v3, Lkw;->f:I

    if-ge p0, v0, :cond_1

    move v1, v2

    :cond_1
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final hasPrevious()Z
    .locals 1

    iget v0, p0, Ljw;->c:I

    packed-switch v0, :pswitch_data_0

    iget p0, p0, Ljw;->d:I

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0

    :pswitch_0
    iget p0, p0, Ljw;->d:I

    if-lez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final next()Ljava/lang/Object;
    .locals 4

    iget v0, p0, Ljw;->c:I

    const/4 v1, 0x0

    iget-object v2, p0, Ljw;->i:Lo;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Ljw;->a()V

    iget v0, p0, Ljw;->d:I

    check-cast v2, Llw;

    iget v3, v2, Llw;->d:I

    if-ge v0, v3, :cond_0

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ljw;->d:I

    iput v0, p0, Ljw;->f:I

    iget-object p0, v2, Llw;->c:[Ljava/lang/Object;

    aget-object v1, p0, v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lbv;->b()V

    :goto_0
    return-object v1

    :pswitch_0
    invoke-virtual {p0}, Ljw;->a()V

    iget v0, p0, Ljw;->d:I

    check-cast v2, Lkw;

    iget v3, v2, Lkw;->f:I

    if-ge v0, v3, :cond_1

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ljw;->d:I

    iput v0, p0, Ljw;->f:I

    iget-object p0, v2, Lkw;->c:[Ljava/lang/Object;

    iget v1, v2, Lkw;->d:I

    add-int/2addr v1, v0

    aget-object v1, p0, v1

    goto :goto_1

    :cond_1
    invoke-static {}, Lbv;->b()V

    :goto_1
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final nextIndex()I
    .locals 1

    iget v0, p0, Ljw;->c:I

    packed-switch v0, :pswitch_data_0

    iget p0, p0, Ljw;->d:I

    return p0

    :pswitch_0
    iget p0, p0, Ljw;->d:I

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final previous()Ljava/lang/Object;
    .locals 3

    iget v0, p0, Ljw;->c:I

    const/4 v1, 0x0

    iget-object v2, p0, Ljw;->i:Lo;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Ljw;->a()V

    iget v0, p0, Ljw;->d:I

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ljw;->d:I

    iput v0, p0, Ljw;->f:I

    check-cast v2, Llw;

    iget-object p0, v2, Llw;->c:[Ljava/lang/Object;

    aget-object v1, p0, v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lbv;->b()V

    :goto_0
    return-object v1

    :pswitch_0
    invoke-virtual {p0}, Ljw;->a()V

    iget v0, p0, Ljw;->d:I

    if-lez v0, :cond_1

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ljw;->d:I

    iput v0, p0, Ljw;->f:I

    check-cast v2, Lkw;

    iget-object p0, v2, Lkw;->c:[Ljava/lang/Object;

    iget v1, v2, Lkw;->d:I

    add-int/2addr v1, v0

    aget-object v1, p0, v1

    goto :goto_1

    :cond_1
    invoke-static {}, Lbv;->b()V

    :goto_1
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final previousIndex()I
    .locals 1

    iget v0, p0, Ljw;->c:I

    packed-switch v0, :pswitch_data_0

    iget p0, p0, Ljw;->d:I

    :goto_0
    add-int/lit8 p0, p0, -0x1

    return p0

    :pswitch_0
    iget p0, p0, Ljw;->d:I

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final remove()V
    .locals 4

    iget v0, p0, Ljw;->c:I

    const-string v1, "Call next() or previous() before removing element from the iterator."

    const/4 v2, -0x1

    iget-object v3, p0, Ljw;->i:Lo;

    packed-switch v0, :pswitch_data_0

    check-cast v3, Llw;

    invoke-virtual {p0}, Ljw;->a()V

    iget v0, p0, Ljw;->f:I

    if-eq v0, v2, :cond_0

    invoke-virtual {v3, v0}, Llw;->b(I)Ljava/lang/Object;

    iget v0, p0, Ljw;->f:I

    iput v0, p0, Ljw;->d:I

    iput v2, p0, Ljw;->f:I

    invoke-static {v3}, Llw;->c(Llw;)I

    move-result v0

    iput v0, p0, Ljw;->g:I

    goto :goto_0

    :cond_0
    invoke-static {v1}, Lbv;->s(Ljava/lang/String;)V

    :goto_0
    return-void

    :pswitch_0
    check-cast v3, Lkw;

    invoke-virtual {p0}, Ljw;->a()V

    iget v0, p0, Ljw;->f:I

    if-eq v0, v2, :cond_1

    invoke-virtual {v3, v0}, Lkw;->b(I)Ljava/lang/Object;

    iget v0, p0, Ljw;->f:I

    iput v0, p0, Ljw;->d:I

    iput v2, p0, Ljw;->f:I

    invoke-static {v3}, Lkw;->c(Lkw;)I

    move-result v0

    iput v0, p0, Ljw;->g:I

    goto :goto_1

    :cond_1
    invoke-static {v1}, Lbv;->s(Ljava/lang/String;)V

    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final set(Ljava/lang/Object;)V
    .locals 4

    iget v0, p0, Ljw;->c:I

    const-string v1, "Call next() or previous() before replacing element from the iterator."

    iget-object v2, p0, Ljw;->i:Lo;

    const/4 v3, -0x1

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Ljw;->a()V

    iget p0, p0, Ljw;->f:I

    if-eq p0, v3, :cond_0

    check-cast v2, Llw;

    invoke-virtual {v2, p0, p1}, Llw;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-static {v1}, Lbv;->s(Ljava/lang/String;)V

    :goto_0
    return-void

    :pswitch_0
    invoke-virtual {p0}, Ljw;->a()V

    iget p0, p0, Ljw;->f:I

    if-eq p0, v3, :cond_1

    check-cast v2, Lkw;

    invoke-virtual {v2, p0, p1}, Lkw;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    invoke-static {v1}, Lbv;->s(Ljava/lang/String;)V

    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
