.class public final Lc90;
.super Lsk;
.source "MyBoy"


# instance fields
.field public final synthetic d:Lcom/fastemulator/gba/db/RomDatabase_Impl;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/db/RomDatabase_Impl;)V
    .locals 2

    iput-object p1, p0, Lc90;->d:Lcom/fastemulator/gba/db/RomDatabase_Impl;

    const/4 p1, 0x2

    const-string v0, "a6619acee78650ff0576e322db8c8718"

    const-string v1, "911200f753ae16516202864445ffae2f"

    invoke-direct {p0, p1, v0, v1}, Lsk;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(Lia0;)V
    .locals 0

    const-string p0, "CREATE TABLE IF NOT EXISTS `rom_list` (`name` TEXT NOT NULL, `uri` TEXT NOT NULL, PRIMARY KEY(`name`))"

    invoke-static {p1, p0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    const-string p0, "CREATE TABLE IF NOT EXISTS `rom_patch` (`name` TEXT NOT NULL, `uri` TEXT NOT NULL, PRIMARY KEY(`name`))"

    invoke-static {p1, p0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    const-string p0, "CREATE TABLE IF NOT EXISTS room_master_table (id INTEGER PRIMARY KEY,identity_hash TEXT)"

    invoke-static {p1, p0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    const-string p0, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, \'a6619acee78650ff0576e322db8c8718\')"

    invoke-static {p1, p0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    return-void
.end method

.method public final b(Lia0;)V
    .locals 0

    const-string p0, "DROP TABLE IF EXISTS `rom_list`"

    invoke-static {p1, p0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    const-string p0, "DROP TABLE IF EXISTS `rom_patch`"

    invoke-static {p1, p0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    return-void
.end method

.method public final c(Lia0;)V
    .locals 0

    return-void
.end method

.method public final d(Lia0;)V
    .locals 4

    iget-object p0, p0, Lc90;->d:Lcom/fastemulator/gba/db/RomDatabase_Impl;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lt90;->d()Lju;

    move-result-object p0

    iget-object v0, p0, Lju;->b:Lhk0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "PRAGMA query_only"

    invoke-interface {p1, v1}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object v1

    :try_start_0
    invoke-interface {v1}, Lka0;->q()Z

    invoke-interface {v1}, Lka0;->n()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    if-nez v2, :cond_1

    const-string v1, "PRAGMA temp_store = MEMORY"

    invoke-static {p1, v1}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    const-string v1, "PRAGMA recursive_triggers = 1"

    invoke-static {p1, v1}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    const-string v1, "DROP TABLE IF EXISTS room_table_modification_log"

    invoke-static {p1, v1}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    iget-boolean v1, v0, Lhk0;->c:Z

    if-eqz v1, :cond_0

    const-string v1, "CREATE TEMP TABLE IF NOT EXISTS room_table_modification_log (table_id INTEGER PRIMARY KEY, invalidated INTEGER NOT NULL DEFAULT 0)"

    invoke-static {p1, v1}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v1, "CREATE TEMP TABLE IF NOT EXISTS room_table_modification_log (table_id INTEGER PRIMARY KEY, invalidated INTEGER NOT NULL DEFAULT 0)"

    const-string v2, "TEMP"

    const-string v3, ""

    invoke-static {v1, v2, v3}, Ltf0;->c0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    :goto_0
    iget-object p1, v0, Lhk0;->g:Lk20;

    iget-object v0, p1, Lk20;->a:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v1, 0x1

    :try_start_1
    iput-boolean v1, p1, Lk20;->d:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0

    :cond_1
    :goto_1
    iget-object p0, p0, Lju;->g:Ljava/lang/Object;

    monitor-enter p0

    monitor-exit p0

    return-void

    :catchall_1
    move-exception p0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    move-exception p1

    invoke-static {v1, p0}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public final e(Lia0;)V
    .locals 0

    return-void
.end method

.method public final f(Lia0;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lv90;->l()Llw;

    move-result-object p0

    const-string v0, "SELECT name FROM sqlite_master WHERE type = \'trigger\'"

    invoke-interface {p1, v0}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object v0

    :goto_0
    :try_start_0
    invoke-interface {v0}, Lka0;->q()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0, v2}, Lka0;->c(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Llw;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    invoke-static {p0}, Lv90;->d(Llw;)Llw;

    move-result-object p0

    invoke-virtual {p0, v2}, Llw;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p0

    :cond_1
    :goto_1
    move-object v0, p0

    check-cast v0, Ljw;

    invoke-virtual {v0}, Ljw;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljw;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "room_fts_content_sync_"

    invoke-static {v0, v1}, Ltf0;->d0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "DROP TRIGGER IF EXISTS "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    return-void

    :goto_2
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {v0, p0}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public final g(Lia0;)Lx90;
    .locals 14

    new-instance p0, Ljava/util/HashMap;

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Ljava/util/HashMap;-><init>(I)V

    new-instance v1, Lah0;

    const/4 v6, 0x0

    const/4 v7, 0x1

    const-string v2, "name"

    const-string v3, "TEXT"

    const/4 v4, 0x1

    const/4 v5, 0x1

    invoke-direct/range {v1 .. v7}, Lah0;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v2, "name"

    invoke-virtual {p0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lah0;

    const/4 v8, 0x0

    const/4 v9, 0x1

    const-string v4, "uri"

    const-string v5, "TEXT"

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v9}, Lah0;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v1, "uri"

    invoke-virtual {p0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Ljava/util/HashSet;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v6, Ldh0;

    const-string v7, "rom_list"

    invoke-direct {v6, v7, p0, v3, v5}, Ldh0;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {p1, v7}, Ldh0;->a(Lia0;Ljava/lang/String;)Ldh0;

    move-result-object p0

    invoke-virtual {v6, p0}, Ldh0;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v5, "\n Found:\n"

    if-nez v3, :cond_0

    new-instance p1, Lx90;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rom_list(com.fastemulator.gba.db.RomEntry).\n Expected:\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v4, p0}, Lx90;-><init>(ZLjava/lang/String;)V

    return-object p1

    :cond_0
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0, v0}, Ljava/util/HashMap;-><init>(I)V

    new-instance v6, Lah0;

    const/4 v11, 0x0

    const/4 v12, 0x1

    const-string v7, "name"

    const-string v8, "TEXT"

    const/4 v9, 0x1

    const/4 v10, 0x1

    invoke-direct/range {v6 .. v12}, Lah0;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {p0, v2, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v7, Lah0;

    const/4 v12, 0x0

    const/4 v13, 0x1

    const-string v8, "uri"

    const-string v9, "TEXT"

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v13}, Lah0;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {p0, v1, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v2, Ldh0;

    const-string v3, "rom_patch"

    invoke-direct {v2, v3, p0, v0, v1}, Ldh0;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {p1, v3}, Ldh0;->a(Lia0;Ljava/lang/String;)Ldh0;

    move-result-object p0

    invoke-virtual {v2, p0}, Ldh0;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    new-instance p1, Lx90;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rom_patch(com.fastemulator.gba.db.RomPatchEntry).\n Expected:\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v4, p0}, Lx90;-><init>(ZLjava/lang/String;)V

    return-object p1

    :cond_1
    new-instance p0, Lx90;

    const/4 p1, 0x1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lx90;-><init>(ZLjava/lang/String;)V

    return-object p0
.end method
