.class public final Lcom/fastemulator/gba/LogoDb;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static keys:[Ljava/lang/String;

.field public static files:[Ljava/lang/String;

.field public static cache:Ljava/util/HashMap;

.field public static miss:Ljava/util/HashSet;

.field public static loaded:Z


# direct methods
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

.method public static load(Landroid/content/Context;)V
    .locals 8

    sget-boolean v0, Lcom/fastemulator/gba/LogoDb;->loaded:Z

    if-eqz v0, :go

    return-void

    :go
    const/4 v0, 0x1

    sput-boolean v0, Lcom/fastemulator/gba/LogoDb;->loaded:Z

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/fastemulator/gba/LogoDb;->cache:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/fastemulator/gba/LogoDb;->miss:Ljava/util/HashSet;

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Lcom/fastemulator/gba/LogoDb;->keys:[Ljava/lang/String;

    sput-object v1, Lcom/fastemulator/gba/LogoDb;->files:[Ljava/lang/String;

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "logos/index.txt"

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

    :rd
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :end

    const/16 v6, 0x9

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-ltz v6, :rd

    const/4 v7, 0x0

    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :rd

    :end
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v1, v0, [Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    new-array v2, v0, [Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    sput-object v1, Lcom/fastemulator/gba/LogoDb;->keys:[Ljava/lang/String;

    sput-object v2, Lcom/fastemulator/gba/LogoDb;->files:[Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public static idx(Ljava/lang/String;)I
    .locals 8

    sget-object v0, Lcom/fastemulator/gba/LogoDb;->keys:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :ex
    if-ge v2, v1, :p2

    aget-object v3, v0, v2

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :hit

    add-int/lit8 v2, v2, 0x1

    goto :ex

    :hit
    return v2

    :p2
    const/4 v2, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x0

    :l2
    if-ge v2, v1, :e2

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x5

    if-lt v6, v7, :n2

    if-le v6, v5, :n2

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :n2

    move v4, v2

    move v5, v6

    :n2
    add-int/lit8 v2, v2, 0x1

    goto :l2

    :e2
    if-ltz v4, :p3

    return v4

    :p3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x8

    if-lt v6, v7, :none

    const/4 v2, 0x0

    const/4 v5, 0x0

    :l3
    if-ge v2, v1, :e3

    aget-object v3, v0, v2

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :n3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v5, :take

    if-ge v7, v5, :n3

    :take
    move v4, v2

    move v5, v7

    :n3
    add-int/lit8 v2, v2, 0x1

    goto :l3

    :e3
    return v4

    :none
    const/4 v4, -0x1

    return v4
.end method

.method public static img(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "logos/"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method

.method public static get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 6

    invoke-static {p0}, Lcom/fastemulator/gba/LogoDb;->load(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/fastemulator/gba/LogoDb;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :ok

    const/4 v0, 0x0

    return-object v0

    :ok
    sget-object v1, Lcom/fastemulator/gba/LogoDb;->cache:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :nc

    check-cast v2, Landroid/graphics/Bitmap;

    return-object v2

    :nc
    sget-object v2, Lcom/fastemulator/gba/LogoDb;->miss:Ljava/util/HashSet;

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :look

    const/4 v0, 0x0

    return-object v0

    :look
    invoke-static {v0}, Lcom/fastemulator/gba/LogoDb;->idx(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :have

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    return-object v0

    :have
    sget-object v4, Lcom/fastemulator/gba/LogoDb;->files:[Ljava/lang/String;

    aget-object v4, v4, v3

    invoke-static {p0, v4}, Lcom/fastemulator/gba/LogoDb;->img(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-nez v5, :put

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    return-object v0

    :put
    invoke-virtual {v1, v0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v5
.end method
