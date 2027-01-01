.class public final synthetic Lam;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Lbm;


# direct methods
.method public synthetic constructor <init>(Lbm;I)V
    .locals 0

    iput p2, p0, Lam;->c:I

    iput-object p1, p0, Lam;->d:Lbm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget v0, p0, Lam;->c:I

    iget-object p0, p0, Lam;->d:Lbm;

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lbm;->h:Lcom/fastemulator/gba/EmulatorActivity;

    :try_start_0
    iget-object v1, p0, Lbm;->e:Landroid/view/SurfaceHolder;

    iget-object v2, v0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v3, "enableGl"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Lls;

    invoke-direct {v2, v1}, Lls;-><init>(Landroid/view/SurfaceHolder;)V

    goto :goto_0

    :cond_0
    new-instance v2, Ll90;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v1, v2, Ll90;->a:Ljava/lang/Object;

    :goto_0
    iput-object v2, p0, Lbm;->d:Lg80;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v1, v0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    iget-object v3, v0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v5, "linearFiltering"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-interface {v2, v3}, Lg80;->h(Z)Le80;

    move-result-object v3

    invoke-interface {v2}, Lg80;->e()Lhs;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v4, v0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    invoke-static {v4}, Lcom/fastemulator/gba/ShaderParams;->build(Landroid/content/SharedPreferences;)V

    const-string v5, "shader"

    const-string v6, "none"

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    :try_start_1
    const-string v5, "com.fastemulator.gba"

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    invoke-static {v0, v4}, Lcom/fastemulator/gba/MbShader;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v5

    invoke-virtual {v5}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v5

    invoke-interface {v5}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v5

    invoke-virtual {v2, v3, v5, v0}, Lhs;->f(Le80;Lorg/w3c/dom/Element;Landroid/content/res/AssetManager;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :goto_1
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_5
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_2
    iput-object v3, v1, Lhm;->l:Le80;

    iput-object p0, v1, Lhm;->a:Lbm;

    goto :goto_3

    :catchall_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_3
    return-void

    :pswitch_0
    iget-object v0, p0, Lbm;->h:Lcom/fastemulator/gba/EmulatorActivity;

    iget-object v1, v0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    const/4 v2, 0x0

    iput-object v2, v1, Lhm;->l:Le80;

    iput-object v2, v1, Lhm;->m:Lf80;

    iput-object v2, v1, Lhm;->a:Lbm;

    iget-object v0, v0, Lcom/fastemulator/gba/EmulatorActivity;->L:Lel0;

    if-eqz v0, :cond_2

    iget-object v1, v0, Lel0;->j:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iput-object v2, v0, Lel0;->q:Le80;

    :cond_2
    iget-object p0, p0, Lbm;->d:Lg80;

    invoke-interface {p0}, Lg80;->destroy()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
