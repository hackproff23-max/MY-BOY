.class public Lmd;
.super Landroid/app/Dialog;
.source "MyBoy"

# interfaces
.implements Luv;
.implements Ly20;
.implements Llb0;


# instance fields
.field private _lifecycleRegistry:Lxv;

.field private final onBackPressedDispatcher:Lx20;

.field private final savedStateRegistryController:Lib0;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    new-instance p1, Lkb0;

    new-instance p2, Lad;

    const/4 v0, 0x6

    invoke-direct {p2, p0, v0}, Lad;-><init>(Ljava/lang/Object;I)V

    invoke-direct {p1, p0, p2}, Lkb0;-><init>(Llb0;Lad;)V

    new-instance p2, Lib0;

    invoke-direct {p2, p1}, Lib0;-><init>(Lkb0;)V

    iput-object p2, p0, Lmd;->savedStateRegistryController:Lib0;

    new-instance p1, Lx20;

    new-instance p2, Lh2;

    const/16 v0, 0x8

    invoke-direct {p2, p0, v0}, Lh2;-><init>(Ljava/lang/Object;I)V

    invoke-direct {p1, p2}, Lx20;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lmd;->onBackPressedDispatcher:Lx20;

    return-void
.end method

.method public static final a(Lmd;)V
    .locals 0

    invoke-super {p0}, Landroid/app/Dialog;->onBackPressed()V

    return-void
.end method

.method public static synthetic getOnBackPressedDispatcher$annotations()V
    .locals 0

    return-void
.end method


# virtual methods
.method public addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lmd;->initializeViewTreeOwners()V

    invoke-super {p0, p1, p2}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public getLifecycle()Lpv;
    .locals 1

    iget-object v0, p0, Lmd;->_lifecycleRegistry:Lxv;

    if-nez v0, :cond_0

    new-instance v0, Lxv;

    invoke-direct {v0, p0}, Lxv;-><init>(Luv;)V

    iput-object v0, p0, Lmd;->_lifecycleRegistry:Lxv;

    :cond_0
    return-object v0
.end method

.method public final getOnBackPressedDispatcher()Lx20;
    .locals 0

    iget-object p0, p0, Lmd;->onBackPressedDispatcher:Lx20;

    return-object p0
.end method

.method public getSavedStateRegistry()Lhb0;
    .locals 0

    iget-object p0, p0, Lmd;->savedStateRegistryController:Lib0;

    iget-object p0, p0, Lib0;->b:Lhb0;

    return-object p0
.end method

.method public initializeViewTreeOwners()V
    .locals 2

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v1, 0x7f090251

    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v1, 0x7f090252

    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v1, 0x7f090253

    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    iget-object p0, p0, Lmd;->onBackPressedDispatcher:Lx20;

    invoke-virtual {p0}, Lx20;->b()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lmd;->onBackPressedDispatcher:Lx20;

    invoke-static {p0}, Ln0;->d(Lmd;)Landroid/window/OnBackInvokedDispatcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v1, v0, Lx20;->e:Landroid/window/OnBackInvokedDispatcher;

    iget-boolean v1, v0, Lx20;->g:Z

    invoke-virtual {v0, v1}, Lx20;->c(Z)V

    :cond_0
    iget-object v0, p0, Lmd;->savedStateRegistryController:Lib0;

    invoke-virtual {v0, p1}, Lib0;->a(Landroid/os/Bundle;)V

    iget-object p1, p0, Lmd;->_lifecycleRegistry:Lxv;

    if-nez p1, :cond_1

    new-instance p1, Lxv;

    invoke-direct {p1, p0}, Lxv;-><init>(Luv;)V

    iput-object p1, p0, Lmd;->_lifecycleRegistry:Lxv;

    :cond_1
    sget-object p0, Lnv;->ON_CREATE:Lnv;

    invoke-virtual {p1, p0}, Lxv;->e(Lnv;)V

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Bundle;
    .locals 1

    invoke-super {p0}, Landroid/app/Dialog;->onSaveInstanceState()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lmd;->savedStateRegistryController:Lib0;

    invoke-virtual {p0, v0}, Lib0;->b(Landroid/os/Bundle;)V

    return-object v0
.end method

.method public onStart()V
    .locals 1

    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    iget-object v0, p0, Lmd;->_lifecycleRegistry:Lxv;

    if-nez v0, :cond_0

    new-instance v0, Lxv;

    invoke-direct {v0, p0}, Lxv;-><init>(Luv;)V

    iput-object v0, p0, Lmd;->_lifecycleRegistry:Lxv;

    :cond_0
    sget-object p0, Lnv;->ON_RESUME:Lnv;

    invoke-virtual {v0, p0}, Lxv;->e(Lnv;)V

    return-void
.end method

.method public onStop()V
    .locals 2

    iget-object v0, p0, Lmd;->_lifecycleRegistry:Lxv;

    if-nez v0, :cond_0

    new-instance v0, Lxv;

    invoke-direct {v0, p0}, Lxv;-><init>(Luv;)V

    iput-object v0, p0, Lmd;->_lifecycleRegistry:Lxv;

    :cond_0
    sget-object v1, Lnv;->ON_DESTROY:Lnv;

    invoke-virtual {v0, v1}, Lxv;->e(Lnv;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lmd;->_lifecycleRegistry:Lxv;

    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    return-void
.end method

.method public setContentView(I)V
    .locals 0

    invoke-virtual {p0}, Lmd;->initializeViewTreeOwners()V

    invoke-super {p0, p1}, Landroid/app/Dialog;->setContentView(I)V

    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lmd;->initializeViewTreeOwners()V

    invoke-super {p0, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lmd;->initializeViewTreeOwners()V

    invoke-super {p0, p1, p2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
