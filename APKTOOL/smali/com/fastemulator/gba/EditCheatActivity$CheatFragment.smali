.class public Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;
.super Ll50;
.source "MyBoy"

# interfaces
.implements Le50;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fastemulator/gba/EditCheatActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CheatFragment"
.end annotation


# instance fields
.field public I:Landroidx/preference/ListPreference;

.field public J:Landroidx/preference/EditTextPreference;

.field public K:Landroidx/preference/EditTextPreference;

.field public q:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ll50;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)Z
    .locals 0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->q:Z

    return p1
.end method

.method public final h(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 3

    const v0, 0x7f130006

    invoke-virtual {p0, v0, p1}, Ll50;->k(ILjava/lang/String;)V

    const-string p1, "cheatType"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/ListPreference;

    iput-object v0, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->I:Landroidx/preference/ListPreference;

    const-string v0, "cheatName"

    invoke-virtual {p0, v0}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/EditTextPreference;

    iput-object v1, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->J:Landroidx/preference/EditTextPreference;

    const-string v1, "cheatCode"

    invoke-virtual {p0, v1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Landroidx/preference/EditTextPreference;

    iput-object v2, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->K:Landroidx/preference/EditTextPreference;

    if-eqz p2, :cond_0

    const-string v2, "cheatModified"

    invoke-virtual {p2, v2}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->q:Z

    iget-object v2, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->I:Landroidx/preference/ListPreference;

    invoke-virtual {p2, p1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroidx/preference/ListPreference;->F(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->J:Landroidx/preference/EditTextPreference;

    invoke-virtual {p2, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/EditTextPreference;->D(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->K:Landroidx/preference/EditTextPreference;

    invoke-virtual {p2, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/preference/EditTextPreference;->D(Ljava/lang/String;)V

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireActivity()Landroidx/fragment/app/t;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    if-eqz p1, :cond_1

    iget-object v1, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->I:Landroidx/preference/ListPreference;

    invoke-virtual {v1, p1}, Landroidx/preference/ListPreference;->F(Ljava/lang/String;)V

    :cond_1
    if-eqz v0, :cond_2

    iget-object p1, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->J:Landroidx/preference/EditTextPreference;

    invoke-virtual {p1, v0}, Landroidx/preference/EditTextPreference;->D(Ljava/lang/String;)V

    :cond_2
    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->K:Landroidx/preference/EditTextPreference;

    sget v0, Lcom/fastemulator/gba/EditCheatActivity;->f:I

    array-length v0, p2

    if-nez v0, :cond_3

    const/4 p2, 0x0

    goto :goto_1

    :cond_3
    array-length v0, p2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_4

    aget-object p2, p2, v1

    goto :goto_1

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v1, p2, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    array-length v1, p2

    if-ge v2, v1, :cond_5

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, p2, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-virtual {p1, p2}, Landroidx/preference/EditTextPreference;->D(Ljava/lang/String;)V

    :cond_6
    :goto_2
    iget-object p1, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->J:Landroidx/preference/EditTextPreference;

    new-instance p2, Lq;

    const/16 v0, 0xd

    invoke-direct {p2, v0}, Lq;-><init>(I)V

    iput-object p2, p1, Landroidx/preference/EditTextPreference;->u0:Lq;

    iget-object p2, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->K:Landroidx/preference/EditTextPreference;

    new-instance v0, Lq;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Lq;-><init>(I)V

    iput-object v0, p2, Landroidx/preference/EditTextPreference;->u0:Lq;

    iget-object v0, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->I:Landroidx/preference/ListPreference;

    iput-object p0, v0, Landroidx/preference/Preference;->i:Le50;

    iput-object p0, p1, Landroidx/preference/Preference;->i:Le50;

    iput-object p0, p2, Landroidx/preference/Preference;->i:Le50;

    return-void
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Ll50;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "cheatModified"

    iget-boolean v1, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->q:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->I:Landroidx/preference/ListPreference;

    iget-object v0, v0, Landroidx/preference/ListPreference;->v0:Ljava/lang/String;

    const-string v1, "cheatType"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->J:Landroidx/preference/EditTextPreference;

    iget-object v0, v0, Landroidx/preference/EditTextPreference;->t0:Ljava/lang/String;

    const-string v1, "cheatName"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/fastemulator/gba/EditCheatActivity$CheatFragment;->K:Landroidx/preference/EditTextPreference;

    iget-object p0, p0, Landroidx/preference/EditTextPreference;->t0:Ljava/lang/String;

    const-string v0, "cheatCode"

    invoke-virtual {p1, v0, p0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
