.class public abstract Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;
.super Landroidx/fragment/app/o;
.source "MyBoy"


# instance fields
.field public c:Lq50;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/fragment/app/o;-><init>()V

    return-void
.end method


# virtual methods
.method public final g()Ltd0;
    .locals 0

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p0, Ltd0;

    return-object p0
.end method

.method public h()Landroidx/fragment/app/o;
    .locals 5

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object v0

    const v1, 0x7f0901b6

    invoke-virtual {v0, v1}, Landroidx/fragment/app/y;->C(I)Landroidx/fragment/app/o;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Ll50;

    iget-object v1, v0, Ll50;->d:Lt50;

    iget-object v1, v1, Lt50;->g:Landroidx/preference/PreferenceScreen;

    iget-object v1, v1, Landroidx/preference/PreferenceGroup;->o0:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, v0, Ll50;->d:Lt50;

    iget-object v1, v1, Lt50;->g:Landroidx/preference/PreferenceScreen;

    iget-object v1, v1, Landroidx/preference/PreferenceGroup;->o0:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    iget-object v3, v0, Ll50;->d:Lt50;

    iget-object v3, v3, Lt50;->g:Landroidx/preference/PreferenceScreen;

    invoke-virtual {v3, v2}, Landroidx/preference/PreferenceGroup;->F(I)Landroidx/preference/Preference;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v3, Landroidx/preference/Preference;->M:Ljava/lang/String;

    if-nez v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/y;->I()Lsp;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    invoke-virtual {v0, v4}, Lsp;->a(Ljava/lang/String;)Landroidx/fragment/app/o;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {v3}, Landroidx/preference/Preference;->d()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/fragment/app/o;->setArguments(Landroid/os/Bundle;)V

    :cond_2
    return-object p0

    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract i()Lcom/fastemulator/gba/settings/EmulatorSettings$HeaderFragment;
.end method

