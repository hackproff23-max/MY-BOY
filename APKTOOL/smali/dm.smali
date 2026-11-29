.class public final synthetic Ldm;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Landroidx/fragment/app/i;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/i;I)V
    .locals 0

    iput p2, p0, Ldm;->c:I

    iput-object p1, p0, Ldm;->d:Landroidx/fragment/app/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget p1, p0, Ldm;->c:I

    const/4 p2, 0x0

    iget-object p0, p0, Ldm;->d:Landroidx/fragment/app/i;

    packed-switch p1, :pswitch_data_0

    check-cast p0, Lcom/fastemulator/gba/RomListActivity$a;

    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p2, "package:com.android.externalstorage"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    :try_start_0
    invoke-virtual {p0, p1}, Landroidx/fragment/app/o;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void

    :pswitch_0
    check-cast p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment$ResetMappingsDialog;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireParentFragment()Landroidx/fragment/app/o;

    move-result-object p0

    check-cast p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/fastemulator/gba/settings/EmulatorSettings;->i()Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->Q:[I

    goto :goto_1

    :cond_0
    sget-object p1, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->P:[I

    :goto_1
    array-length v0, p1

    if-ge p2, v0, :cond_1

    iget-object v0, p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->J:[Lcom/fastemulator/gba/settings/KeyMappingPreference;

    aget-object v0, v0, p2

    aget v1, p1, p2

    invoke-virtual {v0, v1}, Lcom/fastemulator/gba/settings/KeyMappingPreference;->D(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->q:Z

    sput-boolean p1, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->L:Z

    return-void

    :pswitch_1
    check-cast p0, Lcom/fastemulator/gba/settings/EmulatorSettings$ShaderListPreferenceDialog;

    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.VIEW"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p2, "market://details?id=com.fastemulator.shaderpack"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    :try_start_1
    invoke-virtual {p0, p1}, Landroidx/fragment/app/o;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void

    :pswitch_2
    check-cast p0, Lcom/fastemulator/gba/settings/EmulatorSettings$ConfirmSyncOnDialog;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireParentFragment()Landroidx/fragment/app/o;

    move-result-object p0

    check-cast p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;

    iget-object p1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->I:Landroidx/preference/TwoStatePreference;

    const v0, 0x7f100058

    iget-object v1, p1, Landroidx/preference/Preference;->c:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/TwoStatePreference;->E(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->I:Landroidx/preference/TwoStatePreference;

    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->x(Z)V

    new-instance p1, Lg10;

    invoke-direct {p1}, Lex;-><init>()V

    new-instance p2, Lem;

    const/4 v0, 0x3

    invoke-direct {p2, p0, v0}, Lem;-><init>(Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;I)V

    invoke-virtual {p1, p0, p2}, Lex;->d(Luv;Ll20;)V

    iget-object p2, p0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;->q:Landroid/content/SharedPreferences;

    const-string v0, "syncAccount"

    const/4 v1, 0x0

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p0

    sget-object v0, Lrg0;->f:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAccountCredential;->usingOAuth2(Landroid/content/Context;Ljava/util/Collection;)Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAccountCredential;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAccountCredential;->setSelectedAccountName(Ljava/lang/String;)Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAccountCredential;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    new-instance v0, Lu4;

    const/4 v1, 0x6

    invoke-direct {v0, v1, p0, p1}, Lu4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
