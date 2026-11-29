.class public final Lpa0;
.super Lsa0;
.source "MyBoy"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public c:Lqa0;

.field public d:Lqa0;


# virtual methods
.method public final a(Lqa0;)V
    .locals 3

    iget-object v0, p0, Lpa0;->c:Lqa0;

    const/4 v1, 0x0

    if-ne v0, p1, :cond_0

    iget-object v2, p0, Lpa0;->d:Lqa0;

    if-ne p1, v2, :cond_0

    iput-object v1, p0, Lpa0;->d:Lqa0;

    iput-object v1, p0, Lpa0;->c:Lqa0;

    move-object v0, v1

    :cond_0
    move-object v2, v0

    if-ne v0, p1, :cond_1

    iget-object v2, v0, Lqa0;->g:Lqa0;

    iput-object v2, p0, Lpa0;->c:Lqa0;

    :cond_1
    iget-object v0, p0, Lpa0;->d:Lqa0;

    if-ne v0, p1, :cond_4

    if-eq v0, v2, :cond_3

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    iget-object v1, v0, Lqa0;->f:Lqa0;

    :cond_3
    :goto_0
    iput-object v1, p0, Lpa0;->d:Lqa0;

    :cond_4
    return-void
.end method

.method public final hasNext()Z
    .locals 0

    iget-object p0, p0, Lpa0;->d:Lqa0;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final next()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lpa0;->d:Lqa0;

    iget-object v1, p0, Lpa0;->c:Lqa0;

    if-eq v0, v1, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lqa0;->f:Lqa0;

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x0

    :goto_1
    iput-object v1, p0, Lpa0;->d:Lqa0;

    return-object v0
.end method
