.class public final Lbe0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field public I:I

.field public J:I

.field public K:I

.field public c:Z

.field public d:I

.field public f:I

.field public g:I

.field public i:F

.field public j:Z

.field public final o:[F

.field public final p:[F

.field public q:[La8;


# direct methods
.method public constructor <init>(I)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lbe0;->d:I

    iput v0, p0, Lbe0;->f:I

    const/4 v0, 0x0

    iput v0, p0, Lbe0;->g:I

    iput-boolean v0, p0, Lbe0;->j:Z

    const/16 v1, 0x9

    new-array v2, v1, [F

    iput-object v2, p0, Lbe0;->o:[F

    new-array v1, v1, [F

    iput-object v1, p0, Lbe0;->p:[F

    const/16 v1, 0x10

    new-array v1, v1, [La8;

    iput-object v1, p0, Lbe0;->q:[La8;

    iput v0, p0, Lbe0;->I:I

    iput v0, p0, Lbe0;->J:I

    iput p1, p0, Lbe0;->K:I

    return-void
.end method


# virtual methods
.method public final a(La8;)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lbe0;->I:I

    iget-object v2, p0, Lbe0;->q:[La8;

    if-ge v0, v1, :cond_1

    aget-object v1, v2, v0

    if-ne v1, p1, :cond_0

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    array-length v0, v2

    if-lt v1, v0, :cond_2

    array-length v0, v2

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v2, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, [La8;

    iput-object v2, p0, Lbe0;->q:[La8;

    :cond_2
    iget v0, p0, Lbe0;->I:I

    aput-object p1, v2, v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lbe0;->I:I

    return-void
.end method

.method public final b(La8;)V
    .locals 4

    iget v0, p0, Lbe0;->I:I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    iget-object v2, p0, Lbe0;->q:[La8;

    aget-object v2, v2, v1

    if-ne v2, p1, :cond_1

    :goto_1
    add-int/lit8 p1, v0, -0x1

    if-ge v1, p1, :cond_0

    iget-object p1, p0, Lbe0;->q:[La8;

    add-int/lit8 v2, v1, 0x1

    aget-object v3, p1, v2

    aput-object v3, p1, v1

    move v1, v2

    goto :goto_1

    :cond_0
    iget p1, p0, Lbe0;->I:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lbe0;->I:I

    return-void

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final c()V
    .locals 6

    const/4 v0, 0x5

    iput v0, p0, Lbe0;->K:I

    const/4 v0, 0x0

    iput v0, p0, Lbe0;->g:I

    const/4 v1, -0x1

    iput v1, p0, Lbe0;->d:I

    iput v1, p0, Lbe0;->f:I

    const/4 v1, 0x0

    iput v1, p0, Lbe0;->i:F

    iput-boolean v0, p0, Lbe0;->j:Z

    iget v2, p0, Lbe0;->I:I

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_0

    iget-object v4, p0, Lbe0;->q:[La8;

    const/4 v5, 0x0

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iput v0, p0, Lbe0;->I:I

    iput v0, p0, Lbe0;->J:I

    iput-boolean v0, p0, Lbe0;->c:Z

    iget-object p0, p0, Lbe0;->p:[F

    invoke-static {p0, v1}, Ljava/util/Arrays;->fill([FF)V

    return-void
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lbe0;

    iget p0, p0, Lbe0;->d:I

    iget p1, p1, Lbe0;->d:I

    sub-int/2addr p0, p1

    return p0
.end method

.method public final d(Lhw;F)V
    .locals 3

    iput p2, p0, Lbe0;->i:F

    const/4 p2, 0x1

    iput-boolean p2, p0, Lbe0;->j:Z

    iget p2, p0, Lbe0;->I:I

    const/4 v0, -0x1

    iput v0, p0, Lbe0;->f:I

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_0

    iget-object v2, p0, Lbe0;->q:[La8;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1, p0, v0}, La8;->h(Lhw;Lbe0;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iput v0, p0, Lbe0;->I:I

    return-void
.end method

.method public final e(Lhw;La8;)V
    .locals 4

    iget v0, p0, Lbe0;->I:I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    iget-object v3, p0, Lbe0;->q:[La8;

    aget-object v3, v3, v2

    invoke-virtual {v3, p1, p2, v1}, La8;->i(Lhw;La8;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iput v1, p0, Lbe0;->I:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lbe0;->d:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
