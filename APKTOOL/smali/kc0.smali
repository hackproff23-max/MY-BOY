.class public abstract Lkc0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final a:I

.field public static final b:Lio;

.field public static final c:Lio;

.field public static final d:Lio;

.field public static final e:Lio;

.field public static final f:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x64

    const/16 v1, 0xc

    const-string v2, "kotlinx.coroutines.semaphore.maxSpinCycles"

    invoke-static {v0, v1, v2}, Lhu;->S(IILjava/lang/String;)I

    move-result v0

    sput v0, Lkc0;->a:I

    new-instance v0, Lio;

    const-string v2, "PERMIT"

    const/4 v3, 0x4

    invoke-direct {v0, v2, v3}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkc0;->b:Lio;

    new-instance v0, Lio;

    const-string v2, "TAKEN"

    invoke-direct {v0, v2, v3}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkc0;->c:Lio;

    new-instance v0, Lio;

    const-string v2, "BROKEN"

    invoke-direct {v0, v2, v3}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkc0;->d:Lio;

    new-instance v0, Lio;

    const-string v2, "CANCELLED"

    invoke-direct {v0, v2, v3}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkc0;->e:Lio;

    const-string v0, "kotlinx.coroutines.semaphore.segmentSize"

    const/16 v2, 0x10

    invoke-static {v2, v1, v0}, Lhu;->S(IILjava/lang/String;)I

    move-result v0

    sput v0, Lkc0;->f:I

    return-void
.end method
