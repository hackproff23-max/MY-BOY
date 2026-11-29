.class public final synthetic Lvq;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/database/sqlite/SQLiteDatabase$CursorFactory;


# instance fields
.field public final synthetic a:Luq;


# direct methods
.method public synthetic constructor <init>(Luq;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvq;->a:Luq;

    return-void
.end method


# virtual methods
.method public final newCursor(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/sqlite/SQLiteCursorDriver;Ljava/lang/String;Landroid/database/sqlite/SQLiteQuery;)Landroid/database/Cursor;
    .locals 6

    iget-object p0, p0, Lvq;->a:Luq;

    iget-object p0, p0, Luq;->c:Lgg0;

    new-instance p1, Ldr;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p1, p4}, Ldr;-><init>(Landroid/database/sqlite/SQLiteProgram;)V

    iget-object p0, p0, Lgg0;->c:Ljava/lang/Object;

    check-cast p0, Llg0;

    iget-object v0, p0, Llg0;->g:[I

    array-length v0, v0

    const/4 v1, 0x1

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_5

    iget-object v3, p0, Llg0;->g:[I

    aget v3, v3, v2

    if-eq v3, v1, :cond_4

    const/4 v4, 0x2

    if-eq v3, v4, :cond_3

    const/4 v4, 0x3

    if-eq v3, v4, :cond_2

    const/4 v4, 0x4

    if-eq v3, v4, :cond_1

    const/4 v4, 0x5

    if-eq v3, v4, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {p1, v2}, Lig0;->a(I)V

    goto :goto_1

    :cond_1
    iget-object v3, p0, Llg0;->p:[[B

    aget-object v3, v3, v2

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1, v2, v3}, Lig0;->p(I[B)V

    goto :goto_1

    :cond_2
    iget-object v3, p0, Llg0;->o:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1, v2, v3}, Lig0;->e(ILjava/lang/String;)V

    goto :goto_1

    :cond_3
    iget-object v3, p0, Llg0;->j:[D

    aget-wide v4, v3, v2

    invoke-interface {p1, v2, v4, v5}, Lig0;->g(ID)V

    goto :goto_1

    :cond_4
    iget-object v3, p0, Llg0;->i:[J

    aget-wide v4, v3, v2

    invoke-interface {p1, v2, v4, v5}, Lig0;->m(IJ)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    new-instance p0, Landroid/database/sqlite/SQLiteCursor;

    invoke-direct {p0, p2, p3, p4}, Landroid/database/sqlite/SQLiteCursor;-><init>(Landroid/database/sqlite/SQLiteCursorDriver;Ljava/lang/String;Landroid/database/sqlite/SQLiteQuery;)V

    return-object p0
.end method
