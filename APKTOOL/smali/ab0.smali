.class public final Lab0;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lcb0;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v0, Lcb0;

    sget-object v1, Lrl;->c:Lrl;

    invoke-direct {v0, v1}, Lcb0;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lab0;->a:Lcb0;

    return-void
.end method

.method public constructor <init>(Liy;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v0, Lcb0;

    invoke-direct {v0, p1}, Lcb0;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lab0;->a:Lcb0;

    return-void
.end method
