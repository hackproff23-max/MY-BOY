.class public Lcom/fastemulator/gba/MyApplication;
.super Landroid/app/Application;
.source "MyBoy"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreate()V
    .locals 1

    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    new-instance v0, Lcom/fastemulator/gba/HdLife;

    invoke-direct {v0}, Lcom/fastemulator/gba/HdLife;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lcom/fastemulator/gba/HdAuto;->root(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    sput-object p0, Lch;->h:Ljava/io/File;

    invoke-static {}, Lcom/fastemulator/gba/HdAuto;->dirs()V

    return-void
.end method
