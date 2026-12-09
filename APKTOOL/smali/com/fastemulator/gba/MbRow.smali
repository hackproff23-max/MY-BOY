.class public final Lcom/fastemulator/gba/MbRow;
.super Ljava/lang/Object;
.source "MyBoy"


# cache: nome do arquivo -> tamanho formatado ; caminho+data -> miniatura
.field public static final sz:Ljava/util/HashMap;

.field public static final bm:Ljava/util/HashMap;


.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/fastemulator/gba/MbRow;->sz:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/fastemulator/gba/MbRow;->bm:Ljava/util/HashMap;

    return-void
.end method

# tamanho da ROM em MB (ex.: "16.0 MB"), "" se nao der para ler
.method private static size(Landroid/content/Context;Ld90;)Ljava/lang/String;
    .locals 9

    iget-object v0, p1, Ld90;->a:Ljava/lang/String;

    sget-object v1, Lcom/fastemulator/gba/MbRow;->sz:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :calc

    return-object v2

    :calc
    const-string v2, ""

    :try_start_0
    iget-object v3, p1, Ld90;->b:Landroid/net/Uri;

    if-eqz v3, :put

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "r"

    invoke-virtual {v4, v3, v5}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v4

    if-eqz v4, :put

    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->getStatSize()J

    move-result-wide v5

    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->close()V

    long-to-double v5, v5

    const-wide/high16 v7, 0x4130000000000000L

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const-string v3, "%.1f MB"

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :put
    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2
.end method

# save state mais recente da ROM (ou null)
.method public static latest(Ljava/lang/String;)Ljava/io/File;
    .locals 10

    const-string v0, "save"

    invoke-static {v0}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    sget-object v1, Lcom/fastemulator/gba/SaveSlotsActivity;->g:[I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    :lp
    array-length v6, v1

    if-ge v2, v6, :done

    aget v6, v1, v2

    invoke-static {v0, p0, v6}, Lcom/fastemulator/gba/SaveSlotsActivity;->a(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :nx

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    cmp-long v9, v7, v4

    if-lez v9, :nx

    move-object v3, v6

    move-wide v4, v7

    :nx
    add-int/lit8 v2, v2, 0x1

    goto :lp

    :done
    if-nez v3, :mb_hv

    invoke-static {p0}, Lcom/fastemulator/gba/MbRecent;->sav(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    :mb_hv
    return-object v3
.end method

# mostra a miniatura (png do save state) ou esconde a view
.method private static shot(Landroid/widget/ImageView;Ljava/io/File;)V
    .locals 8

    if-eqz p1, :hide

    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :hide

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/fastemulator/gba/MbRow;->bm:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    if-nez v3, :set

    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v5, 0x2

    iput v5, v4, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :hide

    invoke-virtual {v2, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :set
    invoke-virtual {p0, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :hide
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

# preenche uma linha da lista: capa, "Salvo: data | tamanho" e miniatura do ultimo save
.method public static fill(Landroid/view/View;Ljava/lang/Object;)V
    .locals 11

    :try_start_0
    check-cast p1, Ld90;

    iget-object v0, p1, Ld90;->a:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-ltz v2, :noext

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :hasname

    :noext
    move-object v2, v0

    :hasname
    const-string v3, "mb_thumb"

    const-string v4, "id"

    invoke-static {v1, v3, v4}, Lcom/fastemulator/gba/Cat;->rid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    instance-of v4, v3, Landroid/widget/ImageView;

    if-eqz v4, :nothumb

    check-cast v3, Landroid/widget/ImageView;

    const-string v4, "mb_gba_roxo"

    const-string v5, "drawable"

    invoke-static {v1, v4, v5}, Lcom/fastemulator/gba/Cat;->rid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V


    :nothumb
    invoke-static {v1, p1}, Lcom/fastemulator/gba/MbRow;->size(Landroid/content/Context;Ld90;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2}, Lcom/fastemulator/gba/MbRow;->latest(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v5, :nosave

    const-string v7, "Salvo: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v8, "dd/MM/yyyy HH:mm"

    invoke-direct {v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v8, Ljava/util/Date;

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v9

    invoke-direct {v8, v9, v10}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v7, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :addsz

    :nosave
    const-string v7, "Sem save"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :addsz
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :settext

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :settext
    const-string v7, "mb_sub"

    const-string v8, "id"

    invoke-static {v1, v7, v8}, Lcom/fastemulator/gba/Cat;->rid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {p0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    instance-of v8, v7, Landroid/widget/TextView;

    if-eqz v8, :noview

    check-cast v7, Landroid/widget/TextView;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :noview
    const-string v7, "mb_shot"

    const-string v8, "id"

    invoke-static {v1, v7, v8}, Lcom/fastemulator/gba/Cat;->rid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {p0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    instance-of v8, v7, Landroid/widget/ImageView;

    if-eqz v8, :fim

    check-cast v7, Landroid/widget/ImageView;

    invoke-static {v7, v5}, Lcom/fastemulator/gba/MbRow;->shot(Landroid/widget/ImageView;Ljava/io/File;)V

    :fim
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method
