.class public final Ljo;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Leo;


# instance fields
.field public final synthetic c:Llo;


# direct methods
.method public constructor <init>(Llo;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljo;->c:Llo;

    return-void
.end method


# virtual methods
.method public final k(Ljava/lang/Object;Lqf;)Ljava/lang/Object;
    .locals 4

    check-cast p1, Lat;

    iget-object p0, p0, Ljo;->c:Llo;

    iget-object p0, p0, Llo;->d:Lx1;

    sget-object p2, Lzk0;->a:Lzk0;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Ltd0;

    iput-object p1, p0, Ltd0;->U:Lat;

    new-instance p1, Lab;

    invoke-direct {p1}, Lmj0;-><init>()V

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Lmj0;->setDuration(J)Lmj0;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e4ccccd    # 0.2f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {p1, v0}, Lmj0;->setInterpolator(Landroid/animation/TimeInterpolator;)Lmj0;

    invoke-static {p0, p1}, Lqj0;->a(Landroid/view/ViewGroup;Lmj0;)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    move-object p0, p2

    :goto_0
    sget-object p1, Lng;->c:Lng;

    if-ne p0, p1, :cond_1

    return-object p0

    :cond_1
    return-object p2
.end method
