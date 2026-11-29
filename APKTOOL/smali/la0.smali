.class public final Lla0;
.super Lrf;
.source "MyBoy"

# interfaces
.implements Leo;


# instance fields
.field public final g:Leo;

.field public final i:Ldg;

.field public final j:I

.field public o:Ldg;

.field public p:Lqf;


# direct methods
.method public constructor <init>(Leo;Ldg;)V
    .locals 2

    sget-object v0, Lwc;->f:Lwc;

    sget-object v1, Lol;->c:Lol;

    invoke-direct {p0, v0, v1}, Lrf;-><init>(Lqf;Ldg;)V

    iput-object p1, p0, Lla0;->g:Leo;

    iput-object p2, p0, Lla0;->i:Ldg;

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v0, Lpc;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lpc;-><init>(I)V

    invoke-interface {p2, p1, v0}, Ldg;->f(Ljava/lang/Object;Lwr;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iput p1, p0, Lla0;->j:I

    return-void
.end method


# virtual methods
.method public final c()Log;
    .locals 1

    iget-object p0, p0, Lla0;->p:Lqf;

    instance-of v0, p0, Log;

    if-eqz v0, :cond_0

    check-cast p0, Log;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final d()Ldg;
    .locals 0

    iget-object p0, p0, Lla0;->o:Ldg;

    if-nez p0, :cond_0

    sget-object p0, Lol;->c:Lol;

    :cond_0
    return-object p0
.end method

.method public final k(Ljava/lang/Object;Lqf;)Ljava/lang/Object;
    .locals 1

    :try_start_0
    invoke-virtual {p0, p2, p1}, Lla0;->q(Lqf;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object p1, Lng;->c:Lng;

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lzk0;->a:Lzk0;

    return-object p0

    :catchall_0
    move-exception p1

    new-instance v0, Llj;

    invoke-interface {p2}, Lqf;->d()Ldg;

    move-result-object p2

    invoke-direct {v0, p2, p1}, Llj;-><init>(Ldg;Ljava/lang/Throwable;)V

    iput-object v0, p0, Lla0;->o:Ldg;

    throw p1
.end method

.method public final n()Ljava/lang/StackTraceElement;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {p1}, Ly80;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Llj;

    invoke-virtual {p0}, Lla0;->d()Ldg;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Llj;-><init>(Ldg;Ljava/lang/Throwable;)V

    iput-object v1, p0, Lla0;->o:Ldg;

    :cond_0
    iget-object p0, p0, Lla0;->p:Lqf;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1}, Lqf;->e(Ljava/lang/Object;)V

    :cond_1
    sget-object p0, Lng;->c:Lng;

    return-object p0
.end method

.method public final q(Lqf;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-interface {p1}, Lqf;->d()Ldg;

    move-result-object v0

    sget-object v1, Lk3;->j:Lk3;

    invoke-interface {v0, v1}, Ldg;->k(Lcg;)Lbg;

    move-result-object v1

    check-cast v1, Luu;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Luu;->E()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Luu;->u()Ljava/util/concurrent/CancellationException;

    move-result-object p0

    throw p0

    :cond_1
    :goto_0
    iget-object v1, p0, Lla0;->o:Ldg;

    const/4 v2, 0x0

    if-eq v1, v0, :cond_13

    instance-of v3, v1, Llj;

    const/4 v4, 0x0

    if-eqz v3, :cond_11

    check-cast v1, Llj;

    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\n            Flow exception transparency is violated:\n                Previous \'emit\' call has thrown exception "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v1, Llj;->d:Ljava/lang/Throwable;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", but then emission attempt of value \'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "\' has been detected.\n                Emissions from \'catch\' blocks are prohibited in order to avoid unspecified behaviour, \'Flow.catch\' operator can be used instead.\n                For a more detailed explanation, please refer to Flow documentation.\n            "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Llf0;->l0(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object p2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Llf0;->j0(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    new-instance v1, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lhc;->c0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v5, v4

    :goto_2
    if-ge v5, v3, :cond_7

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    move v8, v4

    :goto_3
    const/4 v9, -0x1

    if-ge v8, v7, :cond_5

    invoke-virtual {v6, v8}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Llq0;->A(C)Z

    move-result v10

    if-nez v10, :cond_4

    goto :goto_4

    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_5
    move v8, v9

    :goto_4
    if-ne v8, v9, :cond_6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    :cond_6
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_8

    move-object v1, v2

    goto :goto_6

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Comparable;

    :cond_9
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Comparable;

    invoke-interface {v1, v3}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v5

    if-lez v5, :cond_9

    move-object v1, v3

    goto :goto_5

    :cond_a
    :goto_6
    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_7

    :cond_b
    move v0, v4

    :goto_7
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-interface {p2}, Ljava/util/List;->size()I

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_8
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v6, v4, 0x1

    if-ltz v4, :cond_f

    check-cast v5, Ljava/lang/String;

    if-eqz v4, :cond_c

    if-ne v4, v1, :cond_d

    :cond_c
    invoke-static {v5}, Llf0;->j0(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_d

    move-object v4, v2

    goto :goto_9

    :cond_d
    invoke-static {v0, v5}, Llf0;->f0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_9
    if-eqz v4, :cond_e

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_e
    move v4, v6

    goto :goto_8

    :cond_f
    new-instance p0, Ljava/lang/ArithmeticException;

    const-string p1, "Index overflow has happened."

    invoke-direct {p0, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_10
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p1, "\n"

    invoke-static {v3, p2, p1}, Lfc;->i0(Ljava/util/List;Ljava/lang/StringBuilder;Ljava/lang/String;)Ljava/lang/Appendable;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_11
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v3, Loa0;

    invoke-direct {v3, p0}, Loa0;-><init>(Lla0;)V

    invoke-interface {v0, v1, v3}, Ldg;->f(Ljava/lang/Object;Lwr;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget v3, p0, Lla0;->j:I

    if-ne v1, v3, :cond_12

    iput-object v0, p0, Lla0;->o:Ldg;

    goto :goto_a

    :cond_12
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Flow invariant is violated:\n\t\tFlow was collected in "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lla0;->i:Ldg;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ",\n\t\tbut emission happened in "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ".\n\t\tPlease refer to \'flow\' documentation or use \'flowOn\' instead"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13
    :goto_a
    iput-object p1, p0, Lla0;->p:Lqf;

    sget-object p1, Lna0;->a:Lxr;

    iget-object v0, p0, Lla0;->g:Leo;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1, v0, p2, p0}, Lxr;->f(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lng;->c:Lng;

    invoke-static {p1, p2}, Lhu;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_14

    iput-object v2, p0, Lla0;->p:Lqf;

    :cond_14
    return-object p1
.end method
