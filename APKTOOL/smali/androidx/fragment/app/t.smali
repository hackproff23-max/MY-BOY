.class public abstract Landroidx/fragment/app/t;
.super Lld;
.source "MyBoy"


# static fields
.field static final LIFECYCLE_TAG:Ljava/lang/String; = "android:support:lifecycle"


# instance fields
.field mCreated:Z

.field final mFragmentLifecycleRegistry:Lxv;

.field final mFragments:Lnp;

.field mResumed:Z

.field mStopped:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lld;-><init>()V

    new-instance v0, Landroidx/fragment/app/s;

    invoke-direct {v0, p0}, Landroidx/fragment/app/s;-><init>(Landroidx/fragment/app/t;)V

    new-instance v1, Lnp;

    invoke-direct {v1, v0}, Lnp;-><init>(Landroidx/fragment/app/s;)V

    iput-object v1, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    new-instance v0, Lxv;

    invoke-direct {v0, p0}, Lxv;-><init>(Luv;)V

    iput-object v0, p0, Landroidx/fragment/app/t;->mFragmentLifecycleRegistry:Lxv;

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/t;->mStopped:Z

    invoke-virtual {p0}, Lld;->getSavedStateRegistry()Lhb0;

    move-result-object v0

    new-instance v1, Landroidx/fragment/app/p;

    invoke-direct {v1, p0}, Landroidx/fragment/app/p;-><init>(Landroidx/fragment/app/t;)V

    const-string v2, "android:support:lifecycle"

    invoke-virtual {v0, v2, v1}, Lhb0;->c(Ljava/lang/String;Lgb0;)V

    new-instance v0, Landroidx/fragment/app/q;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/fragment/app/q;-><init>(Landroidx/fragment/app/t;I)V

    invoke-virtual {p0, v0}, Lld;->addOnConfigurationChangedListener(Lxe;)V

    new-instance v0, Landroidx/fragment/app/q;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Landroidx/fragment/app/q;-><init>(Landroidx/fragment/app/t;I)V

    invoke-virtual {p0, v0}, Lld;->addOnNewIntentListener(Lxe;)V

    new-instance v0, Landroidx/fragment/app/r;

    invoke-direct {v0, p0}, Landroidx/fragment/app/r;-><init>(Landroidx/fragment/app/t;)V

    invoke-virtual {p0, v0}, Lld;->addOnContextAvailableListener(La30;)V

    return-void
.end method

