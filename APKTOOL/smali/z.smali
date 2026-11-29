.class public final Lz;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final d:Lz;


# instance fields
.field public final a:Ljava/lang/Runnable;

.field public final b:Ljava/util/concurrent/Executor;

.field public c:Lz;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lz;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lz;-><init>(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    sput-object v0, Lz;->d:Lz;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz;->a:Ljava/lang/Runnable;

    iput-object p2, p0, Lz;->b:Ljava/util/concurrent/Executor;

    return-void
.end method
