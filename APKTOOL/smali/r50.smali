.class public final Lr50;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic a:Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr50;->a:Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object p0, p0, Lr50;->a:Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;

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

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/y;->G()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {p1, p0}, Lo20;->e(Z)V

    return-void
.end method
