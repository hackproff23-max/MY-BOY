.class public final Lmh;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MyBoy"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lnh;

.field public final synthetic c:Landroid/view/ViewPropertyAnimator;

.field public final synthetic d:Landroid/view/View;

.field public final synthetic e:Lph;


# direct methods
.method public synthetic constructor <init>(Lph;Lnh;Landroid/view/ViewPropertyAnimator;Landroid/view/View;I)V
    .locals 0

    iput p5, p0, Lmh;->a:I

    iput-object p1, p0, Lmh;->e:Lph;

    iput-object p2, p0, Lmh;->b:Lnh;

    iput-object p3, p0, Lmh;->c:Landroid/view/ViewPropertyAnimator;

    iput-object p4, p0, Lmh;->d:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 6

    iget p1, p0, Lmh;->a:I

    iget-object v0, p0, Lmh;->b:Lnh;

    iget-object v1, p0, Lmh;->e:Lph;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    iget-object v4, p0, Lmh;->d:Landroid/view/View;

    const/4 v5, 0x0

    iget-object p0, p0, Lmh;->c:Landroid/view/ViewPropertyAnimator;

    packed-switch p1, :pswitch_data_0

    invoke-virtual {p0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v4, v3}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v4, v2}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v4, v2}, Landroid/view/View;->setTranslationY(F)V

    iget-object p0, v0, Lnh;->b:Landroidx/recyclerview/widget/n;

    invoke-virtual {v1, p0}, Landroidx/recyclerview/widget/g;->c(Landroidx/recyclerview/widget/n;)V

    iget-object p0, v1, Lph;->r:Ljava/util/ArrayList;

    iget-object p1, v0, Lnh;->b:Landroidx/recyclerview/widget/n;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Lph;->i()V

    return-void

    :pswitch_0
    invoke-virtual {p0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v4, v3}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v4, v2}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v4, v2}, Landroid/view/View;->setTranslationY(F)V

    iget-object p0, v0, Lnh;->a:Landroidx/recyclerview/widget/n;

    invoke-virtual {v1, p0}, Landroidx/recyclerview/widget/g;->c(Landroidx/recyclerview/widget/n;)V

    iget-object p0, v1, Lph;->r:Ljava/util/ArrayList;

    iget-object p1, v0, Lnh;->a:Landroidx/recyclerview/widget/n;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Lph;->i()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    iget p1, p0, Lmh;->a:I

    packed-switch p1, :pswitch_data_0

    iget-object p0, p0, Lmh;->e:Lph;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :pswitch_0
    iget-object p0, p0, Lmh;->e:Lph;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
