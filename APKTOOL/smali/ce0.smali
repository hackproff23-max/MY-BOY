.class public final enum Lce0;
.super Ljava/lang/Enum;
.source "MyBoy"


# static fields
.field public static final synthetic c:[Lce0;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lce0;

    const-string v1, "RECORD_EVENTS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 v1, 0x1

    new-array v1, v1, [Lce0;

    aput-object v0, v1, v2

    sput-object v1, Lce0;->c:[Lce0;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lce0;
    .locals 1

    const-class v0, Lce0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lce0;

    return-object p0
.end method

.method public static values()[Lce0;
    .locals 1

    sget-object v0, Lce0;->c:[Lce0;

    invoke-virtual {v0}, [Lce0;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lce0;

    return-object v0
.end method
