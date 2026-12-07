.class public final synthetic Lh2;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Lh2;->c:I

    iput-object p1, p0, Lh2;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a()V
    .locals 5

    iget-object p0, p0, Lh2;->d:Ljava/lang/Object;

    check-cast p0, Lro;

    const-string v0, "fetchFonts result is not OK. ("

    iget-object v1, p0, Lro;->f:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lro;->o:Llq0;

    if-nez v2, :cond_0

    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    goto/16 :goto_7

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {p0}, Lro;->c()Lbp;

    move-result-object v1

    iget v2, v1, Lbp;->f:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    iget-object v3, p0, Lro;->f:Ljava/lang/Object;

    monitor-enter v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    monitor-exit v3

    goto :goto_0

    :catchall_1
    move-exception v0

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    move-exception v0

    goto/16 :goto_4

    :cond_1
    :goto_0
    if-nez v2, :cond_4

    :try_start_4
    const-string v0, "EmojiCompat.FontRequestEmojiCompatConfig.buildTypeface"

    sget v2, Lri0;->a:I

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    iget-object v0, p0, Lro;->c:Landroid/content/Context;

    const/4 v2, 0x1

    new-array v2, v2, [Lbp;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    sget-object v4, Lok0;->a:Lmk0;

    const-string v4, "TypefaceCompat.createFromFontInfo"

    invoke-static {v4}, Llq0;->c(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    :try_start_5
    sget-object v4, Lok0;->a:Lmk0;

    invoke-virtual {v4, v0, v2, v3}, Lmk0;->r(Landroid/content/Context;[Lbp;I)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    :try_start_6
    invoke-static {}, Landroid/os/Trace;->endSection()V

    iget-object v2, p0, Lro;->c:Landroid/content/Context;

    iget-object v1, v1, Lbp;->a:Landroid/net/Uri;

    invoke-static {v2, v1}, Llq0;->D(Landroid/content/Context;Landroid/net/Uri;)Ljava/nio/MappedByteBuffer;

    move-result-object v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    if-eqz v1, :cond_3

    if-eqz v0, :cond_3

    :try_start_7
    const-string v2, "EmojiCompat.MetadataRepo.create"

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    new-instance v2, Ll00;

    invoke-static {v1}, Lch;->L(Ljava/nio/MappedByteBuffer;)Lj00;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Ll00;-><init>(Landroid/graphics/Typeface;Lj00;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :try_start_8
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    :try_start_9
    invoke-static {}, Landroid/os/Trace;->endSection()V

    iget-object v0, p0, Lro;->f:Ljava/lang/Object;

    monitor-enter v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :try_start_a
    iget-object v1, p0, Lro;->o:Llq0;

    if-eqz v1, :cond_2

    invoke-virtual {v1, v2}, Llq0;->F(Ll00;)V

    goto :goto_1

    :catchall_3
    move-exception v1

    goto :goto_2

    :cond_2
    :goto_1
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :try_start_b
    invoke-virtual {p0}, Lro;->a()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    return-void

    :goto_2
    :try_start_c
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    :try_start_d
    throw v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    :catchall_4
    move-exception v0

    :try_start_e
    sget v1, Lri0;->a:I

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unable to open file."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_5
    move-exception v0

    goto :goto_3

    :catchall_6
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    :goto_3
    :try_start_f
    sget v1, Lri0;->a:I

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_4
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    :goto_4
    iget-object v2, p0, Lro;->f:Ljava/lang/Object;

    monitor-enter v2

    :try_start_10
    iget-object v1, p0, Lro;->o:Llq0;

    if-eqz v1, :cond_5

    invoke-virtual {v1, v0}, Llq0;->E(Ljava/lang/Throwable;)V

    goto :goto_5

    :catchall_7
    move-exception p0

    goto :goto_6

    :cond_5
    :goto_5
    monitor-exit v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    invoke-virtual {p0}, Lro;->a()V

    return-void

    :goto_6
    :try_start_11
    monitor-exit v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    throw p0

    :goto_7
    :try_start_12
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    throw p0
.end method


# virtual methods
.method public final run()V
    .locals 37

    move-object/from16 v0, p0

    iget v1, v0, Lh2;->c:I

    const-wide/16 v2, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x3

    const/4 v6, 0x4

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    packed-switch v1, :pswitch_data_0

    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, [Ljava/util/stream/IntStream;

    invoke-static {v0}, Lcom/google/common/collect/Streams;->e([Ljava/util/stream/IntStream;)V

    return-void

    :pswitch_0
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, [Ljava/util/stream/Stream;

    invoke-static {v0}, Lcom/google/common/collect/Streams;->a([Ljava/util/stream/Stream;)V

    return-void

    :pswitch_1
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, [Ljava/util/stream/LongStream;

    invoke-static {v0}, Lcom/google/common/collect/Streams;->f([Ljava/util/stream/LongStream;)V

    return-void

    :pswitch_2
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, [Ljava/util/stream/DoubleStream;

    invoke-static {v0}, Lcom/google/common/collect/Streams;->d([Ljava/util/stream/DoubleStream;)V

    return-void

    :pswitch_3
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    return-void

    :pswitch_4
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/search/SearchBar;

    invoke-static {v0}, Lcom/google/android/material/search/SearchBar;->p(Lcom/google/android/material/search/SearchBar;)V

    return-void

    :pswitch_5
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Lcom/fastemulator/gba/RomPickerActivity$a;

    iget-object v1, v0, Lcom/fastemulator/gba/RomPickerActivity$a;->b:Lg10;

    iget-object v0, v0, Lcom/fastemulator/gba/RomPickerActivity$a;->c:Ll90;

    iget-object v0, v0, Ll90;->a:Ljava/lang/Object;

    check-cast v0, Lt90;

    new-instance v2, Leg;

    invoke-direct {v2, v10}, Leg;-><init>(I)V

    invoke-static {v0, v10, v9, v2}, Lv90;->H(Lt90;ZZLir;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-virtual {v1, v0}, Lg10;->i(Ljava/lang/Object;)V

    return-void

    :pswitch_6
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Lcom/fastemulator/gba/RomListActivity$c;

    iget-object v1, v0, Lcom/fastemulator/gba/RomListActivity$c;->b:Lg10;

    iget-object v0, v0, Lcom/fastemulator/gba/RomListActivity$c;->d:Ll90;

    iget-object v0, v0, Ll90;->a:Ljava/lang/Object;

    check-cast v0, Lt90;

    new-instance v2, Leg;

    invoke-direct {v2, v10}, Leg;-><init>(I)V

    invoke-static {v0, v10, v9, v2}, Lv90;->H(Lt90;ZZLir;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-virtual {v1, v0}, Lg10;->i(Ljava/lang/Object;)V

    return-void

    :pswitch_7
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Lz50;

    iget-object v1, v0, Lz50;->j:Lxv;

    iget v2, v0, Lz50;->d:I

    if-nez v2, :cond_0

    iput-boolean v10, v0, Lz50;->f:Z

    sget-object v2, Lnv;->ON_PAUSE:Lnv;

    invoke-virtual {v1, v2}, Lxv;->e(Lnv;)V

    :cond_0
    iget v2, v0, Lz50;->c:I

    if-nez v2, :cond_1

    iget-boolean v2, v0, Lz50;->f:Z

    if-eqz v2, :cond_1

    sget-object v2, Lnv;->ON_STOP:Lnv;

    invoke-virtual {v1, v2}, Lxv;->e(Lnv;)V

    iput-boolean v10, v0, Lz50;->g:Z

    :cond_1
    return-void

    :pswitch_8
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/motion/MaterialBackOrchestrator;

    invoke-virtual {v0}, Lcom/google/android/material/motion/MaterialBackOrchestrator;->startListeningForBackCallbacksWithPriorityOverlay()V

    return-void

    :pswitch_9
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/timepicker/MaterialTimePicker;

    invoke-static {v0}, Lcom/google/android/material/timepicker/MaterialTimePicker;->k(Lcom/google/android/material/timepicker/MaterialTimePicker;)V

    return-void

    :pswitch_a
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/button/MaterialButton;

    invoke-static {v0}, Lcom/google/android/material/button/MaterialButton;->b(Lcom/google/android/material/button/MaterialButton;)V

    return-void

    :pswitch_b
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/Future;

    invoke-static {v0}, Lcom/google/common/util/concurrent/Futures;->b(Ljava/util/concurrent/Future;)V

    return-void

    :pswitch_c
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Landroidx/fragment/app/y;

    iget-object v0, v0, Landroidx/fragment/app/y;->o:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_0
    if-ge v9, v1, :cond_2

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v9, v9, 0x1

    check-cast v2, Lp50;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    :cond_2
    return-void

    :pswitch_d
    invoke-direct {v0}, Lh2;->a()V

    return-void

    :pswitch_e
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lhm;

    :goto_1
    monitor-enter v1

    :try_start_0
    iget v0, v1, Lhm;->p:I

    if-ne v0, v7, :cond_3

    iput v9, v1, Lhm;->p:I

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    goto :goto_2

    :catchall_0
    move-exception v0

    goto/16 :goto_12

    :cond_3
    :goto_2
    iget v0, v1, Lhm;->p:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_4

    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :try_start_2
    iget-object v0, v1, Lhm;->q:Ljava/lang/Runnable;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    iput-object v8, v1, Lhm;->q:Ljava/lang/Runnable;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    goto :goto_2

    :cond_4
    iget v0, v1, Lhm;->p:I

    if-ne v0, v5, :cond_5

    iput v10, v1, Lhm;->p:I

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    :cond_5
    iget v0, v1, Lhm;->p:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eq v0, v6, :cond_6

    move v0, v10

    goto :goto_3

    :cond_6
    move v0, v9

    :goto_3
    monitor-exit v1

    if-eqz v0, :cond_1d

    iget-object v0, v1, Lhm;->r:Ly10;

    iget-boolean v11, v1, Lhm;->s:Z

    if-eqz v11, :cond_7

    :try_start_3
    invoke-virtual {v0}, Ly10;->e()V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1

    iget-object v11, v1, Lhm;->n:Lcom/fastemulator/gba/Link;

    invoke-virtual {v11, v10}, Lcom/fastemulator/gba/Link;->runFrame(Z)V

    iput-boolean v9, v1, Lhm;->s:Z

    goto :goto_4

    :catch_1
    move-wide/from16 v19, v2

    move/from16 v17, v4

    move/from16 v16, v5

    move/from16 v18, v7

    goto/16 :goto_11

    :cond_7
    :goto_4
    iget-object v11, v1, Lhm;->n:Lcom/fastemulator/gba/Link;

    iget-object v11, v11, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iget-object v12, v1, Lhm;->u:Ltq;

    iget-object v13, v1, Lhm;->f:Landroid/media/AudioTrack;

    if-nez v13, :cond_8

    move v14, v9

    goto :goto_5

    :cond_8
    invoke-virtual {v13}, Landroid/media/AudioTrack;->getSampleRate()I

    move-result v14

    int-to-float v14, v14

    iget v15, v1, Lhm;->i:F

    div-float/2addr v14, v15

    float-to-int v14, v14

    :goto_5
    iget-object v15, v1, Lhm;->d:Lea0;

    iput v9, v1, Lhm;->k:I

    iput v9, v1, Lhm;->j:I

    move/from16 v16, v5

    iget-object v5, v1, Lhm;->e:Ljava/nio/ByteBuffer;

    invoke-virtual {v11, v5}, Lcom/fastemulator/gba/Console;->setScreenBuffer(Ljava/nio/Buffer;)V

    iget v5, v1, Lhm;->i:F

    const/high16 v17, 0x42700000    # 60.0f

    move/from16 v18, v7

    mul-float v7, v5, v17

    float-to-int v7, v7

    iput v7, v12, Ltq;->b:I

    iget v7, v1, Lhm;->h:I

    const/high16 v17, 0x3f800000    # 1.0f

    cmpl-float v17, v5, v17

    if-lez v17, :cond_9

    if-ge v7, v4, :cond_9

    move v7, v4

    :cond_9
    int-to-float v7, v7

    mul-float/2addr v7, v5

    float-to-int v5, v7

    iput v5, v12, Ltq;->a:I

    iput-wide v2, v12, Ltq;->d:J

    iput v9, v12, Ltq;->c:I

    move-wide/from16 v19, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v12, Ltq;->e:J

    if-eqz v13, :cond_a

    invoke-virtual {v13}, Landroid/media/AudioTrack;->play()V

    :cond_a
    move v2, v9

    :goto_6
    iget v3, v1, Lhm;->p:I

    if-ne v3, v10, :cond_12

    iget v3, v1, Lhm;->j:I

    if-eqz v3, :cond_c

    if-gez v3, :cond_b

    add-int/lit8 v3, v3, 0x1

    iput v3, v1, Lhm;->j:I

    const/16 v3, 0x20

    goto :goto_7

    :cond_b
    if-lez v3, :cond_c

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lhm;->j:I

    const/16 v3, 0x10

    goto :goto_7

    :cond_c
    move v3, v9

    :goto_7
    iget v5, v1, Lhm;->k:I

    if-eqz v5, :cond_e

    if-gez v5, :cond_d

    add-int/lit8 v5, v5, 0x1

    iput v5, v1, Lhm;->k:I

    or-int/lit8 v3, v3, 0x40

    goto :goto_8

    :cond_d
    if-lez v5, :cond_e

    add-int/lit8 v5, v5, -0x1

    iput v5, v1, Lhm;->k:I

    or-int/lit16 v3, v3, 0x80

    :cond_e
    :goto_8
    if-nez v0, :cond_10

    iget v5, v1, Lhm;->g:I

    or-int/2addr v3, v5

    add-int/lit8 v5, v2, 0x1

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_f

    move v2, v10

    goto :goto_9

    :cond_f
    move v2, v9

    :goto_9
    invoke-static {v3, v2}, Lhm;->a(IZ)I

    move-result v2

    invoke-virtual {v11, v2}, Lcom/fastemulator/gba/Console;->setKeys(I)V

    :goto_a
    move v2, v5

    goto :goto_c

    :cond_10
    iget v5, v1, Lhm;->t:I

    sub-int/2addr v5, v10

    iput v5, v1, Lhm;->t:I

    if-gtz v5, :cond_13

    iput v4, v1, Lhm;->t:I

    iget v5, v1, Lhm;->g:I

    or-int/2addr v3, v5

    add-int/lit8 v5, v2, 0x1

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_11

    move v2, v10

    goto :goto_b

    :cond_11
    move v2, v9

    :goto_b
    invoke-static {v3, v2}, Lhm;->a(IZ)I

    move-result v2

    invoke-virtual {v11, v2}, Lcom/fastemulator/gba/Console;->setKeys(I)V

    :try_start_4
    invoke-static {v6, v6}, Ly10;->a(SI)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v3, v0, Ly10;->f:Lx10;

    invoke-virtual {v3, v2}, Lx10;->b(Ljava/nio/ByteBuffer;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    :try_start_5
    invoke-virtual {v0}, Ly10;->e()V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_a

    :catch_3
    iput-boolean v10, v1, Lhm;->s:Z

    :cond_12
    move/from16 v17, v4

    goto/16 :goto_10

    :cond_13
    :goto_c
    if-eqz v15, :cond_14

    iget-object v3, v15, Lea0;->b:Lcom/fastemulator/gba/Console;

    iget-object v5, v15, Lea0;->d:[J

    invoke-virtual {v3, v5}, Lcom/fastemulator/gba/Console;->getRumblePattern([J)Z

    move-result v3

    if-eqz v3, :cond_14

    iget-object v3, v15, Lea0;->c:Landroid/os/Vibrator;

    const/4 v7, -0x1

    invoke-virtual {v3, v5, v7}, Landroid/os/Vibrator;->vibrate([JI)V

    :cond_14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v21

    move v3, v4

    iget-wide v4, v12, Ltq;->e:J

    sub-long v21, v21, v4

    iget v4, v12, Ltq;->b:I

    int-to-long v4, v4

    mul-long v21, v21, v4

    const-wide/16 v23, 0x3e8

    move v7, v3

    move-wide/from16 v25, v4

    div-long v3, v21, v23

    move/from16 v17, v7

    iget-wide v7, v12, Ltq;->d:J

    const-wide/16 v21, 0x1

    add-long v7, v7, v21

    iput-wide v7, v12, Ltq;->d:J

    cmp-long v21, v3, v7

    if-ltz v21, :cond_16

    if-lez v21, :cond_15

    iget v7, v12, Ltq;->c:I

    iget v8, v12, Ltq;->a:I

    if-ge v7, v8, :cond_15

    add-int/lit8 v7, v7, 0x1

    iput v7, v12, Ltq;->c:I

    goto :goto_d

    :cond_15
    iput-wide v3, v12, Ltq;->d:J

    iput v9, v12, Ltq;->c:I

    goto :goto_d

    :cond_16
    sub-long/2addr v7, v3

    mul-long v7, v7, v23

    div-long v7, v7, v25

    const-wide/16 v3, 0x14

    cmp-long v3, v7, v3

    if-ltz v3, :cond_17

    :try_start_6
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_4

    :catch_4
    :cond_17
    :goto_d
    iget v3, v12, Ltq;->c:I

    if-lez v3, :cond_18

    move v3, v10

    goto :goto_e

    :cond_18
    move v3, v9

    :goto_e
    iget-object v4, v1, Lhm;->n:Lcom/fastemulator/gba/Link;

    invoke-virtual {v4, v3}, Lcom/fastemulator/gba/Link;->runFrame(Z)V

    if-nez v3, :cond_1a

    iget-object v3, v1, Lhm;->a:Lbm;

    iget-object v4, v3, Lbm;->d:Lg80;

    iget-boolean v7, v3, Lbm;->b:Z

    invoke-interface {v4, v7}, Lg80;->k(Z)V

    iget-object v4, v3, Lbm;->h:Lcom/fastemulator/gba/EmulatorActivity;

    iget-object v7, v4, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    iget-object v8, v3, Lbm;->d:Lg80;

    iget-object v5, v7, Lhm;->l:Le80;

    invoke-interface {v8, v5}, Lg80;->m(Le80;)V

    iget-object v5, v7, Lhm;->e:Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-interface {v8, v5}, Lg80;->p(Ljava/nio/Buffer;)V

    iget-object v5, v7, Lhm;->m:Lf80;

    invoke-interface {v8, v5}, Lg80;->o(Lf80;)V

    invoke-static {v8, v3}, Lcom/fastemulator/gba/HdPad;->drawShell(Lg80;Lbm;)V

    iget-object v4, v4, Lcom/fastemulator/gba/EmulatorActivity;->L:Lel0;

    if-eqz v4, :cond_19

    iget-object v5, v3, Lbm;->d:Lg80;

    iget-object v7, v4, Lel0;->q:Le80;

    if-eqz v7, :cond_19

    invoke-interface {v5, v7}, Lg80;->m(Le80;)V

    const/16 v6, 0xbe2

    invoke-static {v6}, Landroid/opengl/GLES10;->glEnable(I)V

    iget-object v4, v4, Lel0;->j:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    move v8, v9

    :goto_f
    if-ge v8, v7, :cond_19

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v22

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v6, v22

    check-cast v6, Lsf;

    invoke-static {v5, v6}, Lcom/fastemulator/gba/HdPad;->drawCtl(Lg80;Lsf;)V

    const/4 v6, 0x4

    goto :goto_f

    :cond_19
    iget-object v3, v3, Lbm;->d:Lg80;

    invoke-interface {v3}, Lg80;->a()V

    :cond_1a
    if-eqz v13, :cond_1b

    iget-object v3, v1, Lhm;->v:[S

    invoke-virtual {v11, v3, v14}, Lcom/fastemulator/gba/Console;->getAudioSamples([SI)I

    move-result v3

    iget-object v4, v1, Lhm;->v:[S

    invoke-virtual {v13, v4, v9, v3}, Landroid/media/AudioTrack;->write([SII)I

    :cond_1b
    move/from16 v4, v17

    const/4 v6, 0x4

    const/4 v8, 0x0

    goto/16 :goto_6

    :goto_10
    if-eqz v13, :cond_1c

    invoke-virtual {v13}, Landroid/media/AudioTrack;->pause()V

    :cond_1c
    :goto_11
    move/from16 v5, v16

    move/from16 v4, v17

    move/from16 v7, v18

    move-wide/from16 v2, v19

    const/4 v6, 0x4

    const/4 v8, 0x0

    goto/16 :goto_1

    :cond_1d
    return-void

    :goto_12
    :try_start_7
    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    throw v0

    :pswitch_f
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Lcom/fastemulator/gba/EmulatorActivity;

    sget v1, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    const v1, 0x7f1000a5

    invoke-static {v0, v1, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :pswitch_10
    move/from16 v18, v7

    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Landroidx/fragment/app/g;

    invoke-static/range {v18 .. v18}, Landroidx/fragment/app/y;->L(I)Z

    move-result v1

    if-eqz v1, :cond_1e

    const-string v1, "FragmentManager"

    const-string v2, "Transition for all operations has completed"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1e
    iget-object v1, v0, Landroidx/fragment/app/g;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_13
    if-ge v9, v2, :cond_1f

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v9, v9, 0x1

    check-cast v3, Lci;

    iget-object v3, v3, Landroidx/fragment/app/f;->a:Landroidx/fragment/app/f0;

    invoke-virtual {v3, v0}, Landroidx/fragment/app/f0;->c(Lje0;)V

    goto :goto_13

    :cond_1f
    return-void

    :pswitch_11
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-static {v1, v0}, Lfq;->a(ILjava/util/ArrayList;)V

    return-void

    :pswitch_12
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Lz70;

    iget-object v0, v0, Lz70;->c:Ljava/lang/Object;

    check-cast v0, Lgr;

    if-eqz v0, :cond_20

    invoke-interface {v0}, Lgr;->a()Ljava/lang/Object;

    :cond_20
    return-void

    :pswitch_13
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Lmd;

    invoke-static {v0}, Lmd;->a(Lmd;)V

    return-void

    :pswitch_14
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Ljd;

    iget-object v1, v0, Ljd;->d:Ljava/lang/Runnable;

    if-eqz v1, :cond_21

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    const/4 v5, 0x0

    iput-object v5, v0, Ljd;->d:Ljava/lang/Runnable;

    :cond_21
    return-void

    :pswitch_15
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Landroidx/fragment/app/t;

    invoke-virtual {v0}, Lld;->invalidateMenu()V

    return-void

    :pswitch_16
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Lcom/google/common/util/concurrent/ClosingFuture;

    invoke-static {v0}, Lcom/google/common/util/concurrent/ClosingFuture;->d(Lcom/google/common/util/concurrent/ClosingFuture;)V

    return-void

    :pswitch_17
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Ljava/lang/AutoCloseable;

    invoke-static {v0}, Lcom/google/common/util/concurrent/ClosingFuture;->c(Ljava/lang/AutoCloseable;)V

    return-void

    :pswitch_18
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Ljava/io/BufferedReader;

    invoke-static {v0}, Lcom/google/common/io/CharSource;->a(Ljava/io/BufferedReader;)V

    return-void

    :pswitch_19
    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/carousel/CarouselLayoutManager;

    invoke-static {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d(Lcom/google/android/material/carousel/CarouselLayoutManager;)V

    return-void

    :pswitch_1a
    move-wide/from16 v19, v2

    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    check-cast v0, Lb4;

    iget-object v0, v0, Lb4;->c:Lx1;

    iget-object v0, v0, Lx1;->d:Ljava/lang/Object;

    check-cast v0, Lb4;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-object v3, v0, Lb4;->b:Ljava/util/ArrayList;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    move v4, v9

    :goto_14
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v4, v8, :cond_2c

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljk;

    if-nez v8, :cond_23

    :cond_22
    :goto_15
    move-wide/from16 v17, v6

    move/from16 v36, v10

    goto/16 :goto_1c

    :cond_23
    iget-object v11, v0, Lb4;->a:Lkd0;

    invoke-virtual {v11, v8}, Lkd0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Long;

    if-nez v12, :cond_24

    goto :goto_16

    :cond_24
    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    cmp-long v12, v12, v6

    if-gez v12, :cond_22

    invoke-virtual {v11, v8}, Lkd0;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_16
    iget-wide v11, v8, Ljk;->i:J

    cmp-long v13, v11, v19

    if-nez v13, :cond_25

    iput-wide v1, v8, Ljk;->i:J

    iget v11, v8, Ljk;->b:F

    invoke-virtual {v8, v11}, Ljk;->e(F)V

    goto :goto_15

    :cond_25
    sub-long v11, v1, v11

    iput-wide v1, v8, Ljk;->i:J

    invoke-static {}, Ljk;->c()Lb4;

    move-result-object v13

    iget v13, v13, Lb4;->g:F

    const/4 v14, 0x0

    cmpl-float v15, v13, v14

    if-nez v15, :cond_26

    const-wide/32 v11, 0x7fffffff

    :goto_17
    move-wide/from16 v26, v11

    goto :goto_18

    :cond_26
    long-to-float v11, v11

    div-float/2addr v11, v13

    float-to-long v11, v11

    goto :goto_17

    :goto_18
    move-object v11, v8

    check-cast v11, Lle0;

    iget-boolean v12, v11, Lle0;->w:Z

    iget v13, v11, Lle0;->v:F

    const v15, 0x7f7fffff    # Float.MAX_VALUE

    if-eqz v12, :cond_28

    cmpl-float v12, v13, v15

    if-eqz v12, :cond_27

    iget-object v12, v11, Lle0;->u:Lme0;

    move-wide/from16 v17, v6

    float-to-double v5, v13

    iput-wide v5, v12, Lme0;->i:D

    iput v15, v11, Lle0;->v:F

    goto :goto_19

    :cond_27
    move-wide/from16 v17, v6

    :goto_19
    iget-object v5, v11, Lle0;->u:Lme0;

    iget-wide v5, v5, Lme0;->i:D

    double-to-float v5, v5

    iput v5, v11, Ljk;->b:F

    iput v14, v11, Ljk;->a:F

    iput-boolean v9, v11, Lle0;->w:Z

    move v13, v10

    move/from16 v36, v13

    goto/16 :goto_1b

    :cond_28
    move-wide/from16 v17, v6

    cmpl-float v5, v13, v15

    iget-object v6, v11, Lle0;->u:Lme0;

    iget v7, v11, Ljk;->b:F

    iget v12, v11, Ljk;->a:F

    if-eqz v5, :cond_29

    move v13, v10

    float-to-double v9, v7

    move/from16 v36, v13

    float-to-double v13, v12

    const-wide/16 v21, 0x2

    div-long v33, v26, v21

    move-object/from16 v28, v6

    move-wide/from16 v29, v9

    move-wide/from16 v31, v13

    invoke-virtual/range {v28 .. v34}, Lme0;->c(DDJ)Ln3;

    move-result-object v5

    iget-object v6, v11, Lle0;->u:Lme0;

    iget v7, v11, Lle0;->v:F

    float-to-double v9, v7

    iput-wide v9, v6, Lme0;->i:D

    iput v15, v11, Lle0;->v:F

    iget v7, v5, Ln3;->a:F

    float-to-double v9, v7

    iget v5, v5, Ln3;->b:F

    float-to-double v12, v5

    move-object/from16 v28, v6

    move-wide/from16 v29, v9

    move-wide/from16 v31, v12

    invoke-virtual/range {v28 .. v34}, Lme0;->c(DDJ)Ln3;

    move-result-object v5

    iget v6, v5, Ln3;->a:F

    iput v6, v11, Ljk;->b:F

    iget v5, v5, Ln3;->b:F

    iput v5, v11, Ljk;->a:F

    goto :goto_1a

    :cond_29
    move-object/from16 v21, v6

    move/from16 v36, v10

    float-to-double v5, v7

    float-to-double v9, v12

    move-wide/from16 v22, v5

    move-wide/from16 v24, v9

    invoke-virtual/range {v21 .. v27}, Lme0;->c(DDJ)Ln3;

    move-result-object v5

    iget v6, v5, Ln3;->a:F

    iput v6, v11, Ljk;->b:F

    iget v5, v5, Ln3;->b:F

    iput v5, v11, Ljk;->a:F

    :goto_1a
    iget v5, v11, Ljk;->h:F

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iput v5, v11, Ljk;->b:F

    iget v6, v11, Ljk;->g:F

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iput v5, v11, Ljk;->b:F

    iget v6, v11, Ljk;->a:F

    iget-object v7, v11, Lle0;->u:Lme0;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    float-to-double v9, v6

    iget-wide v12, v7, Lme0;->e:D

    cmpg-double v6, v9, v12

    if-gez v6, :cond_2a

    iget-wide v9, v7, Lme0;->i:D

    double-to-float v6, v9

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    float-to-double v5, v5

    iget-wide v9, v7, Lme0;->d:D

    cmpg-double v5, v5, v9

    if-gez v5, :cond_2a

    iget-object v5, v11, Lle0;->u:Lme0;

    iget-wide v5, v5, Lme0;->i:D

    double-to-float v5, v5

    iput v5, v11, Ljk;->b:F

    const/4 v5, 0x0

    iput v5, v11, Ljk;->a:F

    move/from16 v13, v36

    goto :goto_1b

    :cond_2a
    const/4 v13, 0x0

    :goto_1b
    iget v5, v8, Ljk;->b:F

    iget v6, v8, Ljk;->g:F

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iput v5, v8, Ljk;->b:F

    iget v6, v8, Ljk;->h:F

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iput v5, v8, Ljk;->b:F

    invoke-virtual {v8, v5}, Ljk;->e(F)V

    if-eqz v13, :cond_2b

    const/4 v5, 0x0

    invoke-virtual {v8, v5}, Ljk;->b(Z)V

    :cond_2b
    :goto_1c
    add-int/lit8 v4, v4, 0x1

    move-wide/from16 v6, v17

    move/from16 v10, v36

    const/4 v9, 0x0

    goto/16 :goto_14

    :cond_2c
    move/from16 v36, v10

    iget-boolean v1, v0, Lb4;->f:Z

    if-eqz v1, :cond_30

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_1d
    if-ltz v1, :cond_2e

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2d

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_2d
    add-int/lit8 v1, v1, -0x1

    goto :goto_1d

    :cond_2e
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_2f

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_2f

    iget-object v1, v0, Lb4;->h:Lm90;

    iget-object v2, v1, Lm90;->d:Ljava/lang/Object;

    check-cast v2, Lz3;

    invoke-static {v2}, Ln0;->k(Lz3;)Z

    const/4 v5, 0x0

    iput-object v5, v1, Lm90;->d:Ljava/lang/Object;

    :cond_2f
    const/4 v5, 0x0

    iput-boolean v5, v0, Lb4;->f:Z

    :cond_30
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_31

    iget-object v1, v0, Lb4;->e:Lm90;

    iget-object v0, v0, Lb4;->d:Lh2;

    iget-object v1, v1, Lm90;->d:Ljava/lang/Object;

    check-cast v1, Landroid/view/Choreographer;

    new-instance v2, La4;

    invoke-direct {v2, v0}, La4;-><init>(Lh2;)V

    invoke-virtual {v1, v2}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_31
    return-void

    :pswitch_1b
    move/from16 v17, v4

    move/from16 v16, v5

    move/from16 v18, v7

    move/from16 v36, v10

    iget-object v0, v0, Lh2;->d:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3b

    sget-object v2, Lj2;->g:Landroid/os/Handler;

    sget-object v0, Lj2;->f:Ljava/lang/reflect/Method;

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    if-lt v3, v4, :cond_32

    invoke-virtual {v1}, Landroid/app/Activity;->recreate()V

    goto/16 :goto_23

    :cond_32
    const/16 v4, 0x1b

    const/16 v6, 0x1a

    if-eq v3, v6, :cond_33

    if-ne v3, v4, :cond_34

    :cond_33
    if-nez v0, :cond_34

    goto/16 :goto_22

    :cond_34
    sget-object v7, Lj2;->e:Ljava/lang/reflect/Method;

    if-nez v7, :cond_35

    sget-object v7, Lj2;->d:Ljava/lang/reflect/Method;

    if-nez v7, :cond_35

    goto/16 :goto_22

    :cond_35
    :try_start_8
    sget-object v7, Lj2;->c:Ljava/lang/reflect/Field;

    invoke-virtual {v7, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_36

    goto/16 :goto_22

    :cond_36
    sget-object v8, Lj2;->b:Ljava/lang/reflect/Field;

    invoke-virtual {v8, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_37

    goto :goto_22

    :cond_37
    invoke-virtual {v1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v9

    new-instance v10, Li2;

    invoke-direct {v10, v1}, Li2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v9, v10}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    new-instance v11, Lv1;

    move/from16 v13, v36

    const/4 v12, 0x0

    invoke-direct {v11, v10, v13, v7, v12}, Lv1;-><init>(Ljava/lang/Object;ILjava/lang/Object;Z)V

    invoke-virtual {v2, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-eq v3, v6, :cond_39

    if-ne v3, v4, :cond_38

    goto :goto_1e

    :cond_38
    move/from16 v35, v12

    goto :goto_1f

    :cond_39
    :goto_1e
    const/16 v35, 0x1

    :goto_1f
    if-eqz v35, :cond_3a

    :try_start_9
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x9

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v7, v4, v12

    const/4 v5, 0x0

    const/4 v13, 0x1

    aput-object v5, v4, v13

    aput-object v5, v4, v18

    aput-object v3, v4, v16

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/16 v23, 0x4

    aput-object v3, v4, v23

    aput-object v5, v4, v17

    const/4 v6, 0x6

    aput-object v5, v4, v6

    const/4 v5, 0x7

    aput-object v3, v4, v5

    const/16 v5, 0x8

    aput-object v3, v4, v5

    invoke-virtual {v0, v8, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_20

    :catchall_1
    move-exception v0

    goto :goto_21

    :cond_3a
    invoke-virtual {v1}, Landroid/app/Activity;->recreate()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :goto_20
    :try_start_a
    new-instance v0, Lv1;

    move/from16 v3, v18

    const/4 v5, 0x0

    invoke-direct {v0, v9, v3, v10, v5}, Lv1;-><init>(Ljava/lang/Object;ILjava/lang/Object;Z)V

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_23

    :goto_21
    new-instance v3, Lv1;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-direct {v3, v9, v4, v10, v5}, Lv1;-><init>(Ljava/lang/Object;ILjava/lang/Object;Z)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :catchall_2
    :goto_22
    invoke-virtual {v1}, Landroid/app/Activity;->recreate()V

    :cond_3b
    :goto_23
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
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
