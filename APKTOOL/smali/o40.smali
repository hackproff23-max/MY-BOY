.class public final Lo40;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lka0;


# instance fields
.field public final c:Lka0;

.field public final d:J

.field public final synthetic f:Lu40;


# direct methods
.method public constructor <init>(Lu40;Lka0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lo40;->f:Lu40;

    iput-object p2, p0, Lo40;->c:Lka0;

    invoke-static {}, Lhu;->m()J

    move-result-wide p1

    iput-wide p1, p0, Lo40;->d:J

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 7

    iget-object v0, p0, Lo40;->f:Lu40;

    iget-boolean v0, v0, Lu40;->e:Z

    const/4 v1, 0x0

    const/16 v2, 0x15

    if-nez v0, :cond_1

    iget-wide v3, p0, Lo40;->d:J

    invoke-static {}, Lhu;->m()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    iget-object p0, p0, Lo40;->c:Lka0;

    invoke-interface {p0, p1}, Lka0;->a(I)V

    return-void

    :cond_0
    const-string p0, "Attempted to use statement on a different thread"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "Statement is recycled"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1
.end method

.method public final b()V
    .locals 7

    iget-object v0, p0, Lo40;->f:Lu40;

    iget-boolean v0, v0, Lu40;->e:Z

    const/4 v1, 0x0

    const/16 v2, 0x15

    if-nez v0, :cond_1

    iget-wide v3, p0, Lo40;->d:J

    invoke-static {}, Lhu;->m()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    iget-object p0, p0, Lo40;->c:Lka0;

    invoke-interface {p0}, Lka0;->b()V

    return-void

    :cond_0
    const-string p0, "Attempted to use statement on a different thread"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "Statement is recycled"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1
.end method

.method public final c(I)Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lo40;->f:Lu40;

    iget-boolean v0, v0, Lu40;->e:Z

    const/4 v1, 0x0

    const/16 v2, 0x15

    if-nez v0, :cond_1

    iget-wide v3, p0, Lo40;->d:J

    invoke-static {}, Lhu;->m()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    iget-object p0, p0, Lo40;->c:Lka0;

    invoke-interface {p0, p1}, Lka0;->c(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "Attempted to use statement on a different thread"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "Statement is recycled"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1
.end method

.method public final close()V
    .locals 7

    iget-object v0, p0, Lo40;->f:Lu40;

    iget-boolean v0, v0, Lu40;->e:Z

    const/4 v1, 0x0

    const/16 v2, 0x15

    if-nez v0, :cond_1

    iget-wide v3, p0, Lo40;->d:J

    invoke-static {}, Lhu;->m()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    iget-object p0, p0, Lo40;->c:Lka0;

    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V

    return-void

    :cond_0
    const-string p0, "Attempted to use statement on a different thread"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "Statement is recycled"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1
.end method

.method public final getColumnCount()I
    .locals 7

    iget-object v0, p0, Lo40;->f:Lu40;

    iget-boolean v0, v0, Lu40;->e:Z

    const/4 v1, 0x0

    const/16 v2, 0x15

    if-nez v0, :cond_1

    iget-wide v3, p0, Lo40;->d:J

    invoke-static {}, Lhu;->m()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    iget-object p0, p0, Lo40;->c:Lka0;

    invoke-interface {p0}, Lka0;->getColumnCount()I

    move-result p0

    return p0

    :cond_0
    const-string p0, "Attempted to use statement on a different thread"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "Statement is recycled"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1
.end method

.method public final getColumnName(I)Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lo40;->f:Lu40;

    iget-boolean v0, v0, Lu40;->e:Z

    const/4 v1, 0x0

    const/16 v2, 0x15

    if-nez v0, :cond_1

    iget-wide v3, p0, Lo40;->d:J

    invoke-static {}, Lhu;->m()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    iget-object p0, p0, Lo40;->c:Lka0;

    invoke-interface {p0, p1}, Lka0;->getColumnName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "Attempted to use statement on a different thread"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "Statement is recycled"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1
.end method

.method public final getLong(I)J
    .locals 7

    iget-object v0, p0, Lo40;->f:Lu40;

    iget-boolean v0, v0, Lu40;->e:Z

    const/4 v1, 0x0

    const/16 v2, 0x15

    if-nez v0, :cond_1

    iget-wide v3, p0, Lo40;->d:J

    invoke-static {}, Lhu;->m()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    iget-object p0, p0, Lo40;->c:Lka0;

    invoke-interface {p0, p1}, Lka0;->getLong(I)J

    move-result-wide p0

    return-wide p0

    :cond_0
    const-string p0, "Attempted to use statement on a different thread"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "Statement is recycled"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1
.end method

.method public final isNull(I)Z
    .locals 7

    iget-object v0, p0, Lo40;->f:Lu40;

    iget-boolean v0, v0, Lu40;->e:Z

    const/4 v1, 0x0

    const/16 v2, 0x15

    if-nez v0, :cond_1

    iget-wide v3, p0, Lo40;->d:J

    invoke-static {}, Lhu;->m()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    iget-object p0, p0, Lo40;->c:Lka0;

    invoke-interface {p0, p1}, Lka0;->isNull(I)Z

    move-result p0

    return p0

    :cond_0
    const-string p0, "Attempted to use statement on a different thread"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "Statement is recycled"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1
.end method

.method public final l(ILjava/lang/String;)V
    .locals 7

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lo40;->f:Lu40;

    iget-boolean v0, v0, Lu40;->e:Z

    const/4 v1, 0x0

    const/16 v2, 0x15

    if-nez v0, :cond_1

    iget-wide v3, p0, Lo40;->d:J

    invoke-static {}, Lhu;->m()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    iget-object p0, p0, Lo40;->c:Lka0;

    invoke-interface {p0, p1, p2}, Lka0;->l(ILjava/lang/String;)V

    return-void

    :cond_0
    const-string p0, "Attempted to use statement on a different thread"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "Statement is recycled"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1
.end method

.method public final n()Z
    .locals 5

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lo40;->getLong(I)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0
.end method

.method public final q()Z
    .locals 7

    iget-object v0, p0, Lo40;->f:Lu40;

    iget-boolean v0, v0, Lu40;->e:Z

    const/4 v1, 0x0

    const/16 v2, 0x15

    if-nez v0, :cond_1

    iget-wide v3, p0, Lo40;->d:J

    invoke-static {}, Lhu;->m()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    iget-object p0, p0, Lo40;->c:Lka0;

    invoke-interface {p0}, Lka0;->q()Z

    move-result p0

    return p0

    :cond_0
    const-string p0, "Attempted to use statement on a different thread"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "Statement is recycled"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1
.end method

.method public final reset()V
    .locals 7

    iget-object v0, p0, Lo40;->f:Lu40;

    iget-boolean v0, v0, Lu40;->e:Z

    const/4 v1, 0x0

    const/16 v2, 0x15

    if-nez v0, :cond_1

    iget-wide v3, p0, Lo40;->d:J

    invoke-static {}, Lhu;->m()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    iget-object p0, p0, Lo40;->c:Lka0;

    invoke-interface {p0}, Lka0;->reset()V

    return-void

    :cond_0
    const-string p0, "Attempted to use statement on a different thread"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "Statement is recycled"

    invoke-static {v2, p0}, Lmk0;->U(ILjava/lang/String;)V

    throw v1
.end method
