.class public final Lu20;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lsv;
.implements Lv9;


# instance fields
.field public final c:Lpv;

.field public final d:Lo20;

.field public f:Lv20;

.field public final synthetic g:Lx20;


# direct methods
.method public constructor <init>(Lx20;Lpv;Lo20;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lu20;->g:Lx20;

    iput-object p2, p0, Lu20;->c:Lpv;

    iput-object p3, p0, Lu20;->d:Lo20;

    invoke-virtual {p2, p0}, Lpv;->a(Ltv;)V

    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 1

    iget-object v0, p0, Lu20;->c:Lpv;

    invoke-virtual {v0, p0}, Lpv;->b(Ltv;)V

    iget-object v0, p0, Lu20;->d:Lo20;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lo20;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lu20;->f:Lv20;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lv20;->cancel()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lu20;->f:Lv20;

    return-void
.end method

.method public final d(Luv;Lnv;)V
    .locals 8

    sget-object p1, Lnv;->ON_START:Lnv;

    if-ne p2, p1, :cond_0

    iget-object v2, p0, Lu20;->g:Lx20;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lu20;->d:Lo20;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, v2, Lx20;->b:Ls7;

    invoke-virtual {p2, p1}, Ls7;->addLast(Ljava/lang/Object;)V

    new-instance p2, Lv20;

    invoke-direct {p2, v2, p1}, Lv20;-><init>(Lx20;Lo20;)V

    iget-object v0, p1, Lo20;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Lx20;->d()V

    new-instance v0, Lw20;

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v1, 0x0

    const-class v3, Lx20;

    const-string v4, "updateEnabledCallbacks"

    const-string v5, "updateEnabledCallbacks()V"

    invoke-direct/range {v0 .. v7}, Lw20;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    iput-object v0, p1, Lo20;->c:Lgr;

    iput-object p2, p0, Lu20;->f:Lv20;

    return-void

    :cond_0
    sget-object p1, Lnv;->ON_STOP:Lnv;

    if-ne p2, p1, :cond_1

    iget-object p0, p0, Lu20;->f:Lv20;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lv20;->cancel()V

    return-void

    :cond_1
    sget-object p1, Lnv;->ON_DESTROY:Lnv;

    if-ne p2, p1, :cond_2

    invoke-virtual {p0}, Lu20;->cancel()V

    :cond_2
    return-void
.end method
