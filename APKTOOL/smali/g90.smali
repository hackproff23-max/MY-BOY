.class public final Lg90;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/widget/AbsListView$MultiChoiceModeListener;


# instance fields
.field public final synthetic a:Lcom/fastemulator/gba/RomListActivity;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/RomListActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg90;->a:Lcom/fastemulator/gba/RomListActivity;

    return-void
.end method


# virtual methods
.method public final onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 16

    invoke-interface/range {p2 .. p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f0900a0

    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object/from16 v4, p0

    iget-object v4, v4, Lg90;->a:Lcom/fastemulator/gba/RomListActivity;

    if-ne v0, v1, :cond_1

    iget-object v0, v4, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v3}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    invoke-virtual {v4}, Lcom/fastemulator/gba/RomListActivity;->h()[Ld90;

    move-result-object v0

    array-length v1, v0

    move v5, v3

    :goto_0
    if-ge v5, v1, :cond_0

    aget-object v6, v0, v5

    iget-object v7, v4, Lcom/fastemulator/gba/RomListActivity;->d:Lcom/fastemulator/gba/RomListActivity$c;

    iget-object v8, v7, Lcom/fastemulator/gba/RomListActivity$c;->c:Ljava/util/concurrent/ExecutorService;

    new-instance v9, Lh90;

    invoke-direct {v9, v7, v6, v3}, Lh90;-><init>(Lcom/fastemulator/gba/RomListActivity$c;Ld90;I)V

    invoke-interface {v8, v9}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    iget-object v7, v4, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {v7, v6}, Landroid/widget/ArrayAdapter;->remove(Ljava/lang/Object;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, v4, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v2}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    iget-object v0, v4, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    invoke-virtual/range {p1 .. p1}, Landroid/view/ActionMode;->finish()V

    invoke-virtual {v4}, Lcom/fastemulator/gba/RomListActivity;->l()V

    return v2

    :cond_1
    const v1, 0x7f09009e

    if-ne v0, v1, :cond_5

    iget-object v0, v4, Lcom/fastemulator/gba/RomListActivity;->i:Lsg0;

    if-nez v0, :cond_2

    invoke-static {v4}, Lt50;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "enableSyncNew"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lsg0;

    invoke-direct {v0, v4}, Lsg0;-><init>(Landroid/content/Context;)V

    iput-object v0, v4, Lcom/fastemulator/gba/RomListActivity;->i:Lsg0;

    :cond_2
    iget-object v0, v4, Lcom/fastemulator/gba/RomListActivity;->i:Lsg0;

    invoke-virtual {v4}, Lcom/fastemulator/gba/RomListActivity;->h()[Ld90;

    move-result-object v1

    array-length v4, v1

    :goto_1
    if-ge v3, v4, :cond_4

    aget-object v5, v1, v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v5, Ld90;->a:Ljava/lang/String;

    const-string v7, ".sav"

    invoke-static {v6, v5, v7}, Lae0;->k(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/io/File;

    const-string v7, "save"

    invoke-static {v7}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    invoke-direct {v6, v7, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    if-eqz v0, :cond_3

    invoke-virtual {v0, v5}, Lsg0;->a(Ljava/lang/String;)V

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    invoke-virtual/range {p1 .. p1}, Landroid/view/ActionMode;->finish()V

    return v2

    :cond_5
    const v1, 0x7f090092

    if-ne v0, v1, :cond_19

    sget v0, Lcom/fastemulator/gba/RomListActivity;->I:I

    invoke-virtual {v4}, Lcom/fastemulator/gba/RomListActivity;->h()[Ld90;

    move-result-object v0

    array-length v1, v0

    if-lez v1, :cond_18

    aget-object v0, v0, v3

    iget-object v1, v0, Ld90;->a:Ljava/lang/String;

    new-instance v5, Lvc0;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v4, v5, Lvc0;->a:Landroid/content/Context;

    iput-object v1, v5, Lvc0;->b:Ljava/lang/String;

    iput-object v1, v5, Lvc0;->d:Ljava/lang/String;

    sget-object v1, Landroidx/core/graphics/drawable/IconCompat;->k:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v4}, Li4;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const v7, 0x7f080077

    invoke-static {v1, v6, v7}, Landroidx/core/graphics/drawable/IconCompat;->b(Landroid/content/res/Resources;Ljava/lang/String;I)Landroidx/core/graphics/drawable/IconCompat;

    move-result-object v1

    iput-object v1, v5, Lvc0;->e:Landroidx/core/graphics/drawable/IconCompat;

    iget-object v0, v0, Ld90;->b:Landroid/net/Uri;

    new-instance v1, Landroid/content/Intent;

    const-string v6, "android.intent.action.VIEW"

    const-class v7, Lcom/fastemulator/gba/EmulatorActivity;

    invoke-direct {v1, v6, v0, v4, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    new-array v0, v2, [Landroid/content/Intent;

    aput-object v1, v0, v3

    iput-object v0, v5, Lvc0;->c:[Landroid/content/Intent;

    iget-object v0, v5, Lvc0;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    iget-object v0, v5, Lvc0;->c:[Landroid/content/Intent;

    if-eqz v0, :cond_16

    array-length v0, v0

    if-eqz v0, :cond_16

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_6

    invoke-static {}, Lpk;->b()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lpk;->a(Ljava/lang/Object;)Landroid/content/pm/ShortcutManager;

    move-result-object v0

    invoke-virtual {v5}, Lvc0;->a()Landroid/content/pm/ShortcutInfo;

    move-result-object v1

    invoke-static {v0, v1}, Lt00;->y(Landroid/content/pm/ShortcutManager;Landroid/content/pm/ShortcutInfo;)Z

    goto/16 :goto_9

    :cond_6
    const-string v6, "com.android.launcher.action.INSTALL_SHORTCUT"

    if-lt v0, v1, :cond_7

    invoke-static {}, Lpk;->b()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lpk;->a(Ljava/lang/Object;)Landroid/content/pm/ShortcutManager;

    move-result-object v0

    invoke-static {v0}, Lt00;->x(Landroid/content/pm/ShortcutManager;)Z

    move-result v0

    goto :goto_2

    :cond_7
    const-string v0, "com.android.launcher.permission.INSTALL_SHORTCUT"

    invoke-static {v4, v0}, Lkf;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_9

    :cond_8
    move v0, v3

    goto :goto_2

    :cond_9
    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7, v3}, Landroid/content/pm/PackageManager;->queryBroadcastReceivers(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/ResolveInfo;

    iget-object v7, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->permission:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_b

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    :cond_b
    move v0, v2

    :goto_2
    if-nez v0, :cond_c

    goto/16 :goto_9

    :cond_c
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, v5, Lvc0;->c:[Landroid/content/Intent;

    array-length v6, v0

    sub-int/2addr v6, v2

    aget-object v0, v0, v6

    const-string v6, "android.intent.extra.shortcut.INTENT"

    invoke-virtual {v1, v6, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v0

    iget-object v6, v5, Lvc0;->d:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "android.intent.extra.shortcut.NAME"

    invoke-virtual {v0, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v6, v5, Lvc0;->e:Landroidx/core/graphics/drawable/IconCompat;

    if-eqz v6, :cond_15

    iget-object v5, v5, Lvc0;->a:Landroid/content/Context;

    iget v0, v6, Landroidx/core/graphics/drawable/IconCompat;->a:I

    const/4 v7, 0x2

    if-ne v0, v7, :cond_11

    iget-object v0, v6, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    if-eqz v0, :cond_11

    move-object v8, v0

    check-cast v8, Ljava/lang/String;

    const-string v0, ":"

    invoke-virtual {v8, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_d

    goto/16 :goto_6

    :cond_d
    const/4 v9, -0x1

    invoke-virtual {v8, v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v10

    aget-object v10, v10, v2

    const-string v11, "/"

    invoke-virtual {v10, v11, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v12

    aget-object v12, v12, v3

    invoke-virtual {v10, v11, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v10

    aget-object v10, v10, v2

    invoke-virtual {v8, v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    aget-object v9, v0, v3

    const-string v0, "0_resource_name_obfuscated"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v11, "IconCompat"

    if-eqz v0, :cond_e

    const-string v0, "Found obfuscated resource, not trying to update resource id for it"

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    :cond_e
    invoke-virtual {v6}, Landroidx/core/graphics/drawable/IconCompat;->d()Ljava/lang/String;

    move-result-object v13

    const-string v0, "android"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    goto :goto_5

    :cond_f
    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/16 v14, 0x2000

    :try_start_0
    invoke-virtual {v0, v13, v14}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v14

    if-eqz v14, :cond_10

    invoke-virtual {v0, v14}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;

    move-result-object v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    goto :goto_4

    :cond_10
    :goto_3
    const/4 v0, 0x0

    goto :goto_5

    :goto_4
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "Unable to find pkg="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " for icon"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v11, v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3

    :goto_5
    invoke-virtual {v0, v10, v12, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iget v9, v6, Landroidx/core/graphics/drawable/IconCompat;->e:I

    if-eq v9, v0, :cond_11

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Id has changed for "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v11, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput v0, v6, Landroidx/core/graphics/drawable/IconCompat;->e:I

    :cond_11
    :goto_6
    iget v0, v6, Landroidx/core/graphics/drawable/IconCompat;->a:I

    if-eq v0, v2, :cond_14

    if-eq v0, v7, :cond_13

    const/4 v5, 0x5

    if-ne v0, v5, :cond_12

    iget-object v0, v6, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-static {v0, v2}, Landroidx/core/graphics/drawable/IconCompat;->a(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_7

    :cond_12
    const-string v0, "Icon type not supported for intent shortcuts"

    invoke-static {v0}, Lbv;->k(Ljava/lang/String;)V

    return v3

    :cond_13
    :try_start_1
    invoke-virtual {v6}, Landroidx/core/graphics/drawable/IconCompat;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0, v3}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    const-string v3, "android.intent.extra.shortcut.ICON_RESOURCE"

    iget v5, v6, Landroidx/core/graphics/drawable/IconCompat;->e:I

    invoke-static {v0, v5}, Landroid/content/Intent$ShortcutIconResource;->fromContext(Landroid/content/Context;I)Landroid/content/Intent$ShortcutIconResource;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_8

    :catch_1
    move-exception v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    iget-object v2, v6, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Can\'t find package "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_14
    iget-object v0, v6, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    :goto_7
    const-string v3, "android.intent.extra.shortcut.ICON"

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    :cond_15
    :goto_8
    invoke-virtual {v4, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_9

    :cond_16
    const-string v0, "Shortcut must have an intent"

    invoke-static {v0}, Lbv;->k(Ljava/lang/String;)V

    return v3

    :cond_17
    const-string v0, "Shortcut must have a non-empty label"

    invoke-static {v0}, Lbv;->k(Ljava/lang/String;)V

    return v3

    :cond_18
    :goto_9
    invoke-virtual/range {p1 .. p1}, Landroid/view/ActionMode;->finish()V

    return v2

    :cond_19
    return v3
.end method

.method public final onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 0

    invoke-virtual {p1}, Landroid/view/ActionMode;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p0

    const p1, 0x7f0e0005

    invoke-virtual {p0, p1, p2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p0, 0x1

    return p0
.end method

.method public final onDestroyActionMode(Landroid/view/ActionMode;)V
    .locals 0

    return-void
.end method

.method public final onItemCheckedStateChanged(Landroid/view/ActionMode;IJZ)V
    .locals 0

    iget-object p0, p0, Lg90;->a:Lcom/fastemulator/gba/RomListActivity;

    iget-object p0, p0, Lcom/fastemulator/gba/RomListActivity;->f:Landroid/widget/ListView;

    invoke-virtual {p0}, Landroid/widget/AbsListView;->getCheckedItemCount()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ActionMode;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
