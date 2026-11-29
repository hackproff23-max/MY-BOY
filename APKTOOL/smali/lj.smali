.class public final Llj;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ldg;


# instance fields
.field public final synthetic c:Ldg;

.field public final d:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Ldg;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llj;->c:Ldg;

    iput-object p2, p0, Llj;->d:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;Lwr;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Llj;->c:Ldg;

    invoke-interface {p0, p1, p2}, Ldg;->f(Ljava/lang/Object;Lwr;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final h(Ldg;)Ldg;
    .locals 0

    iget-object p0, p0, Llj;->c:Ldg;

    invoke-interface {p0, p1}, Ldg;->h(Ldg;)Ldg;

    move-result-object p0

    return-object p0
.end method

.method public final k(Lcg;)Lbg;
    .locals 0

    iget-object p0, p0, Llj;->c:Ldg;

    invoke-interface {p0, p1}, Ldg;->k(Lcg;)Lbg;

    move-result-object p0

    return-object p0
.end method

.method public final o(Lcg;)Ldg;
    .locals 0

    iget-object p0, p0, Llj;->c:Ldg;

    invoke-interface {p0, p1}, Ldg;->o(Lcg;)Ldg;

    move-result-object p0

    return-object p0
.end method
