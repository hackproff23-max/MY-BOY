.class public final Lhs;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lis;


# static fields
.field public static final g:[I


# instance fields
.field public c:I

.field public d:I

.field public f:Lgs;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [I

    sput-object v0, Lhs;->g:[I

    return-void
.end method

.method public static a(II)I
    .locals 3

    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v0, p0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    const-string p0, "aPosition"

    const/4 p1, 0x0

    invoke-static {v0, p1, p0}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    const-string p0, "aTexCoord"

    const/4 v1, 0x1

    invoke-static {v0, v1, p0}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    invoke-static {v0}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    new-array p0, v1, [I

    const v2, 0x8b82

    invoke-static {v0, v2, p0, p1}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    aget p0, p0, p1

    if-eq p0, v1, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Could not link program:\n"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "myboy"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    return p1

    :cond_0
    return v0
.end method

.method public static d(ILjava/lang/String;)I
    .locals 2

    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    const/4 p1, 0x1

    new-array p1, p1, [I

    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    aget p1, p1, v1

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Could not compile shader:\n"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myboy"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    return v1

    :cond_0
    return p0
.end method

.method public static g(Ljava/io/InputStream;II)V
    .locals 3

    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x0

    invoke-static {p0, v2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    new-array v2, v0, [I

    invoke-static {v0, v2, v1}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    const v0, 0x84c0

    add-int/2addr p1, v0

    invoke-static {p1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    aget p1, v2, v1

    const/16 v0, 0xde1

    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {v0, v1, p0, v1}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    const/16 p0, 0x2801

    invoke-static {v0, p0, p2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 p0, 0x2800

    invoke-static {v0, p0, p2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 p0, 0x2802

    const p1, 0x812f

    invoke-static {v0, p0, p1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 p0, 0x2803

    invoke-static {v0, p0, p1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    return-void
.end method

.method public static h(Ljava/lang/String;F)I
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    :try_start_0
    const-string v1, "%"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    mul-float/2addr p0, p1

    float-to-int p0, p0

    return p0

    :catch_0
    :cond_1
    return v0
.end method


# virtual methods
.method public final b()V
    .locals 2

    const v0, 0x8b31

    const-string v1, "attribute vec2 aPosition;\nattribute vec2 aTexCoord;\nvarying vec2 vTexCoord;\nvoid main() {\ngl_Position = vec4(aPosition, 0.0, 1.0);\nvTexCoord = aTexCoord;\n}\n"

    invoke-static {v0, v1}, Lhs;->d(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lhs;->d:I

    const v0, 0x8b30

    const-string v1, "precision mediump float;\nuniform sampler2D rubyTexture;\nvarying vec2 vTexCoord;\nvoid main() {\ngl_FragColor = texture2D(rubyTexture, vTexCoord);\n}\n"

    invoke-static {v0, v1}, Lhs;->d(ILjava/lang/String;)I

    move-result v0

    iget v1, p0, Lhs;->d:I

    invoke-static {v1, v0}, Lhs;->a(II)I

    move-result v0

    iput v0, p0, Lhs;->c:I

    const/4 p0, 0x0

    invoke-static {p0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    const/4 p0, 0x1

    invoke-static {p0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    return-void
.end method

.method public final c(Lks;)V
    .locals 12

    const/16 v4, 0x10

    const/16 v5, 0x8

    const/4 v0, 0x1

    const/4 v1, 0x2

    const/16 v2, 0x1406

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    iget-object v0, p0, Lhs;->f:Lgs;

    if-eqz v0, :cond_1

    iget v1, v0, Lgs;->b:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    iget v2, p1, Lks;->b:F

    iget v3, p1, Lks;->c:F

    invoke-static {v1, v2, v3}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    :cond_0
    iget v1, v0, Lgs;->a:I

    invoke-static {v1}, Lcom/fastemulator/gba/ShaderParams;->apply(I)V

    iget v1, v0, Lgs;->c:I

    if-eqz v1, :cond_1

    const/16 v1, 0xba2

    sget-object v2, Lhs;->g:[I

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    iget v1, v0, Lgs;->c:I

    const v4, 0x8d40

    invoke-static {v4, v1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    iget v1, v0, Lgs;->f:I

    iget v5, v0, Lgs;->g:I

    invoke-static {v3, v3, v1, v5}, Landroid/opengl/GLES20;->glViewport(IIII)V

    iget v1, v0, Lgs;->e:I

    const v5, 0x8892

    invoke-static {v5, v1}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    const/16 v10, 0x10

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/16 v8, 0x1406

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    const/4 v1, 0x5

    const/4 v6, 0x4

    invoke-static {v1, v3, v6}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    invoke-static {v4, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    aget v1, v2, v3

    const/4 v3, 0x1

    aget v3, v2, v3

    const/4 v4, 0x2

    aget v4, v2, v4

    const/4 v6, 0x3

    aget v2, v2, v6

    invoke-static {v1, v3, v4, v2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    iget p0, p0, Lhs;->c:I

    invoke-static {p0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const/16 p0, 0xde1

    iget v0, v0, Lgs;->d:I

    invoke-static {p0, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v11, 0x8

    const/4 v6, 0x1

    invoke-static/range {v6 .. v11}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    iget p0, p1, Lks;->a:I

    invoke-static {v5, p0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    :cond_1
    const/16 v10, 0x10

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/16 v8, 0x1406

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    return-void
.end method

.method public final e(Ljs;)V
    .locals 4

    iget-object v0, p1, Ljs;->h:Lgs;

    iput-object v0, p0, Lhs;->f:Lgs;

    if-nez v0, :cond_0

    iget p0, p0, Lhs;->c:I

    invoke-static {p0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    return-void

    :cond_0
    iget p0, v0, Lgs;->a:I

    invoke-static {p0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    iget-object p0, v0, Lgs;->h:[I

    if-eqz p0, :cond_3

    iget v1, v0, Lgs;->i:I

    aget p0, p0, v1

    iput p0, p1, Ljs;->a:I

    const p0, 0x84c0

    move p1, p0

    :goto_0
    add-int/lit8 v1, v1, -0x1

    if-gez v1, :cond_1

    iget-object v1, v0, Lgs;->h:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    :cond_1
    iget v2, v0, Lgs;->i:I

    if-ne v1, v2, :cond_2

    invoke-static {p0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    iget p0, v0, Lgs;->i:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v0, Lgs;->i:I

    iget-object p1, v0, Lgs;->h:[I

    array-length p1, p1

    if-lt p0, p1, :cond_3

    const/4 p0, 0x0

    iput p0, v0, Lgs;->i:I

    return-void

    :cond_2
    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    iget-object v2, v0, Lgs;->h:[I

    aget v2, v2, v1

    const/16 v3, 0xde1

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final f(Le80;Lorg/w3c/dom/Element;Landroid/content/res/AssetManager;)Z
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const-string v2, "shader"

    invoke-interface {v1}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "fragment"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v2

    invoke-interface {v2, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v2

    check-cast v2, Lorg/w3c/dom/Element;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v4, "vertex"

    invoke-interface {v1, v4}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v1

    invoke-interface {v1, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v1

    check-cast v1, Lorg/w3c/dom/Element;

    iget v4, v0, Lhs;->d:I

    if-eqz v1, :cond_2

    const v4, 0x8b31

    invoke-interface {v1}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lhs;->d(ILjava/lang/String;)I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    :cond_2
    const v1, 0x8b30

    invoke-interface {v2}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/fastemulator/gba/ShaderParams;->inject(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lhs;->d(ILjava/lang/String;)I

    move-result v1

    if-nez v1, :cond_4

    iget v0, v0, Lhs;->d:I

    if-eq v4, v0, :cond_3

    invoke-static {v4}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    :cond_3
    :goto_0
    return v3

    :cond_4
    invoke-static {v4, v1}, Lhs;->a(II)I

    move-result v5

    if-nez v5, :cond_6

    iget v0, v0, Lhs;->d:I

    if-eq v4, v0, :cond_5

    invoke-static {v4}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    :cond_5
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    return v3

    :cond_6
    move-object/from16 v0, p1

    check-cast v0, Ljs;

    const-string v1, "filter"

    invoke-interface {v2, v1}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "nearest"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    const/16 v1, 0x2600

    goto :goto_1

    :cond_7
    const-string v4, "linear"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/16 v1, 0x2601

    goto :goto_1

    :cond_8
    move v1, v3

    :goto_1
    const/16 v4, 0x2800

    const/16 v6, 0x2801

    const/16 v7, 0xde1

    if-nez v1, :cond_9

    iget v1, v0, Ljs;->b:I

    goto :goto_2

    :cond_9
    iget v8, v0, Ljs;->a:I

    invoke-static {v7, v8}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {v7, v6, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    invoke-static {v7, v4, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    :goto_2
    const-string v8, "rubyTextureSize"

    invoke-static {v5, v8}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v8

    const-string v9, "rubyInputSize"

    invoke-static {v5, v9}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v9

    invoke-static {v5}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const/4 v10, -0x1

    if-eq v8, v10, :cond_a

    iget v11, v0, Ljs;->d:I

    int-to-float v11, v11

    iget v12, v0, Ljs;->e:I

    int-to-float v12, v12

    invoke-static {v8, v11, v12}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    :cond_a
    if-eq v9, v10, :cond_b

    iget v8, v0, Ljs;->f:I

    int-to-float v8, v8

    iget v11, v0, Ljs;->g:I

    int-to-float v11, v11

    invoke-static {v9, v8, v11}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    :cond_b
    new-instance v8, Lgs;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    iput-object v8, v0, Ljs;->h:Lgs;

    iput v5, v8, Lgs;->a:I

    const-string v9, "rubyOutputSize"

    invoke-static {v5, v9}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v5

    iput v5, v8, Lgs;->b:I

    const-string v5, "output_width"

    invoke-interface {v2, v5}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget v9, v0, Ljs;->f:I

    int-to-float v9, v9

    invoke-static {v5, v9}, Lhs;->h(Ljava/lang/String;F)I

    move-result v5

    iput v5, v8, Lgs;->f:I

    const-string v5, "output_height"

    invoke-interface {v2, v5}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget v9, v0, Ljs;->g:I

    int-to-float v9, v9

    invoke-static {v5, v9}, Lhs;->h(Ljava/lang/String;F)I

    move-result v5

    iput v5, v8, Lgs;->g:I

    iget v9, v8, Lgs;->f:I

    const/16 v11, 0x2803

    const/16 v12, 0x2802

    const/4 v13, 0x1

    if-eqz v9, :cond_c

    if-eqz v5, :cond_c

    new-array v5, v13, [I

    invoke-static {v13, v5, v3}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    aget v9, v5, v3

    iput v9, v8, Lgs;->c:I

    const v14, 0x8d40

    invoke-static {v14, v9}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    invoke-static {v13, v5, v3}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    aget v9, v5, v3

    iput v9, v8, Lgs;->d:I

    invoke-static {v7, v9}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v9, v8, Lgs;->f:I

    iget v15, v8, Lgs;->g:I

    const/16 v22, 0x1401

    const/16 v23, 0x0

    move/from16 v19, v15

    const/16 v15, 0xde1

    const/16 v16, 0x0

    const/16 v17, 0x1908

    const/16 v20, 0x0

    const/16 v21, 0x1908

    move/from16 v18, v9

    invoke-static/range {v15 .. v23}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    const v9, 0x8ce0

    iget v15, v8, Lgs;->d:I

    invoke-static {v14, v9, v7, v15, v3}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    iget v9, v0, Ljs;->b:I

    invoke-static {v7, v6, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    iget v9, v0, Ljs;->b:I

    invoke-static {v7, v4, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const v9, 0x812f

    invoke-static {v7, v12, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    invoke-static {v7, v11, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v9, 0x10

    new-array v9, v9, [F

    fill-array-data v9, :array_0

    const/16 v14, 0x40

    invoke-static {v14}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v15

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v11

    invoke-virtual {v15, v11}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    invoke-static {v13, v5, v3}, Landroid/opengl/GLES20;->glGenBuffers(I[II)V

    aget v5, v5, v3

    iput v5, v8, Lgs;->e:I

    const v9, 0x8892

    invoke-static {v9, v5}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    const v5, 0x88e4

    invoke-static {v9, v14, v11, v5}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    :cond_c
    :try_start_0
    const-string v5, "history"

    invoke-interface {v2, v5}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move v5, v3

    :goto_3
    if-lez v5, :cond_10

    iget v9, v8, Lgs;->a:I

    const-string v11, "historyTexture"

    invoke-static {v9, v11}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v9

    if-eq v9, v10, :cond_10

    new-array v11, v5, [I

    move v14, v3

    :goto_4
    if-ge v14, v5, :cond_d

    add-int/lit8 v15, v14, 0x1

    aput v15, v11, v14

    move v14, v15

    goto :goto_4

    :cond_d
    invoke-static {v9, v5, v11, v3}, Landroid/opengl/GLES20;->glUniform1iv(II[II)V

    add-int/lit8 v9, v5, 0x1

    new-array v9, v9, [I

    iput-object v9, v8, Lgs;->h:[I

    iget v11, v0, Ljs;->a:I

    aput v11, v9, v3

    invoke-static {v5, v9, v13}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    iget v9, v0, Ljs;->d:I

    iget v11, v0, Ljs;->f:I

    if-ne v9, v11, :cond_f

    iget v11, v0, Ljs;->e:I

    iget v14, v0, Ljs;->g:I

    if-eq v11, v14, :cond_e

    goto :goto_6

    :cond_e
    const/4 v9, 0x0

    :goto_5
    move-object/from16 v22, v9

    goto :goto_7

    :cond_f
    :goto_6
    iget v11, v0, Ljs;->e:I

    mul-int/2addr v9, v11

    new-array v9, v9, [S

    invoke-static {v9}, Ljava/nio/ShortBuffer;->wrap([S)Ljava/nio/ShortBuffer;

    move-result-object v9

    goto :goto_5

    :goto_7
    move v9, v13

    :goto_8
    iget-object v11, v8, Lgs;->h:[I

    array-length v14, v11

    if-ge v9, v14, :cond_10

    aget v11, v11, v9

    invoke-static {v7, v11}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v11, v0, Ljs;->d:I

    iget v14, v0, Ljs;->e:I

    const/16 v20, 0x1907

    const v21, 0x8363

    move/from16 v18, v14

    const/16 v14, 0xde1

    const/4 v15, 0x0

    const/16 v16, 0x1907

    const/16 v19, 0x0

    move/from16 v17, v11

    invoke-static/range {v14 .. v22}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    invoke-static {v7, v6, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    invoke-static {v7, v4, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v11, 0x2901

    invoke-static {v7, v12, v11}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v14, 0x2803

    invoke-static {v7, v14, v11}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_8

    :cond_10
    move v4, v3

    :goto_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "texture"

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_11

    goto :goto_a

    :cond_11
    move-object/from16 v6, p3

    :try_start_1
    invoke-virtual {v6, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    add-int/lit8 v7, v5, 0x1

    add-int/2addr v7, v4

    invoke-static {v0, v7, v1}, Lhs;->g(Ljava/io/InputStream;II)V

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_a
    if-lez v4, :cond_14

    iget v0, v8, Lgs;->a:I

    const-string v1, "textures"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    if-eq v0, v10, :cond_13

    new-array v1, v4, [I

    move v2, v3

    :goto_b
    if-ge v2, v4, :cond_12

    add-int/lit8 v6, v5, 0x1

    add-int/2addr v6, v2

    aput v6, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_12
    invoke-static {v0, v4, v1, v3}, Landroid/opengl/GLES20;->glUniform1iv(II[II)V

    :cond_13
    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    :cond_14
    return v13

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method
