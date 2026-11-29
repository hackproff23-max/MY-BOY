.class public final synthetic Lcom/google/common/util/concurrent/f;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:I

.field public final synthetic f:Ljava/lang/Object;

.field public final synthetic g:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/google/common/util/concurrent/AggregateFuture;ILcom/google/common/util/concurrent/ListenableFuture;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/common/util/concurrent/f;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/common/util/concurrent/f;->f:Ljava/lang/Object;

    iput p2, p0, Lcom/google/common/util/concurrent/f;->d:I

    iput-object p3, p0, Lcom/google/common/util/concurrent/f;->g:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/google/common/util/concurrent/Futures$InCompletionOrderState;Lcom/google/common/collect/ImmutableList;I)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcom/google/common/util/concurrent/f;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/common/util/concurrent/f;->f:Ljava/lang/Object;

    iput-object p2, p0, Lcom/google/common/util/concurrent/f;->g:Ljava/lang/Object;

    iput p3, p0, Lcom/google/common/util/concurrent/f;->d:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget v0, p0, Lcom/google/common/util/concurrent/f;->c:I

    iget v1, p0, Lcom/google/common/util/concurrent/f;->d:I

    iget-object v2, p0, Lcom/google/common/util/concurrent/f;->g:Ljava/lang/Object;

    iget-object p0, p0, Lcom/google/common/util/concurrent/f;->f:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lcom/google/common/util/concurrent/Futures$InCompletionOrderState;

    check-cast v2, Lcom/google/common/collect/ImmutableList;

    invoke-static {p0, v2, v1}, Lcom/google/common/util/concurrent/Futures;->a(Lcom/google/common/util/concurrent/Futures$InCompletionOrderState;Lcom/google/common/collect/ImmutableList;I)V

    return-void

    :pswitch_0
    check-cast p0, Lcom/google/common/util/concurrent/AggregateFuture;

    check-cast v2, Lcom/google/common/util/concurrent/ListenableFuture;

    invoke-static {p0, v1, v2}, Lcom/google/common/util/concurrent/AggregateFuture;->b(Lcom/google/common/util/concurrent/AggregateFuture;ILcom/google/common/util/concurrent/ListenableFuture;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
