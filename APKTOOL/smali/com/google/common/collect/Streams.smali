.class public final Lcom/google/common/collect/Streams;
.super Ljava/lang/Object;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/common/collect/Streams$FunctionWithIndex;,
        Lcom/google/common/collect/Streams$IntFunctionWithIndex;,
        Lcom/google/common/collect/Streams$LongFunctionWithIndex;,
        Lcom/google/common/collect/Streams$DoubleFunctionWithIndex;,
        Lcom/google/common/collect/Streams$TemporaryPair;,
        Lcom/google/common/collect/Streams$MapWithIndexSpliterator;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a([Ljava/util/stream/Stream;)V
    .locals 0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->lambda$concat$1([Ljava/util/stream/Stream;)V

    return-void
.end method

.method public static synthetic b(Ljava/util/Spliterator$OfDouble;)Ljava/util/Spliterator$OfDouble;
    .locals 0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->lambda$concat$6(Ljava/util/Spliterator$OfDouble;)Ljava/util/Spliterator$OfDouble;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic c(Ljava/util/Spliterator$OfInt;)Ljava/util/Spliterator$OfInt;
    .locals 0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->lambda$concat$2(Ljava/util/Spliterator$OfInt;)Ljava/util/Spliterator$OfInt;

    move-result-object p0

    return-object p0
.end method

.method private static closeAll([Ljava/util/stream/BaseStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/util/stream/BaseStream<",
            "**>;)V"
        }
    .end annotation

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    :try_start_0
    invoke-static {v3}, Lgf0;->t(Ljava/util/stream/BaseStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    if-nez v1, :cond_0

    move-object v1, v3

    goto :goto_1

    :cond_0
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    invoke-static {v1}, Lcom/google/common/collect/SneakyThrows;->sneakyThrow(Ljava/lang/Throwable;)Ljava/lang/Error;

    :cond_2
    return-void
.end method

.method public static varargs concat([Ljava/util/stream/DoubleStream;)Ljava/util/stream/DoubleStream;
    .locals 9

    new-instance v0, Lcom/google/common/collect/ImmutableList$Builder;

    array-length v1, p0

    invoke-direct {v0, v1}, Lcom/google/common/collect/ImmutableList$Builder;-><init>(I)V

    array-length v1, p0

    const/4 v2, 0x0

    const/16 v3, 0x150

    const-wide/16 v4, 0x0

    move-wide v5, v4

    move v4, v3

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v7, p0, v2

    invoke-static {v7}, Lff0;->A(Ljava/util/stream/DoubleStream;)Z

    move-result v8

    or-int/2addr v3, v8

    invoke-static {v7}, Lgf0;->k(Ljava/util/stream/DoubleStream;)Ljava/util/Spliterator$OfDouble;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    invoke-static {v7}, Lgf0;->c(Ljava/util/Spliterator$OfDouble;)I

    move-result v8

    and-int/2addr v4, v8

    invoke-static {v7}, Lze0;->c(Ljava/util/Spliterator$OfDouble;)J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Lcom/google/common/math/LongMath;->saturatedAdd(JJ)J

    move-result-wide v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableCollection;->spliterator()Ljava/util/Spliterator;

    move-result-object v0

    new-instance v1, Lvy;

    const/16 v2, 0x16

    invoke-direct {v1, v2}, Lvy;-><init>(I)V

    invoke-static {v0, v1, v4, v5, v6}, Lcom/google/common/collect/CollectSpliterators;->flatMapToDouble(Ljava/util/Spliterator;Ljava/util/function/Function;IJ)Ljava/util/Spliterator$OfDouble;

    move-result-object v0

    invoke-static {v0, v3}, Lze0;->r(Ljava/util/Spliterator$OfDouble;Z)Ljava/util/stream/DoubleStream;

    move-result-object v0

    new-instance v1, Lh2;

    const/16 v2, 0x19

    invoke-direct {v1, p0, v2}, Lh2;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lze0;->m(Ljava/util/stream/DoubleStream;Lh2;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lze0;->q(Ljava/lang/Object;)Ljava/util/stream/DoubleStream;

    move-result-object p0

    return-object p0
.end method

.method public static varargs concat([Ljava/util/stream/IntStream;)Ljava/util/stream/IntStream;
    .locals 9

    new-instance v0, Lcom/google/common/collect/ImmutableList$Builder;

    array-length v1, p0

    invoke-direct {v0, v1}, Lcom/google/common/collect/ImmutableList$Builder;-><init>(I)V

    array-length v1, p0

    const/4 v2, 0x0

    const/16 v3, 0x150

    const-wide/16 v4, 0x0

    move-wide v5, v4

    move v4, v3

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v7, p0, v2

    invoke-static {v7}, Lef0;->B(Ljava/util/stream/IntStream;)Z

    move-result v8

    or-int/2addr v3, v8

    invoke-static {v7}, Lef0;->k(Ljava/util/stream/IntStream;)Ljava/util/Spliterator$OfInt;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    invoke-static {v7}, Lef0;->b(Ljava/util/Spliterator$OfInt;)I

    move-result v8

    and-int/2addr v4, v8

    invoke-static {v7}, Lef0;->c(Ljava/util/Spliterator$OfInt;)J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Lcom/google/common/math/LongMath;->saturatedAdd(JJ)J

    move-result-wide v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableCollection;->spliterator()Ljava/util/Spliterator;

    move-result-object v0

    new-instance v1, Lvy;

    const/16 v2, 0x13

    invoke-direct {v1, v2}, Lvy;-><init>(I)V

    invoke-static {v0, v1, v4, v5, v6}, Lcom/google/common/collect/CollectSpliterators;->flatMapToInt(Ljava/util/Spliterator;Ljava/util/function/Function;IJ)Ljava/util/Spliterator$OfInt;

    move-result-object v0

    invoke-static {v0, v3}, Lef0;->t(Ljava/util/Spliterator$OfInt;Z)Ljava/util/stream/IntStream;

    move-result-object v0

    new-instance v1, Lh2;

    const/16 v2, 0x1c

    invoke-direct {v1, p0, v2}, Lh2;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lef0;->n(Ljava/util/stream/IntStream;Lh2;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lef0;->s(Ljava/lang/Object;)Ljava/util/stream/IntStream;

    move-result-object p0

    return-object p0
.end method

.method public static varargs concat([Ljava/util/stream/LongStream;)Ljava/util/stream/LongStream;
    .locals 9

    new-instance v0, Lcom/google/common/collect/ImmutableList$Builder;

    array-length v1, p0

    invoke-direct {v0, v1}, Lcom/google/common/collect/ImmutableList$Builder;-><init>(I)V

    array-length v1, p0

    const/4 v2, 0x0

    const/16 v3, 0x150

    const-wide/16 v4, 0x0

    move-wide v5, v4

    move v4, v3

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v7, p0, v2

    invoke-static {v7}, Lze0;->z(Ljava/util/stream/LongStream;)Z

    move-result v8

    or-int/2addr v3, v8

    invoke-static {v7}, Lze0;->k(Ljava/util/stream/LongStream;)Ljava/util/Spliterator$OfLong;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    invoke-static {v7}, Lze0;->a(Ljava/util/Spliterator$OfLong;)I

    move-result v8

    and-int/2addr v4, v8

    invoke-static {v7}, Lze0;->d(Ljava/util/Spliterator$OfLong;)J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Lcom/google/common/math/LongMath;->saturatedAdd(JJ)J

    move-result-wide v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableCollection;->spliterator()Ljava/util/Spliterator;

    move-result-object v0

    new-instance v1, Lvy;

    const/16 v2, 0x10

    invoke-direct {v1, v2}, Lvy;-><init>(I)V

    invoke-static {v0, v1, v4, v5, v6}, Lcom/google/common/collect/CollectSpliterators;->flatMapToLong(Ljava/util/Spliterator;Ljava/util/function/Function;IJ)Ljava/util/Spliterator$OfLong;

    move-result-object v0

    invoke-static {v0, v3}, Lze0;->t(Ljava/util/Spliterator$OfLong;Z)Ljava/util/stream/LongStream;

    move-result-object v0

    new-instance v1, Lh2;

    const/16 v2, 0x1a

    invoke-direct {v1, p0, v2}, Lh2;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lze0;->n(Ljava/util/stream/LongStream;Lh2;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lze0;->s(Ljava/lang/Object;)Ljava/util/stream/LongStream;

    move-result-object p0

    return-object p0
.end method

.method public static varargs concat([Ljava/util/stream/Stream;)Ljava/util/stream/Stream;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([",
            "Ljava/util/stream/Stream<",
            "+TT;>;)",
            "Ljava/util/stream/Stream<",
            "TT;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    new-instance v0, Lcom/google/common/collect/ImmutableList$Builder;

    array-length v1, p0

    invoke-direct {v0, v1}, Lcom/google/common/collect/ImmutableList$Builder;-><init>(I)V

    array-length v1, p0

    const/4 v2, 0x0

    const/16 v3, 0x150

    const-wide/16 v4, 0x0

    move-wide v5, v4

    move v4, v3

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v7, p0, v2

    invoke-static {v7}, Lze0;->A(Ljava/util/stream/Stream;)Z

    move-result v8

    or-int/2addr v3, v8

    invoke-static {v7}, Lze0;->l(Ljava/util/stream/Stream;)Ljava/util/Spliterator;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    invoke-static {v7}, Lyb;->a(Ljava/util/Spliterator;)I

    move-result v8

    and-int/2addr v4, v8

    invoke-static {v7}, Lze0;->e(Ljava/util/Spliterator;)J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Lcom/google/common/math/LongMath;->saturatedAdd(JJ)J

    move-result-wide v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableCollection;->spliterator()Ljava/util/Spliterator;

    move-result-object v0

    new-instance v1, Lvy;

    const/16 v2, 0x11

    invoke-direct {v1, v2}, Lvy;-><init>(I)V

    invoke-static {v0, v1, v4, v5, v6}, Lcom/google/common/collect/CollectSpliterators;->flatMap(Ljava/util/Spliterator;Ljava/util/function/Function;IJ)Ljava/util/Spliterator;

    move-result-object v0

    invoke-static {v0, v3}, Lef0;->w(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lh2;

    const/16 v2, 0x1b

    invoke-direct {v1, p0, v2}, Lh2;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lef0;->o(Ljava/util/stream/Stream;Lh2;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lyb;->s(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic d([Ljava/util/stream/DoubleStream;)V
    .locals 0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->lambda$concat$7([Ljava/util/stream/DoubleStream;)V

    return-void
.end method

.method public static synthetic e([Ljava/util/stream/IntStream;)V
    .locals 0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->lambda$concat$3([Ljava/util/stream/IntStream;)V

    return-void
.end method

.method public static synthetic f([Ljava/util/stream/LongStream;)V
    .locals 0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->lambda$concat$5([Ljava/util/stream/LongStream;)V

    return-void
.end method

.method public static findLast(Ljava/util/stream/Stream;)Ljava/util/Optional;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Stream<",
            "TT;>;)",
            "Ljava/util/Optional<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lcom/google/common/collect/Streams$1OptionalState;

    invoke-direct {v0}, Lcom/google/common/collect/Streams$1OptionalState;-><init>()V

    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    invoke-static {p0}, Lef0;->m(Ljava/util/stream/Stream;)Ljava/util/Spliterator;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_8

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeLast()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lec;->l(Ljava/lang/Object;)Ljava/util/Spliterator;

    move-result-object p0

    invoke-static {p0}, Lff0;->e(Ljava/util/Spliterator;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lff0;->z(Ljava/util/Spliterator;)Z

    move-result v2

    const/4 v3, 0x3

    if-eqz v2, :cond_5

    :cond_2
    invoke-static {p0}, Lef0;->l(Ljava/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-static {v1}, Lef0;->d(Ljava/util/Spliterator;)J

    move-result-wide v6

    cmp-long v2, v6, v4

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {p0}, Lef0;->d(Ljava/util/Spliterator;)J

    move-result-wide v6

    cmp-long v2, v6, v4

    if-nez v2, :cond_2

    move-object p0, v1

    :cond_4
    :goto_1
    new-instance v1, Lcom/google/common/collect/m;

    invoke-direct {v1, v0, v3}, Lcom/google/common/collect/m;-><init>(Ljava/lang/Object;I)V

    invoke-static {p0, v1}, Lff0;->D(Ljava/util/Spliterator;Lcom/google/common/collect/m;)V

    invoke-virtual {v0}, Lcom/google/common/collect/Streams$1OptionalState;->get()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lff0;->h(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    :cond_5
    invoke-static {p0}, Lef0;->l(Ljava/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-static {v2}, Lef0;->d(Ljava/util/Spliterator;)J

    move-result-wide v6

    cmp-long v4, v6, v4

    if-nez v4, :cond_6

    goto :goto_2

    :cond_6
    invoke-virtual {v1, v2}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    invoke-virtual {v1, p0}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    goto :goto_0

    :cond_7
    :goto_2
    new-instance v2, Lcom/google/common/collect/m;

    invoke-direct {v2, v0, v3}, Lcom/google/common/collect/m;-><init>(Ljava/lang/Object;I)V

    invoke-static {p0, v2}, Lff0;->u(Ljava/util/Spliterator;Lcom/google/common/collect/m;)V

    iget-boolean p0, v0, Lcom/google/common/collect/Streams$1OptionalState;->set:Z

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Lcom/google/common/collect/Streams$1OptionalState;->get()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lff0;->h(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    :cond_8
    invoke-static {}, Lff0;->g()Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method public static findLast(Ljava/util/stream/DoubleStream;)Ljava/util/OptionalDouble;
    .locals 2

    invoke-static {p0}, Lff0;->t(Ljava/util/stream/DoubleStream;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->findLast(Ljava/util/stream/Stream;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lvy;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Lvy;-><init>(I)V

    invoke-static {p0, v0}, Lff0;->i(Ljava/util/Optional;Lvy;)Ljava/util/Optional;

    move-result-object p0

    invoke-static {}, Lff0;->j()Ljava/util/OptionalDouble;

    move-result-object v0

    invoke-static {p0, v0}, Lff0;->f(Ljava/util/Optional;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lff0;->l(Ljava/lang/Object;)Ljava/util/OptionalDouble;

    move-result-object p0

    return-object p0
.end method

.method public static findLast(Ljava/util/stream/IntStream;)Ljava/util/OptionalInt;
    .locals 2

    invoke-static {p0}, Lze0;->w(Ljava/util/stream/IntStream;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->findLast(Ljava/util/stream/Stream;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lvy;

    const/16 v1, 0x15

    invoke-direct {v0, v1}, Lvy;-><init>(I)V

    invoke-static {p0, v0}, Lef0;->C(Ljava/util/Optional;Lvy;)Ljava/util/Optional;

    move-result-object p0

    invoke-static {}, Lef0;->g()Ljava/util/OptionalInt;

    move-result-object v0

    invoke-static {p0, v0}, Lff0;->f(Ljava/util/Optional;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lff0;->m(Ljava/lang/Object;)Ljava/util/OptionalInt;

    move-result-object p0

    return-object p0
.end method

.method public static findLast(Ljava/util/stream/LongStream;)Ljava/util/OptionalLong;
    .locals 2

    invoke-static {p0}, Lef0;->x(Ljava/util/stream/LongStream;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->findLast(Ljava/util/stream/Stream;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lvy;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Lvy;-><init>(I)V

    invoke-static {p0, v0}, Lef0;->f(Ljava/util/Optional;Lvy;)Ljava/util/Optional;

    move-result-object p0

    invoke-static {}, Lef0;->h()Ljava/util/OptionalLong;

    move-result-object v0

    invoke-static {p0, v0}, Lff0;->f(Ljava/util/Optional;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lef0;->j(Ljava/lang/Object;)Ljava/util/OptionalLong;

    move-result-object p0

    return-object p0
.end method

.method public static forEachPair(Ljava/util/stream/Stream;Ljava/util/stream/Stream;Ljava/util/function/BiConsumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            "B:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Stream<",
            "TA;>;",
            "Ljava/util/stream/Stream<",
            "TB;>;",
            "Ljava/util/function/BiConsumer<",
            "-TA;-TB;>;)V"
        }
    .end annotation

    invoke-static {p2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lze0;->A(Ljava/util/stream/Stream;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1}, Lze0;->A(Ljava/util/stream/Stream;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0}, Lef0;->e(Ljava/util/stream/Stream;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p1}, Lef0;->e(Ljava/util/stream/Stream;)Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p2, v0, v1}, Lef0;->y(Ljava/util/function/BiConsumer;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    :goto_1
    new-instance v0, Lcom/google/common/collect/w;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {p0, p1, v0}, Lcom/google/common/collect/Streams;->zip(Ljava/util/stream/Stream;Ljava/util/stream/Stream;Ljava/util/function/BiFunction;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/google/common/collect/m;

    const/4 v0, 0x2

    invoke-direct {p1, p2, v0}, Lcom/google/common/collect/m;-><init>(Ljava/lang/Object;I)V

    invoke-static {p0, p1}, Lef0;->z(Ljava/util/stream/Stream;Lcom/google/common/collect/m;)V

    return-void
.end method

.method public static synthetic g(Ljava/util/Spliterator$OfLong;)Ljava/util/Spliterator$OfLong;
    .locals 0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->lambda$concat$4(Ljava/util/Spliterator$OfLong;)Ljava/util/Spliterator$OfLong;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic h(Ljava/util/Spliterator;)Ljava/util/Spliterator;
    .locals 0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->lambda$concat$0(Ljava/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic i(Ljava/util/function/BiConsumer;Lcom/google/common/collect/Streams$TemporaryPair;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/google/common/collect/Streams;->lambda$forEachPair$0(Ljava/util/function/BiConsumer;Lcom/google/common/collect/Streams$TemporaryPair;)V

    return-void
.end method

.method private static synthetic lambda$concat$0(Ljava/util/Spliterator;)Ljava/util/Spliterator;
    .locals 0

    return-object p0
.end method

.method private static synthetic lambda$concat$1([Ljava/util/stream/Stream;)V
    .locals 0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->closeAll([Ljava/util/stream/BaseStream;)V

    return-void
.end method

.method private static synthetic lambda$concat$2(Ljava/util/Spliterator$OfInt;)Ljava/util/Spliterator$OfInt;
    .locals 0

    return-object p0
.end method

.method private static synthetic lambda$concat$3([Ljava/util/stream/IntStream;)V
    .locals 0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->closeAll([Ljava/util/stream/BaseStream;)V

    return-void
.end method

.method private static synthetic lambda$concat$4(Ljava/util/Spliterator$OfLong;)Ljava/util/Spliterator$OfLong;
    .locals 0

    return-object p0
.end method

.method private static synthetic lambda$concat$5([Ljava/util/stream/LongStream;)V
    .locals 0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->closeAll([Ljava/util/stream/BaseStream;)V

    return-void
.end method

.method private static synthetic lambda$concat$6(Ljava/util/Spliterator$OfDouble;)Ljava/util/Spliterator$OfDouble;
    .locals 0

    return-object p0
.end method

.method private static synthetic lambda$concat$7([Ljava/util/stream/DoubleStream;)V
    .locals 0

    invoke-static {p0}, Lcom/google/common/collect/Streams;->closeAll([Ljava/util/stream/BaseStream;)V

    return-void
.end method

.method private static synthetic lambda$forEachPair$0(Ljava/util/function/BiConsumer;Lcom/google/common/collect/Streams$TemporaryPair;)V
    .locals 1

    iget-object v0, p1, Lcom/google/common/collect/Streams$TemporaryPair;->a:Ljava/lang/Object;

    iget-object p1, p1, Lcom/google/common/collect/Streams$TemporaryPair;->b:Ljava/lang/Object;

    invoke-static {p0, v0, p1}, Lef0;->y(Ljava/util/function/BiConsumer;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static mapWithIndex(Ljava/util/stream/DoubleStream;Lcom/google/common/collect/Streams$DoubleFunctionWithIndex;)Ljava/util/stream/Stream;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/DoubleStream;",
            "Lcom/google/common/collect/Streams$DoubleFunctionWithIndex<",
            "TR;>;)",
            "Ljava/util/stream/Stream<",
            "TR;>;"
        }
    .end annotation

    invoke-static {p0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lff0;->A(Ljava/util/stream/DoubleStream;)Z

    move-result v0

    invoke-static {p0}, Lgf0;->k(Ljava/util/stream/DoubleStream;)Ljava/util/Spliterator$OfDouble;

    move-result-object v1

    invoke-static {v1}, Lff0;->x(Ljava/util/Spliterator$OfDouble;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v1}, Lff0;->n(Ljava/util/Spliterator$OfDouble;)Ljava/util/PrimitiveIterator$OfDouble;

    move-result-object v7

    new-instance v3, Lcom/google/common/collect/Streams$5;

    invoke-static {v1}, Lze0;->c(Ljava/util/Spliterator$OfDouble;)J

    move-result-wide v4

    invoke-static {v1}, Lff0;->b(Ljava/util/Spliterator$OfDouble;)I

    move-result v1

    and-int/lit8 v6, v1, 0x50

    move-object v8, p1

    invoke-direct/range {v3 .. v8}, Lcom/google/common/collect/Streams$5;-><init>(JILjava/util/PrimitiveIterator$OfDouble;Lcom/google/common/collect/Streams$DoubleFunctionWithIndex;)V

    invoke-static {v3, v0}, Lze0;->v(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Ljf0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Ljf0;-><init>(Ljava/util/stream/DoubleStream;I)V

    invoke-static {p1, v0}, Lff0;->C(Ljava/util/stream/Stream;Ljf0;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lyb;->s(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0

    :cond_0
    move-object v8, p1

    new-instance p1, Lcom/google/common/collect/Streams$4Splitr;

    const-wide/16 v2, 0x0

    invoke-direct {p1, v1, v2, v3, v8}, Lcom/google/common/collect/Streams$4Splitr;-><init>(Ljava/util/Spliterator$OfDouble;JLcom/google/common/collect/Streams$DoubleFunctionWithIndex;)V

    invoke-static {p1, v0}, Lze0;->v(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Ljf0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljf0;-><init>(Ljava/util/stream/DoubleStream;I)V

    invoke-static {p1, v0}, Lff0;->q(Ljava/util/stream/Stream;Ljf0;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lyb;->s(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static mapWithIndex(Ljava/util/stream/IntStream;Lcom/google/common/collect/Streams$IntFunctionWithIndex;)Ljava/util/stream/Stream;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/IntStream;",
            "Lcom/google/common/collect/Streams$IntFunctionWithIndex<",
            "TR;>;)",
            "Ljava/util/stream/Stream<",
            "TR;>;"
        }
    .end annotation

    invoke-static {p0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lef0;->B(Ljava/util/stream/IntStream;)Z

    move-result v0

    invoke-static {p0}, Lef0;->k(Ljava/util/stream/IntStream;)Ljava/util/Spliterator$OfInt;

    move-result-object v1

    invoke-static {v1}, Lff0;->y(Ljava/util/Spliterator$OfInt;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v1}, Lff0;->o(Ljava/util/Spliterator$OfInt;)Ljava/util/PrimitiveIterator$OfInt;

    move-result-object v7

    new-instance v3, Lcom/google/common/collect/Streams$3;

    invoke-static {v1}, Lef0;->c(Ljava/util/Spliterator$OfInt;)J

    move-result-wide v4

    invoke-static {v1}, Lff0;->c(Ljava/util/Spliterator$OfInt;)I

    move-result v1

    and-int/lit8 v6, v1, 0x50

    move-object v8, p1

    invoke-direct/range {v3 .. v8}, Lcom/google/common/collect/Streams$3;-><init>(JILjava/util/PrimitiveIterator$OfInt;Lcom/google/common/collect/Streams$IntFunctionWithIndex;)V

    invoke-static {v3, v0}, Lze0;->v(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lif0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lif0;-><init>(Ljava/util/stream/IntStream;I)V

    invoke-static {p1, v0}, Lff0;->B(Ljava/util/stream/Stream;Lif0;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lyb;->s(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0

    :cond_0
    move-object v8, p1

    new-instance p1, Lcom/google/common/collect/Streams$2Splitr;

    const-wide/16 v2, 0x0

    invoke-direct {p1, v1, v2, v3, v8}, Lcom/google/common/collect/Streams$2Splitr;-><init>(Ljava/util/Spliterator$OfInt;JLcom/google/common/collect/Streams$IntFunctionWithIndex;)V

    invoke-static {p1, v0}, Lze0;->v(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lif0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lif0;-><init>(Ljava/util/stream/IntStream;I)V

    invoke-static {p1, v0}, Lff0;->p(Ljava/util/stream/Stream;Lif0;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lyb;->s(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static mapWithIndex(Ljava/util/stream/LongStream;Lcom/google/common/collect/Streams$LongFunctionWithIndex;)Ljava/util/stream/Stream;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/LongStream;",
            "Lcom/google/common/collect/Streams$LongFunctionWithIndex<",
            "TR;>;)",
            "Ljava/util/stream/Stream<",
            "TR;>;"
        }
    .end annotation

    invoke-static {p0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lze0;->z(Ljava/util/stream/LongStream;)Z

    move-result v0

    invoke-static {p0}, Lze0;->k(Ljava/util/stream/LongStream;)Ljava/util/Spliterator$OfLong;

    move-result-object v1

    invoke-static {v1}, Lgf0;->A(Ljava/util/Spliterator$OfLong;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v1}, Lgf0;->j(Ljava/util/Spliterator$OfLong;)Ljava/util/PrimitiveIterator$OfLong;

    move-result-object v7

    new-instance v3, Lcom/google/common/collect/Streams$4;

    invoke-static {v1}, Lze0;->d(Ljava/util/Spliterator$OfLong;)J

    move-result-wide v4

    invoke-static {v1}, Lgf0;->d(Ljava/util/Spliterator$OfLong;)I

    move-result v1

    and-int/lit8 v6, v1, 0x50

    move-object v8, p1

    invoke-direct/range {v3 .. v8}, Lcom/google/common/collect/Streams$4;-><init>(JILjava/util/PrimitiveIterator$OfLong;Lcom/google/common/collect/Streams$LongFunctionWithIndex;)V

    invoke-static {v3, v0}, Lze0;->v(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lkf0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lkf0;-><init>(Ljava/util/stream/LongStream;I)V

    invoke-static {p1, v0}, Lgf0;->D(Ljava/util/stream/Stream;Lkf0;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lyb;->s(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0

    :cond_0
    move-object v8, p1

    new-instance p1, Lcom/google/common/collect/Streams$3Splitr;

    const-wide/16 v2, 0x0

    invoke-direct {p1, v1, v2, v3, v8}, Lcom/google/common/collect/Streams$3Splitr;-><init>(Ljava/util/Spliterator$OfLong;JLcom/google/common/collect/Streams$LongFunctionWithIndex;)V

    invoke-static {p1, v0}, Lze0;->v(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lkf0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lkf0;-><init>(Ljava/util/stream/LongStream;I)V

    invoke-static {p1, v0}, Lgf0;->m(Ljava/util/stream/Stream;Lkf0;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lyb;->s(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static mapWithIndex(Ljava/util/stream/Stream;Lcom/google/common/collect/Streams$FunctionWithIndex;)Ljava/util/stream/Stream;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Stream<",
            "TT;>;",
            "Lcom/google/common/collect/Streams$FunctionWithIndex<",
            "-TT;+TR;>;)",
            "Ljava/util/stream/Stream<",
            "TR;>;"
        }
    .end annotation

    invoke-static {p0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lze0;->A(Ljava/util/stream/Stream;)Z

    move-result v0

    invoke-static {p0}, Lze0;->l(Ljava/util/stream/Stream;)Ljava/util/Spliterator;

    move-result-object v1

    invoke-static {v1}, Lze0;->y(Ljava/util/Spliterator;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v1}, Lze0;->i(Ljava/util/Spliterator;)Ljava/util/Iterator;

    move-result-object v7

    new-instance v3, Lcom/google/common/collect/Streams$2;

    invoke-static {v1}, Lze0;->e(Ljava/util/Spliterator;)J

    move-result-wide v4

    invoke-static {v1}, Lze0;->b(Ljava/util/Spliterator;)I

    move-result v1

    and-int/lit8 v6, v1, 0x50

    move-object v8, p1

    invoke-direct/range {v3 .. v8}, Lcom/google/common/collect/Streams$2;-><init>(JILjava/util/Iterator;Lcom/google/common/collect/Streams$FunctionWithIndex;)V

    invoke-static {v3, v0}, Lze0;->v(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lhf0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lhf0;-><init>(Ljava/util/stream/Stream;I)V

    invoke-static {p1, v0}, Lze0;->D(Ljava/util/stream/Stream;Lhf0;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lyb;->s(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0

    :cond_0
    move-object v8, p1

    new-instance p1, Lcom/google/common/collect/Streams$1Splitr;

    const-wide/16 v2, 0x0

    invoke-direct {p1, v1, v2, v3, v8}, Lcom/google/common/collect/Streams$1Splitr;-><init>(Ljava/util/Spliterator;JLcom/google/common/collect/Streams$FunctionWithIndex;)V

    invoke-static {p1, v0}, Lze0;->v(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lhf0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lhf0;-><init>(Ljava/util/stream/Stream;I)V

    invoke-static {p1, v0}, Lze0;->o(Ljava/util/stream/Stream;Lhf0;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lyb;->s(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static stream(Ljava/util/OptionalDouble;)Ljava/util/stream/DoubleStream;
    .locals 2

    invoke-static {p0}, Lff0;->v(Ljava/util/OptionalDouble;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lff0;->a(Ljava/util/OptionalDouble;)D

    move-result-wide v0

    invoke-static {v0, v1}, Lff0;->s(D)Ljava/util/stream/DoubleStream;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lff0;->r()Ljava/util/stream/DoubleStream;

    move-result-object p0

    return-object p0
.end method

.method public static stream(Ljava/util/OptionalInt;)Ljava/util/stream/IntStream;
    .locals 1

    invoke-static {p0}, Lef0;->A(Ljava/util/OptionalInt;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lef0;->a(Ljava/util/OptionalInt;)I

    move-result p0

    invoke-static {p0}, Lef0;->r(I)Ljava/util/stream/IntStream;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lef0;->q()Ljava/util/stream/IntStream;

    move-result-object p0

    return-object p0
.end method

.method public static stream(Ljava/util/OptionalLong;)Ljava/util/stream/LongStream;
    .locals 2

    invoke-static {p0}, Lff0;->w(Ljava/util/OptionalLong;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lff0;->d(Ljava/util/OptionalLong;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lgf0;->r(J)Ljava/util/stream/LongStream;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lgf0;->q()Ljava/util/stream/LongStream;

    move-result-object p0

    return-object p0
.end method

.method public static stream(Lcom/google/common/base/Optional;)Ljava/util/stream/Stream;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/common/base/Optional<",
            "TT;>;)",
            "Ljava/util/stream/Stream<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/common/base/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/google/common/base/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lef0;->v(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lef0;->u()Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static stream(Ljava/lang/Iterable;)Ljava/util/stream/Stream;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;)",
            "Ljava/util/stream/Stream<",
            "TT;>;"
        }
    .end annotation

    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/util/Collection;

    invoke-static {p0}, Lgf0;->s(Ljava/util/Collection;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {p0}, Lmt;->p(Ljava/lang/Iterable;)Ljava/util/Spliterator;

    move-result-object p0

    invoke-static {p0}, Lmt;->u(Ljava/util/Spliterator;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static stream(Ljava/util/Collection;)Ljava/util/stream/Stream;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;)",
            "Ljava/util/stream/Stream<",
            "TT;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lze0;->u(Ljava/util/Collection;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static stream(Ljava/util/Iterator;)Ljava/util/stream/Stream;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "TT;>;)",
            "Ljava/util/stream/Stream<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p0}, Lgf0;->l(Ljava/util/Iterator;)Ljava/util/Spliterator;

    move-result-object p0

    invoke-static {p0}, Lmt;->u(Ljava/util/Spliterator;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static stream(Ljava/util/Optional;)Ljava/util/stream/Stream;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Optional<",
            "TT;>;)",
            "Ljava/util/stream/Stream<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p0}, Lgf0;->u(Ljava/util/Optional;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lgf0;->f(Ljava/util/Optional;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lef0;->v(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lef0;->u()Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static zip(Ljava/util/stream/Stream;Ljava/util/stream/Stream;Ljava/util/function/BiFunction;)Ljava/util/stream/Stream;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            "B:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Stream<",
            "TA;>;",
            "Ljava/util/stream/Stream<",
            "TB;>;",
            "Ljava/util/function/BiFunction<",
            "-TA;-TB;TR;>;)",
            "Ljava/util/stream/Stream<",
            "TR;>;"
        }
    .end annotation

    invoke-static {p0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lze0;->A(Ljava/util/stream/Stream;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1}, Lze0;->A(Ljava/util/stream/Stream;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    invoke-static {p0}, Lze0;->l(Ljava/util/stream/Stream;)Ljava/util/Spliterator;

    move-result-object v1

    invoke-static {p1}, Lef0;->m(Ljava/util/stream/Stream;)Ljava/util/Spliterator;

    move-result-object v2

    invoke-static {v1}, Lyb;->a(Ljava/util/Spliterator;)I

    move-result v3

    invoke-static {v2}, Lyb;->a(Ljava/util/Spliterator;)I

    move-result v4

    and-int/2addr v3, v4

    and-int/lit8 v7, v3, 0x50

    invoke-static {v1}, Lze0;->i(Ljava/util/Spliterator;)Ljava/util/Iterator;

    move-result-object v8

    invoke-static {v2}, Lze0;->i(Ljava/util/Spliterator;)Ljava/util/Iterator;

    move-result-object v9

    new-instance v4, Lcom/google/common/collect/Streams$1;

    invoke-static {v1}, Lze0;->e(Ljava/util/Spliterator;)J

    move-result-wide v5

    invoke-static {v2}, Lze0;->e(Ljava/util/Spliterator;)J

    move-result-wide v1

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    move-object v10, p2

    invoke-direct/range {v4 .. v10}, Lcom/google/common/collect/Streams$1;-><init>(JILjava/util/Iterator;Ljava/util/Iterator;Ljava/util/function/BiFunction;)V

    invoke-static {v4, v0}, Lze0;->v(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lhf0;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lhf0;-><init>(Ljava/util/stream/Stream;I)V

    invoke-static {p2, v0}, Lef0;->p(Ljava/util/stream/Stream;Lhf0;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lyb;->s(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p2, Lhf0;

    const/4 v0, 0x3

    invoke-direct {p2, p1, v0}, Lhf0;-><init>(Ljava/util/stream/Stream;I)V

    invoke-static {p0, p2}, Lef0;->D(Ljava/util/stream/Stream;Lhf0;)Ljava/util/stream/BaseStream;

    move-result-object p0

    invoke-static {p0}, Lyb;->s(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method
