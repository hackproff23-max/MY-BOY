.class public abstract Lmg0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lka0;


# instance fields
.field public final c:Lxq;

.field public final d:Ljava/lang/String;

.field public f:Z


# direct methods
.method public constructor <init>(Lxq;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg0;->c:Lxq;

    iput-object p2, p0, Lmg0;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public b()V
    .locals 0

    invoke-virtual {p0}, Lmg0;->d()V

    return-void
.end method

.method public final d()V
    .locals 1

    iget-boolean p0, p0, Lmg0;->f:Z

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/16 p0, 0x15

    const-string v0, "statement is closed"

    invoke-static {p0, v0}, Lmk0;->U(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public n()Z
    .locals 5

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lka0;->getLong(I)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0
.end method

.method public reset()V
    .locals 0

    invoke-virtual {p0}, Lmg0;->d()V

    return-void
.end method
