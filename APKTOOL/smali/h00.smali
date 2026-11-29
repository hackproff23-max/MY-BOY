.class public final enum Lh00;
.super Ljava/lang/Enum;
.source "MyBoy"


# static fields
.field public static final enum c:Lh00;

.field public static final enum d:Lh00;

.field public static final synthetic f:[Lh00;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lh00;

    const-string v1, "SENT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lh00;->c:Lh00;

    new-instance v1, Lh00;

    const-string v3, "RECEIVED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lh00;->d:Lh00;

    const/4 v3, 0x2

    new-array v3, v3, [Lh00;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lh00;->f:[Lh00;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lh00;
    .locals 1

    const-class v0, Lh00;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lh00;

    return-object p0
.end method

.method public static values()[Lh00;
    .locals 1

    sget-object v0, Lh00;->f:[Lh00;

    invoke-virtual {v0}, [Lh00;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lh00;

    return-object v0
.end method
