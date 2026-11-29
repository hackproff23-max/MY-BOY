.class public final synthetic Lcf0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/util/function/ObjDoubleConsumer;


# virtual methods
.method public final accept(Ljava/lang/Object;D)V
    .locals 0

    check-cast p1, Lcom/google/common/math/StatsAccumulator;

    invoke-virtual {p1, p2, p3}, Lcom/google/common/math/StatsAccumulator;->add(D)V

    return-void
.end method
