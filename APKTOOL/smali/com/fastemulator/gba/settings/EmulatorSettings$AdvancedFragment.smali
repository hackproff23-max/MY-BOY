.class public Lcom/fastemulator/gba/settings/EmulatorSettings$AdvancedFragment;
.super Ll50;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fastemulator/gba/settings/EmulatorSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AdvancedFragment"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ll50;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 3

    const p2, 0x7f130008

    invoke-virtual {p0, p2, p1}, Ll50;->k(ILjava/lang/String;)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lt50;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string p2, "biosUri"

    invoke-virtual {p0, p2}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object v0

    new-instance v1, Lcm;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p0, p1}, Lcm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, v0, Landroidx/preference/Preference;->j:Lf50;

    const/4 v1, 0x0

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-static {p2, p1}, Lv90;->r(Landroid/content/ContentResolver;Landroid/net/Uri;)Lrn;

    move-result-object p1

    iget-object p1, p1, Lrn;->c:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroidx/preference/Preference;->z(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const p1, 0x7f1000bd

    iget-object p2, v0, Landroidx/preference/Preference;->c:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/preference/Preference;->z(Ljava/lang/CharSequence;)V

    :cond_0
    :goto_0
    const-string p1, "resetAdvancedSettings"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    new-instance p2, Le9;

    const/4 v0, 0x2

    invoke-direct {p2, p0, v0}, Le9;-><init>(Ljava/lang/Object;I)V

    iput-object p2, p1, Landroidx/preference/Preference;->j:Lf50;

    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    const-string v0, "biosUri"

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    :try_start_0
    invoke-static {p2, p1}, Lv90;->r(Landroid/content/ContentResolver;Landroid/net/Uri;)Lrn;

    move-result-object p3

    new-instance v2, Lq;

    const/16 v3, 0x14

    invoke-direct {v2, v3}, Lq;-><init>(I)V

    invoke-static {p2, p3, v2}, Lv90;->G(Landroid/content/ContentResolver;Lrn;Lq;)Ljava/io/InputStream;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {p2, p1, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lt50;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0, v0}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    iget-object p2, p3, Lrn;->c:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->z(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    invoke-virtual {p0, v0}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p0

    const p1, 0x7f1000bd

    iget-object p2, p0, Landroidx/preference/Preference;->c:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->z(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method
