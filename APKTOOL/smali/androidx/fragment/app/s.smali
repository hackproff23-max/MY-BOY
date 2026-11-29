.class public final Landroidx/fragment/app/s;
.super Lop;
.source "MyBoy"

# interfaces
.implements Lz20;
.implements Lf30;
.implements Lc30;
.implements Ld30;
.implements Lfn0;
.implements Ly20;
.implements Lu2;
.implements Llb0;
.implements Lzp;
.implements Ljz;


# instance fields
.field public final synthetic i:Landroidx/fragment/app/t;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/t;)V
    .locals 0

    iput-object p1, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-direct {p0, p1}, Lop;-><init>(Landroidx/fragment/app/t;)V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/fragment/app/o;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0, p1}, Landroidx/fragment/app/t;->onAttachFragment(Landroidx/fragment/app/o;)V

    return-void
.end method

.method public final addMenuProvider(Ld00;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0, p1}, Lld;->addMenuProvider(Ld00;)V

    return-void
.end method

.method public final addOnConfigurationChangedListener(Lxe;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0, p1}, Lld;->addOnConfigurationChangedListener(Lxe;)V

    return-void
.end method

.method public final addOnMultiWindowModeChangedListener(Lxe;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0, p1}, Lld;->addOnMultiWindowModeChangedListener(Lxe;)V

    return-void
.end method

.method public final addOnPictureInPictureModeChangedListener(Lxe;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0, p1}, Lld;->addOnPictureInPictureModeChangedListener(Lxe;)V

    return-void
.end method

.method public final addOnTrimMemoryListener(Lxe;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0, p1}, Lld;->addOnTrimMemoryListener(Lxe;)V

    return-void
.end method

.method public final b(I)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final c()Z
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final getActivityResultRegistry()Lt2;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0}, Lld;->getActivityResultRegistry()Lt2;

    move-result-object p0

    return-object p0
.end method

.method public final getLifecycle()Lpv;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragmentLifecycleRegistry:Lxv;

    return-object p0
.end method

.method public final getOnBackPressedDispatcher()Lx20;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0}, Lld;->getOnBackPressedDispatcher()Lx20;

    move-result-object p0

    return-object p0
.end method

.method public final getSavedStateRegistry()Lhb0;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0}, Lld;->getSavedStateRegistry()Lhb0;

    move-result-object p0

    return-object p0
.end method

.method public final getViewModelStore()Len0;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0}, Lld;->getViewModelStore()Len0;

    move-result-object p0

    return-object p0
.end method

.method public final removeMenuProvider(Ld00;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0, p1}, Lld;->removeMenuProvider(Ld00;)V

    return-void
.end method

.method public final removeOnConfigurationChangedListener(Lxe;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0, p1}, Lld;->removeOnConfigurationChangedListener(Lxe;)V

    return-void
.end method

.method public final removeOnMultiWindowModeChangedListener(Lxe;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0, p1}, Lld;->removeOnMultiWindowModeChangedListener(Lxe;)V

    return-void
.end method

.method public final removeOnPictureInPictureModeChangedListener(Lxe;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0, p1}, Lld;->removeOnPictureInPictureModeChangedListener(Lxe;)V

    return-void
.end method

.method public final removeOnTrimMemoryListener(Lxe;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/s;->i:Landroidx/fragment/app/t;

    invoke-virtual {p0, p1}, Lld;->removeOnTrimMemoryListener(Lxe;)V

    return-void
.end method
