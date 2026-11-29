.class public final Lcn;
.super Leo0;
.source "MyBoy"


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Leo0;-><init>()V

    invoke-virtual {p0, p1}, Leo0;->setMode(I)V

    return-void
.end method

.method public static i(Lxj0;F)F
    .locals 1

    if-eqz p0, :cond_0

    iget-object p0, p0, Lxj0;->a:Ljava/util/HashMap;

    const-string v0, "android:fade:transitionAlpha"

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0

    :cond_0
    return p1
.end method


# virtual methods
.method public final captureStartValues(Lxj0;)V
    .locals 1

    invoke-super {p0, p1}, Leo0;->captureStartValues(Lxj0;)V

    iget-object p0, p1, Lxj0;->b:Landroid/view/View;

    const v0, 0x7f090242

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    if-nez p0, :cond_1

    iget-object p0, p1, Lxj0;->b:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    iget-object p0, p1, Lxj0;->b:Landroid/view/View;

    sget-object v0, Lon0;->a:Lun0;

    invoke-virtual {v0, p0}, Lmk0;->H(Landroid/view/View;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    :cond_1
    :goto_0
    iget-object p1, p1, Lxj0;->a:Ljava/util/HashMap;

    const-string v0, "android:fade:transitionAlpha"

    invoke-virtual {p1, v0, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final h(Landroid/view/View;FF)Landroid/animation/ObjectAnimator;
    .locals 2

    cmpl-float v0, p2, p3

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    sget-object v0, Lon0;->a:Lun0;

    invoke-virtual {v0, p1, p2}, Lmk0;->T(Landroid/view/View;F)V

    sget-object p2, Lon0;->b:Lwa;

    const/4 v0, 0x1

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p3, v0, v1

    invoke-static {p1, p2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p2

    new-instance p3, Lbn;

    invoke-direct {p3, p1}, Lbn;-><init>(Landroid/view/View;)V

    invoke-virtual {p2, p3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p0}, Lmj0;->getRootTransition()Lmj0;

    move-result-object p0

    invoke-virtual {p0, p3}, Lmj0;->addListener(Lkj0;)Lmj0;

    return-object p2
.end method

.method public final isSeekingSupported()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final onAppear(Landroid/view/ViewGroup;Landroid/view/View;Lxj0;Lxj0;)Landroid/animation/Animator;
    .locals 0

    sget-object p1, Lon0;->a:Lun0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    invoke-static {p3, p1}, Lcn;->i(Lxj0;F)F

    move-result p1

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-virtual {p0, p2, p1, p3}, Lcn;->h(Landroid/view/View;FF)Landroid/animation/ObjectAnimator;

    move-result-object p0

    return-object p0
.end method

.method public final onDisappear(Landroid/view/ViewGroup;Landroid/view/View;Lxj0;Lxj0;)Landroid/animation/Animator;
    .locals 2

    sget-object p1, Lon0;->a:Lun0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p3, v0}, Lcn;->i(Lxj0;F)F

    move-result p3

    const/4 v1, 0x0

    invoke-virtual {p0, p2, p3, v1}, Lcn;->h(Landroid/view/View;FF)Landroid/animation/ObjectAnimator;

    move-result-object p0

    if-nez p0, :cond_0

    invoke-static {p4, v0}, Lcn;->i(Lxj0;F)F

    move-result p3

    invoke-virtual {p1, p2, p3}, Lmk0;->T(Landroid/view/View;F)V

    :cond_0
    return-object p0
.end method
