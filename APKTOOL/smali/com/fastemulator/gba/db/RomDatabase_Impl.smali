.class public final Lcom/fastemulator/gba/db/RomDatabase_Impl;
.super Lcom/fastemulator/gba/db/RomDatabase;
.source "MyBoy"


# instance fields
.field public volatile l:Ll90;

.field public volatile m:Lm90;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/fastemulator/gba/db/RomDatabase;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lju;
    .locals 5

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, v1}, Ljava/util/HashMap;-><init>(I)V

    new-instance v1, Lju;

    const-string v3, "rom_list"

    const-string v4, "rom_patch"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, p0, v0, v2, v3}, Lju;-><init>(Lcom/fastemulator/gba/db/RomDatabase_Impl;Ljava/util/HashMap;Ljava/util/HashMap;[Ljava/lang/String;)V

    return-object v1
.end method

.method public final b()Lsk;
    .locals 1

    new-instance v0, Lc90;

    invoke-direct {v0, p0}, Lc90;-><init>(Lcom/fastemulator/gba/db/RomDatabase_Impl;)V

    return-object v0
.end method

.method public final c(Ljava/util/LinkedHashMap;)Ljava/util/List;
    .locals 0

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    new-instance p1, Lb90;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public final e()Ljava/util/Set;
    .locals 0

    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method public final f()Ljava/util/Map;
    .locals 2

    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const-class v1, Ll90;

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-class v1, Lm90;

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public final l()Ll90;
    .locals 3

    iget-object v0, p0, Lcom/fastemulator/gba/db/RomDatabase_Impl;->l:Ll90;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/fastemulator/gba/db/RomDatabase_Impl;->l:Ll90;

    return-object p0

    :cond_0
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/fastemulator/gba/db/RomDatabase_Impl;->l:Ll90;

    if-nez v0, :cond_1

    new-instance v0, Ll90;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p0, v0, Ll90;->a:Ljava/lang/Object;

    new-instance v1, Lk90;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lk90;-><init>(I)V

    iput-object v1, v0, Ll90;->b:Ljava/lang/Object;

    new-instance v1, Lb60;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Lb60;-><init>(I)V

    iput-object v1, v0, Ll90;->c:Ljava/lang/Object;

    iput-object v0, p0, Lcom/fastemulator/gba/db/RomDatabase_Impl;->l:Ll90;

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/fastemulator/gba/db/RomDatabase_Impl;->l:Ll90;

    monitor-exit p0

    return-object v0

    :goto_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public final m()Lm90;
    .locals 1

    iget-object v0, p0, Lcom/fastemulator/gba/db/RomDatabase_Impl;->m:Lm90;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/fastemulator/gba/db/RomDatabase_Impl;->m:Lm90;

    return-object p0

    :cond_0
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/fastemulator/gba/db/RomDatabase_Impl;->m:Lm90;

    if-nez v0, :cond_1

    new-instance v0, Lm90;

    invoke-direct {v0, p0}, Lm90;-><init>(Lcom/fastemulator/gba/db/RomDatabase_Impl;)V

    iput-object v0, p0, Lcom/fastemulator/gba/db/RomDatabase_Impl;->m:Lm90;

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/fastemulator/gba/db/RomDatabase_Impl;->m:Lm90;

    monitor-exit p0

    return-object v0

    :goto_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
