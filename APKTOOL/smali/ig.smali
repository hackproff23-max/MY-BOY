.class public final Lig;
.super Lg;
.source "MyBoy"


# static fields
.field public static final d:Lk3;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lk3;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    sput-object v0, Lig;->d:Lk3;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    instance-of p0, p1, Lig;

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public final hashCode()I
    .locals 0

    const p0, 0x42793e16

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    const-string p0, "CoroutineName(Room Invalidation Tracker Refresh)"

    return-object p0
.end method
