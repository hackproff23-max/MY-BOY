.class public final synthetic Lu4;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lu4;->c:I

    iput-object p2, p0, Lu4;->f:Ljava/lang/Object;

    iput-object p3, p0, Lu4;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Runnable;Lv4;)V
    .locals 1

    const/16 v0, 0xc

    iput v0, p0, Lu4;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu4;->d:Ljava/lang/Object;

    iput-object p2, p0, Lu4;->f:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lmq;Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 0

    const/4 p1, 0x3

    iput p1, p0, Lu4;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lu4;->f:Ljava/lang/Object;

    iput-object p3, p0, Lu4;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    iget v0, p0, Lu4;->c:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    iget-object v5, p0, Lu4;->f:Ljava/lang/Object;

    iget-object p0, p0, Lu4;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Ljava/lang/Runnable;

    check-cast v5, Lv4;

    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v5}, Lv4;->b()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v5}, Lv4;->b()V

    throw p0

    :pswitch_0
    check-cast v5, Lcom/fastemulator/gba/RomListActivity$c;

    check-cast p0, Ln90;

    iget-object v0, v5, Lcom/fastemulator/gba/RomListActivity$c;->e:Lm90;

    iget-object v1, v0, Lm90;->d:Ljava/lang/Object;

    check-cast v1, Lcom/fastemulator/gba/db/RomDatabase_Impl;

    new-instance v5, Lvv;

    invoke-direct {v5, v2, v0, p0}, Lvv;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v4, v3, v5}, Lv90;->H(Lt90;ZZLir;)Ljava/lang/Object;

    return-void

    :pswitch_1
    check-cast v5, Lu80;

    check-cast p0, Landroid/graphics/Typeface;

    invoke-virtual {v5, p0}, Lu80;->onFontRetrieved(Landroid/graphics/Typeface;)V

    return-void

    :pswitch_2
    check-cast v5, Lcom/google/common/cache/RemovalListener;

    check-cast p0, Lcom/google/common/cache/RemovalNotification;

    invoke-static {v5, p0}, Lcom/google/common/cache/RemovalListeners;->b(Lcom/google/common/cache/RemovalListener;Lcom/google/common/cache/RemovalNotification;)V

    return-void

    :pswitch_3
    check-cast v5, Ljava/util/concurrent/BlockingQueue;

    check-cast p0, Lcom/google/common/util/concurrent/ListenableFuture;

    invoke-static {v5, p0}, Lcom/google/common/util/concurrent/MoreExecutors;->c(Ljava/util/concurrent/BlockingQueue;Lcom/google/common/util/concurrent/ListenableFuture;)V

    return-void

    :pswitch_4
    check-cast v5, Lcom/google/android/material/button/MaterialButton;

    check-cast p0, Ljava/lang/Runnable;

    invoke-static {v5, p0}, Lcom/google/android/material/button/MaterialButton;->e(Lcom/google/android/material/button/MaterialButton;Ljava/lang/Runnable;)V

    return-void

    :pswitch_5
    check-cast v5, Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAccountCredential;

    check-cast p0, Lg10;

    :try_start_1
    invoke-virtual {v5}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAccountCredential;->getToken()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    :goto_0
    invoke-virtual {p0, v1}, Lg10;->i(Ljava/lang/Object;)V

    return-void

    :pswitch_6
    check-cast v5, Lbm;

    check-cast p0, Landroid/graphics/Rect;

    iget-object v0, v5, Lbm;->d:Lg80;

    iget v6, v5, Lbm;->f:I

    iget v7, v5, Lbm;->g:I

    invoke-interface {v0, v6, v7}, Lg80;->d(II)V

    iget-object v0, v5, Lbm;->h:Lcom/fastemulator/gba/EmulatorActivity;

    iget-object v6, v0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    iget-object v7, v5, Lbm;->d:Lg80;

    iget-object v8, v6, Lhm;->m:Lf80;

    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iget-object p0, v6, Lhm;->l:Le80;

    invoke-interface {v7, v8, v9, v1, p0}, Lg80;->j(Lf80;Landroid/graphics/RectF;Landroid/graphics/Rect;Le80;)Lf80;

    move-result-object p0

    iput-object p0, v6, Lhm;->m:Lf80;

    iget-object p0, v0, Lcom/fastemulator/gba/EmulatorActivity;->L:Lel0;

    if-eqz p0, :cond_1a

    iget-object v0, v5, Lbm;->d:Lg80;

    iget-object v5, v5, Lbm;->c:Ljava/util/Map;

    iget-object v6, p0, Lel0;->g:Landroid/content/SharedPreferences;

    iget-object v7, p0, Lel0;->j:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    move v9, v4

    :cond_0
    :goto_1
    if-ge v9, v8, :cond_1

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Lsf;

    invoke-static {v0, v10}, Lcom/fastemulator/gba/HdPad;->freeTiles(Lg80;Lsf;)V

    iget-object v11, v10, Lsf;->d:Lf80;

    if-eqz v11, :cond_0

    invoke-interface {v0, v11}, Lg80;->b(Lf80;)V

    iput-object v1, v10, Lsf;->d:Lf80;

    goto :goto_1

    :cond_1
    invoke-virtual {v7}, Ljava/util/ArrayList;->clear()V

    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_2
    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "menu"

    const/16 v11, 0xa

    if-eqz v9, :cond_16

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v5, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/Rect;

    const-string v13, "dpad"

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    new-instance v9, Lmj;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    const-string v10, "dpad4Way"

    invoke-interface {v6, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    iput-boolean v10, v9, Lmj;->e:Z

    sget-object v10, Lev;->a:Landroid/graphics/Rect;

    invoke-virtual {v9, v11, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto/16 :goto_3

    :cond_3
    const-string v13, "ab"

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const-string v14, "abButtonPress"

    if-eqz v13, :cond_4

    new-instance v9, Lkk0;

    invoke-direct {v9, v2, v3}, Lkk0;-><init>(II)V

    invoke-interface {v6, v14, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    iput-boolean v10, v9, Lkk0;->g:Z

    sget-object v10, Lev;->b:Landroid/graphics/Rect;

    invoke-virtual {v9, v11, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto/16 :goto_3

    :cond_4
    const-string v13, "a"

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    new-instance v9, Ln9;

    invoke-direct {v9, v3}, Ln9;-><init>(I)V

    sget-object v10, Lev;->e:Landroid/graphics/Rect;

    invoke-virtual {v9, v11, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto/16 :goto_3

    :cond_5
    const-string v13, "b"

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    new-instance v9, Ln9;

    invoke-direct {v9, v2}, Ln9;-><init>(I)V

    sget-object v10, Lev;->h:Landroid/graphics/Rect;

    invoke-virtual {v9, v11, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto/16 :goto_3

    :cond_6
    const-string v13, "turbo_ab"

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_7

    new-instance v9, Lkk0;

    const/16 v10, 0x2000

    const/16 v13, 0x1000

    invoke-direct {v9, v10, v13}, Lkk0;-><init>(II)V

    invoke-interface {v6, v14, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    iput-boolean v10, v9, Lkk0;->g:Z

    sget-object v10, Lev;->k:Landroid/graphics/Rect;

    invoke-virtual {v9, v11, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto/16 :goto_3

    :cond_7
    const-string v13, "a+b"

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_8

    new-instance v9, Ln9;

    const/4 v10, 0x3

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->r:Landroid/graphics/Rect;

    invoke-virtual {v9, v11, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto/16 :goto_3

    :cond_8
    const-string v11, "tl"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const/16 v13, 0xf

    if-eqz v11, :cond_9

    new-instance v9, Ln9;

    const/16 v10, 0x200

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->m:Landroid/graphics/Rect;

    invoke-virtual {v9, v13, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto/16 :goto_3

    :cond_9
    const-string v11, "tr"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_a

    new-instance v9, Ln9;

    const/16 v10, 0x100

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->n:Landroid/graphics/Rect;

    invoke-virtual {v9, v13, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto/16 :goto_3

    :cond_a
    const-string v11, "tl+tr"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_b

    new-instance v9, Ln9;

    const/16 v10, 0x300

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->s:Landroid/graphics/Rect;

    invoke-virtual {v9, v13, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto/16 :goto_3

    :cond_b
    const-string v11, "tl+a"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_c

    new-instance v9, Ln9;

    const/16 v10, 0x201

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->t:Landroid/graphics/Rect;

    invoke-virtual {v9, v13, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto/16 :goto_3

    :cond_c
    const-string v11, "tl+b"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d

    new-instance v9, Ln9;

    const/16 v10, 0x202

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->u:Landroid/graphics/Rect;

    invoke-virtual {v9, v13, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto/16 :goto_3

    :cond_d
    const-string v11, "tr+a"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_e

    new-instance v9, Ln9;

    const/16 v10, 0x101

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->v:Landroid/graphics/Rect;

    invoke-virtual {v9, v13, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto/16 :goto_3

    :cond_e
    const-string v11, "tr+b"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_f

    new-instance v9, Ln9;

    const/16 v10, 0x102

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->w:Landroid/graphics/Rect;

    invoke-virtual {v9, v13, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto/16 :goto_3

    :cond_f
    const-string v11, "start"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :mb_sel

    new-instance v9, Ln9;

    const/16 v10, 0x8

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->l:Landroid/graphics/Rect;

    const/16 v11, 0x64

    invoke-virtual {v9, v11, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto :goto_3

    :mb_sel
    const-string v11, "select"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_10

    new-instance v9, Ln9;

    const/4 v10, 0x4

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->l:Landroid/graphics/Rect;

    const/16 v11, 0x64

    invoke-virtual {v9, v11, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto :goto_3

    :cond_10
    const-string v11, "load"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const/16 v13, 0x3e8

    if-eqz v11, :cond_11

    new-instance v9, Ln9;

    const/high16 v10, 0x10000

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->y:Landroid/graphics/Rect;

    invoke-virtual {v9, v13, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto :goto_3

    :cond_11
    const-string v11, "save"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_12

    new-instance v9, Ln9;

    const/high16 v10, 0x20000

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->z:Landroid/graphics/Rect;

    invoke-virtual {v9, v13, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto :goto_3

    :cond_12
    const-string v11, "ff"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_13

    new-instance v9, Ln9;

    const/high16 v10, 0x40000

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->x:Landroid/graphics/Rect;

    invoke-virtual {v9, v13, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto :goto_3

    :cond_13
    const-string v11, "ss"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_14

    new-instance v9, Ln9;

    const/high16 v10, 0x80000

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->B:Landroid/graphics/Rect;

    invoke-virtual {v9, v13, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto :goto_3

    :cond_14
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_15

    new-instance v9, Ln9;

    const/high16 v10, 0x100000

    invoke-direct {v9, v10}, Ln9;-><init>(I)V

    sget-object v10, Lev;->A:Landroid/graphics/Rect;

    invoke-virtual {v9, v13, v12, v10}, Lsf;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto :goto_3

    :cond_15
    move-object v9, v1

    :goto_3
    if-eqz v9, :cond_2

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    :cond_16
    invoke-interface {v5, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_17

    goto :goto_4

    :cond_17
    move v3, v4

    :goto_4
    iput-boolean v3, p0, Lel0;->J:Z

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1a

    const-string v1, "hideControls"

    invoke-interface {v6, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1a

    iget-object v1, p0, Lel0;->q:Le80;

    if-nez v1, :cond_19

    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v4, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    iget-object v3, p0, Lel0;->f:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/fastemulator/gba/HdPad;->load(Landroid/content/Context;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v3, "controlsTransparency"

    invoke-interface {v6, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-lez v3, :cond_18

    if-gt v3, v11, :cond_18

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-static {v5, v6, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    sub-int/2addr v11, v3

    mul-int/lit8 v11, v11, 0x14

    add-int/lit8 v11, v11, 0x37

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v3, 0x0

    invoke-virtual {v5, v1, v3, v3, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    move-object v1, v2

    :cond_18
    invoke-interface {v0, v1}, Lg80;->n(Landroid/graphics/Bitmap;)Le80;

    move-result-object v1

    iput-object v1, p0, Lel0;->q:Le80;

    :cond_19
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_5
    if-ge v4, v1, :cond_1a

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v4, v4, 0x1

    check-cast v2, Lsf;

    iget-object v3, p0, Lel0;->q:Le80;

    iget-object v5, v2, Lsf;->d:Lf80;

    iget-object v6, v2, Lsf;->b:Landroid/graphics/RectF;

    iget-object v8, v2, Lsf;->c:Landroid/graphics/Rect;

    invoke-static {v8}, Lcom/fastemulator/gba/HdPad;->s(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v8

    invoke-interface {v0, v5, v6, v8, v3}, Lg80;->j(Lf80;Landroid/graphics/RectF;Landroid/graphics/Rect;Le80;)Lf80;

    move-result-object v3

    iput-object v3, v2, Lsf;->d:Lf80;

    goto :goto_5

    :cond_1a
    return-void

    :pswitch_7
    check-cast v5, Landroidx/fragment/app/g;

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v5, Landroidx/fragment/app/g;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_1b
    :goto_6
    if-ge v4, v1, :cond_1c

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v4, v4, 0x1

    check-cast v2, Lci;

    iget-object v2, v2, Landroidx/fragment/app/f;->a:Landroidx/fragment/app/f0;

    iget-object v3, v2, Landroidx/fragment/app/f0;->c:Landroidx/fragment/app/o;

    invoke-virtual {v3}, Landroidx/fragment/app/o;->getView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1b

    iget v2, v2, Landroidx/fragment/app/f0;->a:I

    invoke-static {v2, v3, p0}, Lae0;->a(ILandroid/view/View;Landroid/view/ViewGroup;)V

    goto :goto_6

    :cond_1c
    return-void

    :pswitch_8
    check-cast v5, Landroid/view/View;

    check-cast p0, Landroid/graphics/Rect;

    invoke-static {v5, p0}, Lmq;->j(Landroid/view/View;Landroid/graphics/Rect;)V

    return-void

    :pswitch_9
    check-cast v5, Lcom/google/common/util/concurrent/ClosingFuture;

    check-cast p0, Lcom/google/common/util/concurrent/ClosingFuture$ValueAndCloserConsumer;

    invoke-static {p0, v5}, Lcom/google/common/util/concurrent/ClosingFuture;->b(Lcom/google/common/util/concurrent/ClosingFuture$ValueAndCloserConsumer;Lcom/google/common/util/concurrent/ClosingFuture;)V

    return-void

    :pswitch_a
    check-cast v5, Lcom/google/common/base/Supplier;

    check-cast p0, Ljava/lang/Runnable;

    invoke-static {v5, p0}, Lcom/google/common/util/concurrent/Callables;->b(Lcom/google/common/base/Supplier;Ljava/lang/Runnable;)V

    return-void

    :pswitch_b
    check-cast v5, Lv4;

    check-cast p0, Ljava/lang/Runnable;

    :try_start_2
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {v5}, Lv4;->b()V

    return-void

    :catchall_1
    move-exception p0

    invoke-virtual {v5}, Lv4;->b()V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
