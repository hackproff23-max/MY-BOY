.class public Lx1;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lb00;
.implements Lz6;
.implements Loz;
.implements Lze;
.implements Lbf;
.implements Ln20;
.implements Lev;
.implements Ll20;
.implements Luk;
.implements Lds;
.implements Ldz;
.implements Lc60;
.implements Lbo;


# instance fields
.field public final synthetic c:I

.field public d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(BI)V
    .locals 0

    iput p2, p0, Lx1;->c:I

    sparse-switch p2, :sswitch_data_0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Lya0;

    invoke-direct {p1}, Lya0;-><init>()V

    iput-object p1, p0, Lx1;->d:Ljava/lang/Object;

    return-void

    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lx1;->d:Ljava/lang/Object;

    return-void

    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0xf -> :sswitch_1
        0x19 -> :sswitch_0
    .end sparse-switch
.end method

.method public constructor <init>(I)V
    .locals 1

    const/16 v0, 0x13

    iput v0, p0, Lx1;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array p1, p1, [I

    new-instance v0, Lxe0;

    invoke-direct {v0, p1}, Lxe0;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lx1;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/ClipData;I)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lx1;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1, p2}, Lq8;->k(Landroid/content/ClipData;I)Landroid/view/ContentInfo$Builder;

    move-result-object p1

    iput-object p1, p0, Lx1;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    iput p2, p0, Lx1;->c:I

    packed-switch p2, :pswitch_data_0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iput-object p1, p0, Lx1;->d:Ljava/lang/Object;

    return-void

    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lx1;->d:Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Landroid/net/Uri;Landroid/content/ClipDescription;Landroid/net/Uri;)V
    .locals 2

    const/16 v0, 0x10

    iput v0, p0, Lx1;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-lt v0, v1, :cond_0

    new-instance v0, Lau;

    invoke-direct {v0, p1, p2, p3}, Lau;-><init>(Landroid/net/Uri;Landroid/content/ClipDescription;Landroid/net/Uri;)V

    iput-object v0, p0, Lx1;->d:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    new-instance v0, Ll90;

    invoke-direct {v0, p1, p2, p3}, Ll90;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lx1;->d:Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public constructor <init>(Landroid/view/ContentInfo;)V
    .locals 1

    const/4 v0, 0x5

    iput v0, p0, Lx1;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lq8;->m(Ljava/lang/Object;)Landroid/view/ContentInfo;

    move-result-object p1

    iput-object p1, p0, Lx1;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    const/16 v0, 0x1d

    iput v0, p0, Lx1;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    new-instance v0, Lyd0;

    invoke-direct {v0, p1}, Lwd0;-><init>(Landroid/view/View;)V

    iput-object p1, v0, Lyd0;->b:Landroid/view/View;

    iput-object v0, p0, Lx1;->d:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    new-instance v0, Lwd0;

    invoke-direct {v0, p1}, Lwd0;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lx1;->d:Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public constructor <init>(Landroid/view/WindowInsetsController;)V
    .locals 2

    const/16 v0, 0x1d

    iput v0, p0, Lx1;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lyd0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lwd0;-><init>(Landroid/view/View;)V

    iput-object p1, v0, Lyd0;->c:Landroid/view/WindowInsetsController;

    iput-object v0, p0, Lx1;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/widget/EditText;)V
    .locals 1

    const/16 v0, 0xb

    iput v0, p0, Lx1;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lm90;

    invoke-direct {v0, p1}, Lm90;-><init>(Landroid/widget/EditText;)V

    iput-object v0, p0, Lx1;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;)V
    .locals 1

    const/16 v0, 0xc

    iput v0, p0, Lx1;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lil;

    invoke-direct {v0, p1}, Lil;-><init>(Landroid/widget/TextView;)V

    iput-object v0, p0, Lx1;->d:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Lx1;->c:I

    iput-object p1, p0, Lx1;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static r(Landroid/graphics/Rect;Landroid/graphics/Rect;FI)Landroid/graphics/Rect;
    .locals 2

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p2

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    float-to-int p1, p1

    and-int/lit8 p2, p3, 0x1

    if-eqz p2, :cond_0

    iget p2, p0, Landroid/graphics/Rect;->left:I

    goto :goto_0

    :cond_0
    and-int/lit8 p2, p3, 0x2

    if-eqz p2, :cond_1

    iget p2, p0, Landroid/graphics/Rect;->right:I

    sub-int/2addr p2, v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/graphics/Rect;->centerX()I

    move-result p2

    div-int/lit8 v1, v0, 0x2

    sub-int/2addr p2, v1

    :goto_0
    and-int/lit8 v1, p3, 0x8

    if-eqz v1, :cond_2

    iget p0, p0, Landroid/graphics/Rect;->top:I

    goto :goto_1

    :cond_2
    and-int/lit8 p3, p3, 0x10

    if-eqz p3, :cond_3

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p0, p1

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Landroid/graphics/Rect;->centerY()I

    move-result p0

    div-int/lit8 p3, p1, 0x2

    sub-int/2addr p0, p3

    :goto_1
    new-instance p3, Landroid/graphics/Rect;

    add-int/2addr v0, p2

    add-int/2addr p1, p0

    invoke-direct {p3, p2, p0, v0, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p3
.end method


# virtual methods
.method public a(Leo;Lqf;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p2, Li;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Li;

    iget v1, v0, Li;->o:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Li;->o:I

    goto :goto_0

    :cond_0
    new-instance v0, Li;

    check-cast p2, Lrf;

    invoke-direct {v0, p0, p2}, Li;-><init>(Lx1;Lrf;)V

    :goto_0
    iget-object p2, v0, Li;->i:Ljava/lang/Object;

    iget v1, v0, Li;->o:I

    sget-object v2, Lzk0;->a:Lzk0;

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v3, :cond_1

    iget-object p0, v0, Li;->g:Lla0;

    :try_start_0
    invoke-static {p2}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_4

    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_2
    invoke-static {p2}, Lhu;->T(Ljava/lang/Object;)V

    new-instance p2, Lla0;

    iget-object v1, v0, Lrf;->d:Ldg;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p2, p1, v1}, Lla0;-><init>(Leo;Ldg;)V

    :try_start_1
    iput-object p2, v0, Li;->g:Lla0;

    iput v3, v0, Li;->o:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lto0;

    invoke-virtual {p0, p2, v0}, Lto0;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    sget-object p1, Lng;->c:Lng;

    if-ne p0, p1, :cond_3

    goto :goto_1

    :cond_3
    move-object p0, v2

    :goto_1
    if-ne p0, p1, :cond_4

    return-object p1

    :cond_4
    move-object p0, p2

    :goto_2
    invoke-virtual {p0}, Lrf;->p()V

    return-object v2

    :catchall_1
    move-exception p0

    move-object p1, p0

    :goto_3
    move-object p0, p2

    goto :goto_4

    :catchall_2
    move-exception p1

    goto :goto_3

    :goto_4
    invoke-virtual {p0}, Lrf;->p()V

    throw p1
.end method

.method public apply()Lt2;
    .locals 0

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lt2;

    return-object p0
.end method

.method public b()Landroid/content/ClipData;
    .locals 0

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Landroid/view/ContentInfo;

    invoke-static {p0}, Lq8;->e(Landroid/view/ContentInfo;)Landroid/content/ClipData;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcf;
    .locals 2

    new-instance v0, Lcf;

    new-instance v1, Lx1;

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Landroid/view/ContentInfo$Builder;

    invoke-static {p0}, Lq8;->l(Landroid/view/ContentInfo$Builder;)Landroid/view/ContentInfo;

    move-result-object p0

    invoke-direct {v1, p0}, Lx1;-><init>(Landroid/view/ContentInfo;)V

    invoke-direct {v0, v1}, Lcf;-><init>(Lbf;)V

    return-object v0
.end method

.method public c(I)V
    .locals 0

    return-void
.end method

.method public d(Lfz;Landroid/view/MenuItem;)V
    .locals 0

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lta;

    iget-object p0, p0, Lta;->o:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public e(Llq0;)V
    .locals 8

    new-instance v7, Lnd;

    const-string v0, "EmojiCompatInitializer"

    invoke-direct {v7, v0}, Lnd;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingDeque;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-wide/16 v3, 0xf

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    new-instance v1, Luh;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2, p1, v0}, Luh;-><init>(Ljava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public f()I
    .locals 0

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Landroid/view/ContentInfo;

    invoke-static {p0}, Lq8;->c(Landroid/view/ContentInfo;)I

    move-result p0

    return p0
.end method

.method public g(Lfz;Lpz;)V
    .locals 7

    iget-object v0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast v0, Lta;

    iget-object v1, v0, Lta;->o:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, v0, Lta;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    const/4 v5, -0x1

    if-ge v4, v3, :cond_1

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lsa;

    iget-object v6, v6, Lsa;->b:Lfz;

    if-ne p1, v6, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    move v4, v5

    :goto_1
    if-ne v4, v5, :cond_2

    return-void

    :cond_2
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v4, v3, :cond_3

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lsa;

    :cond_3
    new-instance v0, Lra;

    invoke-direct {v0, p0, v2, p2, p1}, Lra;-><init>(Lx1;Lsa;Lpz;Lfz;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0xc8

    add-long/2addr v2, v4

    invoke-virtual {v1, v0, p1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    return-void
.end method

.method public h()V
    .locals 1

    const-string p0, "DIAGNOSTIC_PROFILE_IS_COMPRESSED"

    const-string v0, "ProfileInstaller"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public i()Landroid/view/ContentInfo;
    .locals 0

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Landroid/view/ContentInfo;

    return-object p0
.end method

.method public j(ILjava/lang/Object;)V
    .locals 3

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    const-string v0, ""

    goto :goto_0

    :pswitch_1
    const-string v0, "RESULT_DELETE_SKIP_FILE_SUCCESS"

    goto :goto_0

    :pswitch_2
    const-string v0, "RESULT_INSTALL_SKIP_FILE_SUCCESS"

    goto :goto_0

    :pswitch_3
    const-string v0, "RESULT_PARSE_EXCEPTION"

    goto :goto_0

    :pswitch_4
    const-string v0, "RESULT_IO_EXCEPTION"

    goto :goto_0

    :pswitch_5
    const-string v0, "RESULT_BASELINE_PROFILE_NOT_FOUND"

    goto :goto_0

    :pswitch_6
    const-string v0, "RESULT_DESIRED_FORMAT_UNSUPPORTED"

    goto :goto_0

    :pswitch_7
    const-string v0, "RESULT_NOT_WRITABLE"

    goto :goto_0

    :pswitch_8
    const-string v0, "RESULT_UNSUPPORTED_ART_VERSION"

    goto :goto_0

    :pswitch_9
    const-string v0, "RESULT_ALREADY_INSTALLED"

    goto :goto_0

    :pswitch_a
    const-string v0, "RESULT_INSTALL_SUCCESS"

    :goto_0
    const/4 v1, 0x6

    const-string v2, "ProfileInstaller"

    if-eq p1, v1, :cond_0

    const/4 v1, 0x7

    if-eq p1, v1, :cond_0

    const/16 v1, 0x8

    if-eq p1, v1, :cond_0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_0
    check-cast p2, Ljava/lang/Throwable;

    invoke-static {v2, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Landroidx/profileinstaller/ProfileInstallReceiver;

    invoke-virtual {p0, p1}, Landroid/content/BroadcastReceiver;->setResultCode(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public k(I)V
    .locals 0

    return-void
.end method

.method public l(Landroid/net/Uri;)V
    .locals 0

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Landroid/view/ContentInfo$Builder;

    invoke-static {p0, p1}, Lq8;->s(Landroid/view/ContentInfo$Builder;Landroid/net/Uri;)V

    return-void
.end method

.method public m()I
    .locals 0

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Landroid/view/ContentInfo;

    invoke-static {p0}, Lq8;->v(Landroid/view/ContentInfo;)I

    move-result p0

    return p0
.end method

.method public n(IF)V
    .locals 0

    return-void
.end method

.method public o(Lfz;)Z
    .locals 1

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, La2;

    iget-object v0, p0, La2;->f:Lfz;

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, p1

    check-cast v0, Lxf0;

    invoke-virtual {v0}, Lxf0;->getItem()Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    iput v0, p0, La2;->V:I

    iget-object p0, p0, La2;->i:Lb00;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1}, Lb00;->o(Lfz;)Z

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public onApplyWindowInsets(Landroid/view/View;Lzp0;)Lzp0;
    .locals 0

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {p0, p2}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setWindowInsets(Lzp0;)Lzp0;

    move-result-object p0

    return-object p0
.end method

.method public onCloseMenu(Lfz;Z)V
    .locals 2

    instance-of v0, p1, Lxf0;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lfz;->getRootMenu()Lfz;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lfz;->close(Z)V

    :cond_0
    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, La2;

    iget-object p0, p0, La2;->i:Lb00;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1, p2}, Lb00;->onCloseMenu(Lfz;Z)V

    :cond_1
    return-void
.end method

.method public onMenuItemSelected(Lfz;Landroid/view/MenuItem;)Z
    .locals 2

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lz40;

    iget-object p0, p0, Lz40;->c:Lf90;

    if-eqz p0, :cond_2

    iget-object p0, p0, Lf90;->d:Lcom/fastemulator/gba/RomListActivity;

    sget p1, Lcom/fastemulator/gba/RomListActivity;->I:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const p2, 0x7f0900fb

    const-string v0, "android.intent.extra.LOCAL_ONLY"

    const/4 v1, 0x1

    if-ne p1, p2, :cond_0

    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p2, "android.intent.category.OPENABLE"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "*/*"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    iget-object p0, p0, Lcom/fastemulator/gba/RomListActivity;->p:Lo2;

    invoke-virtual {p0, p1}, Lo2;->a(Ljava/lang/Object;)V

    return v1

    :cond_0
    const p2, 0x7f0900fc

    if-ne p1, p2, :cond_1

    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object p0, p0, Lcom/fastemulator/gba/RomListActivity;->q:Lo2;

    invoke-virtual {p0, p1}, Lo2;->a(Ljava/lang/Object;)V

    return v1

    :cond_1
    const p2, 0x7f0900fd

    if-ne p1, p2, :cond_2

    new-instance p1, Lcom/fastemulator/gba/RomListActivity$b;

    invoke-direct {p1}, Lcom/fastemulator/gba/RomListActivity$b;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    return v1

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public onMenuModeChange(Lfz;)V
    .locals 0

    return-void
.end method

.method public p(Ljava/lang/Object;)V
    .locals 3

    check-cast p1, Luv;

    iget-object v0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast v0, Landroidx/fragment/app/i;

    if-eqz p1, :cond_2

    invoke-static {v0}, Landroidx/fragment/app/i;->access$200(Landroidx/fragment/app/i;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {v0}, Landroidx/fragment/app/o;->requireView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-static {v0}, Landroidx/fragment/app/i;->access$000(Landroidx/fragment/app/i;)Landroid/app/Dialog;

    move-result-object v1

    if-eqz v1, :cond_2

    const/4 v1, 0x3

    invoke-static {v1}, Landroidx/fragment/app/y;->L(I)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DialogFragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " setting the content view on "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Landroidx/fragment/app/i;->access$000(Landroidx/fragment/app/i;)Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "FragmentManager"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {v0}, Landroidx/fragment/app/i;->access$000(Landroidx/fragment/app/i;)Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-void

    :cond_1
    const-string p0, "DialogFragment can not be attached to a container view"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public q(I)V
    .locals 0

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Landroid/view/ContentInfo$Builder;

    invoke-static {p0, p1}, Lq8;->r(Landroid/view/ContentInfo$Builder;I)V

    return-void
.end method

.method public s(Ljava/util/Set;)V
    .locals 7

    sget-object v0, Lmk0;->i:Lio;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lxe0;

    :cond_1
    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Lxe0;->i:J

    invoke-virtual {v1, p0, v2, v3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    const/4 v1, 0x0

    :cond_2
    move-object v2, v1

    check-cast v2, [I

    array-length v3, v2

    new-array v4, v3, [I

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {p1, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    aget v6, v2, v5

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    aget v6, v2, v5

    :goto_1
    aput v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    if-nez v1, :cond_5

    move-object v1, v0

    :cond_5
    invoke-virtual {p0, v1, v4}, Lxe0;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :goto_2
    return-void
.end method

.method public setExtras(Landroid/os/Bundle;)V
    .locals 0

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Landroid/view/ContentInfo$Builder;

    invoke-static {p0, p1}, Lq8;->t(Landroid/view/ContentInfo$Builder;Landroid/os/Bundle;)V

    return-void
.end method

.method public t(IIZ)Ljava/util/Map;
    .locals 9

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Landroid/util/DisplayMetrics;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    mul-int/lit16 v1, p2, 0xf0

    div-int/lit16 v1, v1, 0xa0

    if-le v1, p1, :cond_0

    mul-int/lit16 v1, p1, 0xa0

    div-int/lit16 v1, v1, 0xf0

    move v2, v1

    move v1, p1

    goto :goto_0

    :cond_0
    move v2, p2

    :goto_0
    new-instance v3, Landroid/graphics/Rect;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v4, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v1

    sub-int v1, p1, v1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v3, v1, v4}, Landroid/graphics/Rect;->offsetTo(II)V

    const-string v1, "video"

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_1

    invoke-static {}, Lcom/fastemulator/gba/settings/EmulatorSettings;->i()Z

    move-result p3

    if-eqz p3, :cond_1

    return-object v0

    :cond_1
    const p3, 0x3f99999a    # 1.2f

    iget v1, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p3, v1

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v4, v4, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    const/high16 p1, 0x41200000    # 10.0f

    iget p2, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p2

    float-to-int p1, p1

    iget p2, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr p2, p1

    iput p2, v1, Landroid/graphics/Rect;->left:I

    iget p2, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr p2, p1

    iput p2, v1, Landroid/graphics/Rect;->right:I

    iget p2, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p2, p1

    iput p2, v1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    iget p2, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x43c80000    # 400.0f

    mul-float/2addr v2, p2

    cmpl-float p1, p1, v2

    if-lez p1, :cond_2

    const/high16 p1, 0x43700000    # 240.0f

    mul-float/2addr p1, p2

    float-to-int p1, p1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result p2

    if-le p2, p1, :cond_2

    iget p2, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p2, p1

    iput p2, v1, Landroid/graphics/Rect;->top:I

    :cond_2
    sget-object p1, Lev;->a:Landroid/graphics/Rect;

    const/16 p2, 0x11

    invoke-static {v1, p1, p3, p2}, Lx1;->r(Landroid/graphics/Rect;Landroid/graphics/Rect;FI)Landroid/graphics/Rect;

    move-result-object p1

    sget-object p2, Lev;->b:Landroid/graphics/Rect;

    const/16 v2, 0x12

    invoke-static {v1, p2, p3, v2}, Lx1;->r(Landroid/graphics/Rect;Landroid/graphics/Rect;FI)Landroid/graphics/Rect;

    move-result-object p2

    sget-object v2, Lev;->m:Landroid/graphics/Rect;

    const/16 v5, 0x9

    invoke-static {v1, v2, p3, v5}, Lx1;->r(Landroid/graphics/Rect;Landroid/graphics/Rect;FI)Landroid/graphics/Rect;

    move-result-object v2

    sget-object v5, Lev;->n:Landroid/graphics/Rect;

    const/16 v6, 0xa

    invoke-static {v1, v5, p3, v6}, Lx1;->r(Landroid/graphics/Rect;Landroid/graphics/Rect;FI)Landroid/graphics/Rect;

    move-result-object v5

    sget-object v6, Lev;->l:Landroid/graphics/Rect;

    const/16 v7, 0x14

    invoke-static {v1, v6, p3, v7}, Lx1;->r(Landroid/graphics/Rect;Landroid/graphics/Rect;FI)Landroid/graphics/Rect;

    move-result-object v6

    iget v7, p1, Landroid/graphics/Rect;->right:I

    iget v8, v6, Landroid/graphics/Rect;->left:I

    if-le v7, v8, :cond_3

    iget p0, v1, Landroid/graphics/Rect;->right:I

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v7

    sub-int/2addr p0, v7

    invoke-virtual {v1}, Landroid/graphics/Rect;->centerY()I

    move-result v7

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    sub-int/2addr v7, v8

    invoke-virtual {v6, p0, v7}, Landroid/graphics/Rect;->offsetTo(II)V

    goto :goto_1

    :cond_3
    const/high16 v7, 0x43a00000    # 320.0f

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v7, p0

    float-to-int p0, v7

    iget v7, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v7, v8

    sub-int/2addr v7, p0

    if-lez v7, :cond_4

    invoke-virtual {v6, v7, v4}, Landroid/graphics/Rect;->offset(II)V

    :cond_4
    :goto_1
    const-string p0, "dpad"

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "ab"

    invoke-virtual {v0, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "tl"

    invoke-virtual {v0, p0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "tr"

    invoke-virtual {v0, p0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "start"

    invoke-virtual {v0, p0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lev;->A:Landroid/graphics/Rect;

    const/16 p1, 0xc

    invoke-static {v1, p0, p3, p1}, Lx1;->r(Landroid/graphics/Rect;Landroid/graphics/Rect;FI)Landroid/graphics/Rect;

    move-result-object p0

    iget p1, p0, Landroid/graphics/Rect;->bottom:I

    iget p2, v3, Landroid/graphics/Rect;->bottom:I

    if-ge p1, p2, :cond_5

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p1

    iput p1, p0, Landroid/graphics/Rect;->bottom:I

    iput v4, p0, Landroid/graphics/Rect;->top:I

    iget p2, v2, Landroid/graphics/Rect;->top:I

    if-le p2, p1, :cond_5

    iget p1, v1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result p2

    add-int/2addr p2, p1

    iput p2, p0, Landroid/graphics/Rect;->right:I

    iget p1, v1, Landroid/graphics/Rect;->left:I

    iput p1, p0, Landroid/graphics/Rect;->left:I

    :cond_5
    const-string p1, "menu"

    invoke-virtual {v0, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget v0, p0, Lx1;->c:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ContentInfoCompat{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Landroid/view/ContentInfo;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method
