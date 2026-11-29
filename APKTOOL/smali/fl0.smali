.class public final Lfl0;
.super Llq0;
.source "MyBoy"


# instance fields
.field public final q:Ljava/lang/Object;

.field public final r:I

.field public final s:Lk3;


# direct methods
.method public constructor <init>(Ljava/lang/Object;ILk3;)V
    .locals 0

    if-eqz p2, :cond_0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfl0;->q:Ljava/lang/Object;

    iput p2, p0, Lfl0;->r:I

    iput-object p3, p0, Lfl0;->s:Lk3;

    return-void

    :cond_0
    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public final I(Ljava/lang/String;Lir;)Llq0;
    .locals 2

    iget-object v0, p0, Lfl0;->q:Ljava/lang/Object;

    invoke-interface {p2, v0}, Lir;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    return-object p0

    :cond_0
    new-instance p2, Ldn;

    iget-object v1, p0, Lfl0;->s:Lk3;

    iget p0, p0, Lfl0;->r:I

    invoke-direct {p2, v0, p1, v1, p0}, Ldn;-><init>(Ljava/lang/Object;Ljava/lang/String;Lk3;I)V

    return-object p2
.end method

.method public final i()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lfl0;->q:Ljava/lang/Object;

    return-object p0
.end method
