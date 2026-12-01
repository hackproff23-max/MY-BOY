.class public final Lcom/fastemulator/gba/HdCheats;
.super Ljava/lang/Object;
.source "MyBoy"

.implements Ljava/lang/Runnable;


# static fields
.field public static running:Z

.field public static lst:Ljava/util/ArrayList;


# instance fields
.field public a:Lcom/fastemulator/gba/RomListActivity;

.field public l:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/RomListActivity;Ljava/util/ArrayList;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fastemulator/gba/HdCheats;->a:Lcom/fastemulator/gba/RomListActivity;

    iput-object p2, p0, Lcom/fastemulator/gba/HdCheats;->l:Ljava/util/ArrayList;

    return-void
.end method

# escapa o texto para usar dentro de um atributo XML
.method public static esc(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "&"

    const-string v1, "&amp;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "<"

    const-string v1, "&lt;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ">"

    const-string v1, "&gt;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\""

    const-string v1, "&quot;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

# converte um cheat do formato libretro (desc + codigo com "+" entre linhas)
# para um <cheat> do My Boy. 16 hex = gs3, 12 hex = cb. null se nao der.
.method public static cheat(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    const-string v0, "\\+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    array-length v3, v0

    const/4 v4, 0x0

    :lp
    if-ge v4, v3, :done

    aget-object v5, v0, v4

    const-string v6, "[^0-9A-Fa-f]"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x10

    if-ne v6, v7, :n16

    const-string v6, "gs3"

    goto :chk

    :n16
    const/16 v7, 0xc

    if-ne v6, v7, :bad

    const-string v6, "cb"

    :chk
    if-nez v1, :cmp

    move-object v1, v6

    goto :add

    :cmp
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :bad

    :add
    const-string v6, "<code>"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    const/16 v7, 0x8

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "</code>"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :lp

    :done
    if-nez v1, :ok

    :bad
    const/4 v0, 0x0

    return-object v0

    :ok
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<cheat type=\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\" name=\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/fastemulator/gba/HdCheats;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\" enabled=\"false\">"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "</cheat>\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

# baixa um texto (HTTP 200) ou devolve null
.method public static get(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    :ts
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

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

    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    :rd
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :end

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :rd

    :end
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :te
    .catch Ljava/lang/Exception; {:ts .. :te} :ce

    :bad
    const/4 v0, 0x0

    return-object v0

    :ce
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
# ---- cheats_fix: casa o nome na lista de arquivos do libretro ----
.method public static enc(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    :ts
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "+"

    const-string v2, "%20"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0
    :te
    .catch Ljava/lang/Exception; {:ts .. :te} :ce

    :ce
    move-exception v0

    return-object p0
.end method

# url do jeito antigo (nome do arquivo da capa .png -> .cht)
.method public static old(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, " "

    const-string v1, "%20"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\.png$"

    const-string v2, ".cht"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "https://raw.githubusercontent.com/libretro/libretro-database/master/cht/Nintendo%20-%20Game%20Boy%20Advance/"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

# procura na lista "norm<TAB>arquivo": igual; depois comeca-com. Devolve o nome do arquivo ou null
.method public static mt(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    if-eqz p0, :no

    if-eqz p1, :no

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :no

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const-string v2, "\t"

    invoke-virtual {p1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :l1
    if-ge v3, v1, :p2

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :n1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    return-object v4

    :n1
    add-int/lit8 v3, v3, 0x1

    goto :l1

    :p2
    const/4 v3, 0x6

    if-lt v0, v3, :no

    const/4 v3, 0x0

    :l2
    if-ge v3, v1, :no

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :n2

    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    return-object v4

    :n2
    add-int/lit8 v3, v3, 0x1

    goto :l2

    :no
    const/4 v0, 0x0

    return-object v0
.end method

# baixa a URL e converte os cheats; null se nao baixou ou nao achou nenhum cheat valido
.method public static dl(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;
    .locals 6

    if-nez p0, :a

    const/4 v0, 0x0

    return-object v0

    :a
    invoke-static {p0}, Lcom/fastemulator/gba/HdCheats;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :b

    const/4 v0, 0x0

    return-object v0

    :b
    invoke-virtual {p1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    :mt
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :me

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/fastemulator/gba/HdCheats;->cheat(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :mt

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :mt

    :me
    if-nez v2, :ok

    const/4 v0, 0x0

    return-object v0

    :ok
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

# le uma resposta JSON do GitHub e acrescenta "norm<TAB>arquivo.cht" em out (e em sb, para gravar no cache)
.method public static net(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/ArrayList;Ljava/lang/StringBuilder;)V
    .locals 6

    invoke-static {p0}, Lcom/fastemulator/gba/HdCheats;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :a

    return-void

    :a
    invoke-virtual {p1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    :lp
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :end

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/fastemulator/gba/Cover;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\t"

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :lp

    :end
    return-void
.end method

# lista de arquivos .cht do libretro (cache em memoria e em capas/cht_list.txt)
.method public static lst()Ljava/util/ArrayList;
    .locals 9

    sget-object v0, Lcom/fastemulator/gba/HdCheats;->lst:Ljava/util/ArrayList;

    if-eqz v0, :go

    return-object v0

    :go
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :ts
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/fastemulator/gba/Cover;->dir:Ljava/io/File;

    const-string v3, "cht_list.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :dn

    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    :rd
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :rend

    const/16 v4, 0x9

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :rd

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :rd

    :rend
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    :dn
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-gtz v2, :fin

    const-string v2, "\"(?:path|name)\"\\s*:\\s*\"([^\"/]+\\.cht)\""

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "https://api.github.com/repos/libretro/libretro-database/git/trees/master:cht/Nintendo%20-%20Game%20Boy%20Advance"

    invoke-static {v4, v2, v0, v3}, Lcom/fastemulator/gba/HdCheats;->net(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/ArrayList;Ljava/lang/StringBuilder;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-gtz v4, :wr

    const-string v4, "https://api.github.com/repos/libretro/libretro-database/contents/cht/Nintendo%20-%20Game%20Boy%20Advance"

    invoke-static {v4, v2, v0, v3}, Lcom/fastemulator/gba/HdCheats;->net(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/ArrayList;Ljava/lang/StringBuilder;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lez v4, :fin

    :wr
    new-instance v4, Ljava/io/FileWriter;

    invoke-direct {v4, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/Writer;->close()V

    :fin
    goto :after

    :te
    .catch Ljava/lang/Exception; {:ts .. :te} :ce

    :ce
    move-exception v1

    :after
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :ret

    sput-object v0, Lcom/fastemulator/gba/HdCheats;->lst:Ljava/util/ArrayList;

    :ret
    return-object v0
.end method

# processa UMA rom: 1 = baixou, 2 = ja existia, 0 = sem cheats
.method public static one(Landroid/content/Context;Ljava/util/ArrayList;Ljava/util/regex/Pattern;Ljava/io/File;Ljava/lang/Object;)I
    .locals 11

    :ts
    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast p4, Ld90;

    iget-object v1, p4, Ld90;->b:Landroid/net/Uri;

    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-ltz v2, :nodot

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :named

    :nodot
    move-object v3, v0

    :named
    const-string v4, ".cht"

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p3, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :novo

    const/4 v0, 0x2

    return v0

    :novo
    invoke-static {v0}, Lcom/fastemulator/gba/Cover;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p1, v5}, Lcom/fastemulator/gba/HdCheats;->mt(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v0, v1}, Lcom/fastemulator/gba/HdBase;->idx(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)I

    move-result v6

    const/4 v7, 0x0

    if-ltz v6, :noix

    if-nez v5, :hit1

    sget-object v8, Lcom/fastemulator/gba/Cover;->keys:[Ljava/lang/String;

    aget-object v8, v8, v6

    invoke-static {p1, v8}, Lcom/fastemulator/gba/HdCheats;->mt(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :hit1
    sget-object v8, Lcom/fastemulator/gba/Cover;->hrefs:[Ljava/lang/String;

    aget-object v8, v8, v6

    invoke-static {v8}, Lcom/fastemulator/gba/HdCheats;->old(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :noix
    const/4 v8, 0x0

    if-eqz v5, :dl1

    invoke-static {v5}, Lcom/fastemulator/gba/HdCheats;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "https://raw.githubusercontent.com/libretro/libretro-database/master/cht/Nintendo%20-%20Game%20Boy%20Advance/"

    invoke-virtual {v9, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :dl1
    invoke-static {v8, p2}, Lcom/fastemulator/gba/HdCheats;->dl(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :got

    invoke-static {v7, p2}, Lcom/fastemulator/gba/HdCheats;->dl(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :got

    const/4 v0, 0x0

    return v0

    :got
    new-instance v9, Ljava/io/FileWriter;

    invoke-direct {v9, v4}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    const-string v10, "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<cheats>\n"

    invoke-virtual {v9, v10}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v10, "</cheats>\n"

    invoke-virtual {v9, v10}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/Writer;->close()V

    const/4 v0, 0x1

    return v0
    :te
    .catch Ljava/lang/Exception; {:ts .. :te} :ce

    :ce
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

# virtual methods
.method public final run()V
    .locals 12

    iget-object v0, p0, Lcom/fastemulator/gba/HdCheats;->a:Lcom/fastemulator/gba/RomListActivity;

    iget-object v1, p0, Lcom/fastemulator/gba/HdCheats;->l:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/fastemulator/gba/Cover;->load(Landroid/content/Context;)V

    const-string v2, "cheat"

    invoke-static {v2}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const-string v3, "cheat\\d+_desc\\s*=\\s*\"([^\"]*)\"\\s*cheat\\d+_code\\s*=\\s*\"([^\"]*)\""

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-static {}, Lcom/fastemulator/gba/HdCheats;->lst()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :lp
    if-ge v6, v5, :fim

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v0, v4, v3, v2, v10}, Lcom/fastemulator/gba/HdCheats;->one(Landroid/content/Context;Ljava/util/ArrayList;Ljava/util/regex/Pattern;Ljava/io/File;Ljava/lang/Object;)I

    move-result v10

    const/4 v11, 0x1

    if-ne v10, v11, :n1

    add-int/lit8 v7, v7, 0x1

    goto :nx

    :n1
    const/4 v11, 0x2

    if-ne v10, v11, :n2

    add-int/lit8 v9, v9, 0x1

    goto :nx

    :n2
    add-int/lit8 v8, v8, 0x1

    :nx
    add-int/lit8 v6, v6, 0x1

    goto :lp

    :fim
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Cheats baixados: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " | sem cheats: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " | ja existiam: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " | lista: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "\nPasta: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcom/fastemulator/gba/CoverUi;

    const/4 v6, 0x2

    invoke-direct {v11, v0, v6, v10}, Lcom/fastemulator/gba/CoverUi;-><init>(Lcom/fastemulator/gba/RomListActivity;ILjava/lang/String;)V

    invoke-virtual {v0, v11}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v6, 0x0

    sput-boolean v6, Lcom/fastemulator/gba/HdCheats;->running:Z

    return-void
.end method
