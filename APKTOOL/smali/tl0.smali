.class public final Ltl0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Comparable;


# static fields
.field public static final j:Ltl0;


# instance fields
.field public final c:I

.field public final d:I

.field public final f:I

.field public final g:Ljava/lang/String;

.field public final i:Lvg0;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Ltl0;

    const/4 v1, 0x0

    const-string v2, ""

    invoke-direct {v0, v1, v1, v1, v2}, Ltl0;-><init>(IIILjava/lang/String;)V

    new-instance v0, Ltl0;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v1, v2}, Ltl0;-><init>(IIILjava/lang/String;)V

    sput-object v0, Ltl0;->j:Ltl0;

    new-instance v0, Ltl0;

    invoke-direct {v0, v3, v1, v1, v2}, Ltl0;-><init>(IIILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(IIILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ltl0;->c:I

    iput p2, p0, Ltl0;->d:I

    iput p3, p0, Ltl0;->f:I

    iput-object p4, p0, Ltl0;->g:Ljava/lang/String;

    new-instance p1, Lva0;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lva0;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lvg0;

    invoke-direct {p2, p1}, Lvg0;-><init>(Lgr;)V

    iput-object p2, p0, Ltl0;->i:Lvg0;

    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Ltl0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Ltl0;->i:Lvg0;

    invoke-virtual {p0}, Lvg0;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p0, Ljava/math/BigInteger;

    iget-object p1, p1, Ltl0;->i:Lvg0;

    invoke-virtual {p1}, Lvg0;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Ljava/math/BigInteger;

    invoke-virtual {p0, p1}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result p0

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, Ltl0;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, Ltl0;

    iget v0, p1, Ltl0;->c:I

    iget v2, p0, Ltl0;->c:I

    if-ne v2, v0, :cond_1

    iget v0, p0, Ltl0;->d:I

    iget v2, p1, Ltl0;->d:I

    if-ne v0, v2, :cond_1

    iget p0, p0, Ltl0;->f:I

    iget p1, p1, Ltl0;->f:I

    if-ne p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public final hashCode()I
    .locals 2

    const/16 v0, 0x20f

    iget v1, p0, Ltl0;->c:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Ltl0;->d:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Ltl0;->f:I

    add-int/2addr v0, p0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Ltl0;->g:Ljava/lang/String;

    invoke-static {v0}, Llf0;->j0(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "-"

    invoke-static {v0, v1}, Lhu;->P(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Ltl0;->c:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x2e

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v3, p0, Ltl0;->d:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget p0, p0, Ltl0;->f:I

    invoke-static {v1, p0, v0}, Lae0;->j(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
