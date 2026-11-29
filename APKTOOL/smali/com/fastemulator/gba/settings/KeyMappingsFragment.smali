.class public Lcom/fastemulator/gba/settings/KeyMappingsFragment;
.super Ll50;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fastemulator/gba/settings/KeyMappingsFragment$ResetMappingsDialog;
    }
.end annotation


# static fields
.field public static L:Z

.field public static final M:[I

.field public static final N:[I

.field public static final O:[I

.field public static final P:[I

.field public static final Q:[I

.field public static final R:[Ljava/lang/String;

.field public static final S:[I


# instance fields
.field public I:Ljava/io/File;

.field public final J:[Lcom/fastemulator/gba/settings/KeyMappingPreference;

.field public final K:Le9;

.field public q:Z


# direct methods
.method static constructor <clinit>()V
    .locals 34

    const/16 v0, 0x1e

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->M:[I

    const/16 v2, 0x19

    array-length v3, v1

    const/16 v4, 0xa

    const/16 v5, 0xe

    const/16 v6, 0x18

    filled-new-array {v4, v5, v6, v2, v3}, [I

    move-result-object v2

    sput-object v2, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->N:[I

    const v2, 0x7f100051

    const v3, 0x7f1001b4

    const v4, 0x7f1001dc

    const v5, 0x7f10005e

    filled-new-array {v4, v5, v2, v3}, [I

    move-result-object v2

    sput-object v2, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->O:[I

    new-array v2, v0, [I

    fill-array-data v2, :array_1

    sput-object v2, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->P:[I

    new-array v3, v0, [I

    fill-array-data v3, :array_2

    sput-object v3, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->Q:[I

    const-string v32, "ss"

    const-string v33, "menu"

    const-string v4, "left"

    const-string v5, "right"

    const-string v6, "up"

    const-string v7, "down"

    const-string v8, "select"

    const-string v9, "start"

    const-string v10, "a"

    const-string v11, "b"

    const-string v12, "tl"

    const-string v13, "tr"

    const-string v14, "turbo_a"

    const-string v15, "turbo_b"

    const-string v16, "turbo_tl"

    const-string v17, "turbo_tr"

    const-string v18, "up+left"

    const-string v19, "up+right"

    const-string v20, "down+left"

    const-string v21, "down+right"

    const-string v22, "a+b"

    const-string v23, "tl+tr"

    const-string v24, "tl+a"

    const-string v25, "tl+b"

    const-string v26, "tr+a"

    const-string v27, "tr+b"

    const-string v28, "gs"

    const-string v29, "load"

    const-string v30, "save"

    const-string v31, "ff"

    filled-new-array/range {v4 .. v33}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->R:[Ljava/lang/String;

    new-array v0, v0, [I

    fill-array-data v0, :array_3

    sput-object v0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->S:[I

    array-length v1, v1

    array-length v2, v2

    if-ne v2, v1, :cond_0

    array-length v2, v3

    if-ne v2, v1, :cond_0

    array-length v2, v4

    if-ne v2, v1, :cond_0

    array-length v0, v0

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    const-string v0, "Key configurations are not consistent"

    invoke-static {v0}, Lq;->d(Ljava/lang/Object;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x20
        0x10
        0x40
        0x80
        0x4
        0x8
        0x1
        0x2
        0x200
        0x100
        0x1000
        0x2000
        0x4000
        0x8000
        0x60
        0x50
        0xa0
        0x90
        0x3
        0x300
        0x201
        0x202
        0x101
        0x102
        0x400
        0x10000
        0x20000
        0x40000
        0x80000
        0x100000
    .end array-data

    :array_1
    .array-data 4
        0x15
        0x16
        0x13
        0x14
        0x6d
        0x6c
        0x60
        0x61
        0x66
        0x67
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x52
    .end array-data

    :array_2
    .array-data 4
        0x15
        0x16
        0x13
        0x14
        0x6d
        0x6c
        0x4
        0x17
        0x66
        0x67
        0x64
        0x63
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x52
    .end array-data

    :array_3
    .array-data 4
        0x7f1000d1
        0x7f1000d6
        0x7f1000de
        0x7f1000ce
        0x7f1000d7
        0x7f1000d8
        0x7f1000c3
        0x7f1000c5
        0x7f1000c7
        0x7f1000cb
        0x7f1000d9
        0x7f1000da
        0x7f1000db
        0x7f1000dc
        0x7f1000df
        0x7f1000e0
        0x7f1000cf
        0x7f1000d0
        0x7f1000c4
        0x7f1000ca
        0x7f1000c8
        0x7f1000c9
        0x7f1000cc
        0x7f1000cd
        0x7f1000c6
        0x7f10018b
        0x7f10018c
        0x7f10009d
        0x7f1001a6
        0x7f1000d4
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ll50;-><init>()V

    const/16 v0, 0x1e

    new-array v0, v0, [Lcom/fastemulator/gba/settings/KeyMappingPreference;

    iput-object v0, p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->J:[Lcom/fastemulator/gba/settings/KeyMappingPreference;

    new-instance v0, Le9;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, Le9;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->K:Le9;

    return-void
.end method

.method public static m(Ljava/lang/String;)Ljava/io/File;
    .locals 3

    new-instance v0, Ljava/io/File;

    const-string v1, "config/keymap"

    invoke-static {v1}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".xml"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static n(Ljava/io/File;)[I
    .locals 7

    invoke-static {}, Lcom/fastemulator/gba/settings/EmulatorSettings;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->Q:[I

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->P:[I

    :goto_0
    array-length v1, v0

    new-array v2, v1, [I

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :try_start_0
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p0

    const-string v1, "UTF-8"

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    :goto_1
    const/4 v4, 0x1

    if-eq v1, v4, :cond_4

    const/4 v4, 0x2

    if-ne v1, v4, :cond_3

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v4, "key"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "name"

    const/4 v4, 0x0

    invoke-interface {p0, v4, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move v4, v3

    :goto_2
    sget-object v5, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->R:[Ljava/lang/String;

    const/16 v6, 0x1e

    if-ge v4, v6, :cond_2

    aget-object v5, v5, v4

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_1

    goto :goto_3

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, -0x1

    :goto_3
    if-ltz v4, :cond_3

    :try_start_2
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    aput v1, v2, v4
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception p0

    goto :goto_5

    :catch_0
    :cond_3
    :goto_4
    :try_start_3
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :cond_4
    :try_start_4
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_7

    :goto_5
    :try_start_5
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw p0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    :catch_1
    :goto_7
    return-object v2
.end method


# virtual methods
.method public final h(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 7

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Ll50;->d:Lt50;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroidx/preference/PreferenceScreen;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Landroidx/preference/PreferenceScreen;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->m(Lt50;)V

    sget-object p2, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->N:[I

    const/4 v2, 0x0

    aget v3, p2, v2

    invoke-virtual {p0, v0, v2, v3}, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->l(Landroidx/preference/PreferenceGroup;II)V

    move v3, v2

    :goto_0
    const/4 v4, 0x4

    if-ge v3, v4, :cond_1

    new-instance v4, Landroidx/preference/PreferenceCategory;

    invoke-direct {v4, p1, v1}, Landroidx/preference/PreferenceCategory;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    sget-object v5, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->O:[I

    aget v5, v5, v3

    invoke-virtual {v4, v5}, Landroidx/preference/Preference;->A(I)V

    iget-boolean v5, v4, Landroidx/preference/Preference;->b0:Z

    if-eqz v5, :cond_0

    iput-boolean v2, v4, Landroidx/preference/Preference;->b0:Z

    invoke-virtual {v4}, Landroidx/preference/Preference;->j()V

    :cond_0
    invoke-virtual {v0, v4}, Landroidx/preference/PreferenceGroup;->D(Landroidx/preference/Preference;)V

    aget v5, p2, v3

    add-int/lit8 v3, v3, 0x1

    aget v6, p2, v3

    invoke-virtual {p0, v4, v5, v6}, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->l(Landroidx/preference/PreferenceGroup;II)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v0}, Ll50;->j(Landroidx/preference/PreferenceScreen;)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "profile-name"

    invoke-virtual {p1, p2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_2
    if-nez v1, :cond_3

    iget-object p1, p0, Ll50;->d:Lt50;

    invoke-virtual {p1}, Lt50;->d()Landroid/content/SharedPreferences;

    move-result-object p1

    sget p2, Lcom/fastemulator/gba/settings/KeyProfilesActivity;->i:I

    const-string p2, "keyProfile"

    const-string v0, "Default"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_3
    invoke-static {v1}, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->m(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->I:Ljava/io/File;

    invoke-static {p1}, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->n(Ljava/io/File;)[I

    move-result-object p1

    :goto_1
    array-length p2, p1

    if-ge v2, p2, :cond_4

    iget-object p2, p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->J:[Lcom/fastemulator/gba/settings/KeyMappingPreference;

    aget-object p2, p2, v2

    aget v0, p1, v2

    invoke-virtual {p2, v0}, Lcom/fastemulator/gba/settings/KeyMappingPreference;->D(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method

.method public final i(Landroidx/preference/DialogPreference;)V
    .locals 3

    instance-of v0, p1, Lcom/fastemulator/gba/settings/KeyMappingPreference;

    if-eqz v0, :cond_0

    iget-object p1, p1, Landroidx/preference/Preference;->K:Ljava/lang/String;

    new-instance v0, Lcom/fastemulator/gba/settings/KeyMappingPreference$PreferenceDialog;

    invoke-direct {v0}, Lcom/fastemulator/gba/settings/KeyMappingPreference$PreferenceDialog;-><init>()V

    new-instance v1, Landroid/os/Bundle;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/os/Bundle;-><init>(I)V

    const-string v2, "key"

    invoke-virtual {v1, v2, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/o;->setArguments(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p0, p1}, Landroidx/fragment/app/o;->setTargetFragment(Landroidx/fragment/app/o;I)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getParentFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p0, p1}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-super {p0, p1}, Ll50;->i(Landroidx/preference/DialogPreference;)V

    return-void
.end method

.method public final l(Landroidx/preference/PreferenceGroup;II)V
    .locals 3

    :goto_0
    if-ge p2, p3, :cond_3

    new-instance v0, Lcom/fastemulator/gba/settings/KeyMappingPreference;

    iget-object v1, p1, Landroidx/preference/Preference;->c:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroidx/preference/DialogPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iget-object v1, p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->J:[Lcom/fastemulator/gba/settings/KeyMappingPreference;

    aput-object v0, v1, p2

    sget-object v1, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->R:[Ljava/lang/String;

    aget-object v1, v1, p2

    iput-object v1, v0, Landroidx/preference/Preference;->K:Ljava/lang/String;

    iget-boolean v2, v0, Landroidx/preference/Preference;->Q:Z

    if-eqz v2, :cond_1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, v0, Landroidx/preference/Preference;->K:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, v0, Landroidx/preference/Preference;->Q:Z

    goto :goto_1

    :cond_0
    const-string p0, "Preference does not have a key assigned."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_1
    const/4 v1, 0x0

    iput-boolean v1, v0, Landroidx/preference/Preference;->R:Z

    sget-object v2, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->S:[I

    aget v2, v2, p2

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->A(I)V

    iget-boolean v2, v0, Landroidx/preference/Preference;->b0:Z

    if-eqz v2, :cond_2

    iput-boolean v1, v0, Landroidx/preference/Preference;->b0:Z

    invoke-virtual {v0}, Landroidx/preference/Preference;->j()V

    :cond_2
    iget-object v1, p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->K:Le9;

    iput-object v1, v0, Landroidx/preference/Preference;->i:Le50;

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceGroup;->D(Landroidx/preference/Preference;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final onPause()V
    .locals 10

    invoke-super {p0}, Landroidx/fragment/app/o;->onPause()V

    iget-boolean v0, p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->q:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->J:[Lcom/fastemulator/gba/settings/KeyMappingPreference;

    array-length v1, v0

    new-array v1, v1, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    array-length v4, v0

    if-ge v3, v4, :cond_0

    aget-object v4, v0, v3

    iget v4, v4, Lcom/fastemulator/gba/settings/KeyMappingPreference;->t0:I

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->I:Ljava/io/File;

    const-string v3, "key"

    const-string v4, "keys"

    :try_start_0
    new-instance v5, Ljava/io/BufferedOutputStream;

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    const-string v6, "http://xmlpull.org/v1/doc/features.html#indent-output"

    const/4 v7, 0x1

    invoke-interface {v0, v6, v7}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_0
    :goto_1
    :try_start_3
    const-string v6, "UTF-8"

    invoke-interface {v0, v5, v6}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    const/4 v6, 0x0

    invoke-interface {v0, v6, v6}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    invoke-interface {v0, v6, v4}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move v7, v2

    :goto_2
    sget-object v8, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->R:[Ljava/lang/String;

    const/16 v9, 0x1e

    if-ge v7, v9, :cond_1

    invoke-interface {v0, v6, v3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v9, "name"

    aget-object v8, v8, v7

    invoke-interface {v0, v6, v9, v8}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    aget v8, v1, v7

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v0, v6, v3}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_1
    invoke-interface {v0, v6, v4}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_6

    :catch_1
    move-exception v0

    goto :goto_5

    :goto_3
    :try_start_5
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    :goto_5
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_6
    iput-boolean v2, p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->q:Z

    :cond_2
    return-void
.end method

.method public final onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1, p2}, Ll50;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireActivity()Landroidx/fragment/app/t;

    move-result-object p1

    new-instance p2, Lcom/fastemulator/gba/settings/a;

    invoke-direct {p2, p0}, Lcom/fastemulator/gba/settings/a;-><init>(Lcom/fastemulator/gba/settings/KeyMappingsFragment;)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->getViewLifecycleOwner()Luv;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Lld;->addMenuProvider(Ld00;Luv;)V

    return-void
.end method
