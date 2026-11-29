.class public final Lk4;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Lq5;

.field public c:I

.field public d:Lzh0;

.field public e:Lzh0;

.field public f:Lzh0;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lk4;->c:I

    iput-object p1, p0, Lk4;->a:Landroid/view/View;

    invoke-static {}, Lq5;->a()Lq5;

    move-result-object p1

    iput-object p1, p0, Lk4;->b:Lq5;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget-object v0, p0, Lk4;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v2, p0, Lk4;->d:Lzh0;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lk4;->f:Lzh0;

    if-nez v2, :cond_0

    new-instance v2, Lzh0;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lk4;->f:Lzh0;

    :cond_0
    const/4 v3, 0x0

    iput-object v3, v2, Lzh0;->a:Landroid/content/res/ColorStateList;

    const/4 v4, 0x0

    iput-boolean v4, v2, Lzh0;->d:Z

    iput-object v3, v2, Lzh0;->b:Landroid/graphics/PorterDuff$Mode;

    iput-boolean v4, v2, Lzh0;->c:Z

    sget-object v3, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Landroid/view/View;->getBackgroundTintList()Landroid/content/res/ColorStateList;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    iput-boolean v4, v2, Lzh0;->d:Z

    iput-object v3, v2, Lzh0;->a:Landroid/content/res/ColorStateList;

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getBackgroundTintMode()Landroid/graphics/PorterDuff$Mode;

    move-result-object v3

    if-eqz v3, :cond_2

    iput-boolean v4, v2, Lzh0;->c:Z

    iput-object v3, v2, Lzh0;->b:Landroid/graphics/PorterDuff$Mode;

    :cond_2
    iget-boolean v3, v2, Lzh0;->d:Z

    if-nez v3, :cond_3

    iget-boolean v3, v2, Lzh0;->c:Z

    if-eqz v3, :cond_4

    :cond_3
    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    move-result-object p0

    sget-object v0, Lq5;->b:Landroid/graphics/PorterDuff$Mode;

    invoke-static {v1, v2, p0}, Lr80;->o(Landroid/graphics/drawable/Drawable;Lzh0;[I)V

    return-void

    :cond_4
    iget-object v2, p0, Lk4;->e:Lzh0;

    if-eqz v2, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    move-result-object p0

    sget-object v0, Lq5;->b:Landroid/graphics/PorterDuff$Mode;

    invoke-static {v1, v2, p0}, Lr80;->o(Landroid/graphics/drawable/Drawable;Lzh0;[I)V

    return-void

    :cond_5
    iget-object p0, p0, Lk4;->d:Lzh0;

    if-eqz p0, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v0

    sget-object v2, Lq5;->b:Landroid/graphics/PorterDuff$Mode;

    invoke-static {v1, p0, v0}, Lr80;->o(Landroid/graphics/drawable/Drawable;Lzh0;[I)V

    :cond_6
    return-void
.end method

.method public final b()Landroid/content/res/ColorStateList;
    .locals 0

    iget-object p0, p0, Lk4;->e:Lzh0;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lzh0;->a:Landroid/content/res/ColorStateList;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final c()Landroid/graphics/PorterDuff$Mode;
    .locals 0

    iget-object p0, p0, Lk4;->e:Lzh0;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lzh0;->b:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final d(Landroid/util/AttributeSet;I)V
    .locals 10

    iget-object v0, p0, Lk4;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v4, Lt60;->A:[I

    const/4 v8, 0x0

    invoke-static {v1, p1, v4, p2, v8}, Lbi0;->f(Landroid/content/Context;Landroid/util/AttributeSet;[III)Lbi0;

    move-result-object v1

    iget-object v9, v1, Lbi0;->b:Landroid/content/res/TypedArray;

    iget-object v2, p0, Lk4;->a:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v6, v1, Lbi0;->b:Landroid/content/res/TypedArray;

    move-object v5, p1

    move v7, p2

    invoke-static/range {v2 .. v7}, Lpm0;->n(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    :try_start_0
    invoke-virtual {v9, v8}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    const/4 p2, -0x1

    if-eqz p1, :cond_0

    invoke-virtual {v9, v8, p2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    iput p1, p0, Lk4;->c:I

    iget-object p1, p0, Lk4;->b:Lq5;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lk4;->c:I

    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v4, p1, Lq5;->a:Lr80;

    invoke-virtual {v4, v2, v3}, Lr80;->i(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    monitor-exit p1

    if-eqz v2, :cond_0

    invoke-virtual {p0, v2}, Lk4;->g(Landroid/content/res/ColorStateList;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object p0, v0

    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw p0

    :cond_0
    :goto_0
    const/4 p0, 0x1

    invoke-virtual {v9, p0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {v1, p0}, Lbi0;->a(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :cond_1
    const/4 p0, 0x2

    invoke-virtual {v9, p0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {v9, p0, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lpj;->c(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_2
    invoke-virtual {v1}, Lbi0;->g()V

    return-void

    :goto_1
    invoke-virtual {v1}, Lbi0;->g()V

    throw p0
.end method

.method public final e()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lk4;->c:I

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lk4;->g(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p0}, Lk4;->a()V

    return-void
.end method

.method public final f(I)V
    .locals 3

    iput p1, p0, Lk4;->c:I

    iget-object v0, p0, Lk4;->b:Lq5;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lk4;->a:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    monitor-enter v0

    :try_start_0
    iget-object v2, v0, Lq5;->a:Lr80;

    invoke-virtual {v2, v1, p1}, Lr80;->i(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lk4;->g(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p0}, Lk4;->a()V

    return-void
.end method

.method public final g(Landroid/content/res/ColorStateList;)V
    .locals 1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lk4;->d:Lzh0;

    if-nez v0, :cond_0

    new-instance v0, Lzh0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lk4;->d:Lzh0;

    :cond_0
    iput-object p1, v0, Lzh0;->a:Landroid/content/res/ColorStateList;

    const/4 p1, 0x1

    iput-boolean p1, v0, Lzh0;->d:Z

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    iput-object p1, p0, Lk4;->d:Lzh0;

    :goto_0
    invoke-virtual {p0}, Lk4;->a()V

    return-void
.end method

.method public final h(Landroid/content/res/ColorStateList;)V
    .locals 1

    iget-object v0, p0, Lk4;->e:Lzh0;

    if-nez v0, :cond_0

    new-instance v0, Lzh0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lk4;->e:Lzh0;

    :cond_0
    iput-object p1, v0, Lzh0;->a:Landroid/content/res/ColorStateList;

    const/4 p1, 0x1

    iput-boolean p1, v0, Lzh0;->d:Z

    invoke-virtual {p0}, Lk4;->a()V

    return-void
.end method

.method public final i(Landroid/graphics/PorterDuff$Mode;)V
    .locals 1

    iget-object v0, p0, Lk4;->e:Lzh0;

    if-nez v0, :cond_0

    new-instance v0, Lzh0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lk4;->e:Lzh0;

    :cond_0
    iput-object p1, v0, Lzh0;->b:Landroid/graphics/PorterDuff$Mode;

    const/4 p1, 0x1

    iput-boolean p1, v0, Lzh0;->c:Z

    invoke-virtual {p0}, Lk4;->a()V

    return-void
.end method
