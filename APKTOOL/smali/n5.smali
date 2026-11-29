.class public Ln5;
.super Lmd;
.source "MyBoy"

# interfaces
.implements Lm4;


# instance fields
.field private mDelegate:Lx4;

.field private final mKeyDispatcher:Lxu;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 4

    const/4 v0, 0x1

    const v1, 0x7f0401af

    if-nez p2, :cond_0

    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-virtual {v3, v1, v2, v0}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v2, v2, Landroid/util/TypedValue;->resourceId:I

    goto :goto_0

    :cond_0
    move v2, p2

    :goto_0
    invoke-direct {p0, p1, v2}, Lmd;-><init>(Landroid/content/Context;I)V

    new-instance v2, Lm5;

    invoke-direct {v2, p0}, Lm5;-><init>(Ln5;)V

    iput-object v2, p0, Ln5;->mKeyDispatcher:Lxu;

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object p0

    if-nez p2, :cond_1

    new-instance p2, Landroid/util/TypedValue;

    invoke-direct {p2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    invoke-virtual {p1, v1, p2, v0}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget p2, p2, Landroid/util/TypedValue;->resourceId:I

    :cond_1
    move-object p1, p0

    check-cast p1, Ll5;

    iput p2, p1, Ll5;->s0:I

    invoke-virtual {p0}, Lx4;->d()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lmd;-><init>(Landroid/content/Context;I)V

    new-instance p1, Lm5;

    invoke-direct {p1, p0}, Lm5;-><init>(Ln5;)V

    iput-object p1, p0, Ln5;->mKeyDispatcher:Lxu;

    invoke-virtual {p0, p2}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {p0, p3}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method


# virtual methods
.method public addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 2

    invoke-virtual {p0}, Lmd;->initializeViewTreeOwners()V

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object p0

    check-cast p0, Ll5;

    invoke-virtual {p0}, Ll5;->u()V

    iget-object v0, p0, Ll5;->Z:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Ll5;->L:Lf5;

    iget-object p0, p0, Ll5;->K:Landroid/view/Window;

    invoke-virtual {p0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p0

    invoke-virtual {p1, p0}, Lf5;->a(Landroid/view/Window$Callback;)V

    return-void
.end method

.method public dismiss()V
    .locals 0

    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object p0

    invoke-virtual {p0}, Lx4;->e()V

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Ln5;->mKeyDispatcher:Lxu;

    invoke-static {v1, v0, p0, p1}, Lv90;->m(Lxu;Landroid/view/View;Landroid/view/Window$Callback;Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public findViewById(I)Landroid/view/View;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(I)TT;"
        }
    .end annotation

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object p0

    check-cast p0, Ll5;

    invoke-virtual {p0}, Ll5;->u()V

    iget-object p0, p0, Ll5;->K:Landroid/view/Window;

    invoke-virtual {p0, p1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public getDelegate()Lx4;
    .locals 3

    iget-object v0, p0, Ln5;->mDelegate:Lx4;

    if-nez v0, :cond_0

    sget-object v0, Lx4;->c:Lv4;

    new-instance v0, Ll5;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-direct {v0, v1, v2, p0, p0}, Ll5;-><init>(Landroid/content/Context;Landroid/view/Window;Lm4;Ljava/lang/Object;)V

    iput-object v0, p0, Ln5;->mDelegate:Lx4;

    :cond_0
    return-object v0
.end method

.method public getSupportActionBar()Li1;
    .locals 0

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object p0

    check-cast p0, Ll5;

    invoke-virtual {p0}, Ll5;->z()V

    iget-object p0, p0, Ll5;->N:Lpo0;

    return-object p0
.end method

.method public invalidateOptionsMenu()V
    .locals 0

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object p0

    invoke-virtual {p0}, Lx4;->b()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object v0

    invoke-virtual {v0}, Lx4;->a()V

    invoke-super {p0, p1}, Lmd;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object p0

    invoke-virtual {p0}, Lx4;->d()V

    return-void
.end method

.method public onStop()V
    .locals 1

    invoke-super {p0}, Lmd;->onStop()V

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object p0

    check-cast p0, Ll5;

    invoke-virtual {p0}, Ll5;->z()V

    iget-object p0, p0, Ll5;->N:Lpo0;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lpo0;->t:Z

    iget-object p0, p0, Lpo0;->s:Ljn0;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljn0;->a()V

    :cond_0
    return-void
.end method

.method public onSupportActionModeFinished(Lf2;)V
    .locals 0

    return-void
.end method

.method public onSupportActionModeStarted(Lf2;)V
    .locals 0

    return-void
.end method

.method public onWindowStartingSupportActionMode(Le2;)Lf2;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public setContentView(I)V
    .locals 0

    invoke-virtual {p0}, Lmd;->initializeViewTreeOwners()V

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object p0

    invoke-virtual {p0, p1}, Lx4;->h(I)V

    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lmd;->initializeViewTreeOwners()V

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object p0

    invoke-virtual {p0, p1}, Lx4;->i(Landroid/view/View;)V

    return-void
.end method

.method public setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    invoke-virtual {p0}, Lmd;->initializeViewTreeOwners()V

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lx4;->j(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setTitle(I)V
    .locals 1

    invoke-super {p0, p1}, Landroid/app/Dialog;->setTitle(I)V

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lx4;->k(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object p0

    invoke-virtual {p0, p1}, Lx4;->k(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public superDispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Dialog;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public supportRequestWindowFeature(I)Z
    .locals 0

    invoke-virtual {p0}, Ln5;->getDelegate()Lx4;

    move-result-object p0

    invoke-virtual {p0, p1}, Lx4;->g(I)Z

    move-result p0

    return p0
.end method
