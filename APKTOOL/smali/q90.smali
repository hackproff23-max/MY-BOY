.class public final Lq90;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lpb;

.field public final b:Landroid/content/Context;

.field public final c:Ljava/util/ArrayList;

.field public final d:Ljava/util/ArrayList;

.field public e:Lo7;

.field public f:Lo7;

.field public final g:Lx1;

.field public final h:Ljava/util/LinkedHashSet;

.field public final i:Ljava/util/LinkedHashSet;

.field public final j:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lq90;->c:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lq90;->d:Ljava/util/ArrayList;

    new-instance v0, Lx1;

    const/16 v1, 0x19

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lx1;-><init>(BI)V

    iput-object v0, p0, Lq90;->g:Lx1;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lq90;->h:Ljava/util/LinkedHashSet;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lq90;->i:Ljava/util/LinkedHashSet;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lq90;->j:Ljava/util/ArrayList;

    const-class v0, Lcom/fastemulator/gba/db/RomDatabase;

    invoke-static {v0}, La80;->a(Ljava/lang/Class;)Lpb;

    move-result-object v0

    iput-object v0, p0, Lq90;->a:Lpb;

    iput-object p1, p0, Lq90;->b:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final a()Lt90;
    .locals 26

    move-object/from16 v0, p0

    iget-object v1, v0, Lq90;->e:Lo7;

    if-nez v1, :cond_0

    iget-object v2, v0, Lq90;->f:Lo7;

    if-nez v2, :cond_0

    sget-object v1, Lp7;->s:Lo7;

    iput-object v1, v0, Lq90;->f:Lo7;

    iput-object v1, v0, Lq90;->e:Lo7;

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    iget-object v2, v0, Lq90;->f:Lo7;

    if-nez v2, :cond_1

    iput-object v1, v0, Lq90;->f:Lo7;

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    iget-object v1, v0, Lq90;->f:Lo7;

    iput-object v1, v0, Lq90;->e:Lo7;

    :cond_2
    :goto_0
    iget-object v1, v0, Lq90;->i:Ljava/util/LinkedHashSet;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    iget-object v3, v0, Lq90;->h:Ljava/util/LinkedHashSet;

    const/4 v4, 0x0

    if-nez v2, :cond_4

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_1

    :cond_3
    const-string v0, "Inconsistency detected. A Migration was supplied to addMigration() that has a start or end version equal to a start version supplied to fallbackToDestructiveMigrationFrom(). Start version is: "

    invoke-static {v2, v0}, Lae0;->d(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lbv;->d(Ljava/lang/Object;)V

    return-object v4

    :cond_4
    new-instance v6, Lk3;

    const/16 v1, 0x19

    invoke-direct {v6, v1}, Lk3;-><init>(I)V

    move-object/from16 v16, v3

    new-instance v3, Lzg;

    move-object v1, v4

    iget-object v4, v0, Lq90;->b:Landroid/content/Context;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "activity"

    invoke-virtual {v4, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v5, v2, Landroid/app/ActivityManager;

    if-eqz v5, :cond_5

    check-cast v2, Landroid/app/ActivityManager;

    goto :goto_2

    :cond_5
    move-object v2, v1

    :goto_2
    sget-object v5, Lr90;->d:Lr90;

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v2

    if-nez v2, :cond_6

    move-object v10, v5

    goto :goto_3

    :cond_6
    sget-object v2, Lr90;->c:Lr90;

    move-object v10, v2

    :goto_3
    iget-object v11, v0, Lq90;->e:Lo7;

    const-string v2, "Required value was null."

    if-eqz v11, :cond_43

    iget-object v12, v0, Lq90;->f:Lo7;

    if-eqz v12, :cond_42

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object v2, v5

    const-string v5, "rom_database"

    iget-object v7, v0, Lq90;->g:Lx1;

    iget-object v8, v0, Lq90;->c:Ljava/util/ArrayList;

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    iget-object v1, v0, Lq90;->d:Ljava/util/ArrayList;

    iget-object v9, v0, Lq90;->j:Ljava/util/ArrayList;

    const/16 v22, 0x0

    move-object/from16 v20, v1

    move-object/from16 v21, v9

    const/4 v1, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v24}, Lzg;-><init>(Landroid/content/Context;Ljava/lang/String;Lk3;Lx1;Ljava/util/List;ZLr90;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Landroid/content/Intent;ZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;Ljava/util/List;Ljava/util/List;ZLja0;Ldg;)V

    iget-object v0, v0, Lq90;->a:Lpb;

    invoke-virtual {v0}, Lpb;->a()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v0

    const-string v5, ""

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    :cond_7
    move-object v0, v5

    :cond_8
    invoke-virtual {v4}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x1

    if-nez v7, :cond_9

    goto :goto_4

    :cond_9
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v7, v8

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    :goto_4
    const/16 v7, 0x5f

    const/16 v9, 0x2e

    invoke-virtual {v6, v9, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v7, "_Impl"

    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_a

    move-object v0, v6

    goto :goto_5

    :cond_a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_5
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    invoke-static {v0, v8, v7}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v11, v0

    check-cast v11, Lt90;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-boolean v8, v11, Lt90;->j:Z

    :try_start_1
    invoke-virtual {v11}, Lt90;->b()Lsk;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_1
    .catch Lc20; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_6

    :catch_0
    move-object v4, v1

    :goto_6
    sget-object v0, Lql;->c:Lql;

    const/4 v7, 0x2

    iget-object v9, v3, Lzg;->i:Ljava/util/concurrent/Executor;

    iget-object v10, v3, Lzg;->h:Ljava/util/concurrent/Executor;

    iget-object v12, v3, Lzg;->a:Landroid/content/Context;

    iget-object v13, v3, Lzg;->e:Ljava/util/List;

    if-eqz v4, :cond_3f

    new-instance v5, Lii;

    move-object v14, v9

    new-instance v9, Ls90;

    const/4 v15, 0x1

    const/16 v16, 0x1

    move-object/from16 v17, v10

    const/4 v10, 0x2

    move-object/from16 v18, v12

    const-class v12, Lv90;

    move-object/from16 v19, v13

    const-string v13, "compatTransactionCoroutineExecute"

    move-object/from16 v20, v14

    const-string v14, "compatTransactionCoroutineExecute(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;"

    move-object/from16 v25, v17

    move-object/from16 v6, v20

    const/16 p0, -0x1

    invoke-direct/range {v9 .. v16}, Ls90;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v3, v5, Lii;->c:Ljava/lang/Object;

    iput-object v4, v5, Lii;->d:Ljava/lang/Object;

    if-nez v19, :cond_b

    goto :goto_7

    :cond_b
    move-object/from16 v0, v19

    :goto_7
    iput-object v0, v5, Lii;->e:Ljava/util/List;

    const-string v0, ":memory:"

    iget-object v10, v3, Lzg;->g:Lr90;

    iget-object v12, v3, Lzg;->p:Lja0;

    iget-object v13, v3, Lzg;->b:Ljava/lang/String;

    if-nez v12, :cond_e

    iget-object v12, v3, Lzg;->c:Lk3;

    if-eqz v12, :cond_d

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v12, Lxl;

    iget v4, v4, Lsk;->a:I

    invoke-direct {v12, v5, v4}, Lxl;-><init>(Lii;I)V

    new-instance v4, Lcr;

    move-object/from16 v14, v18

    invoke-direct {v4, v14, v13, v12}, Lcr;-><init>(Landroid/content/Context;Ljava/lang/String;Lxl;)V

    iput-object v4, v5, Lii;->g:Ljava/lang/Object;

    new-instance v12, Lz30;

    new-instance v14, Lgg0;

    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    iput-object v4, v14, Lgg0;->c:Ljava/lang/Object;

    if-nez v13, :cond_c

    goto :goto_8

    :cond_c
    move-object v0, v13

    :goto_8
    invoke-direct {v12, v14, v0, v9}, Lz30;-><init>(Lja0;Ljava/lang/String;Lwr;)V

    iput-object v12, v5, Lii;->f:Ljava/lang/Object;

    goto/16 :goto_d

    :cond_d
    const-string v0, "SQLiteManager was constructed with both null driver and open helper factory!"

    invoke-static {v0}, Lbv;->k(Ljava/lang/String;)V

    throw v1

    :cond_e
    iput-object v1, v5, Lii;->g:Ljava/lang/Object;

    invoke-interface {v12}, Lja0;->e()Z

    move-result v4

    if-eqz v4, :cond_10

    new-instance v4, Lz30;

    new-instance v14, Lm90;

    invoke-direct {v14, v5, v12}, Lm90;-><init>(Lii;Lja0;)V

    if-nez v13, :cond_f

    goto :goto_9

    :cond_f
    move-object v0, v13

    :goto_9
    invoke-direct {v4, v14, v0, v9}, Lz30;-><init>(Lja0;Ljava/lang/String;Lwr;)V

    goto :goto_c

    :cond_10
    if-nez v13, :cond_11

    new-instance v0, Lm90;

    invoke-direct {v0, v5, v12}, Lm90;-><init>(Lii;Lja0;)V

    new-instance v4, Lyd;

    invoke-direct {v4, v0}, Lyd;-><init>(Lm90;)V

    goto :goto_c

    :cond_11
    new-instance v0, Lm90;

    invoke-direct {v0, v5, v12}, Lm90;-><init>(Lii;Lja0;)V

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    const/16 v9, 0x27

    if-eq v4, v8, :cond_13

    if-ne v4, v7, :cond_12

    const/4 v4, 0x4

    goto :goto_a

    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can\'t get max number of reader for journal mode \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_13
    move v4, v8

    :goto_a
    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v12

    if-eq v12, v8, :cond_15

    if-ne v12, v7, :cond_14

    goto :goto_b

    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can\'t get max number of writers for journal mode \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    :goto_b
    new-instance v9, Lyd;

    invoke-direct {v9, v0, v13, v4}, Lyd;-><init>(Lm90;Ljava/lang/String;I)V

    move-object v4, v9

    :goto_c
    iput-object v4, v5, Lii;->f:Ljava/lang/Object;

    move-object v4, v1

    :goto_d
    if-ne v10, v2, :cond_16

    move v2, v8

    goto :goto_e

    :cond_16
    const/4 v2, 0x0

    :goto_e
    if-eqz v4, :cond_17

    invoke-interface {v4, v2}, Lhg0;->setWriteAheadLoggingEnabled(Z)V

    :cond_17
    iput-object v5, v11, Lt90;->d:Lii;

    invoke-virtual {v11}, Lt90;->a()Lju;

    move-result-object v2

    iput-object v2, v11, Lt90;->e:Lju;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v11}, Lt90;->e()Ljava/util/Set;

    move-result-object v7

    new-instance v9, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v7, v10}, Lhc;->c0(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v9, v12}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_f
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_18

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Class;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12}, La80;->a(Ljava/lang/Class;)Lpb;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_18
    invoke-static {v9}, Lfc;->q0(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v7

    iget-object v9, v3, Lzg;->n:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v12

    new-array v13, v12, [Z

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_10
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1d

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lpb;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v15

    add-int/lit8 v15, v15, -0x1

    if-ltz v15, :cond_1b

    :goto_11
    add-int/lit8 v16, v15, -0x1

    invoke-interface {v9, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v14, v0}, Lpb;->d(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    aput-boolean v8, v13, v15

    goto :goto_13

    :cond_19
    if-gez v16, :cond_1a

    goto :goto_12

    :cond_1a
    move/from16 v15, v16

    goto :goto_11

    :cond_1b
    :goto_12
    move/from16 v15, p0

    :goto_13
    if-ltz v15, :cond_1c

    invoke-interface {v9, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v5, v14, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    :cond_1c
    invoke-virtual {v14}, Lpb;->b()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "A required auto migration spec ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") is missing in the database configuration."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1d
    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_20

    :goto_14
    add-int/lit8 v7, v0, -0x1

    if-ge v0, v12, :cond_1f

    aget-boolean v0, v13, v0

    if-eqz v0, :cond_1f

    if-gez v7, :cond_1e

    goto :goto_15

    :cond_1e
    move v0, v7

    goto :goto_14

    :cond_1f
    const-string v0, "Unexpected auto migration specs found. Annotate AutoMigrationSpec implementation with @ProvidedAutoMigrationSpec annotation or remove this spec from the builder."

    invoke-static {v0}, Lbv;->k(Ljava/lang/String;)V

    return-object v1

    :cond_20
    :goto_15
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v7

    invoke-static {v7}, Lmy;->b0(I)I

    move-result v7

    invoke-direct {v0, v7}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_16
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_21

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lpb;

    invoke-static {v9}, Lch;->s(Lpb;)Ljava/lang/Class;

    move-result-object v9

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v0, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_16

    :cond_21
    invoke-virtual {v11, v0}, Lt90;->c(Ljava/util/LinkedHashMap;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_22
    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lb90;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v7, v3, Lzg;->d:Lx1;

    iget-object v7, v7, Lx1;->d:Ljava/lang/Object;

    check-cast v7, Ljava/util/LinkedHashMap;

    invoke-interface {v7, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_24

    invoke-virtual {v7, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map;

    if-nez v9, :cond_23

    sget-object v9, Lrl;->c:Lrl;

    :cond_23
    invoke-interface {v9, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    goto :goto_18

    :cond_24
    const/4 v9, 0x0

    :goto_18
    if-nez v9, :cond_22

    invoke-virtual {v7, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_25

    new-instance v9, Ljava/util/TreeMap;

    invoke-direct {v9}, Ljava/util/TreeMap;-><init>()V

    invoke-interface {v7, v4, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    check-cast v9, Ljava/util/TreeMap;

    invoke-interface {v9, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_26

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v12, "Overriding migration "

    invoke-direct {v7, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v12, " with "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v12, "ROOM"

    invoke-static {v12, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_26
    invoke-interface {v9, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_17

    :cond_27
    invoke-virtual {v11}, Lt90;->f()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0, v10}, Lhc;->c0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-static {v2}, Lmy;->b0(I)I

    move-result v2

    const/16 v4, 0x10

    if-ge v2, v4, :cond_28

    move v2, v4

    :cond_28
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Class;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5}, La80;->a(Ljava/lang/Class;)Lpb;

    move-result-object v5

    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v2, v10}, Lhc;->c0(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_29

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Class;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9}, La80;->a(Ljava/lang/Class;)Lpb;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_29
    invoke-interface {v4, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_19

    :cond_2a
    iget-object v0, v3, Lzg;->m:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Z

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_30

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lpb;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lpb;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v10

    add-int/lit8 v10, v10, -0x1

    if-ltz v10, :cond_2e

    :goto_1c
    add-int/lit8 v12, v10, -0x1

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v9, v13}, Lpb;->d(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2c

    aput-boolean v8, v2, v10

    goto :goto_1e

    :cond_2c
    if-gez v12, :cond_2d

    goto :goto_1d

    :cond_2d
    move v10, v12

    goto :goto_1c

    :cond_2e
    :goto_1d
    move/from16 v10, p0

    :goto_1e
    if-ltz v10, :cond_2f

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v12, v11, Lt90;->i:Ljava/util/LinkedHashMap;

    invoke-interface {v12, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1b

    :cond_2f
    invoke-virtual {v9}, Lpb;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7}, Lpb;->b()Ljava/lang/String;

    move-result-object v2

    const-string v3, " is missing in the database configuration."

    const-string v4, "A required type converter ("

    const-string v5, ") for "

    invoke-static {v0, v4, v5, v2, v3}, Lbv;->j(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_30
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ltz v4, :cond_31

    :goto_1f
    add-int/lit8 v5, v4, -0x1

    aget-boolean v7, v2, v4

    if-eqz v7, :cond_33

    if-gez v5, :cond_32

    :cond_31
    move-object/from16 v2, v25

    goto :goto_20

    :cond_32
    move v4, v5

    goto :goto_1f

    :cond_33
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Unexpected type converter "

    const-string v3, ". Annotate TypeConverter class with @ProvidedTypeConverter annotation or remove this converter from the builder."

    invoke-static {v0, v2, v3}, Lbv;->h(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v1

    :goto_20
    iput-object v2, v11, Lt90;->b:Ljava/util/concurrent/Executor;

    new-instance v0, Lv4;

    invoke-direct {v0, v6}, Lv4;-><init>(Ljava/util/concurrent/Executor;)V

    iput-object v0, v11, Lt90;->c:Lv4;

    iget-object v0, v11, Lt90;->b:Ljava/util/concurrent/Executor;

    if-eqz v0, :cond_3e

    invoke-static {v0}, Lch;->o(Ljava/util/concurrent/Executor;)Lgg;

    move-result-object v0

    new-instance v2, Lzf0;

    invoke-direct {v2, v1}, Lpu;-><init>(Luu;)V

    invoke-static {v0, v2}, Lhu;->w(Ldg;Ldg;)Ldg;

    move-result-object v0

    new-instance v2, Lnf;

    sget-object v4, Lk3;->j:Lk3;

    invoke-interface {v0, v4}, Ldg;->k(Lcg;)Lbg;

    move-result-object v4

    if-eqz v4, :cond_34

    goto :goto_21

    :cond_34
    new-instance v4, Lpu;

    invoke-direct {v4, v1}, Lpu;-><init>(Luu;)V

    invoke-interface {v0, v4}, Ldg;->h(Ldg;)Ldg;

    move-result-object v0

    :goto_21
    invoke-direct {v2, v0}, Lnf;-><init>(Ldg;)V

    iput-object v2, v11, Lt90;->a:Lnf;

    iget-object v2, v11, Lt90;->c:Lv4;

    if-eqz v2, :cond_3d

    invoke-static {v2}, Lch;->o(Ljava/util/concurrent/Executor;)Lgg;

    move-result-object v2

    invoke-interface {v0, v2}, Ldg;->h(Ldg;)Ldg;

    iget-boolean v0, v3, Lzg;->f:Z

    iput-boolean v0, v11, Lt90;->g:Z

    iget-object v0, v11, Lt90;->d:Lii;

    const-string v2, "connectionManager"

    if-eqz v0, :cond_3c

    iget-object v0, v0, Lii;->g:Ljava/lang/Object;

    check-cast v0, Lhg0;

    if-nez v0, :cond_36

    :cond_35
    move-object v4, v1

    goto :goto_23

    :cond_36
    move-object v4, v0

    :goto_22
    nop

    instance-of v0, v4, La50;

    if-eqz v0, :cond_37

    goto :goto_23

    :cond_37
    instance-of v0, v4, Lgi;

    if-eqz v0, :cond_35

    check-cast v4, Lgi;

    invoke-interface {v4}, Lgi;->d()Lhg0;

    move-result-object v4

    goto :goto_22

    :goto_23
    check-cast v4, La50;

    iget-object v0, v11, Lt90;->d:Lii;

    if-eqz v0, :cond_3b

    iget-object v0, v0, Lii;->g:Ljava/lang/Object;

    check-cast v0, Lhg0;

    if-nez v0, :cond_39

    :cond_38
    move-object v4, v1

    goto :goto_25

    :cond_39
    move-object v4, v0

    :goto_24
    nop

    instance-of v0, v4, Lg8;

    if-eqz v0, :cond_3a

    goto :goto_25

    :cond_3a
    instance-of v0, v4, Lgi;

    if-eqz v0, :cond_38

    check-cast v4, Lgi;

    invoke-interface {v4}, Lgi;->d()Lhg0;

    move-result-object v4

    goto :goto_24

    :goto_25
    check-cast v4, Lg8;

    return-object v11

    :cond_3b
    invoke-static {v2}, Lhu;->U(Ljava/lang/String;)V

    throw v1

    :cond_3c
    invoke-static {v2}, Lhu;->U(Ljava/lang/String;)V

    throw v1

    :cond_3d
    const-string v0, "internalTransactionExecutor"

    invoke-static {v0}, Lhu;->U(Ljava/lang/String;)V

    throw v1

    :cond_3e
    const-string v0, "internalQueryExecutor"

    invoke-static {v0}, Lhu;->U(Ljava/lang/String;)V

    throw v1

    :cond_3f
    move-object v6, v9

    move-object v2, v10

    move-object v14, v12

    move-object/from16 v19, v13

    const/16 p0, -0x1

    new-instance v1, Lii;

    new-instance v4, Leg;

    invoke-direct {v4, v11}, Leg;-><init>(Lt90;)V

    new-instance v9, Ls90;

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/4 v10, 0x2

    const-class v12, Lv90;

    const-string v13, "compatTransactionCoroutineExecute"

    move-object/from16 v18, v14

    const-string v14, "compatTransactionCoroutineExecute(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;"

    invoke-direct/range {v9 .. v16}, Ls90;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v3, v1, Lii;->c:Ljava/lang/Object;

    new-instance v3, Lo90;

    move/from16 v4, p0

    invoke-direct {v3, v4, v5, v5}, Lsk;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    iput-object v3, v1, Lii;->d:Ljava/lang/Object;

    if-nez v19, :cond_40

    move-object v13, v0

    goto :goto_26

    :cond_40
    move-object/from16 v13, v19

    :goto_26
    iput-object v13, v1, Lii;->e:Ljava/util/List;

    new-instance v3, Le;

    invoke-direct {v3, v1, v7}, Le;-><init>(Ljava/lang/Object;I)V

    if-nez v19, :cond_41

    goto :goto_27

    :cond_41
    move-object/from16 v0, v19

    :goto_27
    new-instance v1, Lp90;

    invoke-direct {v1, v3}, Lp90;-><init>(Le;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v4

    add-int/2addr v4, v8

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lc20;

    invoke-direct {v0}, Lc20;-><init>()V

    throw v0

    :catch_1
    move-exception v0

    goto :goto_28

    :catch_2
    move-exception v0

    goto :goto_29

    :catch_3
    move-exception v0

    goto :goto_2a

    :goto_28
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-virtual {v4}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to create an instance of "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :goto_29
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-virtual {v4}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Cannot access the constructor "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :goto_2a
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-virtual {v4}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Cannot find implementation for "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " does not exist. Is Room annotation processor correctly configured?"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_42
    invoke-static {v2}, Lbv;->k(Ljava/lang/String;)V

    return-object v1

    :cond_43
    invoke-static {v2}, Lbv;->k(Ljava/lang/String;)V

    return-object v1
.end method
