.class public final synthetic Le90;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/fastemulator/gba/RomListActivity;

.field public final synthetic d:Landroid/content/ContentResolver;

.field public final synthetic f:Landroid/net/Uri;

.field public final synthetic g:Lg10;

.field public final synthetic i:Lg10;


# direct methods
.method public synthetic constructor <init>(Lcom/fastemulator/gba/RomListActivity;Landroid/content/ContentResolver;Landroid/net/Uri;Lg10;Lg10;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le90;->c:Lcom/fastemulator/gba/RomListActivity;

    iput-object p2, p0, Le90;->d:Landroid/content/ContentResolver;

    iput-object p3, p0, Le90;->f:Landroid/net/Uri;

    iput-object p4, p0, Le90;->g:Lg10;

    iput-object p5, p0, Le90;->i:Lg10;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    sget v0, Lcom/fastemulator/gba/RomListActivity;->I:I

    iget-object v0, p0, Le90;->f:Landroid/net/Uri;

    invoke-static {v0}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "_size"

    const-string v3, "last_modified"

    const-string v4, "document_id"

    const-string v5, "mime_type"

    const-string v6, "_display_name"

    filled-new-array {v4, v5, v6, v2, v3}, [Ljava/lang/String;

    move-result-object v9

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/LinkedList;

    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v3, v1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    :goto_0
    invoke-virtual {v3}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v1

    iget-object v7, p0, Le90;->d:Landroid/content/ContentResolver;

    const/4 v4, 0x0

    if-nez v1, :cond_3

    invoke-virtual {v3}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/net/Uri;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    :goto_1
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x3

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    const/4 v8, 0x4

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    const-string v8, "vnd.android.document/directory"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-static {v0, v5}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_2

    :cond_0
    new-instance v8, Lrn;

    invoke-static {v0, v5}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v8, v5}, Lrn;-><init>(Landroid/net/Uri;)V

    iput-object v6, v8, Lrn;->b:Ljava/lang/String;

    iput-object v7, v8, Lrn;->c:Ljava/lang/String;

    iput-wide v10, v8, Lrn;->d:J

    iput-wide v12, v8, Lrn;->e:J

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :goto_2
    if-eqz v1, :cond_2

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_3
    throw p0

    :cond_3
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    move v1, v4

    move v3, v1

    :goto_4
    iget-object v5, p0, Le90;->g:Lg10;

    if-ge v3, v0, :cond_8

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v3, v3, 0x1

    check-cast v6, Lrn;

    :try_start_2
    iget-object v8, v6, Lrn;->c:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    const-string v9, ".sav"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-static {v7, v6}, Lcom/fastemulator/gba/RomListActivity;->k(Landroid/content/ContentResolver;Lrn;)V

    goto :goto_6

    :cond_4
    const-string v9, ".ips"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    iget-object v10, p0, Le90;->c:Lcom/fastemulator/gba/RomListActivity;

    if-nez v9, :cond_6

    :try_start_3
    const-string v9, ".ups"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_5

    :cond_5
    invoke-virtual {v10, v7, v6}, Lcom/fastemulator/gba/RomListActivity;->j(Landroid/content/ContentResolver;Lrn;)I

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_6
    :goto_5
    invoke-virtual {v10, v6}, Lcom/fastemulator/gba/RomListActivity;->i(Lrn;)V
    :try_end_3
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_6

    :catch_0
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1e

    if-lt v6, v8, :cond_7

    const/4 p0, -0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v5, p0}, Lg10;->i(Ljava/lang/Object;)V

    goto :goto_7

    :catch_1
    :cond_7
    :goto_6
    add-int/lit8 v1, v1, 0x64

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    div-int v5, v1, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, p0, Le90;->i:Lg10;

    invoke-virtual {v6, v5}, Lg10;->i(Ljava/lang/Object;)V

    goto :goto_4

    :cond_8
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v5, p0}, Lg10;->i(Ljava/lang/Object;)V

    :goto_7
    return-void
.end method
