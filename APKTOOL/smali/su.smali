.class public final Lsu;
.super Lqu;
.source "MyBoy"


# instance fields
.field public final i:Luu;

.field public final j:Ltu;

.field public final o:Ljb;

.field public final p:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Luu;Ltu;Ljb;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Lux;-><init>()V

    iput-object p1, p0, Lsu;->i:Luu;

    iput-object p2, p0, Lsu;->j:Ltu;

    iput-object p3, p0, Lsu;->o:Ljb;

    iput-object p4, p0, Lsu;->p:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final l()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final m(Ljava/lang/Throwable;)V
    .locals 5

    iget-object p1, p0, Lsu;->o:Ljb;

    invoke-static {p1}, Luu;->I(Lux;)Ljb;

    move-result-object v0

    iget-object v1, p0, Lsu;->i:Luu;

    iget-object v2, p0, Lsu;->j:Ltu;

    iget-object p0, p0, Lsu;->p:Ljava/lang/Object;

    if-eqz v0, :cond_0

    invoke-virtual {v1, v2, v0, p0}, Luu;->R(Ltu;Ljb;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Ltu;->c:Lz10;

    new-instance v3, Lmw;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Lmw;-><init>(I)V

    invoke-virtual {v0, v3, v4}, Lux;->d(Lux;I)Z

    invoke-static {p1}, Luu;->I(Lux;)Ljb;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {v1, v2, p1, p0}, Luu;->R(Ltu;Ljb;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :goto_0
    return-void

    :cond_1
    invoke-virtual {v1, v2, p0}, Luu;->t(Ltu;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Luu;->b(Ljava/lang/Object;)V

    return-void
.end method
