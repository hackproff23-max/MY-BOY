.class public final Lf6;
.super Lep;
.source "MyBoy"


# instance fields
.field public final synthetic I:Lm6;

.field public final synthetic J:Lp6;


# direct methods
.method public constructor <init>(Lp6;Lp6;Lm6;)V
    .locals 0

    iput-object p1, p0, Lf6;->J:Lp6;

    iput-object p3, p0, Lf6;->I:Lm6;

    invoke-direct {p0, p2}, Lep;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final b()Lwc0;
    .locals 0

    iget-object p0, p0, Lf6;->I:Lm6;

    return-object p0
.end method

.method public final c()Z
    .locals 2

    iget-object p0, p0, Lf6;->J:Lp6;

    invoke-virtual {p0}, Lp6;->getInternalPopup()Lo6;

    move-result-object v0

    invoke-interface {v0}, Lo6;->a()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lp6;->j:Lo6;

    invoke-virtual {p0}, Landroid/view/View;->getTextDirection()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getTextAlignment()I

    move-result p0

    invoke-interface {v0, v1, p0}, Lo6;->k(II)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
