.class public abstract Lg;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lbg;


# instance fields
.field public final c:Lcg;


# direct methods
.method public constructor <init>(Lcg;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg;->c:Lcg;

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

    iget-object p0, p0, Lg;->c:Lcg;

    return-object p0
.end method

.method public final bridge h(Ldg;)Ldg;
    .locals 0

    invoke-static {p0, p1}, Lv90;->J(Lbg;Ldg;)Ldg;

    move-result-object p0

    return-object p0
.end method

.method public bridge k(Lcg;)Lbg;
    .locals 0

    invoke-static {p0, p1}, Lv90;->p(Lbg;Lcg;)Lbg;

    move-result-object p0

    return-object p0
.end method

.method public bridge o(Lcg;)Ldg;
    .locals 0

    invoke-static {p0, p1}, Lv90;->E(Lbg;Lcg;)Ldg;

    move-result-object p0

    return-object p0
.end method
