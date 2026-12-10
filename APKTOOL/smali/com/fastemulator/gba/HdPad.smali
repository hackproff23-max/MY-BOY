.class public Lcom/fastemulator/gba/HdPad;
.super Ljava/lang/Object;

.field public static c:Landroid/content/Context;
.field public static el:Lel0;
.field public static asked:Z
.field public static dirty:Z
.field public static scanned:Z
.field public static sx:F
.field public static sy:F

.method static constructor <clinit>()V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lcom/fastemulator/gba/HdPad;->sx:F

    sput v0, Lcom/fastemulator/gba/HdPad;->sy:F

    return-void
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 3

    const/16 v0, 0x2000

    new-array v0, v0, [B

    :loop
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-ltz v1, :end

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :loop

    :end
    return-void
.end method

.method public static consumeDirty()Z
    .locals 2

    sget-boolean v0, Lcom/fastemulator/gba/HdPad;->dirty:Z

    const/4 v1, 0x0

    sput-boolean v1, Lcom/fastemulator/gba/HdPad;->dirty:Z

    return v0
.end method

.method public static load(Landroid/content/Context;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "controle_custom.png"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :after

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    :after
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :checked

    :catch_0
    move-exception v1

    const/4 v0, 0x0

    :checked
    if-nez v0, :ok

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080149

    invoke-static {v1, v2, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    :ok
    const/high16 v2, 0x43800000    # 256.0f

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    sput v1, Lcom/fastemulator/gba/HdPad;->sx:F

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    sput v1, Lcom/fastemulator/gba/HdPad;->sy:F

    return-object v0
.end method

.method public static loadRes(Landroid/content/res/Resources;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    .locals 2

    sget-object v0, Lcom/fastemulator/gba/HdPad;->c:Landroid/content/Context;

    if-nez v0, :cond_ctx

    const v0, 0x7f080149

    invoke-static {p0, v0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    :cond_ctx
    invoke-static {v0, p1}, Lcom/fastemulator/gba/HdPad;->load(Landroid/content/Context;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static s(Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 7

    if-nez p0, :cond_0

    return-object p0

    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    sget v1, Lcom/fastemulator/gba/HdPad;->sx:F

    sget v2, Lcom/fastemulator/gba/HdPad;->sy:F

    iget v3, p0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v4, p0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget v5, p0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    mul-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v6, p0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v6

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-direct {v0, v3, v4, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public static crop(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Bitmap;)V
    .locals 9

    invoke-static {p1}, Lcom/fastemulator/gba/HdPad;->s(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v0

    const/4 v5, 0x0

    iget v1, v0, Landroid/graphics/Rect;->left:I

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, v0, Landroid/graphics/Rect;->top:I

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    iget v3, v0, Landroid/graphics/Rect;->right:I

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result v4

    sub-int v6, v3, v1

    sub-int v7, v4, v2

    if-lez v6, :done

    if-lez v7, :done

    invoke-static {p0, v1, v2, v6, v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v8

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    :loop
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    mul-int/lit8 v4, v1, 0x2

    if-lt v3, v4, :draw

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    mul-int/lit8 v4, v2, 0x2

    if-lt v5, v4, :draw

    div-int/lit8 v3, v3, 0x2

    div-int/lit8 v5, v5, 0x2

    const/4 v4, 0x1

    invoke-static {v8, v3, v5, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v8

    goto :loop

    :draw
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v5, Landroid/graphics/Rect;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v6, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v0, 0x0

    invoke-virtual {v3, v8, v0, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :done
    return-void
.end method

.method public static importar(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v4, 0x1

    iput-boolean v4, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v5, 0x0

    invoke-static {v2, v5, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    iget v2, v3, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v6, v3, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    const/16 v4, 0x40

    if-lt v2, v4, :ret

    if-lt v6, v4, :ret

    const/16 v4, 0x800

    if-gt v2, v4, :ret

    if-gt v6, v4, :ret

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "controle_custom.png"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-static {v2, v4}, Lcom/fastemulator/gba/HdPad;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/fastemulator/gba/HdPad;->dirty:Z

    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :ret

    :catch_0
    move-exception v1

    const/4 v0, 0x0

    :ret
    return v0
.end method

.method public static exportar(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f080149

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/fastemulator/gba/HdPad;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    const/4 v0, 0x1

    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :ret

    :catch_0
    move-exception v1

    const/4 v0, 0x0

    :ret
    return v0
.end method

.method public static resetar(Landroid/content/Context;)Z
    .locals 4

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "controle_custom.png"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    const/4 v3, 0x1

    sput-boolean v3, Lcom/fastemulator/gba/HdPad;->dirty:Z

    return v3
.end method

.method public static imersivo(Landroid/app/Activity;)V
    .locals 7

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x1706

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :skipex

    new-instance v2, Landroid/graphics/Rect;

    const/4 v3, 0x0

    const/16 v4, 0x2710

    invoke-direct {v2, v3, v3, v4, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemGestureExclusionRects(Ljava/util/List;)V

    :skipex
    const/16 v2, 0x300

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v2, v3, :skipcut

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v2, v4, :cutold

    const/4 v2, 0x3

    goto :cutset

    :cutold
    const/4 v2, 0x1

    :cutset
    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {v0, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :skipcut
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :end

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :end

    const/4 v1, 0x7

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :end
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public static autoScan(Lcom/fastemulator/gba/RomListActivity;)V
    .locals 4

    sget-boolean v0, Lcom/fastemulator/gba/HdPad;->scanned:Z

    if-nez v0, :ret

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :ret

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-nez v0, :granted

    sget-boolean v0, Lcom/fastemulator/gba/HdPad;->asked:Z

    if-nez v0, :ret

    const/4 v0, 0x1

    sput-boolean v0, Lcom/fastemulator/gba/HdPad;->asked:Z

    new-instance v0, Lcom/fastemulator/gba/RomListActivity$a;

    invoke-direct {v0}, Lcom/fastemulator/gba/RomListActivity$a;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    return-void

    :granted
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/fastemulator/gba/HdAuto;->root(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    sput-object v0, Lch;->h:Ljava/io/File;

    invoke-static {}, Lcom/fastemulator/gba/HdAuto;->dirs()V

    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    if-nez v0, :ready

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/fastemulator/gba/HdScan;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lcom/fastemulator/gba/HdScan;-><init>(Lcom/fastemulator/gba/RomListActivity;I)V

    const-wide/16 v2, 0x2bc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :ready
    const/4 v0, 0x1

    sput-boolean v0, Lcom/fastemulator/gba/HdPad;->scanned:Z

    new-instance v1, Lcom/fastemulator/gba/HdScan;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/fastemulator/gba/HdScan;-><init>(Lcom/fastemulator/gba/RomListActivity;I)V

    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :ret
    return-void
.end method

.method public static drawCtl(Lg80;Lsf;)V
    .locals 8

    instance-of v0, p1, Lkk0;

    if-nez v0, :tiled

    instance-of v0, p1, Lmj;

    if-nez v0, :tiled

    iget-boolean v0, p1, Lsf;->p:Z

    iget-boolean v1, p1, Lsf;->q:Z

    if-eq v0, v1, :draw

    sget-object v2, Lcom/fastemulator/gba/HdPad;->el:Lel0;

    if-eqz v2, :draw

    iget-object v3, v2, Lel0;->q:Le80;

    if-eqz v3, :draw

    iget-object v4, p1, Lsf;->b:Landroid/graphics/RectF;

    if-eqz v0, :rest

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v4}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v6

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v7

    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr v6, v2

    mul-float/2addr v7, v2

    invoke-virtual {v5, v6, v7}, Landroid/graphics/RectF;->inset(FF)V

    move-object v4, v5

    :rest
    iget-object v5, p1, Lsf;->c:Landroid/graphics/Rect;

    invoke-static {v5}, Lcom/fastemulator/gba/HdPad;->s(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v5

    iget-object v6, p1, Lsf;->d:Lf80;

    invoke-interface {p0, v6, v4, v5, v3}, Lg80;->j(Lf80;Landroid/graphics/RectF;Landroid/graphics/Rect;Le80;)Lf80;

    move-result-object v6

    iput-object v6, p1, Lsf;->d:Lf80;

    iput-boolean v0, p1, Lsf;->q:Z

    :draw
    iget-object v6, p1, Lsf;->d:Lf80;

    invoke-interface {p0, v6}, Lg80;->o(Lf80;)V

    return-void

    :tiled
    invoke-static {p0, p1}, Lcom/fastemulator/gba/HdPad;->drawTiled(Lg80;Lsf;)V

    return-void
.end method

# ---- animacao por botao (tiles) ----------------------------------------

# mascara de tiles apertados: kk0 -> bit0 = esquerda(e), bit1 = direita(f)
# mj (dpad 3x3) -> bit = linha*3+coluna; cantos so quando as 2 direcoes juntas
.method public static pm(Lsf;)I
    .locals 6

    iget v0, p0, Lsf;->k:I

    instance-of v1, p0, Lkk0;

    if-eqz v1, :notkk

    check-cast p0, Lkk0;

    const/4 v1, 0x0

    iget v2, p0, Lkk0;->e:I

    and-int/2addr v2, v0

    if-eqz v2, :k1

    const/4 v1, 0x1

    :k1
    iget v2, p0, Lkk0;->f:I

    and-int/2addr v2, v0

    if-eqz v2, :k2

    or-int/lit8 v1, v1, 0x2

    :k2
    return v1

    :notkk
    instance-of v1, p0, Lmj;

    if-eqz v1, :none

    const/4 v1, 0x0

    and-int/lit16 v2, v0, 0x40

    if-eqz v2, :pa

    or-int/lit8 v1, v1, 0x1

    :pa
    and-int/lit16 v2, v0, 0x80

    if-eqz v2, :pb

    or-int/lit8 v1, v1, 0x2

    :pb
    and-int/lit8 v2, v0, 0x20

    if-eqz v2, :pc

    or-int/lit8 v1, v1, 0x4

    :pc
    and-int/lit8 v2, v0, 0x10

    if-eqz v2, :pd

    or-int/lit8 v1, v1, 0x8

    :pd
    return v1

    :none
    const/4 v1, 0x0

    return v1
.end method

.method public static tileDst(Landroid/graphics/RectF;IIII)Landroid/graphics/RectF;
    .locals 9

    iget v0, p0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v3

    int-to-float v4, p2

    int-to-float v5, p4

    div-float/2addr v2, v4

    div-float/2addr v3, v5

    int-to-float v6, p1

    mul-float/2addr v6, v2

    add-float/2addr v6, v0

    int-to-float v7, p3

    mul-float/2addr v7, v3

    add-float/2addr v7, v1

    add-float v4, v6, v2

    add-float v5, v7, v3

    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8, v6, v7, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v8
.end method

.method public static tileSrc(Landroid/graphics/Rect;IIII)Landroid/graphics/Rect;
    .locals 9

    iget v0, p0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v3

    mul-int v4, v2, p1

    div-int/2addr v4, p2

    add-int/2addr v4, v0

    add-int/lit8 v5, p1, 0x1

    mul-int/2addr v5, v2

    div-int/2addr v5, p2

    add-int/2addr v5, v0

    mul-int v6, v3, p3

    div-int/2addr v6, p4

    add-int/2addr v6, v1

    add-int/lit8 v7, p3, 0x1

    mul-int/2addr v7, v3

    div-int/2addr v7, p4

    add-int/2addr v7, v1

    new-instance v8, Landroid/graphics/Rect;

    invoke-direct {v8, v4, v6, v5, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v8
.end method

.method public static buildTiles(Lg80;Lsf;I)V
    .locals 13

    sget-object v0, Lcom/fastemulator/gba/HdPad;->el:Lel0;

    if-eqz v0, :ret

    iget-object v0, v0, Lel0;->q:Le80;

    if-eqz v0, :ret

    instance-of v1, p1, Lmj;

    if-eqz v1, :mb_orig

    invoke-static {p0, p1, p2}, Lcom/fastemulator/gba/HdPad;->buildPersp(Lg80;Lsf;I)V

    return-void

    :mb_orig
    instance-of v1, p1, Lkk0;

    if-eqz v1, :dp

    const/4 v1, 0x2

    const/4 v2, 0x1

    goto :go

    :dp
    const/4 v1, 0x3

    const/4 v2, 0x3

    :go
    mul-int v3, v1, v2

    iget-object v4, p1, Lsf;->t:[Lf80;

    if-nez v4, :have

    new-array v4, v3, [Lf80;

    iput-object v4, p1, Lsf;->t:[Lf80;

    :have
    const/4 v5, 0x0

    :loop
    if-ge v5, v3, :done

    rem-int v6, v5, v1

    div-int v7, v5, v1

    iget-object v8, p1, Lsf;->b:Landroid/graphics/RectF;

    invoke-static {v8, v6, v1, v7, v2}, Lcom/fastemulator/gba/HdPad;->tileDst(Landroid/graphics/RectF;IIII)Landroid/graphics/RectF;

    move-result-object v9

    shr-int v10, p2, v5

    and-int/lit8 v10, v10, 0x1

    if-eqz v10, :nopress

    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v10

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v11

    const v12, 0x3dcccccd    # 0.1f

    mul-float/2addr v10, v12

    mul-float/2addr v11, v12

    invoke-virtual {v9, v10, v11}, Landroid/graphics/RectF;->inset(FF)V

    :nopress
    iget-object v8, p1, Lsf;->c:Landroid/graphics/Rect;

    invoke-static {v8, v6, v1, v7, v2}, Lcom/fastemulator/gba/HdPad;->tileSrc(Landroid/graphics/Rect;IIII)Landroid/graphics/Rect;

    move-result-object v8

    invoke-static {v8}, Lcom/fastemulator/gba/HdPad;->s(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v8

    aget-object v10, v4, v5

    invoke-interface {p0, v10, v9, v8, v0}, Lg80;->j(Lf80;Landroid/graphics/RectF;Landroid/graphics/Rect;Le80;)Lf80;

    move-result-object v10

    aput-object v10, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :loop

    :done
    iput p2, p1, Lsf;->r:I

    :ret
    return-void
.end method

.method public static freeTiles(Lg80;Lsf;)V
    .locals 5

    iget-object v0, p1, Lsf;->t:[Lf80;

    if-eqz v0, :ret

    array-length v1, v0

    const/4 v2, 0x0

    :loop
    if-ge v2, v1, :done

    aget-object v3, v0, v2

    if-eqz v3, :skip

    invoke-interface {p0, v3}, Lg80;->b(Lf80;)V

    :skip
    add-int/lit8 v2, v2, 0x1

    goto :loop

    :done
    const/4 v4, 0x0

    iput-object v4, p1, Lsf;->t:[Lf80;

    const/4 v4, 0x0

    iput v4, p1, Lsf;->r:I

    :ret
    return-void
.end method

.method public static drawTiled(Lg80;Lsf;)V
    .locals 4

    invoke-static {p1}, Lcom/fastemulator/gba/HdPad;->pm(Lsf;)I

    move-result v0

    if-eqz v0, :rest

    iget v1, p1, Lsf;->r:I

    if-eq v1, v0, :have

    invoke-static {p0, p1, v0}, Lcom/fastemulator/gba/HdPad;->buildTiles(Lg80;Lsf;I)V

    :have
    iget v1, p1, Lsf;->r:I

    if-eqz v1, :rest

    iget-object v1, p1, Lsf;->t:[Lf80;

    if-eqz v1, :rest

    array-length v2, v1

    const/4 v0, 0x0

    :tl
    if-ge v0, v2, :end

    aget-object v3, v1, v0

    invoke-interface {p0, v3}, Lg80;->o(Lf80;)V

    add-int/lit8 v0, v0, 0x1

    goto :tl

    :end
    return-void

    :rest
    iget-object v0, p1, Lsf;->d:Lf80;

    invoke-interface {p0, v0}, Lg80;->o(Lf80;)V

    return-void
.end method


# ---- d-pad em perspectiva (grade 6x6) -------------------------------------

# fator de escala (0..1) no ponto (u,v) de -1 a 1; o lado apertado (tx,ty) fica menor
.method private static pp2(FFFF)F
    .locals 2

    mul-float v0, p0, p2

    mul-float v1, p1, p3

    add-float/2addr v0, v1

    const/high16 v1, -0x40800000

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x3f800000

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    add-float/2addr v0, v1

    const/high16 v1, 0x3f000000

    mul-float/2addr v0, v1

    const v1, 0x3e23d70a

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000

    sub-float v0, v1, v0

    const v1, 0x3f7851ec

    mul-float/2addr v0, v1

    return v0
.end method

# retangulo de destino da celula (col,row) da grade 6x6 com a inclinacao (tx,ty)
.method public static tileP(Landroid/graphics/RectF;IIFF)Landroid/graphics/RectF;
    .locals 11

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v10, 0x3f000000

    mul-float/2addr v2, v10

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr v3, v10

    int-to-float v4, p1

    const v10, 0x3eaaaaab

    mul-float/2addr v4, v10

    const/high16 v10, -0x40800000

    add-float/2addr v4, v10

    const v10, 0x3eaaaaab

    add-float v5, v4, v10

    int-to-float v6, p2

    mul-float/2addr v6, v10

    const/high16 v10, -0x40800000

    add-float/2addr v6, v10

    const v10, 0x3eaaaaab

    add-float v7, v6, v10

    add-float v8, v4, v5

    const/high16 v10, 0x3f000000

    mul-float/2addr v8, v10

    add-float v9, v6, v7

    mul-float/2addr v9, v10

    invoke-static {v4, v9, p3, p4}, Lcom/fastemulator/gba/HdPad;->pp2(FFFF)F

    move-result v10

    mul-float/2addr v10, v4

    mul-float/2addr v10, v2

    add-float/2addr v10, v0

    move p1, v10

    invoke-static {v5, v9, p3, p4}, Lcom/fastemulator/gba/HdPad;->pp2(FFFF)F

    move-result v10

    mul-float/2addr v10, v5

    mul-float/2addr v10, v2

    add-float/2addr v10, v0

    move p2, v10

    invoke-static {v8, v6, p3, p4}, Lcom/fastemulator/gba/HdPad;->pp2(FFFF)F

    move-result v10

    mul-float/2addr v10, v6

    mul-float/2addr v10, v3

    add-float/2addr v10, v1

    move v4, v10

    invoke-static {v8, v7, p3, p4}, Lcom/fastemulator/gba/HdPad;->pp2(FFFF)F

    move-result v10

    mul-float/2addr v10, v7

    mul-float/2addr v10, v3

    add-float/2addr v10, v1

    move v5, v10

    const/high16 v10, 0x3f800000

    add-float/2addr p2, v10

    add-float/2addr v5, v10

    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10, p1, v4, p2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v10
.end method

# monta as 36 celulas do d-pad; mask: 1=cima 2=baixo 4=esquerda 8=direita
.method public static buildPersp(Lg80;Lsf;I)V
    .locals 9

    sget-object v0, Lcom/fastemulator/gba/HdPad;->el:Lel0;

    if-eqz v0, :ret

    iget-object v0, v0, Lel0;->q:Le80;

    if-eqz v0, :ret

    iget-object v1, p1, Lsf;->t:[Lf80;

    if-nez v1, :have

    const/4 v1, 0x1

    new-array v1, v1, [Lf80;

    iput-object v1, p1, Lsf;->t:[Lf80;

    :have
    const/high16 v4, 0x3f800000

    const/4 v2, 0x0

    and-int/lit8 v5, p2, 0x8

    if-eqz v5, :nr

    add-float/2addr v2, v4

    :nr
    and-int/lit8 v5, p2, 0x4

    if-eqz v5, :nl

    sub-float/2addr v2, v4

    :nl
    const/4 v3, 0x0

    and-int/lit8 v5, p2, 0x2

    if-eqz v5, :nd

    add-float/2addr v3, v4

    :nd
    and-int/lit8 v5, p2, 0x1

    if-eqz v5, :nu

    sub-float/2addr v3, v4

    :nu
    new-instance v5, Landroid/graphics/RectF;

    iget-object v6, p1, Lsf;->b:Landroid/graphics/RectF;

    invoke-direct {v5, v6}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v6

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v7

    const v8, 0x3d3851ec    # afunda 4.5%

    mul-float v4, v6, v8

    mul-float/2addr v8, v7

    invoke-virtual {v5, v4, v8}, Landroid/graphics/RectF;->inset(FF)V

    const v8, 0x3cb43958    # empurra 2.2% para o lado apertado

    mul-float/2addr v6, v8

    mul-float/2addr v6, v2

    mul-float/2addr v7, v8

    mul-float/2addr v7, v3

    invoke-virtual {v5, v6, v7}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v4, p1, Lsf;->c:Landroid/graphics/Rect;

    invoke-static {v4}, Lcom/fastemulator/gba/HdPad;->s(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v4

    const/4 v6, 0x0

    aget-object v7, v1, v6

    invoke-interface {p0, v7, v5, v4, v0}, Lg80;->j(Lf80;Landroid/graphics/RectF;Landroid/graphics/Rect;Le80;)Lf80;

    move-result-object v7

    aput-object v7, v1, v6

    iput p2, p1, Lsf;->r:I

    :ret
    return-void
.end method
