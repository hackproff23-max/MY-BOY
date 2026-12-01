.class public Lcom/fastemulator/gba/HdBase;
.super Ljava/lang/Object;
.source "MyBoy"

.implements Ljava/lang/Runnable;


# static fields
.field public static codes:Ljava/util/HashMap;

.field public static info:Ljava/util/concurrent/ConcurrentHashMap;

.field public static started:Z


# instance fields
.field public c:Landroid/content/Context;

.field public a:Lcom/fastemulator/gba/CatAdapter;

.field public m:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/fastemulator/gba/HdBase;->info:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/fastemulator/gba/CatAdapter;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fastemulator/gba/HdBase;->c:Landroid/content/Context;

    iput-object p2, p0, Lcom/fastemulator/gba/HdBase;->a:Lcom/fastemulator/gba/CatAdapter;

    iput p3, p0, Lcom/fastemulator/gba/HdBase;->m:I

    return-void
.end method

# "Fulano (USA) (Rev 1)" -> "Fulano"
.method public static shortn(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "\\s*\\([^)]*\\)"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

# nome do arquivo de cheat que o HdCheats grava
.method public static cht(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :nd

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :nd
    const-string v0, ".cht"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

# texto entre as aspas da linha
.method public static q(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/16 v0, 0x22

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    if-gt v2, v1, :ok

    const-string v0, ""

    return-object v0

    :ok
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

# serial "AGB-BPRE-USA" -> BPRE ; "BPRE" -> BPRE ; senao null
# acha serial "XXX" em qualquer ponto da linha (vale para "rom ( ... serial "AGB-XXXX-USA" )")
.method public static ser(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "serial \""

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :no

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v1, v2

    const/16 v2, 0x22

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-gt v2, v1, :ok

    :no
    const/4 v0, 0x0

    return-object v0

    :ok
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static cd(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "AGB-"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v1, :nop

    const/16 v1, 0x8

    if-lt v2, v1, :nop

    const/4 v1, 0x4

    const/16 v2, 0x8

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :nop
    const/4 v1, 0x4

    if-ne v2, v1, :no

    return-object p0

    :no
    const/4 v0, 0x0

    return-object v0
.end method

# true = pular (beta, proto, demo...)
.method public static skip(Ljava/lang/String;)Z
    .locals 3

    const-string v0, "(Beta,(Proto,(Demo,(Sample,(Kiosk,(Unl"

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :l
    if-ge v2, v1, :no

    aget-object v3, v0, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :yes

    add-int/lit8 v2, v2, 0x1

    goto :l

    :yes
    const/4 v0, 0x1

    return v0

    :no
    const/4 v0, 0x0

    return v0
.end method

# codigo de 4 letras do cabecalho da ROM (offset 0xAC), le dentro de zip tambem
.method public static code(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 8

    :try_start_0
    if-eqz p1, :bad0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-direct {v1, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 v0, 0x10

    invoke-virtual {v1, v0}, Ljava/io/BufferedInputStream;->mark(I)V

    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->read()I

    move-result v2

    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->read()I

    move-result v3

    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->reset()V

    const/16 v0, 0x50

    if-ne v2, v0, :raw

    const/16 v0, 0x4b

    if-ne v3, v0, :raw

    new-instance v0, Ljava/util/zip/ZipInputStream;

    invoke-direct {v0, v1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-object v1, v0

    :raw
    const/16 v0, 0xb0

    new-array v2, v0, [B

    const/4 v3, 0x0

    :rl
    if-ge v3, v0, :rd

    sub-int v4, v0, v3

    invoke-virtual {v1, v2, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    if-ltz v4, :bad

    add-int/2addr v3, v4

    goto :rl

    :rd
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    new-instance v0, Ljava/lang/String;

    const/16 v3, 0xac

    const/4 v4, 0x4

    const-string v5, "ISO-8859-1"

    invoke-direct {v0, v2, v3, v4, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object v0

    :bad
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :bad0
    const/4 v0, 0x0

    return-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method

# le o DAT baixado e monta CODIGO -> "chave\tnome"
.method public static parse(Ljava/lang/String;Ljava/util/HashMap;Ljava/io/File;)V
    .locals 11

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :lp
    if-ge v3, v2, :end

    aget-object v5, v1, v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, "game"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :nm

    const/4 v4, 0x0

    goto :lp

    :nm
    const-string v6, "name \""

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :sr

    if-nez v4, :lp

    invoke-static {v5}, Lcom/fastemulator/gba/HdBase;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :lp

    :sr
    if-eqz v4, :lp

    invoke-static {v5}, Lcom/fastemulator/gba/HdBase;->ser(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :lp

    invoke-static {v6}, Lcom/fastemulator/gba/HdBase;->cd(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :lp

    invoke-virtual {p1, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :lp

    invoke-static {v4}, Lcom/fastemulator/gba/HdBase;->skip(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :lp

    invoke-static {v4}, Lcom/fastemulator/gba/Cover;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "\t"

    invoke-virtual {v7, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1, v6, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :lp

    :end
    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result v1

    if-nez v1, :wr

    return-void

    :wr
    :try_start_0
    new-instance v1, Ljava/io/FileWriter;

    invoke-direct {v1, p2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/Writer;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

# carrega a tabela de codigos (arquivo local; se nao existir baixa o DAT do libretro)
.method public static ensure(Landroid/content/Context;)V
    .locals 8

    sget-object v0, Lcom/fastemulator/gba/HdBase;->codes:Ljava/util/HashMap;

    if-eqz v0, :go

    return-void

    :go
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/fastemulator/gba/Cover;->dir:Ljava/io/File;

    const-string v3, "gba_codes.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :net

    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    :rd
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :rend

    const-string v4, "\t"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v5, v3

    const/4 v6, 0x3

    if-lt v5, v6, :rd

    const/4 v5, 0x1

    aget-object v5, v3, v5

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    aget-object v6, v3, v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aget-object v6, v3, v6

    invoke-virtual {v0, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :rd

    :rend
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    sput-object v0, Lcom/fastemulator/gba/HdBase;->codes:Ljava/util/HashMap;

    return-void

    :net
    const-string v2, "https://raw.githubusercontent.com/libretro/libretro-database/master/metadat/no-intro/Nintendo%20-%20Game%20Boy%20Advance.dat"

    invoke-static {v2}, Lcom/fastemulator/gba/HdCheats;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :fail

    invoke-static {v2, v0, v1}, Lcom/fastemulator/gba/HdBase;->parse(Ljava/lang/String;Ljava/util/HashMap;Ljava/io/File;)V

    sput-object v0, Lcom/fastemulator/gba/HdBase;->codes:Ljava/util/HashMap;

    :fail
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

# acrescenta uma entrada nova (chave, nome) nas tabelas de capas; devolve o indice
.method public static add(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    sget-object v0, Lcom/fastemulator/gba/Cover;->keys:[Ljava/lang/String;

    array-length v1, v0

    add-int/lit8 v2, v1, 0x1

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    aput-object p0, v0, v1

    sget-object v3, Lcom/fastemulator/gba/Cover;->hrefs:[Ljava/lang/String;

    invoke-static {v3, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    const-string v4, ".png"

    invoke-virtual {p1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    sget-object v4, Lcom/fastemulator/gba/Cover;->sps:[Ljava/lang/String;

    invoke-static {v4, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    const-string v2, " "

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v4, v1

    sget-object p0, Lcom/fastemulator/gba/Cover;->tcs:[I

    add-int/lit8 v2, v1, 0x1

    invoke-static {p0, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p0

    const/4 v2, 0x1

    aput v2, p0, v1

    sput-object v0, Lcom/fastemulator/gba/Cover;->keys:[Ljava/lang/String;

    sput-object v3, Lcom/fastemulator/gba/Cover;->hrefs:[Ljava/lang/String;

    sput-object v4, Lcom/fastemulator/gba/Cover;->sps:[Ljava/lang/String;

    sput-object p0, Lcom/fastemulator/gba/Cover;->tcs:[I

    return v1
.end method

# usado pelo HdCheats: tenta o jeito antigo; se falhar, descobre a ROM base pelo codigo do cabecalho
.method public static idx(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)I
    .locals 6

    invoke-static {p0, p1, p2}, Lcom/fastemulator/gba/Cover;->idx(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)I

    move-result v0

    if-ltz v0, :t

    return v0

    :t
    :try_start_0
    if-nez p2, :u

    goto :no

    :u
    invoke-static {p0}, Lcom/fastemulator/gba/Cover;->load(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/fastemulator/gba/HdBase;->ensure(Landroid/content/Context;)V

    invoke-static {p0, p2}, Lcom/fastemulator/gba/HdBase;->code(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :no

    sget-object v2, Lcom/fastemulator/gba/HdBase;->codes:Ljava/util/HashMap;

    if-eqz v2, :no

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :no

    check-cast v2, Ljava/lang/String;

    const-string v3, "\t"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v4, v2, v3

    const/4 v3, 0x1

    aget-object v5, v2, v3

    invoke-static {v4}, Lcom/fastemulator/gba/Cover;->ex(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :ret

    invoke-static {v4, v5}, Lcom/fastemulator/gba/HdBase;->add(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    :ret
    return v0

    :no
    const/4 v0, -0x1

    return v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const/4 v0, -0x1

    return v0
.end method

# chamado pelo CatAdapter em cada linha: mostra "Base: ... | Cheats: ..." embaixo do titulo
.method public static decorate(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Lcom/fastemulator/gba/CatAdapter;)V
    .locals 9

    :try_start_0
    sget-boolean v0, Lcom/fastemulator/gba/HdBase;->started:Z

    if-nez v0, :go

    const/4 v0, 0x1

    sput-boolean v0, Lcom/fastemulator/gba/HdBase;->started:Z

    new-instance v0, Lcom/fastemulator/gba/HdBase;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p3, v2}, Lcom/fastemulator/gba/HdBase;-><init>(Landroid/content/Context;Lcom/fastemulator/gba/CatAdapter;I)V

    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :go
    sget-object v0, Lcom/fastemulator/gba/HdBase;->info:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :have

    return-void

    :have
    check-cast v0, Ljava/lang/String;

    const-string v1, "cheat"

    invoke-static {v1}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-static {p2}, Lcom/fastemulator/gba/HdBase;->cht(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :pend

    const-string v2, "  |  Cheats: baixados"

    goto :cat

    :pend
    const-string v2, "  |  Cheats: pendente"

    :cat
    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v1, 0x1020014

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/TextView;

    if-nez v2, :tv

    return-void

    :tv
    new-instance v2, Landroid/text/SpannableStringBuilder;

    invoke-direct {v2, p2}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-virtual {v2, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    const v6, 0xffa56bff

    invoke-direct {v5, v6}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v6, 0x21

    invoke-virtual {v2, v5, v3, v4, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    new-instance v5, Landroid/text/style/RelativeSizeSpan;

    const v7, 0x3f4ccccd    # 0.8f

    invoke-direct {v5, v7}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {v2, v5, v3, v4, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setMaxLines(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method private final work()V
    .locals 10

    iget-object v0, p0, Lcom/fastemulator/gba/HdBase;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/fastemulator/gba/Cover;->load(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/fastemulator/gba/HdBase;->ensure(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/fastemulator/gba/HdBase;->a:Lcom/fastemulator/gba/CatAdapter;

    invoke-virtual {v1}, Lcom/fastemulator/gba/CatAdapter;->all()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :lp
    if-ge v3, v2, :done

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v4, Ld90;

    iget-object v4, v4, Ld90;->b:Landroid/net/Uri;

    invoke-static {v0, v4}, Lcom/fastemulator/gba/HdBase;->code(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "Base: não identificada"

    if-eqz v6, :put

    sget-object v8, Lcom/fastemulator/gba/HdBase;->codes:Ljava/util/HashMap;

    if-eqz v8, :put

    invoke-virtual {v8, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :put

    check-cast v8, Ljava/lang/String;

    const-string v9, "\t"

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    aget-object v8, v8, v9

    invoke-static {v8}, Lcom/fastemulator/gba/HdBase;->shortn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "Base: "

    invoke-virtual {v9, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :put
    sget-object v8, Lcom/fastemulator/gba/HdBase;->info:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v8, v5, v7}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :lp

    :done
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/fastemulator/gba/HdBase;

    iget-object v3, p0, Lcom/fastemulator/gba/HdBase;->a:Lcom/fastemulator/gba/CatAdapter;

    const/4 v4, 0x1

    invoke-direct {v2, v0, v3, v4}, Lcom/fastemulator/gba/HdBase;-><init>(Landroid/content/Context;Lcom/fastemulator/gba/CatAdapter;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    :try_start_0
    iget v0, p0, Lcom/fastemulator/gba/HdBase;->m:I

    if-nez v0, :ui

    invoke-direct {p0}, Lcom/fastemulator/gba/HdBase;->work()V

    return-void

    :ui
    iget-object v0, p0, Lcom/fastemulator/gba/HdBase;->a:Lcom/fastemulator/gba/CatAdapter;

    invoke-virtual {v0}, Lcom/fastemulator/gba/CatAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method
