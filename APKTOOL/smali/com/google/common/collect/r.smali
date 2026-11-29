.class public final synthetic Lcom/google/common/collect/r;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lcom/google/common/base/Function;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic f:Lcom/google/common/collect/Multimaps$TransformedEntriesMultimap;


# direct methods
.method public synthetic constructor <init>(Lcom/google/common/collect/Multimaps$TransformedEntriesMultimap;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, Lcom/google/common/collect/r;->c:I

    iput-object p1, p0, Lcom/google/common/collect/r;->f:Lcom/google/common/collect/Multimaps$TransformedEntriesMultimap;

    iput-object p2, p0, Lcom/google/common/collect/r;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lcom/google/common/collect/r;->c:I

    iget-object v1, p0, Lcom/google/common/collect/r;->d:Ljava/lang/Object;

    iget-object p0, p0, Lcom/google/common/collect/r;->f:Lcom/google/common/collect/Multimaps$TransformedEntriesMultimap;

    packed-switch v0, :pswitch_data_0

    invoke-static {p0, v1, p1}, Lcom/google/common/collect/Multimaps$TransformedEntriesMultimap;->a(Lcom/google/common/collect/Multimaps$TransformedEntriesMultimap;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast p0, Lcom/google/common/collect/Multimaps$TransformedEntriesListMultimap;

    invoke-static {p0, v1, p1}, Lcom/google/common/collect/Multimaps$TransformedEntriesListMultimap;->c(Lcom/google/common/collect/Multimaps$TransformedEntriesListMultimap;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
