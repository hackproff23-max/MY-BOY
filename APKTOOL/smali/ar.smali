.class public final enum Lar;
.super Ljava/lang/Enum;
.source "MyBoy"


# static fields
.field public static final enum c:Lar;

.field public static final enum d:Lar;

.field public static final enum f:Lar;

.field public static final enum g:Lar;

.field public static final enum i:Lar;

.field public static final synthetic j:[Lar;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lar;

    const-string v1, "ON_CONFIGURE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lar;->c:Lar;

    new-instance v1, Lar;

    const-string v3, "ON_CREATE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lar;->d:Lar;

    new-instance v3, Lar;

    const-string v5, "ON_UPGRADE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lar;->f:Lar;

    new-instance v5, Lar;

    const-string v7, "ON_DOWNGRADE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lar;->g:Lar;

    new-instance v7, Lar;

    const-string v9, "ON_OPEN"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lar;->i:Lar;

    const/4 v9, 0x5

    new-array v9, v9, [Lar;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lar;->j:[Lar;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lar;
    .locals 1

    const-class v0, Lar;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lar;

    return-object p0
.end method

.method public static values()[Lar;
    .locals 1

    sget-object v0, Lar;->j:[Lar;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lar;

    return-object v0
.end method
