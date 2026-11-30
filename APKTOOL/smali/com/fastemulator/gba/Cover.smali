.class public final Lcom/fastemulator/gba/Cover;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static keys:[Ljava/lang/String;

.field public static sps:[Ljava/lang/String;

.field public static tcs:[I

.field public static hrefs:[Ljava/lang/String;

.field public static loaded:Z

.field public static running:Z

.field public static map:Ljava/util/concurrent/ConcurrentHashMap;

.field public static fast:Ljava/util/concurrent/ConcurrentHashMap;

.field public static bmp:Ljava/util/HashMap;

.field public static dir:Ljava/io/File;


# direct methods
.method public static pad(Landroid/content/Context;)I
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40e00000    # 7.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public static norm(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "(?i)\\.(gba|gbc|agb|zip|7z|rar|bin)$"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\([^)]*\\)|\\[[^\\]]*\\]"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[^a-z0-9]"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toks(Ljava/lang/String;)[Ljava/lang/String;
    .locals 3

    const-string v0, "(?i)\\.(gba|gbc|agb|zip|7z|rar|bin)$"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\([^)]*\\)|\\[[^\\]]*\\]"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[^a-z0-9]+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\bv\\d+\\b"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\b(eng|english|ptbr|pt|br|qol|full|hack|mod|beta|final|fix|fixed|patched|traducao|translated|dublado|the|and|of|a|an)\\b"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\bfire red\\b"

    const-string v2, "firered"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\bleaf green\\b"

    const-string v2, "leafgreen"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\bemr\\b"

    const-string v2, "emerald"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\bfr\\b"

    const-string v2, "firered"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\blg\\b"

    const-string v2, "leafgreen"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static file(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static lmap()V
    .locals 8

    :try_start_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/fastemulator/gba/Cover;->dir:Ljava/io/File;

    const-string v2, "map.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :out

    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    :rd
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :end

    const-string v4, "\t"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v4, v5

    const/4 v6, 0x2

    if-lt v4, v6, :rd

    sget-object v4, Lcom/fastemulator/gba/Cover;->map:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v6, 0x0

    aget-object v6, v5, v6

    const/4 v7, 0x1

    aget-object v7, v5, v7

    invoke-virtual {v4, v6, v7}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :rd

    :end
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    :out
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public static load(Landroid/content/Context;)V
    .locals 11

    sget-boolean v0, Lcom/fastemulator/gba/Cover;->loaded:Z

    if-eqz v0, :go

    return-void

    :go
    const/4 v0, 0x1

    sput-boolean v0, Lcom/fastemulator/gba/Cover;->loaded:Z

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/fastemulator/gba/Cover;->map:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/fastemulator/gba/Cover;->fast:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/fastemulator/gba/Cover;->bmp:Ljava/util/HashMap;

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Lcom/fastemulator/gba/Cover;->keys:[Ljava/lang/String;

    sput-object v1, Lcom/fastemulator/gba/Cover;->sps:[Ljava/lang/String;

    sput-object v1, Lcom/fastemulator/gba/Cover;->hrefs:[Ljava/lang/String;

    new-array v1, v0, [I

    sput-object v1, Lcom/fastemulator/gba/Cover;->tcs:[I

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "capas"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lcom/fastemulator/gba/Cover;->dir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "covers/index.txt"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    :rd
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :end

    const-string v9, "\t"

    invoke-virtual {v7, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    array-length v9, v8

    const/4 v10, 0x4

    if-lt v9, v10, :rd

    const/4 v9, 0x0

    aget-object v10, v8, v9

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v9, 0x1

    aget-object v10, v8, v9

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v9, 0x2

    aget-object v10, v8, v9

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v9, 0x3

    aget-object v10, v8, v9

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :rd

    :end
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v1, v0, [Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    new-array v2, v0, [Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    new-array v3, v0, [Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    new-array v4, v0, [I

    const/4 v7, 0x0

    :tl
    if-ge v7, v0, :td

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    aput v8, v4, v7

    add-int/lit8 v7, v7, 0x1

    goto :tl

    :td
    sput-object v1, Lcom/fastemulator/gba/Cover;->keys:[Ljava/lang/String;

    sput-object v2, Lcom/fastemulator/gba/Cover;->sps:[Ljava/lang/String;

    sput-object v3, Lcom/fastemulator/gba/Cover;->hrefs:[Ljava/lang/String;

    sput-object v4, Lcom/fastemulator/gba/Cover;->tcs:[I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :lm

    :catch_0
    move-exception v0

    :lm
    invoke-static {}, Lcom/fastemulator/gba/Cover;->lmap()V

    return-void
.end method

.method public static ex(Ljava/lang/String;)I
    .locals 4

    sget-object v0, Lcom/fastemulator/gba/Cover;->keys:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :l
    if-ge v2, v1, :no

    aget-object v3, v0, v2

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :hit

    add-int/lit8 v2, v2, 0x1

    goto :l

    :hit
    return v2

    :no
    const/4 v0, -0x1

    return v0
.end method

.method public static tik(Ljava/lang/String;)I
    .locals 7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :no

    sget-object v1, Lcom/fastemulator/gba/Cover;->keys:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x0

    :l
    if-ge v3, v2, :e

    aget-object v6, v1, v3

    invoke-virtual {v6, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :n

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v5, :take

    if-ge v0, v5, :n

    :take
    move v4, v3

    move v5, v0

    :n
    add-int/lit8 v3, v3, 0x1

    goto :l

    :e
    return v4

    :no
    const/4 v0, -0x1

    return v0
.end method

.method public static kit(Ljava/lang/String;)I
    .locals 8

    sget-object v0, Lcom/fastemulator/gba/Cover;->keys:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x0

    :l
    if-ge v2, v1, :e

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x6

    if-lt v6, v7, :n

    if-le v6, v5, :n

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :n

    move v4, v2

    move v5, v6

    :n
    add-int/lit8 v2, v2, 0x1

    goto :l

    :e
    return v4
.end method

.method public static fz(Ljava/lang/String;)I
    .locals 12

    invoke-static {p0}, Lcom/fastemulator/gba/Cover;->toks(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x2

    if-lt v1, v2, :no

    const/4 v3, 0x0

    :pp
    if-ge v3, v1, :pd

    aget-object v4, v0, v3

    const-string v5, " "

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :pp

    :pd
    sget-object v3, Lcom/fastemulator/gba/Cover;->sps:[Ljava/lang/String;

    array-length v4, v3

    sget-object v5, Lcom/fastemulator/gba/Cover;->tcs:[I

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v8, 0x0

    :li
    if-ge v6, v4, :le

    aget-object v9, v3, v6

    const/4 v10, 0x0

    const/4 v11, 0x0

    :lj
    if-ge v10, v1, :ljd

    aget-object v2, v0, v10

    invoke-virtual {v9, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :nj

    add-int/lit8 v11, v11, 0x1

    :nj
    add-int/lit8 v10, v10, 0x1

    goto :lj

    :ljd
    const/4 v2, 0x2

    if-lt v11, v2, :ni

    aget v2, v5, v6

    add-int/2addr v2, v1

    sub-int/2addr v2, v11

    const/16 v10, 0x3e8

    mul-int/2addr v10, v11

    div-int/2addr v10, v2

    if-le v10, v8, :ni

    move v8, v10

    move v7, v6

    :ni
    add-int/lit8 v6, v6, 0x1

    goto :li

    :le
    const/16 v2, 0x1f4

    if-lt v8, v2, :no

    return v7

    :no
    const/4 v7, -0x1

    return v7
.end method

.method public static header(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 8

    :try_start_0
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

    const/4 v4, 0x3

    const-string v5, "ISO-8859-1"

    invoke-direct {v0, v2, v3, v4, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object v0

    :bad
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    const/4 v0, 0x0

    return-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method

.method public static byCode(Ljava/lang/String;)I
    .locals 5

    const-string v0, "AXV:pokemonrubyversion,AXP:pokemonsapphireversion,BPR:pokemonfireredversion,BPG:pokemonleafgreenversion,BPE:pokemonemeraldversion"

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :l
    if-ge v2, v1, :no

    aget-object v3, v0, v2

    invoke-virtual {v3, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :n

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/fastemulator/gba/Cover;->ex(Ljava/lang/String;)I

    move-result v3

    return v3

    :n
    add-int/lit8 v2, v2, 0x1

    goto :l

    :no
    const/4 v0, -0x1

    return v0
.end method

.method public static idx(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)I
    .locals 3

    invoke-static {p1}, Lcom/fastemulator/gba/Cover;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :ok

    const/4 v1, -0x1

    return v1

    :ok
    invoke-static {v0}, Lcom/fastemulator/gba/Cover;->ex(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :h

    return v1

    :h
    if-eqz p2, :t

    invoke-static {p0, p2}, Lcom/fastemulator/gba/Cover;->header(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :t

    invoke-static {v2}, Lcom/fastemulator/gba/Cover;->byCode(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :t

    return v1

    :t
    invoke-static {v0}, Lcom/fastemulator/gba/Cover;->tik(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :k

    return v1

    :k
    invoke-static {v0}, Lcom/fastemulator/gba/Cover;->kit(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :f

    return v1

    :f
    invoke-static {p1}, Lcom/fastemulator/gba/Cover;->fz(Ljava/lang/String;)I

    move-result v1

    return v1
.end method

.method public static res(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    invoke-static {p0}, Lcom/fastemulator/gba/Cover;->load(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/fastemulator/gba/Cover;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :ok

    const-string v0, ""

    return-object v0

    :ok
    sget-object v1, Lcom/fastemulator/gba/Cover;->map:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :f

    check-cast v2, Ljava/lang/String;

    return-object v2

    :f
    sget-object v1, Lcom/fastemulator/gba/Cover;->fast:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :c

    check-cast v2, Ljava/lang/String;

    return-object v2

    :c
    const/4 v3, 0x0

    invoke-static {p0, p1, v3}, Lcom/fastemulator/gba/Cover;->idx(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)I

    move-result v3

    if-gez v3, :y

    const-string v2, ""

    goto :put

    :y
    sget-object v2, Lcom/fastemulator/gba/Cover;->hrefs:[Ljava/lang/String;

    aget-object v2, v2, v3

    invoke-static {v2}, Lcom/fastemulator/gba/Cover;->file(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :put
    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2
.end method

.method public static remember(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    sget-object v0, Lcom/fastemulator/gba/Cover;->map:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/fastemulator/gba/Cover;->dir:Ljava/io/File;

    const-string v2, "map.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/FileWriter;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    invoke-virtual {v1, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v2, "\t"

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/Writer;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public static fetch(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 8

    :try_start_0
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://raw.githubusercontent.com/libretro-thumbnails/Nintendo_-_Game_Boy_Advance/master/Named_Boxarts/"

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    const/16 v1, 0x3a98

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x4e20

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :bad

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/fastemulator/gba/Cover;->dir:Ljava/io/File;

    const-string v4, ".tmp"

    invoke-virtual {p1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v4, 0x2000

    new-array v4, v4, [B

    :cp
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cd

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V

    goto :cp

    :cd
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    new-instance v4, Ljava/io/File;

    sget-object v5, Lcom/fastemulator/gba/Cover;->dir:Ljava/io/File;

    invoke-direct {v4, v5, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    return v5

    :bad
    const/4 v0, 0x0

    return v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

.method public static bind(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 6

    invoke-static {p0, p2}, Lcom/fastemulator/gba/Cover;->res(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :ok

    return-void

    :ok
    sget-object v1, Lcom/fastemulator/gba/Cover;->bmp:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :dec

    check-cast v2, Landroid/graphics/Bitmap;

    goto :set

    :dec
    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/fastemulator/gba/Cover;->dir:Ljava/io/File;

    invoke-direct {v3, v4, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :ex

    return-void

    :ex
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v5, 0x4

    iput v5, v4, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-nez v2, :put

    return-void

    :put
    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :set
    const/4 v3, 0x0

    invoke-virtual {p1, v3, v3, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method
