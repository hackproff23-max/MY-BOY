.class public final Lcom/fastemulator/gba/HdRename;
.super Ljava/lang/Object;
.source "MyBoy"

.implements Ljava/lang/Runnable;


.field public final a:Lcom/fastemulator/gba/RomListActivity;

.field public final o:Ljava/util/ArrayList;

.field public final f:Ljava/util/ArrayList;


.method public constructor <init>(Lcom/fastemulator/gba/RomListActivity;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fastemulator/gba/HdRename;->a:Lcom/fastemulator/gba/RomListActivity;

    iput-object p2, p0, Lcom/fastemulator/gba/HdRename;->o:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/fastemulator/gba/HdRename;->f:Ljava/util/ArrayList;

    return-void
.end method

.method public static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v1, " "

    :lp
    const-string v0, "\\([^()]*\\)"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    move-object p0, v0

    if-eqz v2, :lp

    const-string v0, "-"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s+"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

# p0 = nome de arquivo, p1 = nome da ROM sem extensao
.method public static side(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :ok

    const/4 v0, 0x0

    return v0

    :ok
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "sav\\d*|st\\d+(\\.png)?|cht"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static has(Ljava/io/File;Ljava/lang/String;)Z
    .locals 4

    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :no

    array-length v1, v0

    const/4 v2, 0x0

    :lp
    if-ge v2, v1, :no

    aget-object v3, v0, v2

    invoke-static {v3, p1}, Lcom/fastemulator/gba/HdRename;->side(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :nx

    const/4 v0, 0x1

    return v0

    :nx
    add-int/lit8 v2, v2, 0x1

    goto :lp

    :no
    const/4 v0, 0x0

    return v0
.end method

# leva saves/estados/cheats de um nome para o outro, sem sobrescrever
.method public static move(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :end

    array-length v1, v0

    const/4 v2, 0x0

    :lp
    if-ge v2, v1, :end

    aget-object v3, v0, v2

    invoke-static {v3, p1}, Lcom/fastemulator/gba/HdRename;->side(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :nx

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :nx

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :nx
    add-int/lit8 v2, v2, 0x1

    goto :lp

    :end
    return-void
.end method

# nome livre: nao usado por outra ROM da lista, arquivo da pasta, save ou cheat
.method public static free(Ljava/util/HashSet;Ljava/io/File;Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :no

    const-string v1, ".gba,.zip,.sav"

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    move v2, v0

    :lp
    array-length v3, v1

    if-ge v2, v3, :dirs

    aget-object v3, v1, v2

    invoke-virtual {p2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :no

    add-int/lit8 v2, v2, 0x1

    goto :lp

    :dirs
    const-string v1, "save"

    invoke-static {v1}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1, p2}, Lcom/fastemulator/gba/HdRename;->has(Ljava/io/File;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :no

    const-string v1, "cheat"

    invoke-static {v1}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1, p2}, Lcom/fastemulator/gba/HdRename;->has(Ljava/io/File;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :no

    const/4 v0, 0x1

    :no
    return v0
.end method

# o patch IPS/UPS fica registrado pelo nome da ROM: registra tambem no nome novo
.method public static patch(Lcom/fastemulator/gba/RomListActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    :ts
    invoke-static {p0}, Lcom/fastemulator/gba/db/RomDatabase;->k(Landroid/content/ContextWrapper;)Lcom/fastemulator/gba/db/RomDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fastemulator/gba/db/RomDatabase;->m()Lm90;

    move-result-object v0

    iget-object v0, v0, Lm90;->d:Ljava/lang/Object;

    check-cast v0, Lcom/fastemulator/gba/db/RomDatabase_Impl;

    new-instance v1, Li90;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Li90;-><init>(Ljava/lang/String;I)V

    const/4 v3, 0x0

    invoke-static {v0, v2, v3, v1}, Lv90;->H(Lt90;ZZLir;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ln90;

    if-eqz v0, :te

    new-instance v1, Lrn;

    iget-object v2, v0, Ln90;->b:Landroid/net/Uri;

    invoke-direct {v1, v2}, Lrn;-><init>(Landroid/net/Uri;)V

    const-string v2, ".ips"

    invoke-virtual {p2, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lrn;->c:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/fastemulator/gba/RomListActivity;->i(Lrn;)V

    :te
    .catch Ljava/lang/Throwable; {:ts .. :te} :ce

    return-void

    :ce
    move-exception v0

    return-void
.end method

# roda na thread da busca, depois que todas as ROMs entraram na lista
.method public static go(Lcom/fastemulator/gba/RomListActivity;)V
    .locals 15

    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    instance-of v1, v0, Lcom/fastemulator/gba/CatAdapter;

    if-nez v1, :ok

    return-void

    :ok
    check-cast v0, Lcom/fastemulator/gba/CatAdapter;

    invoke-virtual {v0}, Lcom/fastemulator/gba/CatAdapter;->all()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    const/4 v2, 0x0

    :names
    if-ge v2, v1, :namesdone

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :names

    :namesdone
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    :lp
    if-ge v2, v1, :end

    :ts
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ld90;

    iget-object v7, v6, Ld90;->b:Landroid/net/Uri;

    if-eqz v7, :nx

    invoke-virtual {v7}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v8

    const-string v9, "file"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :nx

    invoke-virtual {v7}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v8

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :nx

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const/16 v8, 0x2e

    invoke-virtual {v9, v8}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v10

    if-lez v10, :nx

    invoke-virtual {v9, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    const-string v11, ".gba"

    invoke-virtual {v8, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :rom

    const-string v11, ".zip"

    invoke-virtual {v8, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :nx

    :rom
    const/4 v11, 0x0

    invoke-virtual {v9, v11, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    iget-object v10, v6, Ld90;->a:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :nx

    invoke-static {v9}, Lcom/fastemulator/gba/HdRename;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-eqz v11, :nx

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :nx

    const-string v11, "."

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :nx

    invoke-virtual {v7}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v11

    move-object v12, v10

    const/4 v13, 0x2

    :try_name
    invoke-static {v3, v11, v12}, Lcom/fastemulator/gba/HdRename;->free(Ljava/util/HashSet;Ljava/io/File;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :got

    const/16 v14, 0x63

    if-gt v13, v14, :nx

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    add-int/lit8 v13, v13, 0x1

    goto :try_name

    :got
    invoke-virtual {v12, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v11, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7, v10}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :nx

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v8, "save"

    invoke-static {v8}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    invoke-static {v8, v9, v12}, Lcom/fastemulator/gba/HdRename;->move(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    const-string v8, "cheat"

    invoke-static {v8}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    invoke-static {v8, v9, v12}, Lcom/fastemulator/gba/HdRename;->move(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v11, v9, v12}, Lcom/fastemulator/gba/HdRename;->move(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v9, v12}, Lcom/fastemulator/gba/HdRename;->patch(Lcom/fastemulator/gba/RomListActivity;Ljava/lang/String;Ljava/lang/String;)V

    # apaga o nome antigo do banco
    iget-object v8, p0, Lcom/fastemulator/gba/RomListActivity;->d:Lcom/fastemulator/gba/RomListActivity$c;

    new-instance v9, Lh90;

    const/4 v10, 0x0

    invoke-direct {v9, v8, v6, v10}, Lh90;-><init>(Lcom/fastemulator/gba/RomListActivity$c;Ld90;I)V

    iget-object v8, v8, Lcom/fastemulator/gba/RomListActivity$c;->c:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v8, v9}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :te
    .catch Ljava/lang/Throwable; {:ts .. :te} :ce

    :nx
    add-int/lit8 v2, v2, 0x1

    goto :lp

    :ce
    move-exception v6

    goto :nx

    :end
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :ret

    new-instance v0, Lcom/fastemulator/gba/HdRename;

    invoke-direct {v0, p0, v4, v5}, Lcom/fastemulator/gba/HdRename;-><init>(Lcom/fastemulator/gba/RomListActivity;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :ret
    return-void
.end method

# atualiza a lista na tela
.method public final run()V
    .locals 9

    :ts
    iget-object v0, p0, Lcom/fastemulator/gba/HdRename;->a:Lcom/fastemulator/gba/RomListActivity;

    iget-object v1, v0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    iget-object v3, p0, Lcom/fastemulator/gba/HdRename;->o:Ljava/util/ArrayList;

    :rm
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :rmd

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/ArrayAdapter;->remove(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :rm

    :rmd
    invoke-virtual {v1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, p0, Lcom/fastemulator/gba/HdRename;->f:Ljava/util/ArrayList;

    const/4 v2, 0x0

    :ad
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v2, v5, :add

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v8, ".zip"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    const-string v8, "application/octet-stream"

    if-eqz v7, :mime

    const-string v8, "application/zip"

    :mime
    invoke-static {v0, v3, v5, v6, v8}, Lcom/fastemulator/gba/HdScan;->add(Lcom/fastemulator/gba/RomListActivity;Landroid/content/ContentResolver;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :ad

    :add
    invoke-virtual {v1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    invoke-virtual {v0}, Lcom/fastemulator/gba/RomListActivity;->l()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ROMs renomeadas: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v0, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    :te
    .catch Ljava/lang/Throwable; {:ts .. :te} :ce

    return-void

    :ce
    move-exception v0

    return-void
.end method
