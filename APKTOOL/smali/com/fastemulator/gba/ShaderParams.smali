.class public final Lcom/fastemulator/gba/ShaderParams;
.super Ljava/lang/Object;
.source "ShaderParams"

# static fields
.field public static header:Ljava/lang/String;
.field public static vals:[F
.field public static names:[Ljava/lang/String;
.field public static applied:I

# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x7

    new-array v1, v0, [F

    sput-object v1, Lcom/fastemulator/gba/ShaderParams;->vals:[F

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0
    const-string v0, "mbU_BRIGHTNESS"
    aput-object v0, v1, v2

    const/4 v2, 0x1
    const-string v0, "mbU_CONTRAST"
    aput-object v0, v1, v2

    const/4 v2, 0x2
    const-string v0, "mbU_SATURATION"
    aput-object v0, v1, v2

    const/4 v2, 0x3
    const-string v0, "mbU_GAMMA"
    aput-object v0, v1, v2

    const/4 v2, 0x4
    const-string v0, "mbU_SHARPNESS"
    aput-object v0, v1, v2

    const/4 v2, 0x5
    const-string v0, "mbU_LCD_OPACITY"
    aput-object v0, v1, v2

    const/4 v2, 0x6
    const-string v0, "mbU_SCANLINES"
    aput-object v0, v1, v2

    sput-object v1, Lcom/fastemulator/gba/ShaderParams;->names:[Ljava/lang/String;

    const/4 v0, -0x1

    sput v0, Lcom/fastemulator/gba/ShaderParams;->applied:I

    return-void
.end method

.method private static f(Landroid/content/SharedPreferences;Ljava/lang/String;II)F
    .locals 2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sub-int/2addr v0, p3

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    return v0
.end method

# Recalcula os 7 valores a partir das prefs e forca reaplicar no proximo frame
.method public static update(Landroid/content/SharedPreferences;)V
    .locals 6

    sget-object v0, Lcom/fastemulator/gba/ShaderParams;->vals:[F

    const/4 v1, 0x0
    const-string v2, "sh_brightness"
    const/16 v3, 0x32
    const/16 v4, 0x32
    invoke-static {p0, v2, v3, v4}, Lcom/fastemulator/gba/ShaderParams;->f(Landroid/content/SharedPreferences;Ljava/lang/String;II)F
    move-result v5
    aput v5, v0, v1

    const/4 v1, 0x1
    const-string v2, "sh_contrast"
    const/16 v3, 0x32
    const/16 v4, -0x32
    invoke-static {p0, v2, v3, v4}, Lcom/fastemulator/gba/ShaderParams;->f(Landroid/content/SharedPreferences;Ljava/lang/String;II)F
    move-result v5
    aput v5, v0, v1

    const/4 v1, 0x2
    const-string v2, "sh_saturation"
    const/16 v3, 0x64
    const/4 v4, 0x0
    invoke-static {p0, v2, v3, v4}, Lcom/fastemulator/gba/ShaderParams;->f(Landroid/content/SharedPreferences;Ljava/lang/String;II)F
    move-result v5
    aput v5, v0, v1

    const/4 v1, 0x3
    const-string v2, "sh_gamma"
    const/16 v3, 0x32
    const/16 v4, -0x32
    invoke-static {p0, v2, v3, v4}, Lcom/fastemulator/gba/ShaderParams;->f(Landroid/content/SharedPreferences;Ljava/lang/String;II)F
    move-result v5
    aput v5, v0, v1

    const/4 v1, 0x4
    const-string v2, "sh_sharpness"
    const/4 v3, 0x0
    const/4 v4, 0x0
    invoke-static {p0, v2, v3, v4}, Lcom/fastemulator/gba/ShaderParams;->f(Landroid/content/SharedPreferences;Ljava/lang/String;II)F
    move-result v5
    aput v5, v0, v1

    const/4 v1, 0x5
    const-string v2, "sh_lcd"
    const/4 v3, 0x0
    const/4 v4, 0x0
    invoke-static {p0, v2, v3, v4}, Lcom/fastemulator/gba/ShaderParams;->f(Landroid/content/SharedPreferences;Ljava/lang/String;II)F
    move-result v5
    aput v5, v0, v1

    const/4 v1, 0x6
    const-string v2, "sh_scanlines"
    const/4 v3, 0x0
    const/4 v4, 0x0
    invoke-static {p0, v2, v3, v4}, Lcom/fastemulator/gba/ShaderParams;->f(Landroid/content/SharedPreferences;Ljava/lang/String;II)F
    move-result v5
    aput v5, v0, v1

    const/4 v0, -0x1

    sput v0, Lcom/fastemulator/gba/ShaderParams;->applied:I

    return-void
.end method

# Chamado quando a superficie/shader e criado (am.smali)
.method public static build(Landroid/content/SharedPreferences;)V
    .locals 1

    invoke-static {p0}, Lcom/fastemulator/gba/ShaderParams;->update(Landroid/content/SharedPreferences;)V

    const-string v0, "uniform mediump float mbU_BRIGHTNESS;\nuniform mediump float mbU_CONTRAST;\nuniform mediump float mbU_SATURATION;\nuniform mediump float mbU_GAMMA;\nuniform mediump float mbU_SHARPNESS;\nuniform mediump float mbU_LCD_OPACITY;\nuniform mediump float mbU_SCANLINES;\n#define BRIGHTNESS mbU_BRIGHTNESS\n#define CONTRAST mbU_CONTRAST\n#define SATURATION mbU_SATURATION\n#define GAMMA mbU_GAMMA\n#define SHARPNESS mbU_SHARPNESS\n#define LCD_OPACITY mbU_LCD_OPACITY\n#define SCANLINES mbU_SCANLINES\n"

    sput-object v0, Lcom/fastemulator/gba/ShaderParams;->header:Ljava/lang/String;

    return-void
.end method

# Chamado todo frame (hs.c) com o programa do shader ativo: so mexe na GPU se mudou
.method public static apply(I)V
    .locals 5

    sget v0, Lcom/fastemulator/gba/ShaderParams;->applied:I

    if-ne p0, v0, :go

    return-void

    :go
    sput p0, Lcom/fastemulator/gba/ShaderParams;->applied:I

    sget-object v0, Lcom/fastemulator/gba/ShaderParams;->names:[Ljava/lang/String;

    sget-object v1, Lcom/fastemulator/gba/ShaderParams;->vals:[F

    const/4 v2, 0x0

    :loop
    const/4 v3, 0x7

    if-ge v2, v3, :end

    aget-object v3, v0, v2

    invoke-static {p0, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v3

    if-ltz v3, :next

    aget v4, v1, v2

    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    :next
    add-int/lit8 v2, v2, 0x1

    goto :loop

    :end
    return-void
.end method

.method public static inject(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/fastemulator/gba/ShaderParams;->header:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "MYBOY PARAMS"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method
