.class public final Lnz;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Ljava/lang/Runnable;

.field public final b:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public final c:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Ljava/lang/Runnable;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lnz;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lnz;->c:Ljava/util/HashMap;

    iput-object p1, p0, Lnz;->a:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final a(Ld00;Luv;)V
    .locals 4

    iget-object v0, p0, Lnz;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lnz;->a:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    invoke-interface {p2}, Luv;->getLifecycle()Lpv;

    move-result-object p2

    iget-object v0, p0, Lnz;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmz;

    if-eqz v1, :cond_0

    iget-object v2, v1, Lmz;->a:Lpv;

    iget-object v3, v1, Lmz;->b:Lsv;

    invoke-virtual {v2, v3}, Lpv;->b(Ltv;)V

    const/4 v2, 0x0

    iput-object v2, v1, Lmz;->b:Lsv;

    :cond_0
    new-instance v1, Llz;

    invoke-direct {v1, p0, p1}, Llz;-><init>(Lnz;Ld00;)V

    new-instance p0, Lmz;

    invoke-direct {p0, p2, v1}, Lmz;-><init>(Lpv;Lsv;)V

    invoke-virtual {v0, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final b(Ld00;Luv;Lov;)V
    .locals 4

    invoke-interface {p2}, Luv;->getLifecycle()Lpv;

    move-result-object p2

    iget-object v0, p0, Lnz;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmz;

    if-eqz v1, :cond_0

    iget-object v2, v1, Lmz;->a:Lpv;

    iget-object v3, v1, Lmz;->b:Lsv;

    invoke-virtual {v2, v3}, Lpv;->b(Ltv;)V

    const/4 v2, 0x0

    iput-object v2, v1, Lmz;->b:Lsv;

    :cond_0
    new-instance v1, Lkz;

    invoke-direct {v1, p0, p3, p1}, Lkz;-><init>(Lnz;Lov;Ld00;)V

    new-instance p0, Lmz;

    invoke-direct {p0, p2, v1}, Lmz;-><init>(Lpv;Lsv;)V

    invoke-virtual {v0, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final c(Ld00;)V
    .locals 2

    iget-object v0, p0, Lnz;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lnz;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmz;

    if-eqz p1, :cond_0

    iget-object v0, p1, Lmz;->a:Lpv;

    iget-object v1, p1, Lmz;->b:Lsv;

    invoke-virtual {v0, v1}, Lpv;->b(Ltv;)V

    const/4 v0, 0x0

    iput-object v0, p1, Lmz;->b:Lsv;

    :cond_0
    iget-object p0, p0, Lnz;->a:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
