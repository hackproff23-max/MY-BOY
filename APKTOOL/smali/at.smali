.class public final Lat;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lf9;

.field public final b:Lio;

.field public final c:Lio;


# direct methods
.method public constructor <init>(Lf9;Lio;Lio;)V
    .locals 1

    iget v0, p1, Lf9;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lat;->a:Lf9;

    iput-object p2, p0, Lat;->b:Lio;

    iput-object p3, p0, Lat;->c:Lio;

    iget p0, p1, Lf9;->c:I

    iget p2, p1, Lf9;->a:I

    sub-int/2addr p0, p2

    const/4 p3, 0x0

    if-nez p0, :cond_1

    iget p0, p1, Lf9;->d:I

    sub-int/2addr p0, v0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "Bounds must be non zero"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    throw p3

    :cond_1
    :goto_0
    if-eqz p2, :cond_3

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    const-string p0, "Bounding rectangle must start at the top or left window edge for folding features"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    throw p3

    :cond_3
    :goto_1
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 3

    sget-object v0, Lio;->p:Lio;

    const/4 v1, 0x1

    iget-object v2, p0, Lat;->b:Lio;

    if-eq v2, v0, :cond_1

    sget-object v0, Lio;->o:Lio;

    if-eq v2, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lat;->c:Lio;

    sget-object v0, Lio;->j:Lio;

    if-eq p0, v0, :cond_1

    :goto_0
    const/4 p0, 0x0

    return p0

    :cond_1
    return v1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    if-nez p1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    :goto_0
    const-class v2, Lat;

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    if-eqz p1, :cond_6

    check-cast p1, Lat;

    iget-object v1, p0, Lat;->a:Lf9;

    iget-object v3, p1, Lat;->a:Lf9;

    invoke-virtual {v1, v3}, Lf9;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    :goto_1
    return v2

    :cond_3
    iget-object v1, p0, Lat;->b:Lio;

    iget-object v3, p1, Lat;->b:Lio;

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object p0, p0, Lat;->c:Lio;

    iget-object p1, p1, Lat;->c:Lio;

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0

    :cond_6
    const-string p0, "null cannot be cast to non-null type androidx.window.layout.HardwareFoldingFeature"

    invoke-static {p0}, Lq;->h(Ljava/lang/String;)V

    return v2
.end method

.method public final hashCode()I
    .locals 2

    iget-object v0, p0, Lat;->a:Lf9;

    invoke-virtual {v0}, Lf9;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lat;->b:Lio;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object p0, p0, Lat;->c:Lio;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lat;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " { "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lat;->a:Lf9;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lat;->b:Lio;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lat;->c:Lio;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
