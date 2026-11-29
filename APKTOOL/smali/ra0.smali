.class public final Lra0;
.super Lsa0;
.source "MyBoy"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public c:Lqa0;

.field public d:Z

.field public final synthetic f:Lta0;


# direct methods
.method public constructor <init>(Lta0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lra0;->f:Lta0;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lra0;->d:Z

    return-void
.end method


# virtual methods
.method public final a(Lqa0;)V
    .locals 1

    iget-object v0, p0, Lra0;->c:Lqa0;

    if-ne p1, v0, :cond_1

    iget-object p1, v0, Lqa0;->g:Lqa0;

    iput-object p1, p0, Lra0;->c:Lqa0;

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lra0;->d:Z

    :cond_1
    return-void
.end method

.method public final hasNext()Z
    .locals 1

    iget-boolean v0, p0, Lra0;->d:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lra0;->f:Lta0;

    iget-object p0, p0, Lta0;->c:Lqa0;

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lra0;->c:Lqa0;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lqa0;->f:Lqa0;

    if-eqz p0, :cond_1

    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public final next()Ljava/lang/Object;
    .locals 1

    iget-boolean v0, p0, Lra0;->d:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lra0;->d:Z

    iget-object v0, p0, Lra0;->f:Lta0;

    iget-object v0, v0, Lta0;->c:Lqa0;

    iput-object v0, p0, Lra0;->c:Lqa0;

    return-object v0

    :cond_0
    iget-object v0, p0, Lra0;->c:Lqa0;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lqa0;->f:Lqa0;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Lra0;->c:Lqa0;

    return-object v0
.end method
