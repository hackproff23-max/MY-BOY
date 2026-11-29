.class public final Lqh0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lbg;


# instance fields
.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/ThreadLocal;

.field public final f:Lsh0;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/ThreadLocal;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqh0;->c:Ljava/lang/Object;

    iput-object p2, p0, Lqh0;->d:Ljava/lang/ThreadLocal;

    new-instance p1, Lsh0;

    invoke-direct {p1, p2}, Lsh0;-><init>(Ljava/lang/ThreadLocal;)V

    iput-object p1, p0, Lqh0;->f:Lsh0;

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;Lwr;)Ljava/lang/Object;
    .locals 0

    invoke-interface {p2, p1, p0}, Lwr;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getKey()Lcg;
    .locals 0

    iget-object p0, p0, Lqh0;->f:Lsh0;

    return-object p0
.end method

.method public final h(Ldg;)Ldg;
    .locals 0

    invoke-static {p0, p1}, Lv90;->J(Lbg;Ldg;)Ldg;

    move-result-object p0

    return-object p0
.end method

.method public final k(Lcg;)Lbg;
    .locals 1

    iget-object v0, p0, Lqh0;->f:Lsh0;

    invoke-virtual {v0, p1}, Lsh0;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final o(Lcg;)Ldg;
    .locals 1

    iget-object v0, p0, Lqh0;->f:Lsh0;

    invoke-virtual {v0, p1}, Lsh0;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p0, Lol;->c:Lol;

    :cond_0
    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ThreadLocal(value="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lqh0;->c:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", threadLocal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lqh0;->d:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
