.class public final Lcx;
.super Ldx;
.source "MyBoy"

# interfaces
.implements Lsv;


# instance fields
.field public final i:Luv;

.field public final synthetic j:Lex;


# direct methods
.method public constructor <init>(Lex;Luv;Ll20;)V
    .locals 0

    iput-object p1, p0, Lcx;->j:Lex;

    invoke-direct {p0, p1, p3}, Ldx;-><init>(Lex;Ll20;)V

    iput-object p2, p0, Lcx;->i:Luv;

    return-void
.end method


# virtual methods
.method public final b()V
    .locals 1

    iget-object v0, p0, Lcx;->i:Luv;

    invoke-interface {v0}, Luv;->getLifecycle()Lpv;

    move-result-object v0

    invoke-virtual {v0, p0}, Lpv;->b(Ltv;)V

    return-void
.end method

.method public final c(Luv;)Z
    .locals 0

    iget-object p0, p0, Lcx;->i:Luv;

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final d(Luv;Lnv;)V
    .locals 2

    iget-object p1, p0, Lcx;->i:Luv;

    invoke-interface {p1}, Luv;->getLifecycle()Lpv;

    move-result-object p2

    check-cast p2, Lxv;

    iget-object p2, p2, Lxv;->g:Lov;

    sget-object v0, Lov;->c:Lov;

    if-ne p2, v0, :cond_0

    iget-object p1, p0, Lcx;->j:Lex;

    iget-object p0, p0, Ldx;->c:Ll20;

    invoke-virtual {p1, p0}, Lex;->g(Ll20;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eq v0, p2, :cond_1

    invoke-virtual {p0}, Lcx;->e()Z

    move-result v0

    invoke-virtual {p0, v0}, Ldx;->a(Z)V

    invoke-interface {p1}, Luv;->getLifecycle()Lpv;

    move-result-object v0

    check-cast v0, Lxv;

    iget-object v0, v0, Lxv;->g:Lov;

    move-object v1, v0

    move-object v0, p2

    move-object p2, v1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final e()Z
    .locals 1

    iget-object p0, p0, Lcx;->i:Luv;

    invoke-interface {p0}, Luv;->getLifecycle()Lpv;

    move-result-object p0

    check-cast p0, Lxv;

    iget-object p0, p0, Lxv;->g:Lov;

    sget-object v0, Lov;->g:Lov;

    invoke-virtual {p0, v0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
