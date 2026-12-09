.class public final Lcom/fastemulator/gba/MbRecent;
.super Ljava/lang/Object;
.source "MyBoy"


# Anota quando cada jogo foi aberto pela lista (chave = nome do jogo).
.method public static mark(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 4

    :try_start_0
    const-string v0, "mb_recent"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :mb_c

    :mb_c
    return-void
.end method

# Save de bateria (<nome>.sav) como reserva quando nao existe save state.
.method public static sav(Ljava/lang/String;)Ljava/io/File;
    .locals 4

    :try_start_0
    const-string v0, "save"

    invoke-static {v0}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const-string v2, ".sav"

    invoke-virtual {p0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :mb_no

    return-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :mb_no

    :mb_no
    const/4 v0, 0x0

    return-object v0
.end method

# Indices (posicoes no adapter) dos 10 jogos mais recentes, do mais novo pro mais velho.
# Tempo = quando abriu pela lista; se nunca abriu, usa a hora do ultimo save do jogo.
.method public static build(Landroid/content/Context;[Ljava/lang/String;)[I
    .locals 14

    const-string v0, "mb_recent"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    array-length v2, p1

    new-array v3, v2, [J

    const/4 v5, 0x0

    :mb_tl
    if-ge v5, v2, :mb_td

    aget-object v6, p1, v5

    const-wide/16 v7, 0x0

    invoke-interface {v0, v6, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v1, v7, v9

    if-gtz v1, :mb_put

    :try_start_0
    invoke-static {v6}, Lcom/fastemulator/gba/MbRow;->latest(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :mb_have

    const/16 v4, 0x2e

    invoke-virtual {v6, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    if-ltz v4, :mb_put

    const/4 v1, 0x0

    invoke-virtual {v6, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/fastemulator/gba/MbRow;->latest(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :mb_put

    :mb_have
    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :mb_put

    :mb_put
    aput-wide v7, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :mb_tl

    :mb_td
    const/16 v4, 0xa

    new-array v4, v4, [I

    const/4 v5, 0x0

    :mb_pick
    const/16 v6, 0xa

    if-ge v5, v6, :mb_pdone

    const/4 v6, -0x1

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    :mb_scan
    if-ge v9, v2, :mb_sdone

    aget-wide v10, v3, v9

    cmp-long v1, v10, v7

    if-lez v1, :mb_snx

    move v6, v9

    move-wide v7, v10

    :mb_snx
    add-int/lit8 v9, v9, 0x1

    goto :mb_scan

    :mb_sdone
    if-ltz v6, :mb_pdone

    aput v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    const-wide/16 v10, 0x0

    aput-wide v10, v3, v6

    goto :mb_pick

    :mb_pdone
    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v4

    return-object v4
.end method

# Titulo da lista: "Recentes" na aba Recentes, "Meus Jogos" nas demais.
.method public static title(Lcom/fastemulator/gba/RomListActivity;)V
    .locals 3

    const-string v0, "mb_title"

    invoke-static {p0, v0}, Lcom/fastemulator/gba/Cat;->fid(Lcom/fastemulator/gba/RomListActivity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :mb_end

    check-cast v0, Landroid/widget/TextView;

    sget v1, Lcom/fastemulator/gba/Cat;->cur:I

    const/16 v2, 0x63

    if-ne v1, v2, :mb_all

    const-string v1, "Recentes"

    goto :mb_set

    :mb_all
    const-string v1, "Meus Jogos"

    :mb_set
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :mb_end
    return-void
.end method
