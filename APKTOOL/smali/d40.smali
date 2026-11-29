.class public final Ld40;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lf40;


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Ld40;->a:I

    iput-object p2, p0, Ld40;->b:Ljava/lang/Object;

    iput-object p3, p0, Ld40;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Lde0;II)Lf40;
    .locals 5

    iget v0, p0, Ld40;->a:I

    iget-object v1, p0, Ld40;->c:Ljava/lang/Object;

    iget-object v2, p0, Ld40;->b:Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_0

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v0

    if-eq v0, p3, :cond_0

    new-instance v1, Ld40;

    invoke-direct {v1, v4, p1, p2}, Ld40;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, p3, p0, v0, p4}, Le40;->c(Ld40;ILf40;II)Le40;

    move-result-object p0

    goto :goto_0

    :cond_0
    if-ne v2, p1, :cond_1

    new-instance p0, Ld40;

    invoke-direct {p0, v4, p1, p2}, Ld40;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    new-instance p0, Ld40;

    check-cast v1, Lde0;

    const/4 p3, 0x2

    new-array p4, p3, [Ljava/lang/Object;

    aput-object v2, p4, v3

    aput-object p1, p4, v4

    new-array p1, p3, [Ljava/lang/Object;

    aput-object v1, p1, v3

    aput-object p2, p1, v4

    invoke-direct {p0, v3, p4, p1}, Ld40;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-object p0

    :pswitch_0
    check-cast v1, [Ljava/lang/Object;

    check-cast v2, [Ljava/lang/Object;

    aget-object v0, v2, v3

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    if-eq v0, p3, :cond_2

    new-instance v1, Ld40;

    invoke-direct {v1, v4, p1, p2}, Ld40;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, p3, p0, v0, p4}, Le40;->c(Ld40;ILf40;II)Le40;

    move-result-object p0

    goto :goto_3

    :cond_2
    move p0, v3

    :goto_1
    array-length p3, v2

    const/4 p4, -0x1

    if-ge p0, p3, :cond_4

    aget-object p3, v2, p0

    if-ne p3, p1, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_4
    move p0, p4

    :goto_2
    if-eq p0, p4, :cond_5

    array-length p3, v2

    invoke-static {v2, p3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p3

    array-length p4, v2

    invoke-static {v1, p4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p4

    aput-object p1, p3, p0

    aput-object p2, p4, p0

    new-instance p0, Ld40;

    invoke-direct {p0, v3, p3, p4}, Ld40;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    :cond_5
    array-length p0, v2

    add-int/2addr p0, v4

    invoke-static {v2, p0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    array-length p3, v2

    add-int/2addr p3, v4

    invoke-static {v1, p3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p3

    array-length p4, v2

    aput-object p1, p0, p4

    array-length p1, v2

    aput-object p2, p3, p1

    new-instance p1, Ld40;

    invoke-direct {p1, v3, p0, p3}, Ld40;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    move-object p0, p1

    :goto_3
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(IILjava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget p1, p0, Ld40;->a:I

    const/4 p2, 0x0

    iget-object v0, p0, Ld40;->c:Ljava/lang/Object;

    iget-object p0, p0, Ld40;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    if-ne p0, p3, :cond_0

    move-object p2, v0

    check-cast p2, Lde0;

    :cond_0
    return-object p2

    :pswitch_0
    const/4 p1, 0x0

    :goto_0
    move-object v1, p0

    check-cast v1, [Ljava/lang/Object;

    array-length v2, v1

    if-ge p1, v2, :cond_2

    aget-object v1, v1, p1

    if-ne v1, p3, :cond_1

    check-cast v0, [Ljava/lang/Object;

    aget-object p2, v0, p1

    goto :goto_1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final size()I
    .locals 1

    iget v0, p0, Ld40;->a:I

    packed-switch v0, :pswitch_data_0

    const/4 p0, 0x1

    return p0

    :pswitch_0
    iget-object p0, p0, Ld40;->c:Ljava/lang/Object;

    check-cast p0, [Ljava/lang/Object;

    array-length p0, p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Ld40;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Ld40;->c:Ljava/lang/Object;

    iget-object p0, p0, Ld40;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast v2, Lde0;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, v1

    const/4 p0, 0x1

    aput-object v2, v0, p0

    const-string p0, "Leaf(key=%s value=%s)"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast v2, [Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "CollisionLeaf("

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_0
    array-length v3, v2

    if-ge v1, v3, :cond_0

    const-string v3, "(key="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v3, p0

    check-cast v3, [Ljava/lang/Object;

    aget-object v3, v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " value="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v2, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ") "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
