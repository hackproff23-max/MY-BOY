.class public final Landroidx/fragment/app/d0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lbt;
.implements Llb0;
.implements Lfn0;


# instance fields
.field public final c:Landroidx/fragment/app/o;

.field public final d:Len0;

.field public final f:Landroidx/fragment/app/j;

.field public g:Ldn0;

.field public i:Lxv;

.field public j:Lib0;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/o;Len0;Landroidx/fragment/app/j;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/fragment/app/d0;->i:Lxv;

    iput-object v0, p0, Landroidx/fragment/app/d0;->j:Lib0;

    iput-object p1, p0, Landroidx/fragment/app/d0;->c:Landroidx/fragment/app/o;

    iput-object p2, p0, Landroidx/fragment/app/d0;->d:Len0;

    iput-object p3, p0, Landroidx/fragment/app/d0;->f:Landroidx/fragment/app/j;

    return-void
.end method


# virtual methods
.method public final a(Lnv;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/d0;->i:Lxv;

    invoke-virtual {p0, p1}, Lxv;->e(Lnv;)V

    return-void
.end method

.method public final b()V
    .locals 3

    iget-object v0, p0, Landroidx/fragment/app/d0;->i:Lxv;

    if-nez v0, :cond_0

    new-instance v0, Lxv;

    invoke-direct {v0, p0}, Lxv;-><init>(Luv;)V

    iput-object v0, p0, Landroidx/fragment/app/d0;->i:Lxv;

    new-instance v0, Lkb0;

    new-instance v1, Lad;

    const/4 v2, 0x6

    invoke-direct {v1, p0, v2}, Lad;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, p0, v1}, Lkb0;-><init>(Llb0;Lad;)V

    new-instance v1, Lib0;

    invoke-direct {v1, v0}, Lib0;-><init>(Lkb0;)V

    iput-object v1, p0, Landroidx/fragment/app/d0;->j:Lib0;

    invoke-virtual {v0}, Lkb0;->a()V

    iget-object p0, p0, Landroidx/fragment/app/d0;->f:Landroidx/fragment/app/j;

    invoke-virtual {p0}, Landroidx/fragment/app/j;->run()V

    :cond_0
    return-void
.end method

.method public final getDefaultViewModelCreationExtras()Lsg;
    .locals 5

    iget-object v0, p0, Landroidx/fragment/app/d0;->c:Landroidx/fragment/app/o;

    invoke-virtual {v0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    :goto_0
    instance-of v2, v1, Landroid/content/ContextWrapper;

    if-eqz v2, :cond_1

    instance-of v2, v1, Landroid/app/Application;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/app/Application;

    goto :goto_1

    :cond_0
    check-cast v1, Landroid/content/ContextWrapper;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_1
    new-instance v2, Ld10;

    invoke-direct {v2}, Ld10;-><init>()V

    iget-object v3, v2, Lsg;->a:Ljava/util/LinkedHashMap;

    if-eqz v1, :cond_2

    sget-object v4, Lcn0;->j:Lb60;

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    sget-object v1, Llq0;->k:Lb60;

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Llq0;->l:Lb60;

    invoke-interface {v3, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Landroidx/fragment/app/o;->getArguments()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_3

    sget-object p0, Llq0;->m:Lb60;

    invoke-virtual {v0}, Landroidx/fragment/app/o;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    invoke-interface {v3, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-object v2
.end method

.method public final getDefaultViewModelProviderFactory()Ldn0;
    .locals 4

    iget-object v0, p0, Landroidx/fragment/app/d0;->c:Landroidx/fragment/app/o;

    invoke-virtual {v0}, Landroidx/fragment/app/o;->getDefaultViewModelProviderFactory()Ldn0;

    move-result-object v1

    iget-object v2, v0, Landroidx/fragment/app/o;->mDefaultFactory:Ldn0;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v1, p0, Landroidx/fragment/app/d0;->g:Ldn0;

    return-object v1

    :cond_0
    iget-object v1, p0, Landroidx/fragment/app/d0;->g:Ldn0;

    if-nez v1, :cond_3

    invoke-virtual {v0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    :goto_0
    instance-of v2, v1, Landroid/content/ContextWrapper;

    if-eqz v2, :cond_2

    instance-of v2, v1, Landroid/app/Application;

    if-eqz v2, :cond_1

    check-cast v1, Landroid/app/Application;

    goto :goto_1

    :cond_1
    check-cast v1, Landroid/content/ContextWrapper;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_1
    new-instance v2, Lmb0;

    invoke-virtual {v0}, Landroidx/fragment/app/o;->getArguments()Landroid/os/Bundle;

    move-result-object v3

    invoke-direct {v2, v1, v0, v3}, Lmb0;-><init>(Landroid/app/Application;Llb0;Landroid/os/Bundle;)V

    iput-object v2, p0, Landroidx/fragment/app/d0;->g:Ldn0;

    return-object v2

    :cond_3
    return-object v1
.end method

.method public final getLifecycle()Lpv;
    .locals 0

    invoke-virtual {p0}, Landroidx/fragment/app/d0;->b()V

    iget-object p0, p0, Landroidx/fragment/app/d0;->i:Lxv;

    return-object p0
.end method

.method public final getSavedStateRegistry()Lhb0;
    .locals 0

    invoke-virtual {p0}, Landroidx/fragment/app/d0;->b()V

    iget-object p0, p0, Landroidx/fragment/app/d0;->j:Lib0;

    iget-object p0, p0, Lib0;->b:Lhb0;

    return-object p0
.end method

.method public final getViewModelStore()Len0;
    .locals 0

    invoke-virtual {p0}, Landroidx/fragment/app/d0;->b()V

    iget-object p0, p0, Landroidx/fragment/app/d0;->d:Len0;

    return-object p0
.end method
