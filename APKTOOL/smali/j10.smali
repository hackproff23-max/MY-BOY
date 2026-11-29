.class public final Lj10;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lw9;
.implements Lfo0;


# instance fields
.field public final c:Ly9;

.field public final synthetic d:Lk10;


# direct methods
.method public constructor <init>(Lk10;Ly9;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj10;->d:Lk10;

    iput-object p2, p0, Lj10;->c:Ly9;

    return-void
.end method


# virtual methods
.method public final a(Lfc0;I)V
    .locals 0

    iget-object p0, p0, Lj10;->c:Ly9;

    invoke-virtual {p0, p1, p2}, Ly9;->a(Lfc0;I)V

    return-void
.end method

.method public final d()Ldg;
    .locals 0

    iget-object p0, p0, Lj10;->c:Ly9;

    iget-object p0, p0, Ly9;->i:Ldg;

    return-object p0
.end method

.method public final e(Ljava/lang/Object;)V
    .locals 0

    iget-object p0, p0, Lj10;->c:Ly9;

    invoke-virtual {p0, p1}, Ly9;->e(Ljava/lang/Object;)V

    return-void
.end method

.method public final i(Ljava/lang/Object;Lxr;)V
    .locals 2

    sget-object p1, Lk10;->q:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const/4 p2, 0x0

    iget-object v0, p0, Lj10;->d:Lk10;

    invoke-virtual {p1, v0, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance p1, Le;

    invoke-direct {p1, v0, p0}, Le;-><init>(Lk10;Lj10;)V

    iget-object p0, p0, Lj10;->c:Ly9;

    iget p2, p0, Lxi;->f:I

    new-instance v0, Lx9;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lx9;-><init>(Ljava/lang/Object;I)V

    sget-object p1, Lzk0;->a:Lzk0;

    invoke-virtual {p0, p1, p2, v0}, Ly9;->C(Ljava/lang/Object;ILxr;)V

    return-void
.end method

.method public final j(Ljava/lang/Object;Lxr;)Lio;
    .locals 1

    check-cast p1, Lzk0;

    new-instance p2, Lx9;

    iget-object v0, p0, Lj10;->d:Lk10;

    invoke-direct {p2, v0, p0}, Lx9;-><init>(Lk10;Lj10;)V

    iget-object p0, p0, Lj10;->c:Ly9;

    invoke-virtual {p0, p1, p2}, Ly9;->j(Ljava/lang/Object;Lxr;)Lio;

    move-result-object p0

    if-eqz p0, :cond_0

    sget-object p1, Lk10;->q:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const/4 p2, 0x0

    invoke-virtual {p1, v0, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_0
    return-object p0
.end method

.method public final l(Ljava/lang/Object;)V
    .locals 0

    iget-object p0, p0, Lj10;->c:Ly9;

    invoke-virtual {p0, p1}, Ly9;->l(Ljava/lang/Object;)V

    return-void
.end method
