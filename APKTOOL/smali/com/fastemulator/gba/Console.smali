.class public final Lcom/fastemulator/gba/Console;
.super Ljava/lang/Object;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fastemulator/gba/Console$GameSaveListener;
    }
.end annotation


# instance fields
.field public final a:Ljava/util/HashSet;

.field public final b:Lcom/fastemulator/gba/Link;

.field public c:Ljava/lang/String;

.field public d:Ll90;

.field public e:I

.field private nativeConsole:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    invoke-static {}, Lcom/fastemulator/gba/Console;->nativeInitIds()V

    return-void
.end method

.method public constructor <init>(JLcom/fastemulator/gba/Link;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/fastemulator/gba/Console;->a:Ljava/util/HashSet;

    iput-wide p1, p0, Lcom/fastemulator/gba/Console;->nativeConsole:J

    iput-object p3, p0, Lcom/fastemulator/gba/Console;->b:Lcom/fastemulator/gba/Link;

    return-void
.end method

.method private static native nativeInitIds()V
.end method

.method public static native setGameSaveListener(Lcom/fastemulator/gba/Console$GameSaveListener;)V
.end method


# virtual methods
.method public final a()V
    .locals 9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    const-string v2, ".sav"

    invoke-static {v0, v1, v2}, Lae0;->k(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/fastemulator/gba/Console;->b:Lcom/fastemulator/gba/Link;

    iget-object v1, v1, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x1

    if-ge v3, v5, :cond_2

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/fastemulator/gba/Console;

    if-ne v5, p0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v7, v5, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    iget-object v8, p0, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    iget v5, v5, Lcom/fastemulator/gba/Console;->e:I

    shl-int v5, v6, v5

    or-int/2addr v4, v5

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    const/4 v1, 0x4

    if-ge v2, v1, :cond_4

    shr-int v1, v4, v2

    and-int/2addr v1, v6

    if-nez v1, :cond_3

    goto :goto_3

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_4
    :goto_3
    iput v2, p0, Lcom/fastemulator/gba/Console;->e:I

    if-lez v2, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/fastemulator/gba/Console;->e:I

    add-int/2addr v0, v6

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_5
    new-instance v1, Ljava/io/File;

    const-string v2, "save"

    invoke-static {v2}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/Console;->loadBattery(Ljava/lang/String;)V

    return-void
.end method

.method public native addCheat(Ljava/lang/String;Ljava/lang/String;Z)I
.end method

.method public final b(Landroid/content/res/AssetManager;)V
    .locals 5

    :try_start_0
    const-string v0, "rom_config.ini"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/fastemulator/gba/Console;->getRomCode()[B

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    invoke-static {p1, v0}, Lch;->D(Ljava/io/InputStream;Ljava/lang/String;)Ljava/util/Properties;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_0

    goto :goto_3

    :cond_0
    const-string v0, "addon"

    invoke-virtual {p1, v0}, Ljava/util/Properties;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v1, "\\+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget-object v4, p0, Lcom/fastemulator/gba/Console;->a:Ljava/util/HashSet;

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/util/Properties;->propertyNames()Ljava/util/Enumeration;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/fastemulator/gba/Console;->setOption(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    :goto_3
    return-void
.end method

.method public final c(Ljava/lang/String;)V
    .locals 4

    iput-object p1, p0, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    :cond_0
    new-instance p1, Ll90;

    iget-object v0, p0, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p1, Ll90;->a:Ljava/lang/Object;

    new-instance v1, Ljava/io/File;

    const-string v2, "cheat"

    invoke-static {v2}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".cht"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, p1, Ll90;->c:Ljava/lang/Object;

    iput-object p1, p0, Lcom/fastemulator/gba/Console;->d:Ll90;

    invoke-virtual {p0}, Lcom/fastemulator/gba/Console;->a()V

    return-void
.end method

.method public native clearCheats()V
.end method

.method public native enableCheat(IZ)V
.end method

.method public native enableRumble(Z)V
.end method

.method public native enableSound(Z)V
.end method

.method public native getAudioSamples([SI)I
.end method

.method public native getRomCode()[B
.end method

.method public native getRomHash()Ljava/lang/String;
.end method

.method public native getRumblePattern([J)Z
.end method

.method public native loadBattery(Ljava/lang/String;)V
.end method

.method public native loadState(Ljava/lang/String;)I
.end method

.method public native loadStateFromMemory([B)I
.end method

.method public native reset(Z)V
.end method

.method public native saveBattery()V
.end method

.method public native saveState(Ljava/lang/String;)I
.end method

.method public native saveStateToMemory()[B
.end method

.method public native setGyroValue(I)V
.end method

.method public native setKeys(I)V
.end method

.method public native setOption(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public native setScreenBuffer(Ljava/nio/Buffer;)V
.end method

.method public native setSolarValue(I)V
.end method

.method public native setTiltValue(II)V
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    return-object p0
.end method
