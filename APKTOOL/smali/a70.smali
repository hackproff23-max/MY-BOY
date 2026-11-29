.class public final enum La70;
.super Ljava/lang/Enum;
.source "MyBoy"


# static fields
.field public static final enum c:La70;

.field public static final synthetic d:[La70;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, La70;

    const-string v1, "ALLOW"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, La70;->c:La70;

    new-instance v1, La70;

    const-string v3, "PREVENT_WHEN_EMPTY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, La70;

    const-string v5, "PREVENT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 v5, 0x3

    new-array v5, v5, [La70;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, La70;->d:[La70;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)La70;
    .locals 1

    const-class v0, La70;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, La70;

    return-object p0
.end method

.method public static values()[La70;
    .locals 1

    sget-object v0, La70;->d:[La70;

    invoke-virtual {v0}, [La70;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [La70;

    return-object v0
.end method
