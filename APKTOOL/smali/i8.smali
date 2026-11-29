.class public final Li8;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Li8;->c:I

    iput-object p1, p0, Li8;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    move-object/from16 v0, p0

    iget v1, v0, Li8;->c:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_0

    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Ltm0;

    invoke-virtual {v0, v3}, Ltm0;->q(I)V

    return-void

    :pswitch_0
    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroidx/appcompat/widget/Toolbar;->showOverflowMenu()Z

    return-void

    :pswitch_1
    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->d()Z

    return-void

    :pswitch_2
    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/SearchView$SearchAutoComplete;

    iget-boolean v1, v0, Landroidx/appcompat/widget/SearchView$SearchAutoComplete;->d:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v1, v0, v3}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    iput-boolean v3, v0, Landroidx/appcompat/widget/SearchView$SearchAutoComplete;->d:Z

    :cond_0
    return-void

    :pswitch_3
    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Lo50;

    invoke-virtual {v0}, Lo50;->d()V

    return-void

    :pswitch_4
    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Ll50;

    iget-object v0, v0, Ll50;->f:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v0}, Landroid/view/ViewGroup;->focusableViewAvailable(Landroid/view/View;)V

    return-void

    :pswitch_5
    iget-object v1, v0, Li8;->d:Ljava/lang/Object;

    check-cast v1, Lex;

    iget-object v1, v1, Lex;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, v0, Li8;->d:Ljava/lang/Object;

    check-cast v2, Lex;

    iget-object v2, v2, Lex;->f:Ljava/lang/Object;

    iget-object v3, v0, Li8;->d:Ljava/lang/Object;

    check-cast v3, Lex;

    sget-object v4, Lex;->k:Ljava/lang/Object;

    iput-object v4, v3, Lex;->f:Ljava/lang/Object;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Lex;

    invoke-virtual {v0, v2}, Lex;->h(Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :pswitch_6
    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Landroidx/fragment/app/y;

    invoke-virtual {v0, v2}, Landroidx/fragment/app/y;->z(Z)Z

    return-void

    :pswitch_7
    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Landroidx/fragment/app/h;

    iget-object v1, v0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Landroidx/fragment/app/h;->e()V

    :cond_1
    return-void

    :pswitch_8
    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Lmn;

    iget-object v1, v0, Lmn;->z:Landroid/animation/ValueAnimator;

    iget v4, v0, Lmn;->A:I

    const/4 v5, 0x2

    if-eq v4, v2, :cond_2

    if-eq v4, v5, :cond_3

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_3
    const/4 v4, 0x3

    iput v4, v0, Lmn;->A:I

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    new-array v4, v5, [F

    aput v0, v4, v3

    const/4 v0, 0x0

    aput v0, v4, v2

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    :goto_0
    return-void

    :pswitch_9
    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Lok;

    invoke-virtual {v0}, Lok;->l()V

    return-void

    :pswitch_a
    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Lbk;

    const/4 v1, 0x0

    iput-object v1, v0, Lbk;->K:Li8;

    invoke-virtual {v0}, Lbk;->drawableStateChanged()V

    return-void

    :pswitch_b
    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Lu3;

    invoke-virtual {v0, v2}, Lu3;->a(Z)V

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void

    :pswitch_c
    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Landroidx/fragment/app/i;

    invoke-static {v0}, Landroidx/fragment/app/i;->access$100(Landroidx/fragment/app/i;)Landroid/content/DialogInterface$OnDismissListener;

    move-result-object v1

    invoke-static {v0}, Landroidx/fragment/app/i;->access$000(Landroidx/fragment/app/i;)Landroid/app/Dialog;

    move-result-object v0

    invoke-interface {v1, v0}, Landroid/content/DialogInterface$OnDismissListener;->onDismiss(Landroid/content/DialogInterface;)V

    return-void

    :pswitch_d
    :try_start_2
    iget-object v0, v0, Li8;->d:Ljava/lang/Object;

    check-cast v0, Lld;

    invoke-static {v0}, Lld;->access$001(Lld;)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    goto :goto_2

    :goto_1
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Attempt to invoke virtual method \'android.os.Handler android.app.FragmentHostCallback.getHandler()\' on a null object reference"

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_3

    :cond_4
    throw v0

    :goto_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Can not perform this action after onSaveInstanceState"

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    :goto_3
    return-void

    :cond_5
    throw v0

    :pswitch_e
    iget-object v1, v0, Li8;->d:Ljava/lang/Object;

    check-cast v1, Lax;

    iget-object v2, v1, Lax;->f:Lbk;

    iget-object v4, v1, Lax;->c:Lh8;

    iget-boolean v5, v1, Lax;->M:Z

    if-nez v5, :cond_6

    goto/16 :goto_5

    :cond_6
    iget-boolean v5, v1, Lax;->K:Z

    if-eqz v5, :cond_7

    iput-boolean v3, v1, Lax;->K:Z

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v5

    iput-wide v5, v4, Lh8;->e:J

    const-wide/16 v7, -0x1

    iput-wide v7, v4, Lh8;->g:J

    iput-wide v5, v4, Lh8;->f:J

    const/high16 v5, 0x3f000000    # 0.5f

    iput v5, v4, Lh8;->h:F

    :cond_7
    iget-wide v5, v4, Lh8;->g:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-lez v5, :cond_8

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v5

    iget-wide v9, v4, Lh8;->g:J

    iget v11, v4, Lh8;->i:I

    int-to-long v11, v11

    add-long/2addr v9, v11

    cmp-long v5, v5, v9

    if-lez v5, :cond_8

    goto :goto_4

    :cond_8
    invoke-virtual {v1}, Lax;->e()Z

    move-result v5

    if-nez v5, :cond_9

    :goto_4
    iput-boolean v3, v1, Lax;->M:Z

    goto :goto_5

    :cond_9
    iget-boolean v5, v1, Lax;->L:Z

    if-eqz v5, :cond_a

    iput-boolean v3, v1, Lax;->L:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v13, 0x3

    const/4 v14, 0x0

    move-wide v11, v9

    invoke-static/range {v9 .. v16}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v2, v3}, Lbk;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v3}, Landroid/view/MotionEvent;->recycle()V

    :cond_a
    iget-wide v5, v4, Lh8;->f:J

    cmp-long v3, v5, v7

    if-eqz v3, :cond_b

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lh8;->a(J)F

    move-result v3

    const/high16 v7, -0x3f800000    # -4.0f

    mul-float/2addr v7, v3

    mul-float/2addr v7, v3

    const/high16 v8, 0x40800000    # 4.0f

    mul-float/2addr v3, v8

    add-float/2addr v3, v7

    iget-wide v7, v4, Lh8;->f:J

    sub-long v7, v5, v7

    iput-wide v5, v4, Lh8;->f:J

    long-to-float v5, v7

    mul-float/2addr v5, v3

    iget v3, v4, Lh8;->d:F

    mul-float/2addr v5, v3

    float-to-int v3, v5

    iget-object v1, v1, Lax;->O:Lbk;

    invoke-virtual {v1, v3}, Landroid/widget/AbsListView;->scrollListBy(I)V

    sget-object v1, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    goto :goto_5

    :cond_b
    const-string v0, "Cannot compute scroll delta before calling start()"

    invoke-static {v0}, Lbv;->q(Ljava/lang/String;)V

    :goto_5
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
