.class public Lcom/fastemulator/gba/settings/EmulatorSettings$ShaderListPreferenceDialog;
.super Lzw;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fastemulator/gba/settings/EmulatorSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ShaderListPreferenceDialog"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lzw;-><init>()V

    return-void
.end method


# virtual methods
.method public final k(Lf3;)V
    .locals 2

    invoke-virtual {p0}, Li50;->h()Landroidx/preference/DialogPreference;

    move-result-object v0

    check-cast v0, Landroidx/preference/ListPreference;

    iget-object v0, v0, Landroidx/preference/ListPreference;->t0:[Ljava/lang/CharSequence;

    array-length v0, v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    new-instance v0, Ldm;

    invoke-direct {v0, p0, v1}, Ldm;-><init>(Landroidx/fragment/app/i;I)V

    const v1, 0x7f1000bc

    invoke-virtual {p1, v1, v0}, Lf3;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Lf3;

    :cond_0
    invoke-super {p0, p1}, Lzw;->k(Lf3;)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 10

    if-nez p1, :cond_5

    invoke-virtual {p0}, Li50;->h()Landroidx/preference/DialogPreference;

    move-result-object v0

    check-cast v0, Landroidx/preference/ListPreference;

    const-string v1, "array"

    const-string v2, "com.fastemulator.shaderpack"

    iget-object v3, v0, Landroidx/preference/Preference;->c:Landroid/content/Context;

    const/4 v4, 0x0

    :try_start_0
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "shaders"

    invoke-virtual {v5, v6, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object v6
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object v6, v4

    goto :goto_1

    :cond_0
    move-object v6, v4

    :goto_0
    :try_start_1
    const-string v7, "shader_names"

    invoke-virtual {v5, v7, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v5, v1}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object v4
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    :goto_1
    const v1, 0x7f1001b2

    const-string v2, "none"

    const/4 v5, 0x0

    const/4 v7, 0x1

    if-nez v6, :cond_2

    new-array v4, v7, [Ljava/lang/CharSequence;

    aput-object v2, v4, v5

    new-array v2, v7, [Ljava/lang/CharSequence;

    invoke-virtual {v3, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    aput-object v1, v2, v5

    goto :goto_2

    :cond_2
    if-eqz v4, :cond_3

    array-length v8, v4

    array-length v9, v6

    if-eq v8, v9, :cond_4

    :cond_3
    move-object v4, v6

    :cond_4
    array-length v8, v6

    add-int/2addr v8, v7

    new-array v8, v8, [Ljava/lang/CharSequence;

    aput-object v2, v8, v5

    array-length v2, v6

    invoke-static {v6, v5, v8, v7, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v2, v4

    add-int/2addr v2, v7

    new-array v2, v2, [Ljava/lang/CharSequence;

    invoke-virtual {v3, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    aput-object v1, v2, v5

    array-length v1, v4

    invoke-static {v4, v5, v2, v7, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v4, v8

    :goto_2
    iput-object v4, v0, Landroidx/preference/ListPreference;->u0:[Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroidx/preference/ListPreference;->E([Ljava/lang/CharSequence;)V

    :cond_5
    invoke-super {p0, p1}, Lzw;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method
