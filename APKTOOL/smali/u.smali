.class public final synthetic Lu;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lcom/google/common/base/Supplier;


# instance fields
.field public final synthetic c:Lcom/google/common/graph/AbstractNetwork;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/google/common/graph/AbstractNetwork;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu;->c:Lcom/google/common/graph/AbstractNetwork;

    iput-object p2, p0, Lu;->d:Ljava/lang/Object;

    iput-object p3, p0, Lu;->f:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lu;->d:Ljava/lang/Object;

    iget-object v1, p0, Lu;->f:Ljava/lang/Object;

    iget-object p0, p0, Lu;->c:Lcom/google/common/graph/AbstractNetwork;

    invoke-static {p0, v0, v1}, Lcom/google/common/graph/AbstractNetwork;->f(Lcom/google/common/graph/AbstractNetwork;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
