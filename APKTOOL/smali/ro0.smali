.class public final Lro0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final synthetic a:Lro0;

.field public static final b:Lk3;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lro0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lro0;->a:Lro0;

    const-class v0, Lso0;

    invoke-static {v0}, La80;->a(Ljava/lang/Class;)Lpb;

    move-result-object v0

    invoke-virtual {v0}, Lpb;->c()Ljava/lang/String;

    sget-object v0, Lk3;->i:Lk3;

    sput-object v0, Lro0;->b:Lk3;

    return-void
.end method
