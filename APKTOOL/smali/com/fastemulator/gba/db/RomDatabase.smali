.class public abstract Lcom/fastemulator/gba/db/RomDatabase;
.super Lt90;
.source "MyBoy"


# static fields
.field public static volatile k:Lcom/fastemulator/gba/db/RomDatabase;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lt90;-><init>()V

    return-void
.end method

.method public static k(Landroid/content/ContextWrapper;)Lcom/fastemulator/gba/db/RomDatabase;
    .locals 2

    sget-object v0, Lcom/fastemulator/gba/db/RomDatabase;->k:Lcom/fastemulator/gba/db/RomDatabase;

    if-nez v0, :cond_2

    const-class v0, Lcom/fastemulator/gba/db/RomDatabase;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/fastemulator/gba/db/RomDatabase;->k:Lcom/fastemulator/gba/db/RomDatabase;

    if-nez v1, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "rom_database"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Llf0;->j0(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Lq90;

    invoke-direct {v1, p0}, Lq90;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lq90;->a()Lt90;

    move-result-object p0

    check-cast p0, Lcom/fastemulator/gba/db/RomDatabase;

    sput-object p0, Lcom/fastemulator/gba/db/RomDatabase;->k:Lcom/fastemulator/gba/db/RomDatabase;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    const-string p0, "Cannot build a database with null or empty name. If you are trying to create an in memory database, use Room.inMemoryDatabaseBuilder"

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    monitor-exit v0

    goto :goto_2

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_2
    :goto_2
    sget-object p0, Lcom/fastemulator/gba/db/RomDatabase;->k:Lcom/fastemulator/gba/db/RomDatabase;

    return-object p0
.end method


# virtual methods
.method public abstract l()Ll90;
.end method

.method public abstract m()Lm90;
.end method
