.class public final Ll00;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Le2;


# instance fields
.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;

.field public final f:Ljava/lang/Object;

.field public final g:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ActionMode$Callback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll00;->d:Ljava/lang/Object;

    iput-object p2, p0, Ll00;->c:Ljava/lang/Object;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ll00;->f:Ljava/lang/Object;

    new-instance p1, Lkd0;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lkd0;-><init>(I)V

    iput-object p1, p0, Ll00;->g:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Typeface;Lj00;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll00;->g:Ljava/lang/Object;

    iput-object p2, p0, Ll00;->c:Ljava/lang/Object;

    new-instance p1, Lk00;

    const/16 v0, 0x400

    invoke-direct {p1, v0}, Lk00;-><init>(I)V

    iput-object p1, p0, Ll00;->f:Ljava/lang/Object;

    const/4 p1, 0x6

    invoke-virtual {p2, p1}, Lhy;->a(I)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget v2, p2, Lhy;->c:I

    add-int/2addr v0, v2

    iget-object v2, p2, Lhy;->g:Ljava/lang/Object;

    check-cast v2, Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    add-int/2addr v2, v0

    iget-object v0, p2, Lhy;->g:Ljava/lang/Object;

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [C

    iput-object v0, p0, Ll00;->d:Ljava/lang/Object;

    invoke-virtual {p2, p1}, Lhy;->a(I)I

    move-result p1

    if-eqz p1, :cond_1

    iget v0, p2, Lhy;->c:I

    add-int/2addr p1, v0

    iget-object v0, p2, Lhy;->g:Ljava/lang/Object;

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    add-int/2addr v0, p1

    iget-object p1, p2, Lhy;->g:Ljava/lang/Object;

    check-cast p1, Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    goto :goto_1

    :cond_1
    move p1, v1

    :goto_1
    move p2, v1

    :goto_2
    if-ge p2, p1, :cond_6

    new-instance v0, Lvk0;

    invoke-direct {v0, p0, p2}, Lvk0;-><init>(Ll00;I)V

    invoke-virtual {v0}, Lvk0;->b()Li00;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lhy;->a(I)I

    move-result v3

    if-eqz v3, :cond_2

    iget-object v4, v2, Lhy;->g:Ljava/lang/Object;

    check-cast v4, Ljava/nio/ByteBuffer;

    iget v2, v2, Lhy;->c:I

    add-int/2addr v3, v2

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    goto :goto_3

    :cond_2
    move v2, v1

    :goto_3
    iget-object v3, p0, Ll00;->d:Ljava/lang/Object;

    check-cast v3, [C

    mul-int/lit8 v4, p2, 0x2

    invoke-static {v2, v3, v4}, Ljava/lang/Character;->toChars(I[CI)I

    invoke-virtual {v0}, Lvk0;->b()Li00;

    move-result-object v2

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Lhy;->a(I)I

    move-result v4

    if-eqz v4, :cond_3

    iget v5, v2, Lhy;->c:I

    add-int/2addr v4, v5

    iget-object v5, v2, Lhy;->g:Ljava/lang/Object;

    check-cast v5, Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    add-int/2addr v5, v4

    iget-object v2, v2, Lhy;->g:Ljava/lang/Object;

    check-cast v2, Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    goto :goto_4

    :cond_3
    move v2, v1

    :goto_4
    const/4 v4, 0x1

    if-lez v2, :cond_4

    move v2, v4

    goto :goto_5

    :cond_4
    move v2, v1

    :goto_5
    const-string v5, "invalid metadata codepoint length"

    invoke-static {v5, v2}, Lhu;->g(Ljava/lang/String;Z)V

    iget-object v2, p0, Ll00;->f:Ljava/lang/Object;

    check-cast v2, Lk00;

    invoke-virtual {v0}, Lvk0;->b()Li00;

    move-result-object v5

    invoke-virtual {v5, v3}, Lhy;->a(I)I

    move-result v3

    if-eqz v3, :cond_5

    iget v6, v5, Lhy;->c:I

    add-int/2addr v3, v6

    iget-object v6, v5, Lhy;->g:Ljava/lang/Object;

    check-cast v6, Ljava/nio/ByteBuffer;

    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v6

    add-int/2addr v6, v3

    iget-object v3, v5, Lhy;->g:Ljava/lang/Object;

    check-cast v3, Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v6}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    goto :goto_6

    :cond_5
    move v3, v1

    :goto_6
    sub-int/2addr v3, v4

    invoke-virtual {v2, v0, v1, v3}, Lk00;->a(Lvk0;II)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    :cond_6
    return-void
.end method

.method public constructor <init>(Len0;Ldn0;Lsg;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll00;->c:Ljava/lang/Object;

    iput-object p2, p0, Ll00;->d:Ljava/lang/Object;

    iput-object p3, p0, Ll00;->f:Ljava/lang/Object;

    new-instance p1, Lb60;

    const/16 p2, 0xc

    invoke-direct {p1, p2}, Lb60;-><init>(I)V

    iput-object p1, p0, Ll00;->g:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Lf2;)Lag0;
    .locals 5

    iget-object v0, p0, Ll00;->f:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lag0;

    if-eqz v3, :cond_0

    iget-object v4, v3, Lag0;->b:Lf2;

    if-ne v4, p1, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    new-instance v1, Lag0;

    iget-object p0, p0, Ll00;->d:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    invoke-direct {v1, p0, p1}, Lag0;-><init>(Landroid/content/Context;Lf2;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v1
.end method

.method public b(Lpb;Ljava/lang/String;)Lan0;
    .locals 4

    iget-object v0, p0, Ll00;->g:Ljava/lang/Object;

    check-cast v0, Lb60;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Ll00;->c:Ljava/lang/Object;

    check-cast v1, Len0;

    iget-object v1, v1, Len0;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lan0;

    invoke-virtual {p1, v1}, Lpb;->d(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object p0, p0, Ll00;->d:Ljava/lang/Object;

    check-cast p0, Ldn0;

    instance-of p1, p0, Lmb0;

    if-eqz p1, :cond_0

    check-cast p0, Lmb0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lmb0;->g:Lpv;

    if-eqz p1, :cond_0

    iget-object p0, p0, Lmb0;->i:Lhb0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, p0, p1}, Llq0;->b(Lan0;Lhb0;Lpv;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_4

    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_3

    :cond_1
    new-instance v1, Ld10;

    iget-object v2, p0, Ll00;->f:Ljava/lang/Object;

    check-cast v2, Lsg;

    invoke-direct {v1, v2}, Ld10;-><init>(Lsg;)V

    sget-object v2, Lmk0;->m:Lb60;

    iget-object v3, v1, Lsg;->a:Ljava/util/LinkedHashMap;

    invoke-interface {v3, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Ll00;->d:Ljava/lang/Object;

    check-cast v2, Ldn0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-interface {v2, p1, v1}, Ldn0;->f(Lpb;Ld10;)Lan0;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/AbstractMethodError; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    move-object v1, p1

    goto :goto_2

    :catch_0
    :try_start_2
    iget-object v3, p1, Lpb;->a:Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v2, v3, v1}, Ldn0;->d(Ljava/lang/Class;Ld10;)Lan0;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/AbstractMethodError; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_1
    :try_start_3
    iget-object p1, p1, Lpb;->a:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v2, p1}, Ldn0;->a(Ljava/lang/Class;)Lan0;

    move-result-object p1

    goto :goto_1

    :goto_2
    iget-object p0, p0, Ll00;->c:Ljava/lang/Object;

    check-cast p0, Len0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Len0;->a:Ljava/util/LinkedHashMap;

    invoke-interface {p0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lan0;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lan0;->a()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_2
    :goto_3
    monitor-exit v0

    return-object v1

    :goto_4
    monitor-exit v0

    throw p0
.end method

.method public c(Lf2;Landroid/view/MenuItem;)Z
    .locals 2

    iget-object v0, p0, Ll00;->c:Ljava/lang/Object;

    check-cast v0, Landroid/view/ActionMode$Callback;

    invoke-virtual {p0, p1}, Ll00;->a(Lf2;)Lag0;

    move-result-object p1

    new-instance v1, Ltz;

    iget-object p0, p0, Ll00;->d:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    check-cast p2, Leg0;

    invoke-direct {v1, p0, p2}, Ltz;-><init>(Landroid/content/Context;Leg0;)V

    invoke-interface {v0, p1, v1}, Landroid/view/ActionMode$Callback;->onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public d(Lf2;Landroid/view/Menu;)Z
    .locals 4

    iget-object v0, p0, Ll00;->c:Ljava/lang/Object;

    check-cast v0, Landroid/view/ActionMode$Callback;

    invoke-virtual {p0, p1}, Ll00;->a(Lf2;)Lag0;

    move-result-object p1

    iget-object v1, p0, Ll00;->g:Ljava/lang/Object;

    check-cast v1, Lkd0;

    invoke-virtual {v1, p2}, Lkd0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/Menu;

    if-nez v2, :cond_0

    new-instance v2, Lg00;

    iget-object p0, p0, Ll00;->d:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    move-object v3, p2

    check-cast v3, Lfz;

    invoke-direct {v2, p0, v3}, Lg00;-><init>(Landroid/content/Context;Lfz;)V

    invoke-virtual {v1, p2, v2}, Lkd0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-interface {v0, p1, v2}, Landroid/view/ActionMode$Callback;->onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    move-result p0

    return p0
.end method
