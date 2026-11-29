.class public final enum Lpg;
.super Ljava/lang/Enum;
.source "MyBoy"


# static fields
.field public static final enum c:Lpg;

.field public static final enum d:Lpg;

.field public static final enum f:Lpg;

.field public static final synthetic g:[Lpg;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lpg;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lpg;->c:Lpg;

    new-instance v1, Lpg;

    const-string v3, "LAZY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lpg;->d:Lpg;

    new-instance v3, Lpg;

    const-string v5, "ATOMIC"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v5, Lpg;

    const-string v7, "UNDISPATCHED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lpg;->f:Lpg;

    const/4 v7, 0x4

    new-array v7, v7, [Lpg;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lpg;->g:[Lpg;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lpg;
    .locals 1

    const-class v0, Lpg;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lpg;

    return-object p0
.end method

.method public static values()[Lpg;
    .locals 1

    sget-object v0, Lpg;->g:[Lpg;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lpg;

    return-object v0
.end method
