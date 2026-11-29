.class public final Llg0;
.super Lmg0;
.source "MyBoy"


# instance fields
.field public g:[I

.field public i:[J

.field public j:[D

.field public o:[Ljava/lang/String;

.field public p:[[B

.field public q:Landroid/database/Cursor;


# direct methods
.method public constructor <init>(Lxq;Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0, p1, p2}, Lmg0;-><init>(Lxq;Ljava/lang/String;)V

    const/4 p1, 0x0

    new-array p2, p1, [I

    iput-object p2, p0, Llg0;->g:[I

    new-array p2, p1, [J

    iput-object p2, p0, Llg0;->i:[J

    new-array p2, p1, [D

    iput-object p2, p0, Llg0;->j:[D

    new-array p2, p1, [Ljava/lang/String;

    iput-object p2, p0, Llg0;->o:[Ljava/lang/String;

    new-array p1, p1, [[B

    iput-object p1, p0, Llg0;->p:[[B

    return-void
.end method

.method public static k(Landroid/database/Cursor;I)V
    .locals 0

    if-ltz p1, :cond_0

    invoke-interface {p0}, Landroid/database/Cursor;->getColumnCount()I

    move-result p0

    if-ge p1, p0, :cond_0

    return-void

    :cond_0
    const/16 p0, 0x19

    const-string p1, "column index out of range"

    invoke-static {p0, p1}, Lmk0;->U(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public final a(I)V
    .locals 1

    invoke-virtual {p0}, Lmg0;->d()V

    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1}, Llg0;->f(II)V

    iget-object p0, p0, Llg0;->g:[I

    aput v0, p0, p1

    return-void
.end method

.method public final b()V
    .locals 2

    invoke-virtual {p0}, Lmg0;->d()V

    const/4 v0, 0x0

    new-array v1, v0, [I

    iput-object v1, p0, Llg0;->g:[I

    new-array v1, v0, [J

    iput-object v1, p0, Llg0;->i:[J

    new-array v1, v0, [D

    iput-object v1, p0, Llg0;->j:[D

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Llg0;->o:[Ljava/lang/String;

    new-array v0, v0, [[B

    iput-object v0, p0, Llg0;->p:[[B

    return-void
.end method

.method public final c(I)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lmg0;->d()V

    iget-object p0, p0, Llg0;->q:Landroid/database/Cursor;

    if-eqz p0, :cond_0

    invoke-static {p0, p1}, Llg0;->k(Landroid/database/Cursor;I)V

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0

    :cond_0
    const/16 p0, 0x15

    const-string p1, "no row"

    invoke-static {p0, p1}, Lmk0;->U(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final close()V
    .locals 1

    iget-boolean v0, p0, Lmg0;->f:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Llg0;->b()V

    invoke-virtual {p0}, Llg0;->reset()V

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmg0;->f:Z

    return-void
.end method

.method public final f(II)V
    .locals 3

    const/4 v0, 0x1

    add-int/2addr p2, v0

    iget-object v1, p0, Llg0;->g:[I

    array-length v2, v1

    if-ge v2, p2, :cond_0

    invoke-static {v1, p2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iput-object v1, p0, Llg0;->g:[I

    :cond_0
    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Llg0;->p:[[B

    array-length v0, p1

    if-ge v0, p2, :cond_5

    invoke-static {p1, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[B

    iput-object p1, p0, Llg0;->p:[[B

    return-void

    :cond_2
    iget-object p1, p0, Llg0;->o:[Ljava/lang/String;

    array-length v0, p1

    if-ge v0, p2, :cond_5

    invoke-static {p1, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Llg0;->o:[Ljava/lang/String;

    return-void

    :cond_3
    iget-object p1, p0, Llg0;->j:[D

    array-length v0, p1

    if-ge v0, p2, :cond_5

    invoke-static {p1, p2}, Ljava/util/Arrays;->copyOf([DI)[D

    move-result-object p1

    iput-object p1, p0, Llg0;->j:[D

    return-void

    :cond_4
    iget-object p1, p0, Llg0;->i:[J

    array-length v0, p1

    if-ge v0, p2, :cond_5

    invoke-static {p1, p2}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object p1

    iput-object p1, p0, Llg0;->i:[J

    :cond_5
    :goto_0
    return-void
.end method

.method public final getColumnCount()I
    .locals 0

    invoke-virtual {p0}, Lmg0;->d()V

    invoke-virtual {p0}, Llg0;->h()V

    iget-object p0, p0, Llg0;->q:Landroid/database/Cursor;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroid/database/Cursor;->getColumnCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final getColumnName(I)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lmg0;->d()V

    invoke-virtual {p0}, Llg0;->h()V

    iget-object p0, p0, Llg0;->q:Landroid/database/Cursor;

    if-eqz p0, :cond_0

    invoke-static {p0, p1}, Llg0;->k(Landroid/database/Cursor;I)V

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0

    :cond_0
    const-string p0, "Required value was null."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getLong(I)J
    .locals 0

    invoke-virtual {p0}, Lmg0;->d()V

    iget-object p0, p0, Llg0;->q:Landroid/database/Cursor;

    if-eqz p0, :cond_0

    invoke-static {p0, p1}, Llg0;->k(Landroid/database/Cursor;I)V

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p0

    return-wide p0

    :cond_0
    const/16 p0, 0x15

    const-string p1, "no row"

    invoke-static {p0, p1}, Lmk0;->U(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final h()V
    .locals 5

    iget-object v0, p0, Llg0;->q:Landroid/database/Cursor;

    if-nez v0, :cond_0

    new-instance v0, Lgg0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lgg0;-><init>(Ljava/lang/Object;Z)V

    iget-object v1, p0, Lmg0;->c:Lxq;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Luq;

    invoke-direct {v2, v0}, Luq;-><init>(Lgg0;)V

    iget-object v1, v1, Lxq;->c:Landroid/database/sqlite/SQLiteDatabase;

    new-instance v3, Lvq;

    invoke-direct {v3, v2}, Lvq;-><init>(Luq;)V

    iget-object v0, v0, Lgg0;->c:Ljava/lang/Object;

    check-cast v0, Llg0;

    iget-object v0, v0, Lmg0;->d:Ljava/lang/String;

    sget-object v2, Lxq;->d:[Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v0, v2, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQueryWithFactory(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v0, p0, Llg0;->q:Landroid/database/Cursor;

    :cond_0
    return-void
.end method

.method public final isNull(I)Z
    .locals 0

    invoke-virtual {p0}, Lmg0;->d()V

    iget-object p0, p0, Llg0;->q:Landroid/database/Cursor;

    if-eqz p0, :cond_0

    invoke-static {p0, p1}, Llg0;->k(Landroid/database/Cursor;I)V

    invoke-interface {p0, p1}, Landroid/database/Cursor;->isNull(I)Z

    move-result p0

    return p0

    :cond_0
    const/16 p0, 0x15

    const-string p1, "no row"

    invoke-static {p0, p1}, Lmk0;->U(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final l(ILjava/lang/String;)V
    .locals 2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lmg0;->d()V

    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Llg0;->f(II)V

    iget-object v1, p0, Llg0;->g:[I

    aput v0, v1, p1

    iget-object p0, p0, Llg0;->o:[Ljava/lang/String;

    aput-object p2, p0, p1

    return-void
.end method

.method public final q()Z
    .locals 0

    invoke-virtual {p0}, Lmg0;->d()V

    invoke-virtual {p0}, Llg0;->h()V

    iget-object p0, p0, Llg0;->q:Landroid/database/Cursor;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result p0

    return p0

    :cond_0
    const-string p0, "Required value was null."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final reset()V
    .locals 1

    invoke-virtual {p0}, Lmg0;->d()V

    iget-object v0, p0, Llg0;->q:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Llg0;->q:Landroid/database/Cursor;

    return-void
.end method
