.class public final Lp00;
.super Lcu;
.source "MyBoy"

# interfaces
.implements Lcom/bda/controller/ControllerListener;


# static fields
.field public static final i:[I


# instance fields
.field public final f:Lcom/bda/controller/Controller;

.field public g:Landroid/util/SparseIntArray;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x1c

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lp00;->i:[I

    return-void

    :array_0
    .array-data 4
        0x15
        0x20
        0x16
        0x10
        0x13
        0x40
        0x14
        0x80
        0x6d
        0x4
        0x6c
        0x8
        0x60
        0x2
        0x61
        0x1
        0x63
        0x2000
        0x64
        0x1000
        0x66
        0x200
        0x67
        0x100
        0x68
        0x200
        0x69
        0x100
    .end array-data
.end method

.method public constructor <init>(Lcom/fastemulator/gba/EmulatorActivity;)V
    .locals 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/bda/controller/Controller;->getInstance(Landroid/content/Context;)Lcom/bda/controller/Controller;

    move-result-object v0

    iput-object v0, p0, Lp00;->f:Lcom/bda/controller/Controller;

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "mIsBound"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "mServiceConnection"

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ServiceConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v5, :cond_3

    if-eqz v2, :cond_3

    new-instance v5, Landroid/content/Intent;

    const-class v6, Lcom/bda/controller/IControllerService;

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v6, v5, v7}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_1

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    if-eq v8, v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/ResolveInfo;

    iget-object v6, v6, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v7, v6, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v6, v6, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v5, v7, v6}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    goto :goto_1

    :cond_1
    :goto_0
    move-object v5, v1

    :goto_1
    if-eqz v5, :cond_2

    invoke-virtual {p1, v5}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    invoke-virtual {p1, v5, v2, v4}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    :try_start_1
    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_2

    :cond_2
    const-string p0, "MOGA pivot app is not installed."

    invoke-static {p0}, Lbv;->q(Ljava/lang/String;)V

    throw v1

    :cond_3
    :goto_2
    iget-object p1, p0, Lp00;->f:Lcom/bda/controller/Controller;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    invoke-virtual {p1, p0, v0}, Lcom/bda/controller/Controller;->setListener(Lcom/bda/controller/ControllerListener;Landroid/os/Handler;)V

    return-void

    :catch_1
    move-exception p0

    invoke-static {p0}, Lbv;->r(Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public final a()V
    .locals 0

    iget-object p0, p0, Lp00;->f:Lcom/bda/controller/Controller;

    invoke-virtual {p0}, Lcom/bda/controller/Controller;->exit()V

    return-void
.end method

.method public final d()V
    .locals 0

    iget-object p0, p0, Lp00;->f:Lcom/bda/controller/Controller;

    invoke-virtual {p0}, Lcom/bda/controller/Controller;->onResume()V

    return-void
.end method

.method public final e()V
    .locals 0

    iget-object p0, p0, Lp00;->f:Lcom/bda/controller/Controller;

    invoke-virtual {p0}, Lcom/bda/controller/Controller;->onPause()V

    return-void
.end method

.method public final onKeyEvent(Lcom/bda/controller/KeyEvent;)V
    .locals 5

    iget-object v0, p0, Lp00;->g:Landroid/util/SparseIntArray;

    if-nez v0, :cond_0

    new-instance v0, Landroid/util/SparseIntArray;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Landroid/util/SparseIntArray;-><init>(I)V

    iput-object v0, p0, Lp00;->g:Landroid/util/SparseIntArray;

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x1c

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lp00;->g:Landroid/util/SparseIntArray;

    sget-object v2, Lp00;->i:[I

    aget v3, v2, v0

    add-int/lit8 v4, v0, 0x1

    aget v2, v2, v4

    invoke-virtual {v1, v3, v2}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lp00;->g:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Lcom/bda/controller/KeyEvent;->getKeyCode()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/bda/controller/KeyEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    goto :goto_1

    :cond_1
    iget p1, p0, Lcu;->c:I

    not-int v0, v0

    and-int/2addr p1, v0

    iput p1, p0, Lcu;->c:I

    iget-object p0, p0, Lcu;->d:Lxl;

    invoke-virtual {p0}, Lxl;->b()V

    return-void

    :cond_2
    iget p1, p0, Lcu;->c:I

    or-int/2addr p1, v0

    iput p1, p0, Lcu;->c:I

    iget-object p0, p0, Lcu;->d:Lxl;

    invoke-virtual {p0}, Lxl;->b()V

    :cond_3
    :goto_1
    return-void
.end method

.method public final onMotionEvent(Lcom/bda/controller/MotionEvent;)V
    .locals 5

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/bda/controller/MotionEvent;->getAxisValue(I)F

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/bda/controller/MotionEvent;->getAxisValue(I)F

    move-result p1

    iget v1, p0, Lcu;->c:I

    and-int/lit16 v1, v1, -0xf1

    const v2, -0x41555555

    cmpg-float v3, v0, v2

    const v4, 0x3eaaaaab

    if-gez v3, :cond_0

    or-int/lit8 v1, v1, 0x20

    goto :goto_0

    :cond_0
    cmpl-float v0, v0, v4

    if-lez v0, :cond_1

    or-int/lit8 v1, v1, 0x10

    :cond_1
    :goto_0
    cmpg-float v0, p1, v2

    if-gez v0, :cond_2

    or-int/lit8 v1, v1, 0x40

    goto :goto_1

    :cond_2
    cmpl-float p1, p1, v4

    if-lez p1, :cond_3

    or-int/lit16 v1, v1, 0x80

    :cond_3
    :goto_1
    invoke-virtual {p0, v1}, Lcu;->c(I)V

    return-void
.end method

.method public final onStateEvent(Lcom/bda/controller/StateEvent;)V
    .locals 4

    invoke-virtual {p1}, Lcom/bda/controller/StateEvent;->getState()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    invoke-virtual {p1}, Lcom/bda/controller/StateEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    if-eq p1, v1, :cond_0

    goto :goto_1

    :cond_0
    move p1, v0

    :goto_0
    const/16 v1, 0x1c

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lp00;->f:Lcom/bda/controller/Controller;

    sget-object v2, Lp00;->i:[I

    aget v3, v2, v0

    invoke-virtual {v1, v3}, Lcom/bda/controller/Controller;->getKeyCode(I)I

    move-result v1

    if-nez v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    aget v1, v2, v1

    or-int/2addr p1, v1

    :cond_1
    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_2
    invoke-virtual {p0, p1}, Lcu;->c(I)V

    return-void

    :cond_3
    invoke-virtual {p0, v0}, Lcu;->c(I)V

    :cond_4
    :goto_1
    return-void
.end method
