.class public final Lxl;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public a:I

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lxl;->a:I

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lxl;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/fastemulator/gba/EmulatorActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxl;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lii;I)V
    .locals 0

    iput-object p1, p0, Lxl;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lxl;->a:I

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lxl;->a:I

    iput-object p1, p0, Lxl;->b:Ljava/lang/Object;

    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .locals 7

    const-string v0, ":memory:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-gt v3, v0, :cond_6

    if-nez v4, :cond_0

    move v5, v3

    goto :goto_1

    :cond_0
    move v5, v0

    :goto_1
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x20

    if-ge v5, v6, :cond_1

    goto :goto_2

    :cond_1
    if-ne v5, v6, :cond_2

    :goto_2
    move v5, v1

    goto :goto_3

    :cond_2
    move v5, v2

    :goto_3
    if-nez v4, :cond_4

    if-nez v5, :cond_3

    move v4, v1

    goto :goto_0

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    if-nez v5, :cond_5

    goto :goto_4

    :cond_5
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_6
    :goto_4
    add-int/2addr v0, v1

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7

    goto :goto_5

    :cond_7
    const-string v0, "deleting the database file: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SupportSQLite"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/database/sqlite/SQLiteDatabase;->deleteDatabase(Ljava/io/File;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "delete failed: "

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_8
    :goto_5
    return-void
.end method


# virtual methods
.method public b()V
    .locals 8

    iget-object v0, p0, Lxl;->b:Ljava/lang/Object;

    check-cast v0, Lcom/fastemulator/gba/EmulatorActivity;

    iget-object v0, v0, Lcom/fastemulator/gba/EmulatorActivity;->J:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lcu;

    iget v5, v5, Lcu;->c:I

    or-int/2addr v3, v5

    goto :goto_0

    :cond_0
    iget v0, p0, Lxl;->a:I

    xor-int/2addr v0, v3

    iput v3, p0, Lxl;->a:I

    const/high16 v1, -0x10000

    and-int/2addr v1, v0

    if-eqz v1, :cond_6

    iget-object v1, p0, Lxl;->b:Ljava/lang/Object;

    check-cast v1, Lcom/fastemulator/gba/EmulatorActivity;

    and-int v4, v3, v0

    iget-object v5, v1, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v6, v5, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    if-eqz v6, :cond_4

    const/high16 v7, 0x20000

    and-int/2addr v7, v4

    if-eqz v7, :cond_1

    invoke-virtual {v1, v6, v2}, Lcom/fastemulator/gba/EmulatorActivity;->z(Lcom/fastemulator/gba/Console;I)V

    :cond_1
    const/high16 v6, 0x10000

    and-int/2addr v6, v4

    if-eqz v6, :cond_2

    iget-object v5, v5, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    invoke-virtual {v1, v5, v2}, Lcom/fastemulator/gba/EmulatorActivity;->q(Lcom/fastemulator/gba/Console;I)V

    :cond_2
    const/high16 v2, 0x80000

    and-int/2addr v2, v4

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Lcom/fastemulator/gba/EmulatorActivity;->w()V

    :cond_3
    const/high16 v2, 0x100000

    and-int/2addr v2, v4

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Lcom/fastemulator/gba/EmulatorActivity;->openOptionsMenu()V

    :cond_4
    iget-boolean v2, v1, Lcom/fastemulator/gba/EmulatorActivity;->q:Z

    if-eqz v2, :cond_5

    goto :goto_1

    :cond_5
    move v0, v4

    :goto_1
    const/high16 v2, 0x40000

    and-int/2addr v0, v2

    if-eqz v0, :cond_6

    iget-object v0, v1, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    if-nez v0, :cond_6

    iget-boolean v0, v1, Lcom/fastemulator/gba/EmulatorActivity;->p:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Lcom/fastemulator/gba/EmulatorActivity;->B(Z)V

    :cond_6
    iget-object p0, p0, Lxl;->b:Ljava/lang/Object;

    check-cast p0, Lcom/fastemulator/gba/EmulatorActivity;

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    const v0, 0xffff

    and-int/2addr v0, v3

    iget-object v1, p0, Lhm;->c:Lfm;

    if-eqz v1, :cond_7

    iget v2, p0, Lhm;->g:I

    invoke-interface {v1, v0, v2}, Lfm;->a(II)V

    :cond_7
    iput v0, p0, Lhm;->g:I

    return-void
.end method

.method public c(Lxq;II)V
    .locals 1

    iget-object p0, p0, Lxl;->b:Ljava/lang/Object;

    check-cast p0, Lii;

    new-instance v0, Lfg0;

    invoke-direct {v0, p1}, Lfg0;-><init>(Lxq;)V

    invoke-virtual {p0, v0, p2, p3}, Lii;->k(Lia0;II)V

    return-void
.end method
