.class public final Lud0;
.super Lp70;
.source "MyBoy"


# instance fields
.field public a:Z

.field public final synthetic b:Lvd0;


# direct methods
.method public constructor <init>(Lvd0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lud0;->b:Lvd0;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lud0;->a:Z

    return-void
.end method


# virtual methods
.method public final onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    if-nez p2, :cond_0

    iget-boolean p1, p0, Lud0;->a:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lud0;->a:Z

    iget-object p0, p0, Lud0;->b:Lvd0;

    invoke-virtual {p0}, Lvd0;->snapToTargetExistingView()V

    :cond_0
    return-void
.end method

.method public final onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 0

    if-nez p2, :cond_1

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lud0;->a:Z

    return-void
.end method
