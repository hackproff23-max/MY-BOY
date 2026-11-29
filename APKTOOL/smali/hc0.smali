.class public final synthetic Lhc0;
.super Lfs;
.source "MyBoy"

# interfaces
.implements Lwr;


# static fields
.field public static final q:Lhc0;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lhc0;

    const-string v4, "createSegment(JLkotlinx/coroutines/sync/SemaphoreSegment;)Lkotlinx/coroutines/sync/SemaphoreSegment;"

    const/4 v5, 0x1

    const/4 v1, 0x2

    const-class v2, Lkc0;

    const-string v3, "createSegment"

    invoke-direct/range {v0 .. v5}, Lfs;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lhc0;->q:Lhc0;

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    check-cast p2, Llc0;

    sget v0, Lkc0;->a:I

    new-instance v0, Llc0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Llc0;-><init>(JLlc0;I)V

    return-object v0
.end method
