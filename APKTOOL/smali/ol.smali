.class public final Lol;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ldg;
.implements Ljava/io/Serializable;


# static fields
.field public static final c:Lol;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lol;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lol;->c:Lol;

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;Lwr;)Ljava/lang/Object;
    .locals 0

    return-object p1
.end method

.method public final h(Ldg;)Ldg;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p1
.end method

.method public final hashCode()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final k(Lcg;)Lbg;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    return-object p0
.end method

.method public final o(Lcg;)Ldg;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    const-string p0, "EmptyCoroutineContext"

    return-object p0
.end method
