.class public final Lkg0;
.super Lmg0;
.source "MyBoy"


# instance fields
.field public final synthetic g:I

.field public final i:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lxq;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lkg0;->g:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0, p1, p2}, Lmg0;-><init>(Lxq;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ler;

    iget-object p1, p1, Lxq;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, p1}, Ler;-><init>(Landroid/database/sqlite/SQLiteStatement;)V

    iput-object v0, p0, Lkg0;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lxq;Ljava/lang/String;Ljg0;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lkg0;->g:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0, p1, p2}, Lmg0;-><init>(Lxq;Ljava/lang/String;)V

    iput-object p3, p0, Lkg0;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lxq;Ljava/lang/String;Llg0;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lkg0;->g:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0, p1, p2}, Lmg0;-><init>(Lxq;Ljava/lang/String;)V

    iput-object p3, p0, Lkg0;->i:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 2

    iget v0, p0, Lkg0;->g:I

    iget-object v1, p0, Lkg0;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Lmg0;->d()V

    const/16 p0, 0x19

    const-string p1, "column index out of range"

    invoke-static {p0, p1}, Lmk0;->U(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :pswitch_0
    invoke-virtual {p0}, Lmg0;->d()V

    check-cast v1, Ler;

    invoke-interface {v1, p1}, Lig0;->a(I)V

    return-void

    :pswitch_1
    check-cast v1, Llg0;

    invoke-virtual {v1, p1}, Llg0;->a(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public b()V
    .locals 2

    iget v0, p0, Lkg0;->g:I

    iget-object v1, p0, Lkg0;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Lmg0;->b()V

    return-void

    :pswitch_0
    invoke-virtual {p0}, Lmg0;->d()V

    check-cast v1, Ler;

    invoke-interface {v1}, Lig0;->b()V

    return-void

    :pswitch_1
    check-cast v1, Llg0;

    invoke-virtual {v1}, Llg0;->b()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final c(I)Ljava/lang/String;
    .locals 4

    iget v0, p0, Lkg0;->g:I

    const/4 v1, 0x0

    const-string v2, "no row"

    const/16 v3, 0x15

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Lmg0;->d()V

    invoke-static {v3, v2}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :pswitch_0
    invoke-virtual {p0}, Lmg0;->d()V

    invoke-static {v3, v2}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :pswitch_1
    iget-object p0, p0, Lkg0;->i:Ljava/lang/Object;

    check-cast p0, Llg0;

    invoke-virtual {p0, p1}, Llg0;->c(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final close()V
    .locals 3

    iget v0, p0, Lkg0;->g:I

    iget-object v1, p0, Lkg0;->i:Ljava/lang/Object;

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    iput-boolean v2, p0, Lmg0;->f:Z

    return-void

    :pswitch_0
    check-cast v1, Ler;

    invoke-interface {v1}, Ljava/io/Closeable;->close()V

    iput-boolean v2, p0, Lmg0;->f:Z

    return-void

    :pswitch_1
    check-cast v1, Llg0;

    invoke-virtual {v1}, Llg0;->close()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final getColumnCount()I
    .locals 2

    iget v0, p0, Lkg0;->g:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Lmg0;->d()V

    return v1

    :pswitch_0
    invoke-virtual {p0}, Lmg0;->d()V

    return v1

    :pswitch_1
    iget-object p0, p0, Lkg0;->i:Ljava/lang/Object;

    check-cast p0, Llg0;

    invoke-virtual {p0}, Llg0;->getColumnCount()I

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final getColumnName(I)Ljava/lang/String;
    .locals 4

    iget v0, p0, Lkg0;->g:I

    const/4 v1, 0x0

    const-string v2, "no row"

    const/16 v3, 0x15

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Lmg0;->d()V

    invoke-static {v3, v2}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :pswitch_0
    invoke-virtual {p0}, Lmg0;->d()V

    invoke-static {v3, v2}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :pswitch_1
    iget-object p0, p0, Lkg0;->i:Ljava/lang/Object;

    check-cast p0, Llg0;

    invoke-virtual {p0, p1}, Llg0;->getColumnName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final getLong(I)J
    .locals 4

    iget v0, p0, Lkg0;->g:I

    const/4 v1, 0x0

    const-string v2, "no row"

    const/16 v3, 0x15

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Lmg0;->d()V

    invoke-static {v3, v2}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :pswitch_0
    invoke-virtual {p0}, Lmg0;->d()V

    invoke-static {v3, v2}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :pswitch_1
    iget-object p0, p0, Lkg0;->i:Ljava/lang/Object;

    check-cast p0, Llg0;

    invoke-virtual {p0, p1}, Llg0;->getLong(I)J

    move-result-wide p0

    return-wide p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final isNull(I)Z
    .locals 4

    iget v0, p0, Lkg0;->g:I

    const/4 v1, 0x0

    const-string v2, "no row"

    const/16 v3, 0x15

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Lmg0;->d()V

    invoke-static {v3, v2}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :pswitch_0
    invoke-virtual {p0}, Lmg0;->d()V

    invoke-static {v3, v2}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :pswitch_1
    iget-object p0, p0, Lkg0;->i:Ljava/lang/Object;

    check-cast p0, Llg0;

    invoke-virtual {p0, p1}, Llg0;->isNull(I)Z

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final l(ILjava/lang/String;)V
    .locals 2

    iget v0, p0, Lkg0;->g:I

    iget-object v1, p0, Lkg0;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lmg0;->d()V

    const/16 p0, 0x19

    const-string p1, "column index out of range"

    invoke-static {p0, p1}, Lmk0;->U(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :pswitch_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lmg0;->d()V

    check-cast v1, Ler;

    invoke-interface {v1, p1, p2}, Lig0;->e(ILjava/lang/String;)V

    return-void

    :pswitch_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Llg0;

    invoke-virtual {v1, p1, p2}, Llg0;->l(ILjava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public n()Z
    .locals 1

    iget v0, p0, Lkg0;->g:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Lmg0;->n()Z

    move-result p0

    return p0

    :pswitch_0
    iget-object p0, p0, Lkg0;->i:Ljava/lang/Object;

    check-cast p0, Llg0;

    invoke-virtual {p0}, Lmg0;->n()Z

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final q()Z
    .locals 10

    iget v0, p0, Lkg0;->g:I

    iget-object v1, p0, Lmg0;->c:Lxq;

    iget-object v2, p0, Lkg0;->i:Ljava/lang/Object;

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    check-cast v2, Ljg0;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    if-eqz p0, :cond_6

    const/4 v0, 0x1

    if-eq p0, v0, :cond_5

    const/4 v2, 0x2

    if-eq p0, v2, :cond_4

    const/4 v4, 0x3

    if-eq p0, v4, :cond_3

    const/4 v5, 0x4

    if-ne p0, v5, :cond_2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iget-object v6, v1, Lxq;->c:Landroid/database/sqlite/SQLiteDatabase;

    sget-object v7, Lxq;->g:Lhv;

    invoke-interface {v7}, Lhv;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/reflect/Method;

    if-eqz v8, :cond_1

    sget-object v8, Lxq;->f:Lhv;

    invoke-interface {v8}, Lhv;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/reflect/Method;

    if-eqz v9, :cond_1

    invoke-interface {v7}, Lhv;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Method;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v8}, Lhv;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/reflect/Method;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v8, 0x0

    invoke-virtual {v7, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_0

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p0, v5, v3

    aput-object v8, v5, v0

    aput-object p0, v5, v2

    aput-object v8, v5, v4

    invoke-virtual {v1, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const-string p0, "Required value was null."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lxq;->d()V

    goto :goto_0

    :cond_2
    new-instance p0, Lyc;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_3
    iget-object p0, v1, Lxq;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransactionNonExclusive()V

    goto :goto_0

    :cond_4
    invoke-virtual {v1}, Lxq;->d()V

    goto :goto_0

    :cond_5
    invoke-virtual {v1}, Lxq;->f()V

    goto :goto_0

    :cond_6
    iget-object p0, v1, Lxq;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    invoke-virtual {v1}, Lxq;->f()V

    :goto_0
    return v3

    :pswitch_0
    invoke-virtual {p0}, Lmg0;->d()V

    check-cast v2, Ler;

    iget-object p0, v2, Ler;->d:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    return v3

    :pswitch_1
    check-cast v2, Llg0;

    invoke-virtual {v2}, Llg0;->q()Z

    move-result p0

    invoke-virtual {v2, v3}, Llg0;->c(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "wal"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, v1, Lxq;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->enableWriteAheadLogging()Z

    goto :goto_1

    :cond_7
    iget-object v0, v1, Lxq;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->disableWriteAheadLogging()V

    :goto_1
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public reset()V
    .locals 1

    iget v0, p0, Lkg0;->g:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Lmg0;->reset()V

    return-void

    :pswitch_0
    iget-object p0, p0, Lkg0;->i:Ljava/lang/Object;

    check-cast p0, Llg0;

    invoke-virtual {p0}, Llg0;->reset()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
