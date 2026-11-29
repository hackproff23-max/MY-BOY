.class public abstract Lo20;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public a:Z

.field public final b:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public c:Lgr;


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lo20;->a:Z

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lo20;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 0

    return-void
.end method

.method public abstract b()V
.end method

.method public c(Lm8;)V
    .locals 0

    return-void
.end method

.method public d(Lm8;)V
    .locals 0

    return-void
.end method

.method public final e(Z)V
    .locals 0

    iput-boolean p1, p0, Lo20;->a:Z

    iget-object p0, p0, Lo20;->c:Lgr;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lgr;->a()Ljava/lang/Object;

    :cond_0
    return-void
.end method
