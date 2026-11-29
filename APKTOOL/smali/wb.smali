.class public final Lwb;
.super Lkh0;
.source "MyBoy"


# static fields
.field public static final a:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "X-Cloud-Trace-Context"

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lwb;->a:Ljava/util/List;

    new-instance v0, Lxi0;

    sget-object v1, Lxi0;->a:Ll8;

    invoke-direct {v0, v1}, Lxi0;-><init>(Ll8;)V

    return-void
.end method


# virtual methods
.method public final a(Lee0;Lcom/google/api/client/http/HttpHeaders;Ljh0;)V
    .locals 3

    const-string p0, "spanContext"

    invoke-static {p1, p0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "setter"

    invoke-static {p3, p0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "carrier"

    invoke-static {p2, p0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p0, Ljava/lang/StringBuilder;

    const/16 p1, 0x20

    new-array p1, p1, [C

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lv8;->b([CI)V

    const/16 v1, 0x10

    invoke-static {p1, v1}, Lv8;->b([CI)V

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1}, Ljava/lang/String;-><init>([C)V

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x2f

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 p1, 0x8

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    new-array p1, p1, [B

    const/4 v2, 0x7

    aput-byte v0, p1, v2

    const/4 v2, 0x6

    aput-byte v0, p1, v2

    const/4 v2, 0x5

    aput-byte v0, p1, v2

    const/4 v2, 0x4

    aput-byte v0, p1, v2

    const/4 v2, 0x3

    aput-byte v0, p1, v2

    const/4 v2, 0x2

    aput-byte v0, p1, v2

    const/4 v2, 0x1

    aput-byte v0, p1, v2

    aput-byte v0, p1, v0

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/google/common/primitives/UnsignedLongs;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ";o="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "0"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "X-Cloud-Trace-Context"

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p2, p1, p0}, Ljh0;->put(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
