.class public final enum Lj20;
.super Ljava/lang/Enum;
.source "MyBoy"


# static fields
.field public static final enum c:Lj20;

.field public static final enum d:Lj20;

.field public static final enum f:Lj20;

.field public static final synthetic g:[Lj20;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lj20;

    const-string v1, "NO_OP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lj20;->c:Lj20;

    new-instance v1, Lj20;

    const-string v3, "ADD"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lj20;->d:Lj20;

    new-instance v3, Lj20;

    const-string v5, "REMOVE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lj20;->f:Lj20;

    const/4 v5, 0x3

    new-array v5, v5, [Lj20;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lj20;->g:[Lj20;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lj20;
    .locals 1

    const-class v0, Lj20;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lj20;

    return-object p0
.end method

.method public static values()[Lj20;
    .locals 1

    sget-object v0, Lj20;->g:[Lj20;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lj20;

    return-object v0
.end method
