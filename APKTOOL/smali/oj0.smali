.class public final Loj0;
.super Lnj0;
.source "MyBoy"


# instance fields
.field public final synthetic a:Lz7;

.field public final synthetic b:Lpj0;


# direct methods
.method public constructor <init>(Lpj0;Lz7;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loj0;->b:Lpj0;

    iput-object p2, p0, Loj0;->a:Lz7;

    return-void
.end method


# virtual methods
.method public final onTransitionEnd(Lmj0;)V
    .locals 2

    iget-object v0, p0, Loj0;->b:Lpj0;

    iget-object v0, v0, Lpj0;->d:Landroid/view/ViewGroup;

    iget-object v1, p0, Loj0;->a:Lz7;

    invoke-virtual {v1, v0}, Lkd0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p1, p0}, Lmj0;->removeListener(Lkj0;)Lmj0;

    return-void
.end method
