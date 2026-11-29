.class public final Lkx;
.super Lg10;
.source "MyBoy"

# interfaces
.implements Lgx;


# instance fields
.field public final l:Lhx;

.field public m:Luv;

.field public n:Llx;


# direct methods
.method public constructor <init>(Lhx;)V
    .locals 1

    invoke-direct {p0}, Lex;-><init>()V

    iput-object p1, p0, Lkx;->l:Lhx;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lhx;->registerListener(ILgx;)V

    return-void
.end method


# virtual methods
.method public final e()V
    .locals 0

    iget-object p0, p0, Lkx;->l:Lhx;

    invoke-virtual {p0}, Lhx;->startLoading()V

    return-void
.end method

.method public final f()V
    .locals 0

    iget-object p0, p0, Lkx;->l:Lhx;

    invoke-virtual {p0}, Lhx;->stopLoading()V

    return-void
.end method

.method public final g(Ll20;)V
    .locals 0

    invoke-super {p0, p1}, Lex;->g(Ll20;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lkx;->m:Luv;

    iput-object p1, p0, Lkx;->n:Llx;

    return-void
.end method

.method public final j()V
    .locals 2

    iget-object v0, p0, Lkx;->m:Luv;

    iget-object v1, p0, Lkx;->n:Llx;

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    invoke-super {p0, v1}, Lex;->g(Ll20;)V

    invoke-virtual {p0, v0, v1}, Lex;->d(Luv;Ll20;)V

    :cond_0
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "LoaderInfo{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " #0 : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lkx;->l:Lhx;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
