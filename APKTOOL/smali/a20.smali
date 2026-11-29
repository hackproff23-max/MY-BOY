.class public final La20;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lej;
.implements Lib;


# static fields
.field public static final c:La20;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, La20;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, La20;->c:La20;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    return-void
.end method

.method public final b(Ljava/lang/Throwable;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final getParent()Luu;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    const-string p0, "NonDisposableHandle"

    return-object p0
.end method
