.class public abstract Lk9;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final a:Ldb;

.field public static final b:I

.field public static final c:I

.field public static final d:Lio;

.field public static final e:Lio;

.field public static final f:Lio;

.field public static final g:Lio;

.field public static final h:Lio;

.field public static final i:Lio;

.field public static final j:Lio;

.field public static final k:Lio;

.field public static final l:Lio;

.field public static final m:Lio;

.field public static final n:Lio;

.field public static final o:Lio;

.field public static final p:Lio;

.field public static final q:Lio;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Ldb;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v1, -0x1

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Ldb;-><init>(JLdb;Li9;I)V

    sput-object v0, Lk9;->a:Ldb;

    const/16 v0, 0x20

    const/16 v1, 0xc

    const-string v2, "kotlinx.coroutines.bufferedChannel.segmentSize"

    invoke-static {v0, v1, v2}, Lhu;->S(IILjava/lang/String;)I

    move-result v0

    sput v0, Lk9;->b:I

    const-string v0, "kotlinx.coroutines.bufferedChannel.expandBufferCompletionWaitIterations"

    const/16 v2, 0x2710

    invoke-static {v2, v1, v0}, Lhu;->S(IILjava/lang/String;)I

    move-result v0

    sput v0, Lk9;->c:I

    new-instance v0, Lio;

    const-string v1, "BUFFERED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->d:Lio;

    new-instance v0, Lio;

    const-string v1, "SHOULD_BUFFER"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->e:Lio;

    new-instance v0, Lio;

    const-string v1, "S_RESUMING_BY_RCV"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->f:Lio;

    new-instance v0, Lio;

    const-string v1, "RESUMING_BY_EB"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->g:Lio;

    new-instance v0, Lio;

    const-string v1, "POISONED"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->h:Lio;

    new-instance v0, Lio;

    const-string v1, "DONE_RCV"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->i:Lio;

    new-instance v0, Lio;

    const-string v1, "INTERRUPTED_SEND"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->j:Lio;

    new-instance v0, Lio;

    const-string v1, "INTERRUPTED_RCV"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->k:Lio;

    new-instance v0, Lio;

    const-string v1, "CHANNEL_CLOSED"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->l:Lio;

    new-instance v0, Lio;

    const-string v1, "SUSPEND"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->m:Lio;

    new-instance v0, Lio;

    const-string v1, "SUSPEND_NO_WAITER"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->n:Lio;

    new-instance v0, Lio;

    const-string v1, "FAILED"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->o:Lio;

    new-instance v0, Lio;

    const-string v1, "NO_RECEIVE_RESULT"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->p:Lio;

    new-instance v0, Lio;

    const-string v1, "NO_CLOSE_CAUSE"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk9;->q:Lio;

    return-void
.end method
