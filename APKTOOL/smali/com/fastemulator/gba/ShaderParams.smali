.class public final Lcom/fastemulator/gba/ShaderParams;
.super Ljava/lang/Object;
.source "ShaderParams"

# static fields
.field public static header:Ljava/lang/String;

# direct methods
.method private static a(Ljava/lang/StringBuilder;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 2

    invoke-interface {p1, p2, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sub-int/2addr v0, p5

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    const-string v1, "#define "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static build(Landroid/content/SharedPreferences;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v1, p0

    const-string v2, "sh_brightness"

    const-string v3, "BRIGHTNESS"

    const/16 v4, 0x32

    const/16 v5, 0x32

    invoke-static/range {v0 .. v5}, Lcom/fastemulator/gba/ShaderParams;->a(Ljava/lang/StringBuilder;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;II)V

    const-string v2, "sh_contrast"

    const-string v3, "CONTRAST"

    const/16 v4, 0x32

    const/16 v5, -0x32

    invoke-static/range {v0 .. v5}, Lcom/fastemulator/gba/ShaderParams;->a(Ljava/lang/StringBuilder;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;II)V

    const-string v2, "sh_saturation"

    const-string v3, "SATURATION"

    const/16 v4, 0x64

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/fastemulator/gba/ShaderParams;->a(Ljava/lang/StringBuilder;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;II)V

    const-string v2, "sh_gamma"

    const-string v3, "GAMMA"

    const/16 v4, 0x32

    const/16 v5, -0x32

    invoke-static/range {v0 .. v5}, Lcom/fastemulator/gba/ShaderParams;->a(Ljava/lang/StringBuilder;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;II)V

    const-string v2, "sh_sharpness"

    const-string v3, "SHARPNESS"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/fastemulator/gba/ShaderParams;->a(Ljava/lang/StringBuilder;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;II)V

    const-string v2, "sh_lcd"

    const-string v3, "LCD_OPACITY"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/fastemulator/gba/ShaderParams;->a(Ljava/lang/StringBuilder;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;II)V

    const-string v2, "sh_scanlines"

    const-string v3, "SCANLINES"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/fastemulator/gba/ShaderParams;->a(Ljava/lang/StringBuilder;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fastemulator/gba/ShaderParams;->header:Ljava/lang/String;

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
