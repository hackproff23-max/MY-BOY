.class public final Lhk0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final k:[Ljava/lang/String;


# instance fields
.field public final a:Lcom/fastemulator/gba/db/RomDatabase_Impl;

.field public final b:Ljava/util/HashMap;

.field public final c:Z

.field public final d:Liu;

.field public final e:Ljava/util/LinkedHashMap;

.field public final f:[Ljava/lang/String;

.field public final g:Lk20;

.field public final h:Lx1;

.field public final i:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public j:Lgr;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "UPDATE"

    const-string v1, "DELETE"

    const-string v2, "INSERT"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lhk0;->k:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/fastemulator/gba/db/RomDatabase_Impl;Ljava/util/HashMap;Ljava/util/HashMap;[Ljava/lang/String;ZLiu;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhk0;->a:Lcom/fastemulator/gba/db/RomDatabase_Impl;

    iput-object p2, p0, Lhk0;->b:Ljava/util/HashMap;

    iput-boolean p5, p0, Lhk0;->c:Z

    iput-object p6, p0, Lhk0;->d:Liu;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lhk0;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance p1, Lwq;

    const/4 p3, 0x4

    invoke-direct {p1, p3}, Lwq;-><init>(I)V

    iput-object p1, p0, Lhk0;->j:Lgr;

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lhk0;->e:Ljava/util/LinkedHashMap;

    array-length p1, p4

    new-array p3, p1, [Ljava/lang/String;

    :goto_0
    if-ge p2, p1, :cond_2

    aget-object p5, p4, p2

    sget-object p6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p5, p6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lhk0;->e:Ljava/util/LinkedHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lhk0;->b:Ljava/util/HashMap;

    aget-object v1, p4, p2

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p6

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_1

    :cond_0
    const/4 p6, 0x0

    :goto_1
    if-nez p6, :cond_1

    goto :goto_2

    :cond_1
    move-object p5, p6

    :goto_2
    aput-object p5, p3, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    iput-object p3, p0, Lhk0;->f:[Ljava/lang/String;

    iget-object p1, p0, Lhk0;->b:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    sget-object p4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, p4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p5, p0, Lhk0;->e:Ljava/util/LinkedHashMap;

    invoke-interface {p5, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_3

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p2, p4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p4, p0, Lhk0;->e:Ljava/util/LinkedHashMap;

    invoke-static {p4, p3}, Lmy;->a0(Ljava/util/LinkedHashMap;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    invoke-interface {p4, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_4
    new-instance p1, Lk20;

    iget-object p2, p0, Lhk0;->f:[Ljava/lang/String;

    array-length p2, p2

    invoke-direct {p1, p2}, Lk20;-><init>(I)V

    iput-object p1, p0, Lhk0;->g:Lk20;

    new-instance p1, Lx1;

    iget-object p2, p0, Lhk0;->f:[Ljava/lang/String;

    array-length p2, p2

    invoke-direct {p1, p2}, Lx1;-><init>(I)V

    iput-object p1, p0, Lhk0;->h:Lx1;

    return-void
.end method


# virtual methods
.method public final a(Ln40;Lrf;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p2, Lak0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lak0;

    iget v1, v0, Lak0;->o:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lak0;->o:I

    goto :goto_0

    :cond_0
    new-instance v0, Lak0;

    invoke-direct {v0, p0, p2}, Lak0;-><init>(Lhk0;Lrf;)V

    :goto_0
    iget-object p0, v0, Lak0;->i:Ljava/lang/Object;

    iget p2, v0, Lak0;->o:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    sget-object v3, Lng;->c:Lng;

    if-eqz p2, :cond_3

    if-eq p2, v2, :cond_2

    if-ne p2, v1, :cond_1

    iget-object p1, v0, Lak0;->g:Ljava/lang/Object;

    check-cast p1, Ljava/util/Set;

    invoke-static {p0}, Lhu;->T(Ljava/lang/Object;)V

    return-object p1

    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_2
    iget-object p1, v0, Lak0;->g:Ljava/lang/Object;

    check-cast p1, Ln40;

    invoke-static {p0}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p0}, Lhu;->T(Ljava/lang/Object;)V

    new-instance p0, Leg;

    const/4 p2, 0x4

    invoke-direct {p0, p2}, Leg;-><init>(I)V

    iput-object p1, v0, Lak0;->g:Ljava/lang/Object;

    iput v2, v0, Lak0;->o:I

    const-string p2, "SELECT * FROM room_table_modification_log WHERE invalidated = 1"

    invoke-interface {p1, p2, p0, v0}, Ln40;->b(Ljava/lang/String;Lir;Lrf;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v3, :cond_4

    goto :goto_2

    :cond_4
    :goto_1
    check-cast p0, Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_5

    iput-object p0, v0, Lak0;->g:Ljava/lang/Object;

    iput v1, v0, Lak0;->o:I

    const-string p2, "UPDATE room_table_modification_log SET invalidated = 0 WHERE invalidated = 1"

    invoke-static {p1, p2, v0}, Lch;->m(Ln40;Ljava/lang/String;Lrf;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_5

    :goto_2
    return-object v3

    :cond_5
    return-object p0
.end method

.method public final b(Lrf;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p1, Lbk0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lbk0;

    iget v1, v0, Lbk0;->o:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lbk0;->o:I

    goto :goto_0

    :cond_0
    new-instance v0, Lbk0;

    invoke-direct {v0, p0, p1}, Lbk0;-><init>(Lhk0;Lrf;)V

    :goto_0
    iget-object p1, v0, Lbk0;->i:Ljava/lang/Object;

    iget v1, v0, Lbk0;->o:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v3, :cond_1

    iget-object v0, v0, Lbk0;->g:Lm90;

    :try_start_0
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-object v2

    :cond_2
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, p0, Lhk0;->a:Lcom/fastemulator/gba/db/RomDatabase_Impl;

    iget-object v1, p1, Lt90;->f:Lm90;

    invoke-virtual {v1}, Lm90;->f()Z

    move-result v4

    sget-object v5, Lsl;->c:Lsl;

    if-eqz v4, :cond_7

    :try_start_1
    iget-object v4, p0, Lhk0;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v6, 0x0

    invoke-virtual {v4, v3, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v4, :cond_3

    invoke-virtual {v1}, Lm90;->L()V

    return-object v5

    :cond_3
    :try_start_2
    iget-object v4, p0, Lhk0;->j:Lgr;

    invoke-interface {v4}, Lgr;->a()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v4, :cond_4

    invoke-virtual {v1}, Lm90;->L()V

    return-object v5

    :cond_4
    :try_start_3
    new-instance v4, Lck0;

    invoke-direct {v4, p0, v2, v3}, Lck0;-><init>(Lhk0;Lqf;I)V

    iput-object v1, v0, Lbk0;->g:Lm90;

    iput v3, v0, Lbk0;->o:I

    invoke-virtual {p1, v6, v4, v0}, Lt90;->j(ZLwr;Lrf;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    sget-object v0, Lng;->c:Lng;

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v0, v1

    :goto_1
    :try_start_4
    check-cast p1, Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, p0, Lhk0;->h:Lx1;

    invoke-virtual {v1, p1}, Lx1;->s(Ljava/util/Set;)V

    iget-object p0, p0, Lhk0;->d:Liu;

    invoke-virtual {p0, p1}, Liu;->h(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_6
    invoke-virtual {v0}, Lm90;->L()V

    return-object p1

    :catchall_1
    move-exception p0

    move-object v0, v1

    :goto_2
    invoke-virtual {v0}, Lm90;->L()V

    throw p0

    :cond_7
    return-object v5
.end method

.method public final c(Lbj0;ILrf;)Ljava/lang/Object;
    .locals 12

    instance-of v0, p3, Ldk0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Ldk0;

    iget v1, v0, Ldk0;->K:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldk0;->K:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldk0;

    invoke-direct {v0, p0, p3}, Ldk0;-><init>(Lhk0;Lrf;)V

    :goto_0
    iget-object p3, v0, Ldk0;->I:Ljava/lang/Object;

    iget v1, v0, Ldk0;->K:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    sget-object v4, Lng;->c:Lng;

    if-eqz v1, :cond_3

    if-eq v1, v3, :cond_2

    if-ne v1, v2, :cond_1

    iget p1, v0, Ldk0;->q:I

    iget p2, v0, Ldk0;->p:I

    iget v1, v0, Ldk0;->o:I

    iget-object v5, v0, Ldk0;->j:[Ljava/lang/String;

    iget-object v6, v0, Ldk0;->i:Ljava/lang/String;

    iget-object v7, v0, Ldk0;->g:Ln40;

    invoke-static {p3}, Lhu;->T(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_2
    iget p2, v0, Ldk0;->o:I

    iget-object p1, v0, Ldk0;->g:Ln40;

    invoke-static {p3}, Lhu;->T(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p3}, Lhu;->T(Ljava/lang/Object;)V

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "INSERT OR IGNORE INTO room_table_modification_log VALUES("

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", 0)"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p1, v0, Ldk0;->g:Ln40;

    iput p2, v0, Ldk0;->o:I

    iput v3, v0, Ldk0;->K:I

    invoke-static {p1, p3, v0}, Lch;->m(Ln40;Ljava/lang/String;Lrf;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v4, :cond_4

    goto/16 :goto_4

    :cond_4
    :goto_1
    iget-object p3, p0, Lhk0;->f:[Ljava/lang/String;

    aget-object p3, p3, p2

    sget-object v1, Lhk0;->k:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x3

    move-object v7, v1

    move v1, p2

    move p2, v5

    move-object v5, v7

    move-object v7, p1

    move p1, v6

    move-object v6, p3

    :goto_2
    if-ge p2, p1, :cond_7

    aget-object p3, v5, p2

    iget-boolean v8, p0, Lhk0;->c:Z

    if-eqz v8, :cond_5

    const-string v8, "TEMP"

    goto :goto_3

    :cond_5
    const-string v8, ""

    :goto_3
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "room_table_modification_trigger_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v10, 0x5f

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v9, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "CREATE "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " TRIGGER IF NOT EXISTS `"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "` AFTER "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " ON `"

    invoke-virtual {v10, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "` BEGIN UPDATE room_table_modification_log SET invalidated = 1 WHERE table_id = "

    invoke-virtual {v10, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " AND invalidated = 0; END"

    invoke-static {v10, v1, p3}, Lae0;->j(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iput-object v7, v0, Ldk0;->g:Ln40;

    iput-object v6, v0, Ldk0;->i:Ljava/lang/String;

    iput-object v5, v0, Ldk0;->j:[Ljava/lang/String;

    iput v1, v0, Ldk0;->o:I

    iput p2, v0, Ldk0;->p:I

    iput p1, v0, Ldk0;->q:I

    iput v2, v0, Ldk0;->K:I

    invoke-static {v7, p3, v0}, Lch;->m(Ln40;Ljava/lang/String;Lrf;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v4, :cond_6

    :goto_4
    return-object v4

    :cond_6
    :goto_5
    add-int/2addr p2, v3

    goto :goto_2

    :cond_7
    sget-object p0, Lzk0;->a:Lzk0;

    return-object p0
.end method

.method public final d(Lbj0;ILrf;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p3, Lek0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lek0;

    iget v1, v0, Lek0;->J:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lek0;->J:I

    goto :goto_0

    :cond_0
    new-instance v0, Lek0;

    invoke-direct {v0, p0, p3}, Lek0;-><init>(Lhk0;Lrf;)V

    :goto_0
    iget-object p3, v0, Lek0;->q:Ljava/lang/Object;

    iget v1, v0, Lek0;->J:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v2, :cond_1

    iget p0, v0, Lek0;->p:I

    iget p1, v0, Lek0;->o:I

    iget-object p2, v0, Lek0;->j:[Ljava/lang/String;

    iget-object v1, v0, Lek0;->i:Ljava/lang/String;

    iget-object v3, v0, Lek0;->g:Ln40;

    invoke-static {p3}, Lhu;->T(Ljava/lang/Object;)V

    move-object p3, p2

    move-object p2, v3

    goto :goto_2

    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_2
    invoke-static {p3}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p0, p0, Lhk0;->f:[Ljava/lang/String;

    aget-object p0, p0, p2

    sget-object p2, Lhk0;->k:[Ljava/lang/String;

    const/4 p3, 0x0

    const/4 v1, 0x3

    move v6, v1

    move-object v1, p0

    move p0, v6

    move-object v6, p2

    move-object p2, p1

    move p1, p3

    move-object p3, v6

    :goto_1
    if-ge p1, p0, :cond_4

    aget-object v3, p3, p1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "room_table_modification_trigger_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x5f

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "DROP TRIGGER IF EXISTS `"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x60

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object p2, v0, Lek0;->g:Ln40;

    iput-object v1, v0, Lek0;->i:Ljava/lang/String;

    iput-object p3, v0, Lek0;->j:[Ljava/lang/String;

    iput p1, v0, Lek0;->o:I

    iput p0, v0, Lek0;->p:I

    iput v2, v0, Lek0;->J:I

    invoke-static {p2, v3, v0}, Lch;->m(Ln40;Ljava/lang/String;Lrf;)Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lng;->c:Lng;

    if-ne v3, v4, :cond_3

    return-object v4

    :cond_3
    :goto_2
    add-int/2addr p1, v2

    goto :goto_1

    :cond_4
    sget-object p0, Lzk0;->a:Lzk0;

    return-object p0
.end method

.method public final e(Lrf;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p1, Lfk0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lfk0;

    iget v1, v0, Lfk0;->o:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lfk0;->o:I

    goto :goto_0

    :cond_0
    new-instance v0, Lfk0;

    invoke-direct {v0, p0, p1}, Lfk0;-><init>(Lhk0;Lrf;)V

    :goto_0
    iget-object p1, v0, Lfk0;->i:Ljava/lang/Object;

    iget v1, v0, Lfk0;->o:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v3, :cond_1

    iget-object p0, v0, Lfk0;->g:Lm90;

    :try_start_0
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-object v2

    :cond_2
    invoke-static {p1}, Lhu;->T(Ljava/lang/Object;)V

    iget-object p1, p0, Lhk0;->a:Lcom/fastemulator/gba/db/RomDatabase_Impl;

    iget-object v1, p1, Lt90;->f:Lm90;

    invoke-virtual {v1}, Lm90;->f()Z

    move-result v4

    if-eqz v4, :cond_4

    :try_start_1
    new-instance v4, Ll40;

    invoke-direct {v4, p0, v2}, Ll40;-><init>(Lhk0;Lqf;)V

    iput-object v1, v0, Lfk0;->g:Lm90;

    iput v3, v0, Lfk0;->o:I

    const/4 p0, 0x0

    invoke-virtual {p1, p0, v4, v0}, Lt90;->j(ZLwr;Lrf;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    sget-object p1, Lng;->c:Lng;

    if-ne p0, p1, :cond_3

    return-object p1

    :cond_3
    move-object p0, v1

    :goto_1
    invoke-virtual {p0}, Lm90;->L()V

    goto :goto_3

    :catchall_1
    move-exception p1

    move-object p0, v1

    :goto_2
    invoke-virtual {p0}, Lm90;->L()V

    throw p1

    :cond_4
    :goto_3
    sget-object p0, Lzk0;->a:Lzk0;

    return-object p0
.end method
