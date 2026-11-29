.class public abstract Lok0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final a:Lmk0;

.field public static final b:Lcy;

.field public static c:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "TypefaceCompat static init"

    invoke-static {v0}, Llq0;->c(Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    new-instance v0, Luk0;

    invoke-direct {v0}, Lmk0;-><init>()V

    sput-object v0, Lok0;->a:Lmk0;

    goto :goto_0

    :cond_0
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1

    new-instance v0, Ltk0;

    invoke-direct {v0}, Lmk0;-><init>()V

    sput-object v0, Lok0;->a:Lmk0;

    goto :goto_0

    :cond_1
    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2

    new-instance v0, Lsk0;

    invoke-direct {v0}, Lrk0;-><init>()V

    sput-object v0, Lok0;->a:Lmk0;

    goto :goto_0

    :cond_2
    const/16 v1, 0x1a

    if-lt v0, v1, :cond_3

    new-instance v0, Lrk0;

    invoke-direct {v0}, Lrk0;-><init>()V

    sput-object v0, Lok0;->a:Lmk0;

    goto :goto_0

    :cond_3
    const/16 v1, 0x18

    if-lt v0, v1, :cond_5

    sget-object v0, Lqk0;->s:Ljava/lang/reflect/Method;

    if-nez v0, :cond_4

    const-string v1, "TypefaceCompatApi24Impl"

    const-string v2, "Unable to collect necessary private methods.Fallback to legacy implementation."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    if-eqz v0, :cond_5

    new-instance v0, Lqk0;

    invoke-direct {v0}, Lmk0;-><init>()V

    sput-object v0, Lok0;->a:Lmk0;

    goto :goto_0

    :cond_5
    new-instance v0, Lpk0;

    invoke-direct {v0}, Lmk0;-><init>()V

    sput-object v0, Lok0;->a:Lmk0;

    :goto_0
    new-instance v0, Lcy;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lcy;-><init>(I)V

    sput-object v0, Lok0;->b:Lcy;

    const/4 v0, 0x0

    sput-object v0, Lok0;->c:Landroid/graphics/Paint;

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void
.end method

.method public static a(Landroid/content/Context;Lxo;Landroid/content/res/Resources;ILjava/lang/String;IILu80;Z)Landroid/graphics/Typeface;
    .locals 14

    move/from16 v4, p6

    move-object/from16 v1, p7

    instance-of v2, p1, Lap;

    const/4 v6, 0x0

    const/4 v7, -0x3

    if-eqz v2, :cond_16

    move-object v0, p1

    check-cast v0, Lap;

    const-string v2, "TypefaceCompat"

    iget-object v3, v0, Lap;->d:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-nez v5, :cond_0

    invoke-static {v3}, Lok0;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v3

    if-eqz v3, :cond_0

    goto/16 :goto_6

    :cond_0
    iget-object v3, v0, Lap;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ne v5, v8, :cond_1

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lqo;

    iget-object v2, v2, Lqo;->e:Ljava/lang/String;

    invoke-static {v2}, Lok0;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v3

    goto/16 :goto_6

    :cond_1
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x1f

    if-ge v5, v10, :cond_2

    :goto_0
    move-object v3, v6

    goto/16 :goto_6

    :cond_2
    move v5, v9

    :goto_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v5, v10, :cond_4

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lqo;

    iget-object v10, v10, Lqo;->e:Ljava/lang/String;

    invoke-static {v10}, Lok0;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v10

    if-nez v10, :cond_3

    goto :goto_0

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    move-object v10, v6

    move v5, v9

    :goto_2
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v5, v11, :cond_9

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lqo;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v12

    sub-int/2addr v12, v8

    if-ne v5, v12, :cond_5

    iget-object v12, v11, Lqo;->f:Ljava/lang/String;

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_5

    iget-object v2, v11, Lqo;->e:Ljava/lang/String;

    invoke-virtual {v10, v2}, Landroid/graphics/Typeface$CustomFallbackBuilder;->setSystemFallback(Ljava/lang/String;)Landroid/graphics/Typeface$CustomFallbackBuilder;

    goto :goto_5

    :cond_5
    iget-object v12, v11, Lqo;->e:Ljava/lang/String;

    iget-object v13, v11, Lqo;->f:Ljava/lang/String;

    invoke-static {v12}, Lok0;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-static {v12}, Lok0;->d(Landroid/graphics/Typeface;)Landroid/graphics/fonts/Font;

    move-result-object v12

    if-nez v12, :cond_6

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Unable identify the primary font for "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v11, Lqo;->e:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ". Falling back to provider font."

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_6
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_7

    :try_start_0
    new-instance v11, Landroid/graphics/fonts/FontFamily$Builder;

    new-instance v11, Landroid/graphics/fonts/Font$Builder;

    invoke-static {v12}, Lq8;->g(Landroid/graphics/fonts/Font;)Landroid/graphics/fonts/Font$Builder;

    move-result-object v11

    invoke-virtual {v11, v13}, Landroid/graphics/fonts/Font$Builder;->setFontVariationSettings(Ljava/lang/String;)Landroid/graphics/fonts/Font$Builder;

    move-result-object v11

    invoke-virtual {v11}, Landroid/graphics/fonts/Font$Builder;->build()Landroid/graphics/fonts/Font;

    move-result-object v11

    new-instance v12, Landroid/graphics/fonts/FontFamily$Builder;

    invoke-direct {v12, v11}, Landroid/graphics/fonts/FontFamily$Builder;-><init>(Landroid/graphics/fonts/Font;)V

    invoke-virtual {v12}, Landroid/graphics/fonts/FontFamily$Builder;->build()Landroid/graphics/fonts/FontFamily;

    move-result-object v11
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    const-string v3, "Failed to clone Font instance. Fall back to provider font."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_7
    new-instance v11, Landroid/graphics/fonts/FontFamily$Builder;

    invoke-direct {v11, v12}, Landroid/graphics/fonts/FontFamily$Builder;-><init>(Landroid/graphics/fonts/Font;)V

    invoke-virtual {v11}, Landroid/graphics/fonts/FontFamily$Builder;->build()Landroid/graphics/fonts/FontFamily;

    move-result-object v11

    :goto_3
    if-nez v10, :cond_8

    new-instance v10, Landroid/graphics/Typeface$CustomFallbackBuilder;

    invoke-direct {v10, v11}, Landroid/graphics/Typeface$CustomFallbackBuilder;-><init>(Landroid/graphics/fonts/FontFamily;)V

    goto :goto_4

    :cond_8
    invoke-virtual {v10, v11}, Landroid/graphics/Typeface$CustomFallbackBuilder;->addCustomFallback(Landroid/graphics/fonts/FontFamily;)Landroid/graphics/Typeface$CustomFallbackBuilder;

    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2

    :cond_9
    :goto_5
    invoke-virtual {v10}, Landroid/graphics/Typeface$CustomFallbackBuilder;->build()Landroid/graphics/Typeface;

    move-result-object v3

    :goto_6
    if-eqz v3, :cond_b

    if-eqz v1, :cond_a

    invoke-virtual {v1, v3, v6}, Lu80;->callbackSuccessAsync(Landroid/graphics/Typeface;Landroid/os/Handler;)V

    :cond_a
    sget-object p0, Lok0;->b:Lcy;

    invoke-static/range {p2 .. p6}, Lok0;->b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v3}, Lcy;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v3

    :cond_b
    if-eqz p8, :cond_d

    iget v2, v0, Lap;->c:I

    if-nez v2, :cond_c

    :goto_7
    move v2, v8

    goto :goto_8

    :cond_c
    move v2, v9

    goto :goto_8

    :cond_d
    if-nez v1, :cond_c

    goto :goto_7

    :goto_8
    const/4 v3, -0x1

    if-eqz p8, :cond_e

    iget v5, v0, Lap;->b:I

    move v10, v5

    goto :goto_9

    :cond_e
    move v10, v3

    :goto_9
    invoke-static {v6}, Lu80;->getHandler(Landroid/os/Handler;)Landroid/os/Handler;

    move-result-object v5

    new-instance v11, Lgg0;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    iput-object v1, v11, Lgg0;->c:Ljava/lang/Object;

    iget-object v0, v0, Lap;->a:Ljava/util/ArrayList;

    new-instance v12, Lm90;

    new-instance v1, Lrm;

    invoke-direct {v1, v8, v5}, Lrm;-><init>(ILandroid/os/Handler;)V

    const/4 v5, 0x7

    invoke-direct {v12, v11, v5, v1, v9}, Lm90;-><init>(Ljava/lang/Object;ILjava/lang/Object;Z)V

    const/4 v5, 0x4

    if-eqz v2, :cond_12

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-gt v2, v8, :cond_11

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lqo;

    sget-object v2, Lwo;->a:Lcy;

    new-array v2, v8, [Ljava/lang/Object;

    aput-object v0, v2, v9

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13, v8}, Ljava/util/ArrayList;-><init>(I)V

    aget-object v2, v2, v9

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v13}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2, v4}, Lwo;->a(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v2

    sget-object v13, Lwo;->a:Lcy;

    invoke-virtual {v13, v2}, Lcy;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/graphics/Typeface;

    if-eqz v13, :cond_f

    new-instance p0, Lv1;

    invoke-direct {p0, v11, v5, v13, v9}, Lv1;-><init>(Ljava/lang/Object;ILjava/lang/Object;Z)V

    invoke-virtual {v1, p0}, Lrm;->execute(Ljava/lang/Runnable;)V

    move-object v6, v13

    goto/16 :goto_d

    :cond_f
    if-ne v10, v3, :cond_10

    new-array v1, v8, [Ljava/lang/Object;

    aput-object v0, v1, v9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v8}, Ljava/util/ArrayList;-><init>(I)V

    aget-object v1, v1, v9

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-static {v2, p0, v0, v4}, Lwo;->b(Ljava/lang/String;Landroid/content/Context;Ljava/util/List;I)Lvo;

    move-result-object p0

    invoke-virtual {v12, p0}, Lm90;->G(Lvo;)V

    iget-object v6, p0, Lvo;->a:Landroid/graphics/Typeface;

    goto/16 :goto_d

    :cond_10
    move-object v3, v0

    new-instance v0, Lto;

    const/4 v5, 0x0

    move-object v1, v2

    move-object v2, p0

    invoke-direct/range {v0 .. v5}, Lto;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/Object;II)V

    :try_start_1
    sget-object p0, Lwo;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_4

    int-to-long v0, v10

    :try_start_2
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p0, v0, v1, v2}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_2 .. :try_end_2} :catch_3

    :try_start_3
    check-cast p0, Lvo;

    invoke-virtual {v12, p0}, Lm90;->G(Lvo;)V

    iget-object v6, p0, Lvo;->a:Landroid/graphics/Typeface;

    goto/16 :goto_d

    :catch_1
    move-exception v0

    move-object p0, v0

    goto :goto_a

    :catch_2
    move-exception v0

    move-object p0, v0

    goto :goto_b

    :catch_3
    new-instance p0, Ljava/lang/InterruptedException;

    const-string v0, "timeout"

    invoke-direct {p0, v0}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw p0

    :goto_a
    throw p0

    :goto_b
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_4

    :catch_4
    iget-object p0, v12, Lm90;->f:Ljava/lang/Object;

    check-cast p0, Lrm;

    iget-object v0, v12, Lm90;->d:Ljava/lang/Object;

    check-cast v0, Lgg0;

    new-instance v1, Lt9;

    invoke-direct {v1, v0, v7}, Lt9;-><init>(Lgg0;I)V

    invoke-virtual {p0, v1}, Lrm;->execute(Ljava/lang/Runnable;)V

    goto/16 :goto_d

    :cond_11
    const-string p0, "Fallbacks with blocking fetches are not supported for performance reasons"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-object v6

    :cond_12
    invoke-static {v0, v4}, Lwo;->a(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lwo;->a:Lcy;

    invoke-virtual {v3, v2}, Lcy;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Typeface;

    if-eqz v3, :cond_13

    new-instance p0, Lv1;

    invoke-direct {p0, v11, v5, v3, v9}, Lv1;-><init>(Ljava/lang/Object;ILjava/lang/Object;Z)V

    invoke-virtual {v1, p0}, Lrm;->execute(Ljava/lang/Runnable;)V

    move-object v6, v3

    goto :goto_d

    :cond_13
    new-instance v1, Luo;

    invoke-direct {v1, v12, v9}, Luo;-><init>(Ljava/lang/Object;I)V

    sget-object v3, Lwo;->c:Ljava/lang/Object;

    monitor-enter v3

    :try_start_4
    sget-object v5, Lwo;->d:Lkd0;

    invoke-virtual {v5, v2}, Lkd0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/ArrayList;

    if-eqz v7, :cond_14

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v3

    goto :goto_d

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_e

    :cond_14
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5, v2, v7}, Lkd0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object v3, v0

    new-instance v0, Lto;

    const/4 v5, 0x1

    move-object v1, v2

    move-object v2, p0

    invoke-direct/range {v0 .. v5}, Lto;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/Object;II)V

    sget-object p0, Lwo;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v2, Luo;

    invoke-direct {v2, v1, v8}, Luo;-><init>(Ljava/lang/Object;I)V

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-nez v1, :cond_15

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    goto :goto_c

    :cond_15
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    :goto_c
    new-instance v3, Lm80;

    invoke-direct {v3}, Lm80;-><init>()V

    iput-object v0, v3, Lm80;->d:Ljava/lang/Object;

    iput-object v2, v3, Lm80;->f:Ljava/lang/Object;

    iput-object v1, v3, Lm80;->g:Ljava/lang/Object;

    invoke-virtual {p0, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    :goto_d
    move-object/from16 v5, p2

    goto :goto_10

    :goto_e
    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0

    :cond_16
    sget-object v3, Lok0;->a:Lmk0;

    move-object v0, p1

    check-cast v0, Lyo;

    move-object/from16 v5, p2

    invoke-virtual {v3, p0, v0, v5, v4}, Lmk0;->q(Landroid/content/Context;Lyo;Landroid/content/res/Resources;I)Landroid/graphics/Typeface;

    move-result-object p0

    if-eqz v1, :cond_18

    if-eqz p0, :cond_17

    invoke-virtual {v1, p0, v6}, Lu80;->callbackSuccessAsync(Landroid/graphics/Typeface;Landroid/os/Handler;)V

    goto :goto_f

    :cond_17
    invoke-virtual {v1, v7, v6}, Lu80;->callbackFailAsync(ILandroid/os/Handler;)V

    :cond_18
    :goto_f
    move-object v6, p0

    :goto_10
    if-eqz v6, :cond_19

    sget-object p0, Lok0;->b:Lcy;

    invoke-static/range {p2 .. p6}, Lok0;->b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v6}, Lcy;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    return-object v6
.end method

.method public static b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;
    .locals 1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x2d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    invoke-static {p0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    if-eqz p0, :cond_1

    invoke-virtual {p0, v1}, Landroid/graphics/Typeface;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return-object p0

    :cond_1
    :goto_0
    return-object v0
.end method

.method public static d(Landroid/graphics/Typeface;)Landroid/graphics/fonts/Font;
    .locals 2

    sget-object v0, Lok0;->c:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lok0;->c:Landroid/graphics/Paint;

    :cond_0
    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v0, Lok0;->c:Landroid/graphics/Paint;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object p0, Lok0;->c:Landroid/graphics/Paint;

    invoke-static {p0}, Lq8;->i(Landroid/graphics/Paint;)Landroid/graphics/text/PositionedGlyphs;

    move-result-object p0

    invoke-static {p0}, Lq8;->b(Landroid/graphics/text/PositionedGlyphs;)I

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-static {p0}, Lq8;->h(Landroid/graphics/text/PositionedGlyphs;)Landroid/graphics/fonts/Font;

    move-result-object p0

    return-object p0
.end method
