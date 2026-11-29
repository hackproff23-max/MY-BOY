.class public final Lug;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final c:Lx1;


# direct methods
.method public constructor <init>(Lde0;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Llf;->a()Lx1;

    move-result-object v0

    sget-object v1, Llf;->b:Lmf;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lx1;->d:Ljava/lang/Object;

    check-cast v0, Lff;

    sget-object v1, Lpf;->a:Lk3;

    const-string v1, "context"

    invoke-static {v0, v1}, Lv90;->e(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lpf;->a:Lk3;

    iget-object v2, v0, Lff;->a:Lf40;

    if-nez v2, :cond_0

    new-instance v2, Ld40;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v1, p1}, Ld40;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v3

    const/4 v4, 0x0

    invoke-interface {v2, v1, p1, v3, v4}, Lf40;->a(Ljava/lang/Object;Lde0;II)Lf40;

    move-result-object v2

    :goto_0
    new-instance p1, Lff;

    invoke-direct {p1, v0, v2}, Lff;-><init>(Lff;Lf40;)V

    new-instance v0, Lx1;

    sget-object v1, Ldf;->a:Lef;

    check-cast v1, Lph0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lph0;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lff;

    if-nez v2, :cond_1

    sget-object v2, Lff;->d:Lff;

    :cond_1
    invoke-virtual {v1, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    if-nez v2, :cond_2

    sget-object v2, Lff;->d:Lff;

    :cond_2
    const/4 p1, 0x6

    invoke-direct {v0, v2, p1}, Lx1;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lug;->c:Lx1;

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 5

    invoke-static {}, Llf;->a()Lx1;

    move-result-object v0

    iget-object v0, v0, Lx1;->d:Ljava/lang/Object;

    check-cast v0, Lff;

    iget-object p0, p0, Lug;->c:Lx1;

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lff;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p0, :cond_3

    sget-object v1, Ldf;->a:Lef;

    check-cast v1, Lph0;

    sget-object v2, Lph0;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lff;

    if-nez v1, :cond_0

    sget-object v1, Lff;->d:Lff;

    :cond_0
    if-eq v1, v0, :cond_1

    sget-object v0, Lph0;->a:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->fillInStackTrace()Ljava/lang/Throwable;

    move-result-object v3

    const-string v4, "Context was not attached when detaching"

    invoke-virtual {v0, v1, v4, v3}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    sget-object v0, Lff;->d:Lff;

    if-eq p0, v0, :cond_2

    invoke-virtual {v2, p0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    invoke-virtual {v2, p0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :goto_0
    return-void

    :cond_3
    const-string p0, "toAttach"

    invoke-static {p0}, Lq;->h(Ljava/lang/String;)V

    return-void
.end method
