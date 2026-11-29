.class public final Ly30;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lbg;


# static fields
.field public static final d:Lk3;


# instance fields
.field public final c:Lx30;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lk3;

    const/16 v1, 0x1d

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    sput-object v0, Ly30;->d:Lk3;

    return-void
.end method

.method public constructor <init>(Lx30;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly30;->c:Lx30;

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

    sget-object p0, Ly30;->d:Lk3;

    return-object p0
.end method

.method public final h(Ldg;)Ldg;
    .locals 0

    invoke-static {p0, p1}, Lv90;->J(Lbg;Ldg;)Ldg;

    move-result-object p0

    return-object p0
.end method

.method public final k(Lcg;)Lbg;
    .locals 0

    invoke-static {p0, p1}, Lv90;->p(Lbg;Lcg;)Lbg;

    move-result-object p0

    return-object p0
.end method

.method public final o(Lcg;)Ldg;
    .locals 0

    invoke-static {p0, p1}, Lv90;->E(Lbg;Lcg;)Ldg;

    move-result-object p0

    return-object p0
.end method
