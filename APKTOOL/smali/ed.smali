.class public final Led;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lsv;


# static fields
.field public static f:I

.field public static g:Ljava/lang/reflect/Field;

.field public static i:Ljava/lang/reflect/Field;

.field public static j:Ljava/lang/reflect/Field;


# instance fields
.field public final synthetic c:I

.field public d:Landroidx/fragment/app/t;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Led;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/fragment/app/t;I)V
    .locals 0

    iput p2, p0, Led;->c:I

    iput-object p1, p0, Led;->d:Landroidx/fragment/app/t;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Luv;Lnv;)V
    .locals 2

    iget p1, p0, Led;->c:I

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    sget-object p1, Lnv;->ON_DESTROY:Lnv;

    if-eq p2, p1, :cond_0

    goto/16 :goto_1

    :cond_0
    sget p1, Led;->f:I

    const/4 p2, 0x1

    if-nez p1, :cond_1

    const/4 p1, 0x2

    :try_start_0
    sput p1, Led;->f:I

    const-class p1, Landroid/view/inputmethod/InputMethodManager;

    const-string v1, "mServedView"

    invoke-virtual {p1, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Led;->i:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    const-string v1, "mNextServedView"

    invoke-virtual {p1, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Led;->j:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    const-string v1, "mH"

    invoke-virtual {p1, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    sput-object p1, Led;->g:Ljava/lang/reflect/Field;

    invoke-virtual {p1, p2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    sput p2, Led;->f:I
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    sget p1, Led;->f:I

    if-ne p1, p2, :cond_5

    iget-object p0, p0, Led;->d:Landroidx/fragment/app/t;

    const-string p1, "input_method"

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    :try_start_1
    sget-object p1, Led;->g:Ljava/lang/reflect/Field;

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_4

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    monitor-enter p1

    :try_start_2
    sget-object p2, Led;->i:Ljava/lang/reflect/Field;

    invoke-virtual {p2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;
    :try_end_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/ClassCastException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez p2, :cond_3

    :try_start_3
    monitor-exit p1

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_3
    invoke-virtual {p2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p2

    if-eqz p2, :cond_4

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :cond_4
    :try_start_4
    sget-object p2, Led;->j:Ljava/lang/reflect/Field;

    invoke-virtual {p2, p0, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    invoke-virtual {p0}, Landroid/view/inputmethod/InputMethodManager;->isActive()Z

    goto :goto_1

    :catch_1
    :try_start_6
    monitor-exit p1

    goto :goto_1

    :catch_2
    monitor-exit p1

    goto :goto_1

    :catch_3
    monitor-exit p1

    goto :goto_1

    :goto_0
    monitor-exit p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p0

    :catch_4
    :cond_5
    :goto_1
    return-void

    :pswitch_0
    iget-object p1, p0, Led;->d:Landroidx/fragment/app/t;

    invoke-virtual {p1}, Lld;->ensureViewModelStore()V

    invoke-virtual {p1}, Lld;->getLifecycle()Lpv;

    move-result-object p1

    invoke-virtual {p1, p0}, Lpv;->b(Ltv;)V

    return-void

    :pswitch_1
    sget-object p1, Lnv;->ON_STOP:Lnv;

    if-ne p2, p1, :cond_7

    iget-object p0, p0, Led;->d:Landroidx/fragment/app/t;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v0

    :cond_6
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->cancelPendingInputEvents()V

    :cond_7
    return-void

    :pswitch_2
    sget-object p1, Lnv;->ON_DESTROY:Lnv;

    if-ne p2, p1, :cond_9

    iget-object p1, p0, Led;->d:Landroidx/fragment/app/t;

    iget-object p1, p1, Lld;->mContextAwareHelper:Lgf;

    iput-object v0, p1, Lgf;->b:Lld;

    iget-object p1, p0, Led;->d:Landroidx/fragment/app/t;

    invoke-virtual {p1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Led;->d:Landroidx/fragment/app/t;

    invoke-virtual {p1}, Lld;->getViewModelStore()Len0;

    move-result-object p1

    invoke-virtual {p1}, Len0;->a()V

    :cond_8
    iget-object p0, p0, Led;->d:Landroidx/fragment/app/t;

    iget-object p0, p0, Lld;->mReportFullyDrawnExecutor:Lid;

    check-cast p0, Ljd;

    iget-object p1, p0, Ljd;->g:Landroidx/fragment/app/t;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->removeOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    :cond_9
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
