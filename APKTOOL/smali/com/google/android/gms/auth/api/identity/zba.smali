.class public final Lcom/google/android/gms/auth/api/identity/zba;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lcom/google/android/gms/common/api/Api$ApiOptions$Optional;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    instance-of p0, p1, Lcom/google/android/gms/auth/api/identity/zba;

    return p0
.end method

.method public final hashCode()I
    .locals 2

    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const-class v0, Lcom/google/android/gms/auth/api/identity/zba;

    const/4 v1, 0x0

    aput-object v0, p0, v1

    invoke-static {p0}, Lcom/google/android/gms/common/internal/Objects;->hashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
