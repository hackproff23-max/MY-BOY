.class public Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;
.super Ll50;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fastemulator/gba/settings/EmulatorSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MiscFragment"
.end annotation


# instance fields
.field public I:Landroidx/preference/TwoStatePreference;

.field public J:Lsg0;

.field public q:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ll50;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 2

    const p2, 0x7f13000c

    invoke-virtual {p0, p2, p1}, Ll50;->k(ILjava/lang/String;)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lt50;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->q:Landroid/content/SharedPreferences;

    const-string p1, "enableSyncNew"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/TwoStatePreference;

    iput-object p1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->I:Landroidx/preference/TwoStatePreference;

    iget-object p2, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->q:Landroid/content/SharedPreferences;

    const-string v0, "syncAccount"

    const/4 v1, 0x0

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/preference/TwoStatePreference;->F(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->I:Landroidx/preference/TwoStatePreference;

    new-instance p2, Lem;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lem;-><init>(Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;I)V

    iput-object p2, p1, Landroidx/preference/Preference;->i:Le50;

    const-string p1, "importConfig"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    new-instance p2, Lem;

    const/4 v0, 0x1

    invoke-direct {p2, p0, v0}, Lem;-><init>(Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;I)V

    iput-object p2, p1, Landroidx/preference/Preference;->j:Lf50;

    const-string p1, "openAppFolder"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    new-instance p2, Lem;

    const/4 v0, 0x2

    invoke-direct {p2, p0, v0}, Lem;-><init>(Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;I)V

    iput-object p2, p1, Landroidx/preference/Preference;->j:Lf50;

    return-void
.end method

.method public final l()V
    .locals 4

    iget-object v0, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->q:Landroid/content/SharedPreferences;

    const-string v1, "syncAccount"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->I:Landroidx/preference/TwoStatePreference;

    invoke-virtual {v1, v0}, Landroidx/preference/TwoStatePreference;->F(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->I:Landroidx/preference/TwoStatePreference;

    const v2, 0x7f100093

    iget-object v3, v1, Landroidx/preference/Preference;->c:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/TwoStatePreference;->E(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->I:Landroidx/preference/TwoStatePreference;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/preference/TwoStatePreference;->D(Z)V

    iget-object v1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->I:Landroidx/preference/TwoStatePreference;

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->x(Z)V

    iget-object v1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->J:Lsg0;

    if-nez v1, :cond_0

    new-instance v1, Lsg0;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lsg0;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->J:Lsg0;

    :cond_0
    invoke-virtual {v1, v0}, Lsg0;->c(Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/fastemulator/gba/settings/SyncStatusDialogActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroidx/fragment/app/o;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public final m()V
    .locals 4

    invoke-static {}, Lcom/google/android/gms/common/GoogleApiAvailability;->getInstance()Lcom/google/android/gms/common/GoogleApiAvailability;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/GoogleApiAvailability;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result v1

    if-nez v1, :cond_1

    new-instance v0, Lcom/google/android/gms/common/AccountPicker$AccountChooserOptions$Builder;

    invoke-direct {v0}, Lcom/google/android/gms/common/AccountPicker$AccountChooserOptions$Builder;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/fastemulator/gba/settings/EmulatorSettings;->d:I

    invoke-static {v1}, Lt50;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "syncAccount"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.google"

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v3, Lrg0;->f:[Ljava/lang/String;

    new-instance v3, Landroid/accounts/Account;

    invoke-direct {v3, v1, v2}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v0, v3}, Lcom/google/android/gms/common/AccountPicker$AccountChooserOptions$Builder;->setSelectedAccount(Landroid/accounts/Account;)Lcom/google/android/gms/common/AccountPicker$AccountChooserOptions$Builder;

    move-result-object v0

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/AccountPicker$AccountChooserOptions$Builder;->setAllowableAccountsTypes(Ljava/util/List;)Lcom/google/android/gms/common/AccountPicker$AccountChooserOptions$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/AccountPicker$AccountChooserOptions$Builder;->build()Lcom/google/android/gms/common/AccountPicker$AccountChooserOptions;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/common/AccountPicker;->newChooseAccountIntent(Lcom/google/android/gms/common/AccountPicker$AccountChooserOptions;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroidx/fragment/app/o;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_1
    const/4 v2, 0x2

    invoke-virtual {v0, p0, v1, v2}, Lcom/google/android/gms/common/GoogleApiAvailability;->getErrorDialog(Landroidx/fragment/app/o;II)Landroid/app/Dialog;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    :cond_2
    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    const/4 v0, 0x0

    const-string v1, "syncAccount"

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-eq p1, v3, :cond_3

    const/4 p3, 0x2

    if-eq p1, p3, :cond_2

    const/4 p3, 0x3

    if-eq p1, p3, :cond_0

    goto :goto_0

    :cond_0
    if-ne p2, v2, :cond_1

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->l()V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->I:Landroidx/preference/TwoStatePreference;

    iget-object p2, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->q:Landroid/content/SharedPreferences;

    invoke-interface {p2, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-array p3, v3, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p2, p3, v0

    const p2, 0x7f100057

    invoke-virtual {p0, p2, p3}, Landroidx/fragment/app/o;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/preference/TwoStatePreference;->E(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->I:Landroidx/preference/TwoStatePreference;

    invoke-virtual {p0, v3}, Landroidx/preference/Preference;->x(Z)V

    return-void

    :cond_2
    if-ne p2, v2, :cond_4

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->m()V

    return-void

    :cond_3
    if-ne p2, v2, :cond_4

    iget-object p1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->q:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "authAccount"

    invoke-virtual {p3, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance p1, Lcom/fastemulator/gba/settings/EmulatorSettings$ConfirmSyncOnDialog;

    invoke-direct {p1}, Lcom/fastemulator/gba/settings/EmulatorSettings$ConfirmSyncOnDialog;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    invoke-virtual {p1, p0, v0}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public final onDestroy()V
    .locals 2

    invoke-super {p0}, Landroidx/fragment/app/o;->onDestroy()V

    iget-object v0, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->J:Lsg0;

    if-eqz v0, :cond_0

    iget-object v1, v0, Lsg0;->c:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->J:Lsg0;

    :cond_0
    return-void
.end method
