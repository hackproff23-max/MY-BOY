.class public final Lcp;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field public final c:I

.field public final d:I

.field public final f:Ljava/lang/String;

.field public final g:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcp;->c:I

    iput p3, p0, Lcp;->d:I

    iput-object p1, p0, Lcp;->f:Ljava/lang/String;

    iput-object p4, p0, Lcp;->g:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .locals 2

    check-cast p1, Lcp;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Lcp;->c:I

    iget v1, p1, Lcp;->c:I

    sub-int/2addr v0, v1

    if-nez v0, :cond_0

    iget p0, p0, Lcp;->d:I

    iget p1, p1, Lcp;->d:I

    sub-int/2addr p0, p1

    return p0

    :cond_0
    return v0
.end method
