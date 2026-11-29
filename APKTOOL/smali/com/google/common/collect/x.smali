.class public final synthetic Lcom/google/common/collect/x;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lcom/google/common/base/Function;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Lcom/google/common/collect/Synchronized$SynchronizedTable;


# direct methods
.method public synthetic constructor <init>(Lcom/google/common/collect/Synchronized$SynchronizedTable;I)V
    .locals 0

    iput p2, p0, Lcom/google/common/collect/x;->c:I

    iput-object p1, p0, Lcom/google/common/collect/x;->d:Lcom/google/common/collect/Synchronized$SynchronizedTable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lcom/google/common/collect/x;->c:I

    iget-object p0, p0, Lcom/google/common/collect/x;->d:Lcom/google/common/collect/Synchronized$SynchronizedTable;

    check-cast p1, Ljava/util/Map;

    packed-switch v0, :pswitch_data_0

    invoke-static {p0, p1}, Lcom/google/common/collect/Synchronized$SynchronizedTable;->b(Lcom/google/common/collect/Synchronized$SynchronizedTable;Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    :pswitch_0
    invoke-static {p0, p1}, Lcom/google/common/collect/Synchronized$SynchronizedTable;->a(Lcom/google/common/collect/Synchronized$SynchronizedTable;Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
