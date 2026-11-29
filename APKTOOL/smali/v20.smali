.class public final Lv20;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lv9;


# instance fields
.field public final c:Lo20;

.field public final synthetic d:Lx20;


# direct methods
.method public constructor <init>(Lx20;Lo20;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lv20;->d:Lx20;

    iput-object p2, p0, Lv20;->c:Lo20;

    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 4

    iget-object v0, p0, Lv20;->d:Lx20;

    iget-object v1, v0, Lx20;->b:Ls7;

    iget-object v2, p0, Lv20;->c:Lo20;

    invoke-virtual {v1, v2}, Ls7;->remove(Ljava/lang/Object;)Z

    iget-object v1, v0, Lx20;->c:Lo20;

    invoke-static {v1, v2}, Lhu;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v2}, Lo20;->a()V

    iput-object v3, v0, Lx20;->c:Lo20;

    :cond_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v2, Lo20;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    iget-object p0, v2, Lo20;->c:Lgr;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lgr;->a()Ljava/lang/Object;

    :cond_1
    iput-object v3, v2, Lo20;->c:Lgr;

    return-void
.end method
