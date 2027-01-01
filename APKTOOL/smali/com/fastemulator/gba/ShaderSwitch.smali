.class public Lcom/fastemulator/gba/ShaderSwitch;
.super Ljava/lang/Object;
.source "ShaderSwitch"

.implements Ljava/lang/Runnable;

.field public final a:Lcom/fastemulator/gba/EmulatorActivity;
.field public final b:Ljava/lang/String;

.method public constructor <init>(Lcom/fastemulator/gba/EmulatorActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fastemulator/gba/ShaderSwitch;->a:Lcom/fastemulator/gba/EmulatorActivity;

    iput-object p2, p0, Lcom/fastemulator/gba/ShaderSwitch;->b:Ljava/lang/String;

    return-void
.end method

# Roda na thread do OpenGL: troca o shader sem destruir a superficie
.method public run()V
    .locals 11

    :try_start_0
    iget-object v0, p0, Lcom/fastemulator/gba/ShaderSwitch;->a:Lcom/fastemulator/gba/EmulatorActivity;

    iget-object v1, p0, Lcom/fastemulator/gba/ShaderSwitch;->b:Ljava/lang/String;

    iget-object v2, v0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    if-eqz v2, :done

    iget-object v3, v2, Lhm;->a:Lbm;

    if-eqz v3, :done

    iget-object v4, v3, Lbm;->d:Lg80;

    instance-of v5, v4, Lls;

    if-eqz v5, :done

    check-cast v4, Lls;

    invoke-virtual {v4}, Lls;->e()Lhs;

    move-result-object v4

    if-eqz v4, :done

    iget-object v5, v2, Lhm;->l:Le80;

    instance-of v6, v5, Ljs;

    if-eqz v6, :done

    check-cast v5, Ljs;

    iget-object v6, v5, Ljs;->h:Lgs;

    const-string v7, "none"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :load

    const/4 v7, 0x0

    iput-object v7, v5, Ljs;->h:Lgs;

    const/16 v7, 0xde1

    iget v8, v5, Ljs;->a:I

    invoke-static {v7, v8}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v8, v5, Ljs;->b:I

    const/16 v9, 0x2801

    invoke-static {v7, v9, v8}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v9, 0x2800

    invoke-static {v7, v9, v8}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    iget v8, v4, Lhs;->c:I

    invoke-static {v8}, Landroid/opengl/GLES20;->glUseProgram(I)V

    invoke-static {v6}, Lcom/fastemulator/gba/MbShader;->free(Ljava/lang/Object;)V

    goto :done

    :load
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    invoke-static {v7, v1}, Lcom/fastemulator/gba/MbShader;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v8

    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v9

    invoke-virtual {v9}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v9

    invoke-virtual {v8}, Ljava/io/InputStream;->close()V

    invoke-interface {v9}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v9

    const/4 v10, -0x1

    sput v10, Lcom/fastemulator/gba/ShaderParams;->applied:I

    invoke-virtual {v4, v5, v9, v7}, Lhs;->f(Le80;Lorg/w3c/dom/Element;Landroid/content/res/AssetManager;)Z

    move-result v9

    if-eqz v9, :done

    invoke-static {v6}, Lcom/fastemulator/gba/MbShader;->free(Ljava/lang/Object;)V

    :done
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
