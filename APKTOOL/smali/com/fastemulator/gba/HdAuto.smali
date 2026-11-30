.class public Lcom/fastemulator/gba/HdAuto;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static i:Lcom/fastemulator/gba/HdAuto;


# instance fields
.field public a:Lcom/fastemulator/gba/EmulatorActivity;

.field public h:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/fastemulator/gba/HdAuto;->h:Landroid/os/Handler;

    return-void
.end method

# liga o timer de 15s (chamado no onResume do EmulatorActivity)
.method public static start(Lcom/fastemulator/gba/EmulatorActivity;)V
    .locals 4

    sget-object v0, Lcom/fastemulator/gba/HdAuto;->i:Lcom/fastemulator/gba/HdAuto;

    if-nez v0, :have

    new-instance v0, Lcom/fastemulator/gba/HdAuto;

    invoke-direct {v0}, Lcom/fastemulator/gba/HdAuto;-><init>()V

    sput-object v0, Lcom/fastemulator/gba/HdAuto;->i:Lcom/fastemulator/gba/HdAuto;

    :have
    iput-object p0, v0, Lcom/fastemulator/gba/HdAuto;->a:Lcom/fastemulator/gba/EmulatorActivity;

    iget-object v1, v0, Lcom/fastemulator/gba/HdAuto;->h:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v2, 0x3a98    # 15000 ms

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

# desliga o timer (chamado no onPause do EmulatorActivity)
.method public static stop()V
    .locals 2

    sget-object v0, Lcom/fastemulator/gba/HdAuto;->i:Lcom/fastemulator/gba/HdAuto;

    if-eqz v0, :ret

    iget-object v1, v0, Lcom/fastemulator/gba/HdAuto;->h:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/fastemulator/gba/HdAuto;->a:Lcom/fastemulator/gba/EmulatorActivity;

    :ret
    return-void
.end method

# slot (11..15) com o save mais antigo; slot sem arquivo conta como o mais antigo
.method public static pick(Lcom/fastemulator/gba/Console;)I
    .locals 9

    iget-object v0, p0, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    if-eqz v0, :none

    const-string v1, "save"

    invoke-static {v1}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const/16 v2, 0xb

    const/4 v3, -0x1

    const-wide v4, 0x7fffffffffffffffL

    :loop
    const/16 v6, 0x10

    if-ge v2, v6, :done

    invoke-static {v1, v0, v2}, Lcom/fastemulator/gba/SaveSlotsActivity;->a(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :missing

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    goto :cmp

    :missing
    const-wide/16 v7, 0x0

    :cmp
    cmp-long v6, v7, v4

    if-gez v6, :next

    move-wide v4, v7

    move v3, v2

    :next
    add-int/lit8 v2, v2, 0x1

    goto :loop

    :done
    return v3

    :none
    const/4 v3, -0x1

    return v3
.end method

# nome do slot na lista de carregar: "Auto 1".."Auto 5"
.method public static label(I)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Auto "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, p0, -0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

# copia o conteudo da pasta antiga para a nova (sem sobrescrever)
.method public static migrate(Ljava/io/File;Ljava/io/File;)V
    .locals 5

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cp -rn \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/.\" \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "sh"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "-c"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    aput-object v0, v1, v2

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

# raiz de todos os dados: /storage/emulated/0/MY-BOY (se tiver "acesso a todos os
# arquivos"); senao devolve a pasta antiga (Android/data/...), como antes
.method public static root(Ljava/io/File;)Ljava/io/File;
    .locals 5

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :ret_old

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-eqz v0, :ret_old

    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "MY-BOY"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :have

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :ret_old

    :have
    invoke-virtual {v0}, Ljava/io/File;->canWrite()Z

    move-result v1

    if-eqz v1, :ret_old

    new-instance v1, Ljava/io/File;

    const-string v2, ".migrado"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :done

    if-eqz p0, :mark

    invoke-static {p0, v0}, Lcom/fastemulator/gba/HdAuto;->migrate(Ljava/io/File;Ljava/io/File;)V

    :mark
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z

    :done
    return-object v0

    :ret_old
    return-object p0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    return-object p0
.end method


# virtual methods
.method private final tick(Lcom/fastemulator/gba/EmulatorActivity;)V
    .locals 6

    iget-object v0, p1, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v1, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    if-eqz v1, :ret

    iget-object v0, v0, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :ret

    iget-object v3, p1, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    if-eqz v3, :ret

    iget-boolean v4, v3, Lhm;->o:Z

    if-eqz v4, :ret

    iget v4, v3, Lhm;->p:I

    if-ne v4, v2, :ret

    invoke-static {v1}, Lcom/fastemulator/gba/HdAuto;->pick(Lcom/fastemulator/gba/Console;)I

    move-result v4

    if-ltz v4, :ret

    invoke-virtual {p1, v1, v4}, Lcom/fastemulator/gba/EmulatorActivity;->z(Lcom/fastemulator/gba/Console;I)V

    :ret
    return-void
.end method

.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/fastemulator/gba/HdAuto;->a:Lcom/fastemulator/gba/EmulatorActivity;

    if-eqz v0, :out

    :try_start_0
    invoke-direct {p0, v0}, Lcom/fastemulator/gba/HdAuto;->tick(Lcom/fastemulator/gba/EmulatorActivity;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :resched

    :catch_0
    move-exception v0

    :resched
    iget-object v0, p0, Lcom/fastemulator/gba/HdAuto;->h:Landroid/os/Handler;

    const-wide/16 v2, 0x3a98    # 15000 ms

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :out
    return-void
.end method



# cria as subpastas (cheat, save) dentro da raiz atual (MY-BOY se tiver
# "acesso a todos os arquivos")
.method public static dirs()V
    .locals 2

    :ts
    sget-object v0, Lch;->h:Ljava/io/File;

    if-eqz v0, :out

    const-string v0, "cheat"

    invoke-static {v0}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    const-string v0, "save"

    invoke-static {v0}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    :out
    return-void

    :te
    .catch Ljava/lang/Throwable; {:ts .. :te} :ce

    :ce
    move-exception v0

    return-void
.end method
