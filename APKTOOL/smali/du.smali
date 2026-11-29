.class public final Ldu;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final e:Ldu;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ldu;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1, v1}, Ldu;-><init>(IIII)V

    sput-object v0, Ldu;->e:Ldu;

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ldu;->a:I

    iput p2, p0, Ldu;->b:I

    iput p3, p0, Ldu;->c:I

    iput p4, p0, Ldu;->d:I

    return-void
.end method

.method public static a(Ldu;Ldu;)Ldu;
    .locals 4

    iget v0, p0, Ldu;->a:I

    iget v1, p1, Ldu;->a:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, Ldu;->b:I

    iget v2, p1, Ldu;->b:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p0, Ldu;->c:I

    iget v3, p1, Ldu;->c:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget p0, p0, Ldu;->d:I

    iget p1, p1, Ldu;->d:I

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v0, v1, v2, p0}, Ldu;->c(IIII)Ldu;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ldu;Ldu;)Ldu;
    .locals 4

    iget v0, p0, Ldu;->a:I

    iget v1, p1, Ldu;->a:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v1, p0, Ldu;->b:I

    iget v2, p1, Ldu;->b:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v2, p0, Ldu;->c:I

    iget v3, p1, Ldu;->c:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget p0, p0, Ldu;->d:I

    iget p1, p1, Ldu;->d:I

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, v1, v2, p0}, Ldu;->c(IIII)Ldu;

    move-result-object p0

    return-object p0
.end method

.method public static c(IIII)Ldu;
    .locals 1

    if-nez p0, :cond_0

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    sget-object p0, Ldu;->e:Ldu;

    return-object p0

    :cond_0
    new-instance v0, Ldu;

    invoke-direct {v0, p0, p1, p2, p3}, Ldu;-><init>(IIII)V

    return-object v0
.end method

.method public static d(Landroid/graphics/Insets;)Ldu;
    .locals 3

    invoke-static {p0}, Lk0;->a(Landroid/graphics/Insets;)I

    move-result v0

    invoke-static {p0}, Lk0;->z(Landroid/graphics/Insets;)I

    move-result v1

    invoke-static {p0}, Lk0;->A(Landroid/graphics/Insets;)I

    move-result v2

    invoke-static {p0}, Lk0;->B(Landroid/graphics/Insets;)I

    move-result p0

    invoke-static {v0, v1, v2, p0}, Ldu;->c(IIII)Ldu;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final e()Landroid/graphics/Insets;
    .locals 3

    iget v0, p0, Ldu;->c:I

    iget v1, p0, Ldu;->d:I

    iget v2, p0, Ldu;->a:I

    iget p0, p0, Ldu;->b:I

    invoke-static {v2, p0, v0, v1}, Ln7;->d(IIII)Landroid/graphics/Insets;

    move-result-object p0

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_6

    const-class v2, Ldu;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    :cond_1
    check-cast p1, Ldu;

    iget v2, p0, Ldu;->d:I

    iget v3, p1, Ldu;->d:I

    if-eq v2, v3, :cond_2

    return v1

    :cond_2
    iget v2, p0, Ldu;->a:I

    iget v3, p1, Ldu;->a:I

    if-eq v2, v3, :cond_3

    return v1

    :cond_3
    iget v2, p0, Ldu;->c:I

    iget v3, p1, Ldu;->c:I

    if-eq v2, v3, :cond_4

    return v1

    :cond_4
    iget p0, p0, Ldu;->b:I

    iget p1, p1, Ldu;->b:I

    if-eq p0, p1, :cond_5

    return v1

    :cond_5
    return v0

    :cond_6
    :goto_0
    return v1
.end method

.method public final hashCode()I
    .locals 2

    iget v0, p0, Ldu;->a:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Ldu;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Ldu;->c:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Ldu;->d:I

    add-int/2addr v0, p0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Insets{left="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Ldu;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", top="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldu;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", right="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldu;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bottom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Ldu;->d:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
