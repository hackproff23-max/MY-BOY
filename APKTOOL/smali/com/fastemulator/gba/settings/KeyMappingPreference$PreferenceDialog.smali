.class public Lcom/fastemulator/gba/settings/KeyMappingPreference$PreferenceDialog;
.super Li50;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fastemulator/gba/settings/KeyMappingPreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PreferenceDialog"
.end annotation


# instance fields
.field public q:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Li50;-><init>()V

    return-void
.end method


# virtual methods
.method public final j(Z)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Li50;->h()Landroidx/preference/DialogPreference;

    move-result-object p1

    iget v0, p0, Lcom/fastemulator/gba/settings/KeyMappingPreference$PreferenceDialog;->q:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/Preference;->a(Ljava/io/Serializable;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Li50;->h()Landroidx/preference/DialogPreference;

    move-result-object p1

    check-cast p1, Lcom/fastemulator/gba/settings/KeyMappingPreference;

    iget p0, p0, Lcom/fastemulator/gba/settings/KeyMappingPreference$PreferenceDialog;->q:I

    invoke-virtual {p1, p0}, Lcom/fastemulator/gba/settings/KeyMappingPreference;->D(I)V

    :cond_0
    return-void
.end method

.method public final k(Lf3;)V
    .locals 3

    invoke-virtual {p0}, Li50;->h()Landroidx/preference/DialogPreference;

    move-result-object v0

    iget-object v0, v0, Landroidx/preference/Preference;->p:Ljava/lang/CharSequence;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const v0, 0x7f100186

    invoke-virtual {p0, v0, v1}, Landroidx/fragment/app/o;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lf3;->setMessage(Ljava/lang/CharSequence;)Lf3;

    const v0, 0x7f100059

    invoke-virtual {p1, v0, p0}, Lf3;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lf3;

    new-instance v0, Lyu;

    invoke-direct {v0, p0}, Lyu;-><init>(Lcom/fastemulator/gba/settings/KeyMappingPreference$PreferenceDialog;)V

    invoke-virtual {p1, v0}, Lf3;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Lf3;

    return-void
.end method

.method public final onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroidx/fragment/app/o;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroidx/fragment/app/i;->requireDialog()Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/high16 p1, 0x20000

    invoke-virtual {p0, p1}, Landroid/view/Window;->clearFlags(I)V

    return-void
.end method
