.class public final Ldn;
.super Llq0;
.source "MyBoy"


# instance fields
.field public final q:Ljava/lang/Object;

.field public final r:Ljava/lang/String;

.field public final s:I

.field public final t:Liq0;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/String;Lk3;I)V
    .locals 4

    const/4 p3, 0x0

    if-eqz p4, :cond_8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldn;->q:Ljava/lang/Object;

    iput-object p2, p0, Ldn;->r:Ljava/lang/String;

    iput p4, p0, Ldn;->s:I

    new-instance p4, Liq0;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, " value: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length p2, p1

    add-int/lit8 p2, p2, -0x2

    const/4 v0, 0x0

    if-gez p2, :cond_0

    move p2, v0

    :cond_0
    if-ltz p2, :cond_7

    sget-object v1, Lql;->c:Lql;

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    array-length v2, p1

    const/4 v3, 0x1

    if-lt p2, v2, :cond_3

    array-length p2, p1

    if-eqz p2, :cond_5

    if-eq p2, v3, :cond_2

    new-instance v1, Ljava/util/ArrayList;

    new-instance p2, Lr7;

    invoke-direct {p2, p1, v0}, Lr7;-><init>([Ljava/lang/Object;Z)V

    invoke-direct {v1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_1

    :cond_2
    aget-object p1, p1, v0

    invoke-static {p1}, Lv90;->C(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    goto :goto_1

    :cond_3
    if-ne p2, v3, :cond_4

    sub-int/2addr v2, v3

    aget-object p1, p1, v2

    invoke-static {p1}, Lv90;->C(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    goto :goto_1

    :cond_4
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p2}, Ljava/util/ArrayList;-><init>(I)V

    sub-int p2, v2, p2

    :goto_0
    if-ge p2, v2, :cond_5

    aget-object v3, p1, p2

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_5
    :goto_1
    new-array p1, v0, [Ljava/lang/StackTraceElement;

    invoke-interface {v1, p1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_6

    check-cast p1, [Ljava/lang/StackTraceElement;

    invoke-virtual {p4, p1}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    iput-object p4, p0, Ldn;->t:Liq0;

    return-void

    :cond_6
    const-string p0, "null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.toTypedArray>"

    invoke-static {p0}, Lq;->h(Ljava/lang/String;)V

    throw p3

    :cond_7
    const-string p0, "Requested element count "

    const-string p1, " is less than zero."

    invoke-static {p2, p0, p1}, Lae0;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lbv;->d(Ljava/lang/Object;)V

    throw p3

    :cond_8
    throw p3
.end method


# virtual methods
.method public final I(Ljava/lang/String;Lir;)Llq0;
    .locals 0

    return-object p0
.end method

.method public final i()Ljava/lang/Object;
    .locals 3

    iget v0, p0, Ldn;->s:I

    invoke-static {v0}, Lae0;->q(I)I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    const/4 p0, 0x2

    if-ne v0, p0, :cond_0

    return-object v2

    :cond_0
    new-instance p0, Lyc;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldn;->r:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " value: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Ldn;->q:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ed0"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_2
    iget-object p0, p0, Ldn;->t:Liq0;

    throw p0
.end method
