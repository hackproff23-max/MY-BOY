.class public final Lee0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final a:Lee0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lxi0;

    sget-object v1, Lxi0;->a:Ll8;

    invoke-direct {v0, v1}, Lxi0;-><init>(Ll8;)V

    new-instance v0, Lee0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lee0;->a:Lee0;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    goto :goto_0

    :cond_0
    instance-of p0, p1, Lee0;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    sget-object p0, Lti0;->c:Lti0;

    invoke-virtual {p0, p0}, Lti0;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lfe0;->c:Lfe0;

    invoke-virtual {p0, p0}, Lfe0;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lui0;->b:Lui0;

    invoke-virtual {p0, p0}, Lui0;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method public final hashCode()I
    .locals 2

    const/4 p0, 0x3

    new-array p0, p0, [Ljava/lang/Object;

    sget-object v0, Lti0;->c:Lti0;

    const/4 v1, 0x0

    aput-object v0, p0, v1

    sget-object v0, Lfe0;->c:Lfe0;

    const/4 v1, 0x1

    aput-object v0, p0, v1

    sget-object v0, Lui0;->b:Lui0;

    const/4 v1, 0x2

    aput-object v0, p0, v1

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "SpanContext{traceId="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lti0;->c:Lti0;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", spanId="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lfe0;->c:Lfe0;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", traceOptions="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lui0;->b:Lui0;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
