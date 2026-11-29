.class public final enum Ljg0;
.super Ljava/lang/Enum;
.source "MyBoy"


# static fields
.field public static final enum c:Ljg0;

.field public static final enum d:Ljg0;

.field public static final enum f:Ljg0;

.field public static final enum g:Ljg0;

.field public static final enum i:Ljg0;

.field public static final synthetic j:[Ljg0;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Ljg0;

    const-string v1, "END"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljg0;->c:Ljg0;

    new-instance v1, Ljg0;

    const-string v3, "ROLLBACK"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Ljg0;->d:Ljg0;

    new-instance v3, Ljg0;

    const-string v5, "BEGIN_EXCLUSIVE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Ljg0;->f:Ljg0;

    new-instance v5, Ljg0;

    const-string v7, "BEGIN_IMMEDIATE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Ljg0;->g:Ljg0;

    new-instance v7, Ljg0;

    const-string v9, "BEGIN_DEFERRED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Ljg0;->i:Ljg0;

    const/4 v9, 0x5

    new-array v9, v9, [Ljg0;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Ljg0;->j:[Ljg0;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljg0;
    .locals 1

    const-class v0, Ljg0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljg0;

    return-object p0
.end method

.method public static values()[Ljg0;
    .locals 1

    sget-object v0, Ljg0;->j:[Ljg0;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljg0;

    return-object v0
.end method
