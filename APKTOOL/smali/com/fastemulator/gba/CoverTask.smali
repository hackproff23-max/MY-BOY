.class public final Lcom/fastemulator/gba/CoverTask;
.super Ljava/lang/Object;
.source "MyBoy"

.implements Ljava/lang/Runnable;


# instance fields
.field public a:Lcom/fastemulator/gba/RomListActivity;

.field public l:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/RomListActivity;Ljava/util/ArrayList;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fastemulator/gba/CoverTask;->a:Lcom/fastemulator/gba/RomListActivity;

    iput-object p2, p0, Lcom/fastemulator/gba/CoverTask;->l:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    iget-object v0, p0, Lcom/fastemulator/gba/CoverTask;->a:Lcom/fastemulator/gba/RomListActivity;

    iget-object v1, p0, Lcom/fastemulator/gba/CoverTask;->l:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/fastemulator/gba/Cover;->load(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :lp
    if-ge v2, v3, :end

    :ts
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    check-cast v6, Ld90;

    iget-object v6, v6, Ld90;->b:Landroid/net/Uri;

    invoke-static {v0, v7}, Lcom/fastemulator/gba/Cover;->res(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-eqz v9, :look

    new-instance v9, Ljava/io/File;

    sget-object v10, Lcom/fastemulator/gba/Cover;->dir:Ljava/io/File;

    invoke-direct {v9, v10, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :nx

    :look
    invoke-static {v0, v7, v6}, Lcom/fastemulator/gba/Cover;->idx(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)I

    move-result v9

    if-gez v9, :f1

    add-int/lit8 v5, v5, 0x1

    goto :nx

    :f1
    sget-object v10, Lcom/fastemulator/gba/Cover;->hrefs:[Ljava/lang/String;

    aget-object v10, v10, v9

    invoke-static {v10}, Lcom/fastemulator/gba/Cover;->file(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/io/File;

    sget-object v11, Lcom/fastemulator/gba/Cover;->dir:Ljava/io/File;

    invoke-direct {v9, v11, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :got

    invoke-static {v10, v8}, Lcom/fastemulator/gba/Cover;->fetch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :got

    add-int/lit8 v5, v5, 0x1

    goto :nx

    :got
    invoke-static {v7}, Lcom/fastemulator/gba/Cover;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v8}, Lcom/fastemulator/gba/Cover;->remember(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    new-instance v9, Lcom/fastemulator/gba/CoverUi;

    const/4 v10, 0x1

    const/4 v11, 0x0

    invoke-direct {v9, v0, v10, v11}, Lcom/fastemulator/gba/CoverUi;-><init>(Lcom/fastemulator/gba/RomListActivity;ILjava/lang/String;)V

    invoke-virtual {v0, v9}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :te
    .catch Ljava/lang/Exception; {:ts .. :te} :ce

    :nx
    add-int/lit8 v2, v2, 0x1

    goto :lp

    :ce
    move-exception v6

    add-int/lit8 v5, v5, 0x1

    goto :nx

    :end
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Capas baixadas: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " | sem capa: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/fastemulator/gba/CoverUi;

    const/4 v8, 0x2

    invoke-direct {v7, v0, v8, v6}, Lcom/fastemulator/gba/CoverUi;-><init>(Lcom/fastemulator/gba/RomListActivity;ILjava/lang/String;)V

    invoke-virtual {v0, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v7, Lcom/fastemulator/gba/CoverUi;

    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-direct {v7, v0, v8, v9}, Lcom/fastemulator/gba/CoverUi;-><init>(Lcom/fastemulator/gba/RomListActivity;ILjava/lang/String;)V

    invoke-virtual {v0, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v6, 0x0

    sput-boolean v6, Lcom/fastemulator/gba/Cover;->running:Z

    return-void
.end method
