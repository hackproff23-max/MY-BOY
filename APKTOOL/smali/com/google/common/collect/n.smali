.class public final synthetic Lcom/google/common/collect/n;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lcom/google/common/collect/CollectSpliterators$FlatMapSpliterator$Factory;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/google/common/collect/n;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final newFlatMapSpliterator(Ljava/util/Spliterator;Ljava/util/Spliterator;Ljava/util/function/Function;IJ)Ljava/util/Spliterator;
    .locals 7

    iget p0, p0, Lcom/google/common/collect/n;->a:I

    packed-switch p0, :pswitch_data_0

    new-instance v0, Lcom/google/common/collect/CollectSpliterators$FlatMapSpliteratorOfLong;

    move-object v1, p1

    check-cast v1, Ljava/util/Spliterator$OfLong;

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-wide v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/google/common/collect/CollectSpliterators$FlatMapSpliteratorOfLong;-><init>(Ljava/util/Spliterator$OfLong;Ljava/util/Spliterator;Ljava/util/function/Function;IJ)V

    return-object v0

    :pswitch_0
    new-instance p0, Lcom/google/common/collect/CollectSpliterators$FlatMapSpliteratorOfInt;

    check-cast p1, Ljava/util/Spliterator$OfInt;

    invoke-direct/range {p0 .. p6}, Lcom/google/common/collect/CollectSpliterators$FlatMapSpliteratorOfInt;-><init>(Ljava/util/Spliterator$OfInt;Ljava/util/Spliterator;Ljava/util/function/Function;IJ)V

    return-object p0

    :pswitch_1
    new-instance p0, Lcom/google/common/collect/CollectSpliterators$FlatMapSpliteratorOfDouble;

    check-cast p1, Ljava/util/Spliterator$OfDouble;

    invoke-direct/range {p0 .. p6}, Lcom/google/common/collect/CollectSpliterators$FlatMapSpliteratorOfDouble;-><init>(Ljava/util/Spliterator$OfDouble;Ljava/util/Spliterator;Ljava/util/function/Function;IJ)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
