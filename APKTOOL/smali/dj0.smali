.class public final Ldj0;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MyBoy"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcp0;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Ldj0;->a:I

    iput-object p1, p0, Ldj0;->b:Ljava/lang/Object;

    iput-object p2, p0, Ldj0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method public constructor <init>(Lmj0;Lz7;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ldj0;->a:I

    iput-object p1, p0, Ldj0;->c:Ljava/lang/Object;

    iput-object p2, p0, Ldj0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    iget v0, p0, Ldj0;->a:I

    iget-object v1, p0, Ldj0;->c:Ljava/lang/Object;

    iget-object p0, p0, Ldj0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lcp0;

    const/high16 p1, 0x3f800000    # 1.0f

    iget-object v0, p0, Lcp0;->a:Lbp0;

    invoke-virtual {v0, p1}, Lbp0;->e(F)V

    check-cast v1, Landroid/view/View;

    invoke-static {p0, v1}, Lyo0;->f(Lcp0;Landroid/view/View;)V

    return-void

    :pswitch_0
    check-cast p0, Lz7;

    invoke-virtual {p0, p1}, Lkd0;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v1, Lmj0;

    iget-object p0, v1, Lmj0;->mCurrentAnimators:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    iget v0, p0, Ldj0;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    return-void

    :pswitch_0
    iget-object p0, p0, Ldj0;->c:Ljava/lang/Object;

    check-cast p0, Lmj0;

    iget-object p0, p0, Lmj0;->mCurrentAnimators:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
