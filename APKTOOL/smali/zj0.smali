.class public final synthetic Lzj0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Iterable;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Iterable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Iterable;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, Lzj0;->c:I

    iput-object p3, p0, Lzj0;->d:Ljava/lang/Object;

    iput-object p1, p0, Lzj0;->f:Ljava/lang/Iterable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 2

    iget v0, p0, Lzj0;->c:I

    iget-object v1, p0, Lzj0;->f:Ljava/lang/Iterable;

    iget-object p0, p0, Lzj0;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lcom/google/common/base/Converter;

    invoke-static {p0, v1}, Lcom/google/common/base/Converter;->a(Lcom/google/common/base/Converter;Ljava/lang/Iterable;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast p0, Lcom/google/common/graph/Traverser;

    check-cast v1, Lcom/google/common/collect/ImmutableSet;

    invoke-static {p0, v1}, Lcom/google/common/graph/Traverser;->c(Lcom/google/common/graph/Traverser;Lcom/google/common/collect/ImmutableSet;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p0, Lcom/google/common/graph/Traverser;

    check-cast v1, Lcom/google/common/collect/ImmutableSet;

    invoke-static {p0, v1}, Lcom/google/common/graph/Traverser;->b(Lcom/google/common/graph/Traverser;Lcom/google/common/collect/ImmutableSet;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :pswitch_2
    check-cast p0, Lcom/google/common/graph/Traverser;

    check-cast v1, Lcom/google/common/collect/ImmutableSet;

    invoke-static {p0, v1}, Lcom/google/common/graph/Traverser;->a(Lcom/google/common/graph/Traverser;Lcom/google/common/collect/ImmutableSet;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
