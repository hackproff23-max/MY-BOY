.class public final Lju;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lcom/fastemulator/gba/db/RomDatabase_Impl;

.field public final b:Lhk0;

.field public final c:Ljava/util/LinkedHashMap;

.field public final d:Ljava/util/concurrent/locks/ReentrantLock;

.field public final e:Lwq;

.field public final f:Lwq;

.field public final g:Ljava/lang/Object;


# direct methods
.method public varargs constructor <init>(Lcom/fastemulator/gba/db/RomDatabase_Impl;Ljava/util/HashMap;Ljava/util/HashMap;[Ljava/lang/String;)V
    .locals 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lju;->a:Lcom/fastemulator/gba/db/RomDatabase_Impl;

    new-instance v8, Lhk0;

    iget-boolean v9, p1, Lt90;->j:Z

    new-instance v0, Liu;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v1, 0x1

    const-class v3, Lju;

    const-string v4, "notifyInvalidatedObservers"

    const-string v5, "notifyInvalidatedObservers(Ljava/util/Set;)V"

    move-object v2, p0

    invoke-direct/range {v0 .. v7}, Liu;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, v0

    move-object v0, v8

    move v5, v9

    invoke-direct/range {v0 .. v6}, Lhk0;-><init>(Lcom/fastemulator/gba/db/RomDatabase_Impl;Ljava/util/HashMap;Ljava/util/HashMap;[Ljava/lang/String;ZLiu;)V

    iput-object v0, p0, Lju;->b:Lhk0;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, p0, Lju;->c:Ljava/util/LinkedHashMap;

    new-instance v1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v1, p0, Lju;->d:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance v1, Lwq;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lwq;-><init>(Lju;I)V

    iput-object v1, p0, Lju;->e:Lwq;

    new-instance v1, Lwq;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2}, Lwq;-><init>(Lju;I)V

    iput-object v1, p0, Lju;->f:Lwq;

    new-instance v1, Ljava/util/IdentityHashMap;

    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lju;->g:Ljava/lang/Object;

    new-instance v1, Lad;

    invoke-direct {v1, p0, v2}, Lad;-><init>(Ljava/lang/Object;I)V

    iput-object v1, v0, Lhk0;->j:Lgr;

    return-void
.end method
