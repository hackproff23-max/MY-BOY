.class public final enum Lr90;
.super Ljava/lang/Enum;
.source "MyBoy"


# static fields
.field public static final enum c:Lr90;

.field public static final enum d:Lr90;

.field public static final synthetic f:[Lr90;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lr90;

    const-string v1, "AUTOMATIC"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lr90;

    const-string v3, "TRUNCATE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lr90;->c:Lr90;

    new-instance v3, Lr90;

    const-string v5, "WRITE_AHEAD_LOGGING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lr90;->d:Lr90;

    const/4 v5, 0x3

    new-array v5, v5, [Lr90;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lr90;->f:[Lr90;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lr90;
    .locals 1

    const-class v0, Lr90;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lr90;

    return-object p0
.end method

.method public static values()[Lr90;
    .locals 1

    sget-object v0, Lr90;->f:[Lr90;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lr90;

    return-object v0
.end method
