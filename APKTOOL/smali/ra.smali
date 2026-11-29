.class public final Lra;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;

.field public final synthetic g:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcp0;Luo0;Landroid/animation/ValueAnimator;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lra;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lra;->d:Ljava/lang/Object;

    iput-object p2, p0, Lra;->f:Ljava/lang/Object;

    iput-object p3, p0, Lra;->g:Ljava/lang/Object;

    iput-object p4, p0, Lra;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lx1;Lsa;Lpz;Lfz;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lra;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lra;->i:Ljava/lang/Object;

    iput-object p2, p0, Lra;->d:Ljava/lang/Object;

    iput-object p3, p0, Lra;->f:Ljava/lang/Object;

    iput-object p4, p0, Lra;->g:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget v0, p0, Lra;->c:I

    iget-object v1, p0, Lra;->i:Ljava/lang/Object;

    iget-object v2, p0, Lra;->g:Ljava/lang/Object;

    iget-object v3, p0, Lra;->f:Ljava/lang/Object;

    iget-object p0, p0, Lra;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Landroid/view/View;

    check-cast v3, Lcp0;

    check-cast v2, Luo0;

    invoke-static {p0, v3, v2}, Lyo0;->i(Landroid/view/View;Lcp0;Luo0;)V

    check-cast v1, Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :pswitch_0
    check-cast v1, Lx1;

    iget-object v0, v1, Lx1;->d:Ljava/lang/Object;

    check-cast v0, Lta;

    check-cast v3, Lpz;

    check-cast p0, Lsa;

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lta;->Z:Z

    iget-object p0, p0, Lsa;->b:Lfz;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lfz;->close(Z)V

    iput-boolean v1, v0, Lta;->Z:Z

    :cond_0
    invoke-virtual {v3}, Lpz;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v3}, Lpz;->hasSubMenu()Z

    move-result p0

    if-eqz p0, :cond_1

    check-cast v2, Lfz;

    const/4 p0, 0x4

    invoke-virtual {v2, v3, p0}, Lfz;->performItemAction(Landroid/view/MenuItem;I)Z

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
