.class public final synthetic Lem;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Le50;
.implements Lf50;
.implements Ll20;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;I)V
    .locals 0

    iput p2, p0, Lem;->c:I

    iput-object p1, p0, Lem;->d:Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)Z
    .locals 1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object p0, p0, Lem;->d:Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->m()V

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object p1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->J:Lsg0;

    if-nez p1, :cond_1

    new-instance p1, Lsg0;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lsg0;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->J:Lsg0;

    :cond_1
    invoke-virtual {p1}, Lsg0;->b()V

    const/4 p0, 0x1

    return p0
.end method

.method public c(Landroidx/preference/Preference;)V
    .locals 5

    iget p1, p0, Lem;->c:I

    iget-object p0, p0, Lem;->d:Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;

    packed-switch p1, :pswitch_data_0

    const-string p1, "document"

    const-string v0, "com.fastemulator.gba.documents"

    const-string v1, "android.intent.category.DEFAULT"

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p0

    sget-object v2, Lcom/fastemulator/gba/UserDocumentsProvider;->d:[Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v2, 0xc2

    :try_start_0
    const-string v3, "android.intent.action.VIEW"

    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {v0, p1}, Landroid/provider/DocumentsContract;->buildRootUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {v4, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :try_start_1
    const-string v3, "android.provider.action.BROWSE"

    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {v0, p1}, Landroid/provider/DocumentsContract;->buildRootUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {v4, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_0
    return-void

    :pswitch_0
    new-instance p1, Lcom/fastemulator/gba/settings/ImportConfigDialog;

    invoke-direct {p1}, Lcom/fastemulator/gba/settings/ImportConfigDialog;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getChildFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public p(Ljava/lang/Object;)V
    .locals 4

    check-cast p1, Ljava/lang/Exception;

    iget-object p0, p0, Lem;->d:Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->l()V

    return-void

    :cond_0
    instance-of v0, p1, Lcom/google/android/gms/auth/UserRecoverableAuthException;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Lcom/google/android/gms/auth/UserRecoverableAuthException;

    invoke-virtual {v0}, Lcom/google/android/gms/auth/UserRecoverableAuthException;->getIntent()Landroid/content/Intent;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    instance-of v2, p1, Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;

    if-eqz v2, :cond_2

    check-cast p1, Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;

    invoke-virtual {p1}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;->getIntent()Landroid/content/Intent;

    move-result-object v0

    :cond_2
    if-nez v0, :cond_3

    iget-object p1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->I:Landroidx/preference/TwoStatePreference;

    iget-object v0, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->q:Landroid/content/SharedPreferences;

    const-string v2, "syncAccount"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const v0, 0x7f100057

    invoke-virtual {p0, v0, v2}, Landroidx/fragment/app/o;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/TwoStatePreference;->E(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->I:Landroidx/preference/TwoStatePreference;

    invoke-virtual {p0, v1}, Landroidx/preference/Preference;->x(Z)V

    return-void

    :cond_3
    const/4 p1, 0x3

    invoke-virtual {p0, v0, p1}, Landroidx/fragment/app/o;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