.method public static f(Landroidx/fragment/app/y;)Z
    .locals 7

    iget-object p0, p0, Landroidx/fragment/app/y;->c:Landroidx/fragment/app/c0;

    invoke-virtual {p0}, Landroidx/fragment/app/c0;->f()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/o;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Landroidx/fragment/app/o;->getHost()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object v2

    invoke-static {v2}, Landroidx/fragment/app/t;->f(Landroidx/fragment/app/y;)Z

    move-result v2

    or-int/2addr v0, v2

    :cond_2
    iget-object v2, v1, Landroidx/fragment/app/o;->mViewLifecycleOwner:Landroidx/fragment/app/d0;

    const-string v3, "setCurrentState"

    sget-object v4, Lov;->f:Lov;

    sget-object v5, Lov;->g:Lov;

    const/4 v6, 0x1

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroidx/fragment/app/d0;->b()V

    iget-object v2, v2, Landroidx/fragment/app/d0;->i:Lxv;

    iget-object v2, v2, Lxv;->g:Lov;

    invoke-virtual {v2, v5}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2

    if-ltz v2, :cond_3

    iget-object v0, v1, Landroidx/fragment/app/o;->mViewLifecycleOwner:Landroidx/fragment/app/d0;

    iget-object v0, v0, Landroidx/fragment/app/d0;->i:Lxv;

    invoke-virtual {v0, v3}, Lxv;->d(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lxv;->f(Lov;)V

    move v0, v6

    :cond_3
    iget-object v2, v1, Landroidx/fragment/app/o;->mLifecycleRegistry:Lxv;

    iget-object v2, v2, Lxv;->g:Lov;

    invoke-virtual {v2, v5}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2

    if-ltz v2, :cond_0

    iget-object v0, v1, Landroidx/fragment/app/o;->mLifecycleRegistry:Lxv;

    invoke-virtual {v0, v3}, Lxv;->d(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lxv;->f(Lov;)V

    move v0, v6

    goto :goto_0

    :cond_4
    return v0
.end method


# virtual methods
.method public final dispatchFragmentsOnCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object p0, p0, Lnp;->a:Landroidx/fragment/app/s;

    iget-object p0, p0, Lop;->g:Lxp;

    iget-object p0, p0, Landroidx/fragment/app/y;->f:Landroidx/fragment/app/v;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroidx/fragment/app/v;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 2

    invoke-super {p0, p1, p2, p3, p4}, Landroid/app/Activity;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Lkd;->shouldDumpInternalState([Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "Local FragmentActivity "

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, " State:"

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mCreated="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroidx/fragment/app/t;->mCreated:Z

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Z)V

    const-string v1, " mResumed="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroidx/fragment/app/t;->mResumed:Z

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Z)V

    const-string v1, " mStopped="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroidx/fragment/app/t;->mStopped:Z

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Z)V

    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Ljx;->a(Luv;)Lnx;

    move-result-object v1

    invoke-virtual {v1, v0, p2, p3, p4}, Lnx;->b(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    :cond_1
    iget-object p0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object p0, p0, Lnp;->a:Landroidx/fragment/app/s;

    iget-object p0, p0, Lop;->g:Lxp;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroidx/fragment/app/y;->v(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public getSupportFragmentManager()Landroidx/fragment/app/y;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object p0, p0, Lnp;->a:Landroidx/fragment/app/s;

    iget-object p0, p0, Lop;->g:Lxp;

    return-object p0
.end method

.method public getSupportLoaderManager()Ljx;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Ljx;->a(Luv;)Lnx;

    move-result-object p0

    return-object p0
.end method

.method public markFragmentsCreated()V
    .locals 1

    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object v0

    invoke-static {v0}, Landroidx/fragment/app/t;->f(Landroidx/fragment/app/y;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    iget-object v0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    invoke-virtual {v0}, Lnp;->a()V

    invoke-super {p0, p1, p2, p3}, Lld;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onAttachFragment(Landroidx/fragment/app/o;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Lld;->onCreate(Landroid/os/Bundle;)V

    iget-object p1, p0, Landroidx/fragment/app/t;->mFragmentLifecycleRegistry:Lxv;

    sget-object v0, Lnv;->ON_CREATE:Lnv;

    invoke-virtual {p1, v0}, Lxv;->e(Lnv;)V

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object p0, p0, Lnp;->a:Landroidx/fragment/app/s;

    iget-object p0, p0, Lop;->g:Lxp;

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/fragment/app/y;->I:Z

    iput-boolean p1, p0, Landroidx/fragment/app/y;->J:Z

    iget-object v0, p0, Landroidx/fragment/app/y;->P:Landroidx/fragment/app/z;

    iput-boolean p1, v0, Landroidx/fragment/app/z;->g:Z

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroidx/fragment/app/y;->u(I)V

    return-void
.end method

.method public onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 1

    invoke-virtual {p0, p1, p2, p3, p4}, Landroidx/fragment/app/t;->dispatchFragmentsOnCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/app/Activity;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2, p3}, Landroidx/fragment/app/t;->dispatchFragmentsOnCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object v0, v0, Lnp;->a:Landroidx/fragment/app/s;

    iget-object v0, v0, Lop;->g:Lxp;

    invoke-virtual {v0}, Landroidx/fragment/app/y;->l()V

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragmentLifecycleRegistry:Lxv;

    sget-object v0, Lnv;->ON_DESTROY:Lnv;

    invoke-virtual {p0, v0}, Lxv;->e(Lnv;)V

    return-void
.end method

.method public onMenuItemSelected(ILandroid/view/MenuItem;)Z
    .locals 1

    invoke-super {p0, p1, p2}, Lld;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 v0, 0x6

    if-ne p1, v0, :cond_1

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object p0, p0, Lnp;->a:Landroidx/fragment/app/s;

    iget-object p0, p0, Lop;->g:Lxp;

    invoke-virtual {p0, p2}, Landroidx/fragment/app/y;->j(Landroid/view/MenuItem;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public onPause()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/t;->mResumed:Z

    iget-object v0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object v0, v0, Lnp;->a:Landroidx/fragment/app/s;

    iget-object v0, v0, Lop;->g:Lxp;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroidx/fragment/app/y;->u(I)V

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragmentLifecycleRegistry:Lxv;

    sget-object v0, Lnv;->ON_PAUSE:Lnv;

    invoke-virtual {p0, v0}, Lxv;->e(Lnv;)V

    return-void
.end method

.method public onPostResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onPostResume()V

    invoke-virtual {p0}, Landroidx/fragment/app/t;->onResumeFragments()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    iget-object v0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    invoke-virtual {v0}, Lnp;->a()V

    invoke-super {p0, p1, p2, p3}, Lld;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    return-void
.end method

.method public onResume()V
    .locals 1

    iget-object v0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    invoke-virtual {v0}, Lnp;->a()V

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/t;->mResumed:Z

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object p0, p0, Lnp;->a:Landroidx/fragment/app/s;

    iget-object p0, p0, Lop;->g:Lxp;

    invoke-virtual {p0, v0}, Landroidx/fragment/app/y;->z(Z)Z

    return-void
.end method

.method public onResumeFragments()V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/t;->mFragmentLifecycleRegistry:Lxv;

    sget-object v1, Lnv;->ON_RESUME:Lnv;

    invoke-virtual {v0, v1}, Lxv;->e(Lnv;)V

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object p0, p0, Lnp;->a:Landroidx/fragment/app/s;

    iget-object p0, p0, Lop;->g:Lxp;

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/y;->I:Z

    iput-boolean v0, p0, Landroidx/fragment/app/y;->J:Z

    iget-object v1, p0, Landroidx/fragment/app/y;->P:Landroidx/fragment/app/z;

    iput-boolean v0, v1, Landroidx/fragment/app/z;->g:Z

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Landroidx/fragment/app/y;->u(I)V

    return-void
.end method

.method public onStart()V
    .locals 4

    iget-object v0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    invoke-virtual {v0}, Lnp;->a()V

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/t;->mStopped:Z

    iget-boolean v1, p0, Landroidx/fragment/app/t;->mCreated:Z

    const/4 v2, 0x1

    if-nez v1, :cond_0

    iput-boolean v2, p0, Landroidx/fragment/app/t;->mCreated:Z

    iget-object v1, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object v1, v1, Lnp;->a:Landroidx/fragment/app/s;

    iget-object v1, v1, Lop;->g:Lxp;

    iput-boolean v0, v1, Landroidx/fragment/app/y;->I:Z

    iput-boolean v0, v1, Landroidx/fragment/app/y;->J:Z

    iget-object v3, v1, Landroidx/fragment/app/y;->P:Landroidx/fragment/app/z;

    iput-boolean v0, v3, Landroidx/fragment/app/z;->g:Z

    const/4 v3, 0x4

    invoke-virtual {v1, v3}, Landroidx/fragment/app/y;->u(I)V

    :cond_0
    iget-object v1, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object v1, v1, Lnp;->a:Landroidx/fragment/app/s;

    iget-object v1, v1, Lop;->g:Lxp;

    invoke-virtual {v1, v2}, Landroidx/fragment/app/y;->z(Z)Z

    iget-object v1, p0, Landroidx/fragment/app/t;->mFragmentLifecycleRegistry:Lxv;

    sget-object v2, Lnv;->ON_START:Lnv;

    invoke-virtual {v1, v2}, Lxv;->e(Lnv;)V

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object p0, p0, Lnp;->a:Landroidx/fragment/app/s;

    iget-object p0, p0, Lop;->g:Lxp;

    iput-boolean v0, p0, Landroidx/fragment/app/y;->I:Z

    iput-boolean v0, p0, Landroidx/fragment/app/y;->J:Z

    iget-object v1, p0, Landroidx/fragment/app/y;->P:Landroidx/fragment/app/z;

    iput-boolean v0, v1, Landroidx/fragment/app/z;->g:Z

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Landroidx/fragment/app/y;->u(I)V

    return-void
.end method

.method public onStateNotSaved()V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    invoke-virtual {p0}, Lnp;->a()V

    return-void
.end method

.method public onStop()V
    .locals 3

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/t;->mStopped:Z

    invoke-virtual {p0}, Landroidx/fragment/app/t;->markFragmentsCreated()V

    iget-object v1, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object v1, v1, Lnp;->a:Landroidx/fragment/app/s;

    iget-object v1, v1, Lop;->g:Lxp;

    iput-boolean v0, v1, Landroidx/fragment/app/y;->J:Z

    iget-object v2, v1, Landroidx/fragment/app/y;->P:Landroidx/fragment/app/z;

    iput-boolean v0, v2, Landroidx/fragment/app/z;->g:Z

    const/4 v0, 0x4

    invoke-virtual {v1, v0}, Landroidx/fragment/app/y;->u(I)V

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragmentLifecycleRegistry:Lxv;

    sget-object v0, Lnv;->ON_STOP:Lnv;

    invoke-virtual {p0, v0}, Lxv;->e(Lnv;)V

    return-void
.end method

.method public setEnterSharedElementCallback(Ltc0;)V
    .locals 0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setEnterSharedElementCallback(Landroid/app/SharedElementCallback;)V

    return-void
.end method

.method public setExitSharedElementCallback(Ltc0;)V
    .locals 0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setExitSharedElementCallback(Landroid/app/SharedElementCallback;)V

    return-void
.end method

.method public startActivityFromFragment(Landroidx/fragment/app/o;Landroid/content/Intent;I)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Landroidx/fragment/app/t;->startActivityFromFragment(Landroidx/fragment/app/o;Landroid/content/Intent;ILandroid/os/Bundle;)V

    return-void
.end method

.method public startActivityFromFragment(Landroidx/fragment/app/o;Landroid/content/Intent;ILandroid/os/Bundle;)V
    .locals 1

    const/4 v0, -0x1

    if-ne p3, v0, :cond_0

    invoke-virtual {p0, p2, v0, p4}, Lld;->startActivityForResult(Landroid/content/Intent;ILandroid/os/Bundle;)V

    return-void

    :cond_0
    invoke-virtual {p1, p2, p3, p4}, Landroidx/fragment/app/o;->startActivityForResult(Landroid/content/Intent;ILandroid/os/Bundle;)V

    return-void
.end method

.method public startIntentSenderFromFragment(Landroidx/fragment/app/o;Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V
    .locals 9
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, -0x1

    if-ne p3, v0, :cond_0

    move-object v1, p0

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    invoke-virtual/range {v1 .. v8}, Lld;->startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V

    return-void

    :cond_0
    invoke-virtual/range {p1 .. p8}, Landroidx/fragment/app/o;->startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V

    return-void
.end method

.method public supportFinishAfterTransition()V
    .locals 0

    invoke-virtual {p0}, Landroid/app/Activity;->finishAfterTransition()V

    return-void
.end method

.method public supportInvalidateOptionsMenu()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Lld;->invalidateMenu()V

    return-void
.end method

.method public supportPostponeEnterTransition()V
    .locals 0

    invoke-virtual {p0}, Landroid/app/Activity;->postponeEnterTransition()V

    return-void
.end method

.method public supportStartPostponedEnterTransition()V
    .locals 0

    invoke-virtual {p0}, Landroid/app/Activity;->startPostponedEnterTransition()V

    return-void
.end method

.method public final validateRequestPermissionsRequestCode(I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method
