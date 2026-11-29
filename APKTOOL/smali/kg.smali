.class public final enum Lkg;
.super Ljava/lang/Enum;
.source "MyBoy"


# static fields
.field public static final enum c:Lkg;

.field public static final enum d:Lkg;

.field public static final enum f:Lkg;

.field public static final enum g:Lkg;

.field public static final enum i:Lkg;

.field public static final synthetic j:[Lkg;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lkg;

    const-string v1, "CPU_ACQUIRED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkg;->c:Lkg;

    new-instance v1, Lkg;

    const-string v3, "BLOCKING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lkg;->d:Lkg;

    new-instance v3, Lkg;

    const-string v5, "PARKING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lkg;->f:Lkg;

    new-instance v5, Lkg;

    const-string v7, "DORMANT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lkg;->g:Lkg;

    new-instance v7, Lkg;

    const-string v9, "TERMINATED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lkg;->i:Lkg;

    const/4 v9, 0x5

    new-array v9, v9, [Lkg;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lkg;->j:[Lkg;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lkg;
    .locals 1

    const-class v0, Lkg;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lkg;

    return-object p0
.end method

.method public static values()[Lkg;
    .locals 1

    sget-object v0, Lkg;->j:[Lkg;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lkg;

    return-object v0
.end method
