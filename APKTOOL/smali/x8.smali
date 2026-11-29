.class public final Lx8;
.super Lf;
.source "MyBoy"


# instance fields
.field public final g:Ljava/lang/Thread;

.field public final i:Llm;


# direct methods
.method public constructor <init>(Ldg;Ljava/lang/Thread;Llm;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lf;-><init>(Ldg;Z)V

    iput-object p2, p0, Lx8;->g:Ljava/lang/Thread;

    iput-object p3, p0, Lx8;->i:Llm;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)V
    .locals 0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    iget-object p0, p0, Lx8;->g:Ljava/lang/Thread;

    invoke-static {p1, p0}, Lhu;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {p0}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    :cond_0
    return-void
.end method
