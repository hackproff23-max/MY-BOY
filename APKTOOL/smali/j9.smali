.class public final synthetic Lj9;
.super Lfs;
.source "MyBoy"

# interfaces
.implements Lwr;


# static fields
.field public static final q:Lj9;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lj9;

    const-string v4, "createSegment(JLkotlinx/coroutines/channels/ChannelSegment;)Lkotlinx/coroutines/channels/ChannelSegment;"

    const/4 v5, 0x1

    const/4 v1, 0x2

    const-class v2, Lk9;

    const-string v3, "createSegment"

    invoke-direct/range {v0 .. v5}, Lfs;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lj9;->q:Lj9;

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    move-object v3, p2

    check-cast v3, Ldb;

    sget-object p0, Lk9;->a:Ldb;

    new-instance v0, Ldb;

    iget-object v4, v3, Ldb;->g:Li9;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Ldb;-><init>(JLdb;Li9;I)V

    return-object v0
.end method
