.class public abstract Llm;
.super Lgg;
.source "MyBoy"


# static fields
.field public static final synthetic j:I


# instance fields
.field public f:J

.field public g:Z

.field public i:Ls7;


# virtual methods
.method public abstract shutdown()V
.end method

.method public final w(Z)V
    .locals 4

    iget-wide v0, p0, Llm;->f:J

    if-eqz p1, :cond_0

    const-wide v2, 0x100000000L

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0x1

    :goto_0
    sub-long/2addr v0, v2

    iput-wide v0, p0, Llm;->f:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    goto :goto_1

    :cond_1
    iget-boolean p1, p0, Llm;->g:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Llm;->shutdown()V

    :cond_2
    :goto_1
    return-void
.end method

.method public final x(Z)V
    .locals 4

    iget-wide v0, p0, Llm;->f:J

    if-eqz p1, :cond_0

    const-wide v2, 0x100000000L

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0x1

    :goto_0
    add-long/2addr v2, v0

    iput-wide v2, p0, Llm;->f:J

    if-nez p1, :cond_1

    const/4 p1, 0x1

    iput-boolean p1, p0, Llm;->g:Z

    :cond_1
    return-void
.end method

.method public abstract y()J
.end method

.method public final z()Z
    .locals 2

    iget-object p0, p0, Llm;->i:Ls7;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ls7;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ls7;->removeFirst()Ljava/lang/Object;

    move-result-object p0

    :goto_0
    check-cast p0, Lxi;

    if-nez p0, :cond_2

    return v0

    :cond_2
    invoke-virtual {p0}, Lxi;->run()V

    const/4 p0, 0x1

    return p0
.end method
