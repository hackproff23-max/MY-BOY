.class public final Lbq;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final a:Lbq;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lbq;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lbq;->a:Lbq;

    return-void
.end method
