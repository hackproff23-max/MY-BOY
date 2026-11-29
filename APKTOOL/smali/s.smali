.class public final synthetic Ls;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lcom/google/common/base/Supplier;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/google/common/graph/AbstractNetwork;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, Ls;->c:I

    iput-object p1, p0, Ls;->d:Ljava/lang/Object;

    iput-object p2, p0, Ls;->f:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Ls;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls;->f:Ljava/lang/Object;

    iput-object p2, p0, Ls;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Ls;->c:I

    iget-object v1, p0, Ls;->d:Ljava/lang/Object;

    iget-object p0, p0, Ls;->f:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    invoke-static {p0, v1}, Lcom/google/common/graph/AbstractNetwork;->d(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast v1, Lcom/google/common/graph/AbstractNetwork;

    invoke-static {v1, p0}, Lcom/google/common/graph/AbstractNetwork;->c(Lcom/google/common/graph/AbstractNetwork;Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast v1, Lcom/google/common/graph/AbstractNetwork;

    invoke-static {v1, p0}, Lcom/google/common/graph/AbstractNetwork;->b(Lcom/google/common/graph/AbstractNetwork;Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