.method public final j(Ll50;Landroidx/preference/Preference;)Z
    .locals 8

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p2, Landroidx/preference/Preference;->M:Ljava/lang/String;

    invoke-virtual {p1}, Landroidx/fragment/app/o;->getId()I

    move-result v1

    const v2, 0x7f0901b6

    const/16 v3, 0x1003

    const/4 v4, 0x0

    const v5, 0x7f0901b5

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v1, v2, :cond_7

    if-nez v0, :cond_1

    iget-object p1, p2, Landroidx/preference/Preference;->L:Landroid/content/Intent;

    if-nez p1, :cond_0

    return v7

    :cond_0
    invoke-virtual {p0, p1}, Landroidx/fragment/app/o;->startActivity(Landroid/content/Intent;)V

    return v7

    :cond_1
    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/y;->I()Lsp;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    invoke-virtual {p1, v0}, Lsp;->a(Ljava/lang/String;)Landroidx/fragment/app/o;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p2}, Landroidx/preference/Preference;->d()Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/fragment/app/o;->setArguments(Landroid/os/Bundle;)V

    :cond_2
    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/y;->G()I

    move-result p2

    if-lez p2, :cond_5

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p2

    iget-object v0, p2, Landroidx/fragment/app/y;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_4

    iget-object p2, p2, Landroidx/fragment/app/y;->h:Landroidx/fragment/app/a;

    if-eqz p2, :cond_3

    goto :goto_0

    :cond_3
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0

    :cond_4
    iget-object p2, p2, Landroidx/fragment/app/y;->d:Ljava/util/ArrayList;

    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/fragment/app/a;

    :goto_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object v0

    iget p2, p2, Landroidx/fragment/app/a;->v:I

    invoke-virtual {v0, p2, v4}, Landroidx/fragment/app/y;->R(IZ)V

    :cond_5
    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroidx/fragment/app/a;

    invoke-direct {v0, p2}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/y;)V

    iput-boolean v7, v0, Leq;->r:Z

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v5, p1, v6}, Leq;->d(ILandroidx/fragment/app/o;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->g()Ltd0;

    move-result-object p1

    invoke-virtual {p1}, Ltd0;->d()Z

    move-result p1

    if-eqz p1, :cond_6

    iput v3, v0, Leq;->h:I

    :cond_6
    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->g()Ltd0;

    move-result-object p0

    invoke-virtual {p0}, Ltd0;->e()V

    invoke-virtual {v0}, Landroidx/fragment/app/a;->g()I

    return v7

    :cond_7
    invoke-virtual {p1}, Landroidx/fragment/app/o;->getId()I

    move-result p1

    if-ne p1, v5, :cond_9

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/y;->I()Lsp;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, v0}, Lsp;->a(Ljava/lang/String;)Landroidx/fragment/app/o;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Landroidx/preference/Preference;->d()Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/fragment/app/o;->setArguments(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Landroidx/fragment/app/a;

    invoke-direct {p2, p0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/y;)V

    iput-boolean v7, p2, Leq;->r:Z

    invoke-virtual {p2, v5, p1, v6}, Leq;->d(ILandroidx/fragment/app/o;Ljava/lang/String;)V

    iput v3, p2, Leq;->h:I

    iget-boolean p0, p2, Leq;->j:Z

    if-eqz p0, :cond_8

    iput-boolean v7, p2, Leq;->i:Z

    iput-object v6, p2, Leq;->k:Ljava/lang/String;

    invoke-virtual {p2}, Landroidx/fragment/app/a;->g()I

    return v7

    :cond_8
    const-string p0, "This FragmentTransaction is not allowed to be added to the back stack."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    :cond_9
    return v4
.end method

.method public final onAttach(Landroid/content/Context;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-super {p0, p1}, Landroidx/fragment/app/o;->onAttach(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getParentFragmentManager()Landroidx/fragment/app/y;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroidx/fragment/app/a;

    invoke-direct {v0, p1}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/y;)V

    invoke-virtual {v0, p0}, Landroidx/fragment/app/a;->j(Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;)Landroidx/fragment/app/a;

    invoke-virtual {v0}, Landroidx/fragment/app/a;->g()I

    return-void
.end method

.method public final onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Ltd0;

    invoke-virtual {p1}, Landroid/view/LayoutInflater;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Ltd0;-><init>(Landroid/content/Context;)V

    const p3, 0x7f0901b7

    invoke-virtual {p2, p3}, Landroid/view/View;->setId(I)V

    new-instance p3, Landroidx/fragment/app/FragmentContainerView;

    invoke-virtual {p1}, Landroid/view/LayoutInflater;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p3, v0}, Landroidx/fragment/app/FragmentContainerView;-><init>(Landroid/content/Context;)V

    const v0, 0x7f0901b6

    invoke-virtual {p3, v0}, Landroid/view/View;->setId(I)V

    new-instance v1, Lpd0;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070462

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-direct {v1, v2}, Lpd0;-><init>(I)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a0049

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    int-to-float v2, v2

    iput v2, v1, Lpd0;->a:F

    invoke-virtual {p2, p3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p3, Landroidx/fragment/app/FragmentContainerView;

    invoke-virtual {p1}, Landroid/view/LayoutInflater;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p3, p1}, Landroidx/fragment/app/FragmentContainerView;-><init>(Landroid/content/Context;)V

    const p1, 0x7f0901b5

    invoke-virtual {p3, p1}, Landroid/view/View;->setId(I)V

    new-instance p1, Lpd0;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070461

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-direct {p1, v1}, Lpd0;-><init>(I)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0048

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-float v1, v1

    iput v1, p1, Lpd0;->a:F

    invoke-virtual {p2, p3, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/fragment/app/y;->C(I)Landroidx/fragment/app/o;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->i()Lcom/fastemulator/gba/settings/EmulatorSettings$HeaderFragment;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p3, Landroidx/fragment/app/a;

    invoke-direct {p3, p0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/y;)V

    const/4 p0, 0x1

    iput-boolean p0, p3, Leq;->r:Z

    const/4 v1, 0x0

    invoke-virtual {p3, v0, p1, v1, p0}, Landroidx/fragment/app/a;->c(ILandroidx/fragment/app/o;Ljava/lang/String;I)V

    invoke-virtual {p3}, Landroidx/fragment/app/a;->g()I

    :cond_0
    const/4 p0, 0x3

    invoke-virtual {p2, p0}, Ltd0;->setLockMode(I)V

    return-object p2
.end method

.method public final onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-super {p0, p1, p2}, Landroidx/fragment/app/o;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    new-instance p1, Lq50;

    invoke-direct {p1, p0}, Lq50;-><init>(Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;)V

    iput-object p1, p0, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->c:Lq50;

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->g()Ltd0;

    move-result-object p1

    sget-object p2, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {p1}, Landroid/view/View;->isLaidOut()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->isLayoutRequested()Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p1, p0, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->c:Lq50;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->g()Ltd0;

    move-result-object p2

    iget-boolean p2, p2, Ltd0;->i:Z

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->g()Ltd0;

    move-result-object p2

    invoke-virtual {p2}, Ltd0;->d()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/y;->G()I

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Lo20;->e(Z)V

    goto :goto_1

    :cond_1
    new-instance p2, Lr50;

    invoke-direct {p2, p0}, Lr50;-><init>(Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :goto_1
    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p1

    new-instance p2, Lp50;

    invoke-direct {p2, p0}, Lp50;-><init>(Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;)V

    iget-object p1, p1, Landroidx/fragment/app/y;->o:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p1

    instance-of p2, p1, Ly20;

    if-eqz p2, :cond_2

    check-cast p1, Ly20;

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    :goto_2
    if-eqz p1, :cond_3

    invoke-interface {p1}, Ly20;->getOnBackPressedDispatcher()Lx20;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getViewLifecycleOwner()Luv;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->c:Lq50;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, p2, p0}, Lx20;->a(Luv;Lo20;)V

    :cond_3
    return-void
.end method

.method public final onViewStateRestored(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroidx/fragment/app/o;->onViewStateRestored(Landroid/os/Bundle;)V

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->h()Landroidx/fragment/app/o;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroidx/fragment/app/a;

    invoke-direct {v0, p0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/y;)V

    const/4 p0, 0x1

    iput-boolean p0, v0, Leq;->r:Z

    const p0, 0x7f0901b5

    const/4 v1, 0x0

    invoke-virtual {v0, p0, p1, v1}, Leq;->d(ILandroidx/fragment/app/o;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroidx/fragment/app/a;->g()I

    :cond_0
    return-void
.end method
