.class public final Lb8;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/util/Collection;
.implements Ljava/util/Set;


# instance fields
.field public c:[I

.field public d:[Ljava/lang/Object;

.field public f:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lmk0;->e:[I

    iput-object v0, p0, Lb8;->c:[I

    sget-object v0, Lmk0;->f:[Ljava/lang/Object;

    iput-object v0, p0, Lb8;->d:[Ljava/lang/Object;

    if-lez p1, :cond_0

    new-array v0, p1, [I

    iput-object v0, p0, Lb8;->c:[I

    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, Lb8;->d:[Ljava/lang/Object;

    :cond_0
    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 7

    iget v0, p0, Lb8;->f:I

    iget-object v1, p0, Lb8;->d:[Ljava/lang/Object;

    aget-object v2, v1, p1

    const/4 v2, 0x1

    if-gt v0, v2, :cond_0

    invoke-virtual {p0}, Lb8;->clear()V

    return-void

    :cond_0
    add-int/lit8 v2, v0, -0x1

    iget-object v3, p0, Lb8;->c:[I

    array-length v4, v3

    const/16 v5, 0x8

    if-le v4, v5, :cond_3

    array-length v4, v3

    div-int/lit8 v4, v4, 0x3

    if-ge v0, v4, :cond_3

    if-le v0, v5, :cond_1

    shr-int/lit8 v4, v0, 0x1

    add-int v5, v0, v4

    :cond_1
    new-array v4, v5, [I

    iput-object v4, p0, Lb8;->c:[I

    new-array v5, v5, [Ljava/lang/Object;

    iput-object v5, p0, Lb8;->d:[Ljava/lang/Object;

    if-lez p1, :cond_2

    const/4 v5, 0x0

    invoke-static {v5, v5, v3, v4, p1}, Lc8;->d0(II[I[II)V

    iget-object v4, p0, Lb8;->d:[Ljava/lang/Object;

    const/4 v6, 0x6

    invoke-static {v1, v5, v4, p1, v6}, Lc8;->f0([Ljava/lang/Object;I[Ljava/lang/Object;II)V

    :cond_2
    if-ge p1, v2, :cond_5

    iget-object v4, p0, Lb8;->c:[I

    add-int/lit8 v5, p1, 0x1

    invoke-static {p1, v5, v3, v4, v0}, Lc8;->d0(II[I[II)V

    iget-object v3, p0, Lb8;->d:[Ljava/lang/Object;

    invoke-static {v1, p1, v3, v5, v0}, Lc8;->e0([Ljava/lang/Object;I[Ljava/lang/Object;II)V

    goto :goto_0

    :cond_3
    if-ge p1, v2, :cond_4

    add-int/lit8 v1, p1, 0x1

    invoke-static {p1, v1, v3, v3, v0}, Lc8;->d0(II[I[II)V

    iget-object v3, p0, Lb8;->d:[Ljava/lang/Object;

    invoke-static {v3, p1, v3, v1, v0}, Lc8;->e0([Ljava/lang/Object;I[Ljava/lang/Object;II)V

    :cond_4
    iget-object p1, p0, Lb8;->d:[Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object v1, p1, v2

    :cond_5
    :goto_0
    iget p1, p0, Lb8;->f:I

    if-ne v0, p1, :cond_6

    iput v2, p0, Lb8;->f:I

    return-void

    :cond_6
    invoke-static {}, Lq;->b()V

    return-void
.end method

.method public final add(Ljava/lang/Object;)Z
    .locals 9

    iget v0, p0, Lb8;->f:I

    const/4 v1, 0x0

    if-nez p1, :cond_0

    const/4 v2, 0x0

    invoke-static {p0, v2, v1}, Lch;->z(Lb8;Ljava/lang/Object;I)I

    move-result v2

    move v3, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {p0, p1, v2}, Lch;->z(Lb8;Ljava/lang/Object;I)I

    move-result v3

    move v8, v3

    move v3, v2

    move v2, v8

    :goto_0
    if-ltz v2, :cond_1

    return v1

    :cond_1
    not-int v2, v2

    iget-object v4, p0, Lb8;->c:[I

    array-length v5, v4

    if-lt v0, v5, :cond_6

    const/16 v5, 0x8

    if-lt v0, v5, :cond_2

    shr-int/lit8 v5, v0, 0x1

    add-int/2addr v5, v0

    goto :goto_1

    :cond_2
    const/4 v6, 0x4

    if-lt v0, v6, :cond_3

    goto :goto_1

    :cond_3
    move v5, v6

    :goto_1
    iget-object v6, p0, Lb8;->d:[Ljava/lang/Object;

    new-array v7, v5, [I

    iput-object v7, p0, Lb8;->c:[I

    new-array v5, v5, [Ljava/lang/Object;

    iput-object v5, p0, Lb8;->d:[Ljava/lang/Object;

    iget v5, p0, Lb8;->f:I

    if-ne v0, v5, :cond_5

    array-length v5, v7

    if-nez v5, :cond_4

    goto :goto_2

    :cond_4
    array-length v5, v4

    invoke-static {v1, v1, v4, v7, v5}, Lc8;->d0(II[I[II)V

    iget-object v4, p0, Lb8;->d:[Ljava/lang/Object;

    array-length v5, v6

    const/4 v7, 0x6

    invoke-static {v6, v1, v4, v5, v7}, Lc8;->f0([Ljava/lang/Object;I[Ljava/lang/Object;II)V

    goto :goto_2

    :cond_5
    invoke-static {}, Lq;->b()V

    return v1

    :cond_6
    :goto_2
    if-ge v2, v0, :cond_7

    iget-object v4, p0, Lb8;->c:[I

    add-int/lit8 v5, v2, 0x1

    invoke-static {v5, v2, v4, v4, v0}, Lc8;->d0(II[I[II)V

    iget-object v4, p0, Lb8;->d:[Ljava/lang/Object;

    invoke-static {v4, v5, v4, v2, v0}, Lc8;->e0([Ljava/lang/Object;I[Ljava/lang/Object;II)V

    :cond_7
    iget v4, p0, Lb8;->f:I

    if-ne v0, v4, :cond_8

    iget-object v0, p0, Lb8;->c:[I

    array-length v5, v0

    if-ge v2, v5, :cond_8

    aput v3, v0, v2

    iget-object v0, p0, Lb8;->d:[Ljava/lang/Object;

    aput-object p1, v0, v2

    const/4 p1, 0x1

    add-int/2addr v4, p1

    iput v4, p0, Lb8;->f:I

    return p1

    :cond_8
    invoke-static {}, Lq;->b()V

    return v1
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Lb8;->f:I

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    add-int/2addr v1, v0

    iget v0, p0, Lb8;->f:I

    iget-object v2, p0, Lb8;->c:[I

    array-length v3, v2

    const/4 v4, 0x0

    if-ge v3, v1, :cond_0

    iget-object v3, p0, Lb8;->d:[Ljava/lang/Object;

    new-array v5, v1, [I

    iput-object v5, p0, Lb8;->c:[I

    new-array v1, v1, [Ljava/lang/Object;

    iput-object v1, p0, Lb8;->d:[Ljava/lang/Object;

    if-lez v0, :cond_0

    invoke-static {v4, v4, v2, v5, v0}, Lc8;->d0(II[I[II)V

    iget-object v1, p0, Lb8;->d:[Ljava/lang/Object;

    iget v2, p0, Lb8;->f:I

    const/4 v5, 0x6

    invoke-static {v3, v4, v1, v2, v5}, Lc8;->f0([Ljava/lang/Object;I[Ljava/lang/Object;II)V

    :cond_0
    iget v1, p0, Lb8;->f:I

    if-ne v1, v0, :cond_2

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lb8;->add(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr v4, v0

    goto :goto_0

    :cond_1
    return v4

    :cond_2
    invoke-static {}, Lq;->b()V

    return v4
.end method

.method public final clear()V
    .locals 1

    iget v0, p0, Lb8;->f:I

    if-eqz v0, :cond_0

    sget-object v0, Lmk0;->e:[I

    iput-object v0, p0, Lb8;->c:[I

    sget-object v0, Lmk0;->f:[Ljava/lang/Object;

    iput-object v0, p0, Lb8;->d:[Ljava/lang/Object;

    const/4 v0, 0x0

    iput v0, p0, Lb8;->f:I

    :cond_0
    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lq;->b()V

    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    invoke-static {p0, p1, v0}, Lch;->z(Lb8;Ljava/lang/Object;I)I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {p0, p1, v1}, Lch;->z(Lb8;Ljava/lang/Object;I)I

    move-result p0

    :goto_0
    if-ltz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public final containsAll(Ljava/util/Collection;)Z
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lb8;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Ljava/util/Set;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    iget v1, p0, Lb8;->f:I

    move-object v3, p1

    check-cast v3, Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    if-eq v1, v3, :cond_1

    return v2

    :cond_1
    :try_start_0
    iget v1, p0, Lb8;->f:I

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    iget-object v4, p0, Lb8;->d:[Ljava/lang/Object;

    aget-object v4, v4, v3

    move-object v5, p1

    check-cast v5, Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v4, :cond_2

    return v2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v0

    :catch_0
    :cond_4
    return v2
.end method

.method public final hashCode()I
    .locals 4

    iget-object v0, p0, Lb8;->c:[I

    iget p0, p0, Lb8;->f:I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, p0, :cond_0

    aget v3, v0, v1

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method public final isEmpty()Z
    .locals 0

    iget p0, p0, Lb8;->f:I

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    new-instance v0, Lv7;

    invoke-direct {v0, p0}, Lv7;-><init>(Lb8;)V

    return-object v0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    invoke-static {p0, p1, v0}, Lch;->z(Lb8;Ljava/lang/Object;I)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {p0, p1, v1}, Lch;->z(Lb8;Ljava/lang/Object;I)I

    move-result p1

    :goto_0
    if-ltz p1, :cond_1

    invoke-virtual {p0, p1}, Lb8;->a(I)V

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Lb8;->remove(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Lb8;->f:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, -0x1

    if-ge v3, v0, :cond_1

    iget-object v3, p0, Lb8;->d:[Ljava/lang/Object;

    aget-object v3, v3, v0

    invoke-interface {p1, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {p0, v0}, Lb8;->a(I)V

    move v2, v1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public final size()I
    .locals 0

    iget p0, p0, Lb8;->f:I

    return p0
.end method

.method public final toArray()[Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lb8;->d:[Ljava/lang/Object;

    const/4 v1, 0x0

    iget p0, p0, Lb8;->f:I

    invoke-static {v0, v1, p0}, Lc8;->g0([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Lb8;->f:I

    array-length v1, p1

    if-ge v1, v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    goto :goto_0

    :cond_0
    array-length v1, p1

    if-le v1, v0, :cond_1

    const/4 v1, 0x0

    aput-object v1, p1, v0

    :cond_1
    :goto_0
    iget-object v0, p0, Lb8;->d:[Ljava/lang/Object;

    iget p0, p0, Lb8;->f:I

    const/4 v1, 0x0

    invoke-static {v0, v1, p1, v1, p0}, Lc8;->e0([Ljava/lang/Object;I[Ljava/lang/Object;II)V

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lb8;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "{}"

    return-object p0

    :cond_0
    iget v0, p0, Lb8;->f:I

    mul-int/lit8 v0, v0, 0xe

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v0, 0x7b

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v0, p0, Lb8;->f:I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    if-lez v2, :cond_1

    const-string v3, ", "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    iget-object v3, p0, Lb8;->d:[Ljava/lang/Object;

    aget-object v3, v3, v2

    if-eq v3, p0, :cond_2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    const-string v3, "(this Set)"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/16 p0, 0x7d

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
