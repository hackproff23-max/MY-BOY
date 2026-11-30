.class public Lcom/fastemulator/gba/HdScan;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field public final a:Lcom/fastemulator/gba/RomListActivity;
.field public final m:I

.method public constructor <init>(Lcom/fastemulator/gba/RomListActivity;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fastemulator/gba/HdScan;->a:Lcom/fastemulator/gba/RomListActivity;

    iput p2, p0, Lcom/fastemulator/gba/HdScan;->m:I

    return-void
.end method

.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/fastemulator/gba/HdScan;->a:Lcom/fastemulator/gba/RomListActivity;

    iget v1, p0, Lcom/fastemulator/gba/HdScan;->m:I

    if-nez v1, :not0

    :try_start_0
    iget-object v1, v0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/fastemulator/gba/HdScan;->walk(Lcom/fastemulator/gba/RomListActivity;Landroid/content/ContentResolver;Ljava/io/File;I)V

    invoke-static {v0}, Lcom/fastemulator/gba/HdRename;->go(Lcom/fastemulator/gba/RomListActivity;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :post

    :catch_0
    move-exception v1

    :post
    new-instance v1, Lcom/fastemulator/gba/HdScan;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lcom/fastemulator/gba/HdScan;-><init>(Lcom/fastemulator/gba/RomListActivity;I)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :not0
    const/4 v2, 0x1

    if-ne v1, v2, :retry

    iget-object v1, v0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    if-eqz v1, :end

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    invoke-virtual {v1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    invoke-virtual {v0}, Lcom/fastemulator/gba/RomListActivity;->l()V

    :end
    return-void

    :retry
    invoke-static {v0}, Lcom/fastemulator/gba/HdPad;->autoScan(Lcom/fastemulator/gba/RomListActivity;)V

    return-void
.end method

.method public static walk(Lcom/fastemulator/gba/RomListActivity;Landroid/content/ContentResolver;Ljava/io/File;I)V
    .locals 11

    const/16 v0, 0x14

    if-gt p3, v0, :ret

    invoke-virtual {p2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :ret

    array-length v1, v0

    const/4 v2, 0x0

    :loop
    if-ge v2, v1, :ret

    aget-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :file

    const-string v5, "Android"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :loop

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :loop

    add-int/lit8 v5, p3, 0x1

    invoke-static {p0, p1, v3, v5}, Lcom/fastemulator/gba/HdScan;->walk(Lcom/fastemulator/gba/RomListActivity;Landroid/content/ContentResolver;Ljava/io/File;I)V

    goto :loop

    :file
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".gba"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :notgba

    const-string v6, "application/octet-stream"

    invoke-static {p0, p1, v3, v4, v6}, Lcom/fastemulator/gba/HdScan;->add(Lcom/fastemulator/gba/RomListActivity;Landroid/content/ContentResolver;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    goto :loop

    :notgba
    const-string v6, ".zip"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :loop

    invoke-static {v3}, Lcom/fastemulator/gba/HdScan;->zipTemGba(Ljava/io/File;)Z

    move-result v6

    if-eqz v6, :loop

    const-string v6, "application/zip"

    invoke-static {p0, p1, v3, v4, v6}, Lcom/fastemulator/gba/HdScan;->add(Lcom/fastemulator/gba/RomListActivity;Landroid/content/ContentResolver;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    goto :loop

    :ret
    return-void
.end method

.method public static add(Lcom/fastemulator/gba/RomListActivity;Landroid/content/ContentResolver;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    :try_start_0
    invoke-static {p2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    new-instance v1, Lrn;

    invoke-direct {v1, v0}, Lrn;-><init>(Landroid/net/Uri;)V

    iput-object p4, v1, Lrn;->b:Ljava/lang/String;

    iput-object p3, v1, Lrn;->c:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v2

    iput-wide v2, v1, Lrn;->d:J

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    iput-wide v2, v1, Lrn;->e:J

    invoke-virtual {p0, p1, v1}, Lcom/fastemulator/gba/RomListActivity;->j(Landroid/content/ContentResolver;Lrn;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public static zipTemGba(Ljava/io/File;)Z
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v2

    :loop
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :done

    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/zip/ZipEntry;

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".gba"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :loop

    const/4 v0, 0x1

    :done
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v1

    const/4 v0, 0x0

    return v0
.end method
