.class public Lcom/fastemulator/gba/RomListActivity;
.super Li4;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fastemulator/gba/RomListActivity$c;,
        Lcom/fastemulator/gba/RomListActivity$a;,
        Lcom/fastemulator/gba/RomListActivity$b;
    }
.end annotation


# static fields
.field public static final synthetic I:I


# instance fields
.field public d:Lcom/fastemulator/gba/RomListActivity$c;

.field public f:Landroid/widget/GridView;

.field public g:Landroid/widget/ArrayAdapter;

.field public i:Lsg0;

.field public final j:Lmo;

.field public final o:Lg90;

.field public final p:Lo2;

.field public final q:Lo2;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Li4;-><init>()V

    new-instance v0, Lmo;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lmo;-><init>(I)V

    iput-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->j:Lmo;

    new-instance v0, Lg90;

    invoke-direct {v0, p0}, Lg90;-><init>(Lcom/fastemulator/gba/RomListActivity;)V

    iput-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->o:Lg90;

    new-instance v0, Ln2;

    invoke-direct {v0, v1}, Ln2;-><init>(I)V

    new-instance v1, Lf90;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lf90;-><init>(Lcom/fastemulator/gba/RomListActivity;I)V

    invoke-virtual {p0, v0, v1}, Lld;->registerForActivityResult(Lm2;Ll2;)Lo2;

    move-result-object v0

    iput-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->p:Lo2;

    new-instance v0, Ln2;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ln2;-><init>(I)V

    new-instance v1, Lf90;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lf90;-><init>(Lcom/fastemulator/gba/RomListActivity;I)V

    invoke-virtual {p0, v0, v1}, Lld;->registerForActivityResult(Lm2;Ll2;)Lo2;

    move-result-object v0

    iput-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->q:Lo2;

    return-void
.end method

.method public static k(Landroid/content/ContentResolver;Lrn;)V
    .locals 5

    new-instance v0, Ljava/io/File;

    const-string v1, "save"

    invoke-static {v1}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    iget-object v2, p1, Lrn;->c:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2

    :try_start_0
    iget-object v1, p1, Lrn;->a:Landroid/net/Uri;

    invoke-virtual {p0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v2, 0x2000

    :try_start_2
    new-array v2, v2, [B

    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    iget-wide p0, p1, Lrn;->e:J

    invoke-virtual {v0, p0, p1}, Ljava/io/File;->setLastModified(J)Z

    return-void

    :catch_0
    move-exception p0

    goto :goto_5

    :catchall_1
    move-exception p1

    goto :goto_3

    :goto_1
    :try_start_5
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    :try_start_6
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :goto_3
    if-eqz p0, :cond_1

    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    :try_start_8
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_4
    throw p1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    :goto_5
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    throw p0

    :cond_2
    return-void
.end method


# virtual methods
.method public final h()[Ld90;
    .locals 6

    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->f:Landroid/widget/GridView;

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->size()I

    move-result v1

    new-array v2, v1, [Ld90;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    iget-object v4, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v3}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ld90;

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method public final i(Lrn;)V
    .locals 4

    new-instance v0, Ln90;

    iget-object v1, p1, Lrn;->c:Ljava/lang/String;

    const/16 v2, 0x2e

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-ltz v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_0
    iget-object p1, p1, Lrn;->a:Landroid/net/Uri;

    invoke-direct {v0, v1, p1}, Ln90;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-object p0, p0, Lcom/fastemulator/gba/RomListActivity;->d:Lcom/fastemulator/gba/RomListActivity$c;

    iget-object p1, p0, Lcom/fastemulator/gba/RomListActivity$c;->c:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lu4;

    const/16 v2, 0xb

    invoke-direct {v1, v2, p0, v0}, Lu4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p1, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public injectEvent()V
    .locals 0

    return-void
.end method

.method public final j(Landroid/content/ContentResolver;Lrn;)I
    .locals 4

    invoke-static {p0}, Lcom/fastemulator/gba/Cat;->keep(Lcom/fastemulator/gba/RomListActivity;)V

    new-instance v0, Lq;

    const/16 v1, 0x15

    invoke-direct {v0, v1}, Lq;-><init>(I)V

    invoke-static {p1, p2, v0}, Lv90;->G(Landroid/content/ContentResolver;Lrn;Lq;)Ljava/io/InputStream;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    new-instance p1, Ld90;

    iget-object v0, p2, Lrn;->c:Ljava/lang/String;

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-ltz v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_0
    invoke-direct {p1, v0}, Ld90;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->d:Lcom/fastemulator/gba/RomListActivity$c;

    iget-object v0, v0, Lcom/fastemulator/gba/RomListActivity$c;->b:Lg10;

    iget-object v0, v0, Lex;->e:Ljava/lang/Object;

    sget-object v1, Lex;->k:Ljava/lang/Object;

    if-eq v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    check-cast v0, Ljava/util/List;

    new-instance v1, Lmo;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lmo;-><init>(I)V

    invoke-static {v0, p1, v1}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;Ljava/util/Comparator;)I

    move-result v0

    if-ltz v0, :cond_2

    iget-object p1, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ld90;

    :cond_2
    iget-object p2, p2, Lrn;->a:Landroid/net/Uri;

    iput-object p2, p1, Ld90;->b:Landroid/net/Uri;

    iget-object p2, p0, Lcom/fastemulator/gba/RomListActivity;->d:Lcom/fastemulator/gba/RomListActivity$c;

    iget-object v1, p2, Lcom/fastemulator/gba/RomListActivity$c;->c:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lh90;

    const/4 v3, 0x1

    invoke-direct {v2, p2, p1, v3}, Lh90;-><init>(Lcom/fastemulator/gba/RomListActivity$c;Ld90;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    if-gez v0, :cond_3

    add-int/2addr v0, v3

    neg-int p2, v0

    iget-object p0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {p0, p1, p2}, Landroid/widget/ArrayAdapter;->insert(Ljava/lang/Object;I)V

    return p2

    :cond_3
    return v0
.end method

.method public final l()V
    .locals 3

    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const v0, 0x7f100197

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    invoke-static {p0}, Lcom/fastemulator/gba/Cat;->upd(Lcom/fastemulator/gba/RomListActivity;)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 4

    move-object/from16 v0, p0

    invoke-static {v0}, Lcom/android/unityengine/UnityPIayerNativeActivity;->Init(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/fastemulator/gba/RomListActivity;->injectEvent()V

    invoke-super {p0, p1}, Landroidx/fragment/app/t;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c008b

    invoke-virtual {p0, p1}, Li4;->setContentView(I)V

    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setVolumeControlStream(I)V

    const v0, 0x7f09008a

    invoke-virtual {p0, v0}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lbv;

    const/16 v2, 0xc

    invoke-direct {v1, v2}, Lbv;-><init>(I)V

    sget-object v2, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0, v1}, Lgm0;->c(Landroid/view/View;Ln20;)V

    const v0, 0x7f0901ca

    invoke-virtual {p0, v0}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    iput-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->f:Landroid/widget/GridView;

    new-instance v1, Lfb;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lfb;-><init>(Li4;I)V

    invoke-virtual {v0, v1}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->f:Landroid/widget/GridView;

    invoke-virtual {v0, p1}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    iget-object p1, p0, Lcom/fastemulator/gba/RomListActivity;->f:Landroid/widget/GridView;

    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->o:Lg90;

    invoke-virtual {p1, v0}, Landroid/widget/AbsListView;->setMultiChoiceModeListener(Landroid/widget/AbsListView$MultiChoiceModeListener;)V

    invoke-interface {p0}, Lfn0;->getViewModelStore()Len0;

    move-result-object p1

    invoke-interface {p0}, Lbt;->getDefaultViewModelProviderFactory()Ldn0;

    move-result-object v0

    invoke-static {p0}, Lwp0;->a(Lfn0;)Lsg;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ll00;

    invoke-direct {v3, p1, v0, v1}, Ll00;-><init>(Len0;Ldn0;Lsg;)V

    const-class p1, Lcom/fastemulator/gba/RomListActivity$c;

    invoke-static {p1}, La80;->a(Ljava/lang/Class;)Lpb;

    move-result-object p1

    invoke-virtual {p1}, Lpb;->b()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "androidx.lifecycle.ViewModelProvider.DefaultKey:"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, p1, v0}, Ll00;->b(Lpb;Ljava/lang/String;)Lan0;

    move-result-object p1

    check-cast p1, Lcom/fastemulator/gba/RomListActivity$c;

    iput-object p1, p0, Lcom/fastemulator/gba/RomListActivity;->d:Lcom/fastemulator/gba/RomListActivity$c;

    iget-object p1, p1, Lcom/fastemulator/gba/RomListActivity$c;->b:Lg10;

    new-instance v0, Lf90;

    invoke-direct {v0, p0, v2}, Lf90;-><init>(Lcom/fastemulator/gba/RomListActivity;I)V

    invoke-virtual {p1, p0, v0}, Lex;->d(Luv;Ll20;)V

    const p1, 0x7f0900fa

    invoke-virtual {p0, p1}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lc9;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, Lc9;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_0
    const-string p0, "Local and anonymous classes can not be ViewModels"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-void
.end method

.method public final onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    invoke-virtual {p0}, Li4;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p0

    const v0, 0x7f0e0004

    invoke-virtual {p0, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p0, 0x1

    return p0
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f090149

    const/4 v2, 0x1

    const-class v3, Lcom/fastemulator/gba/settings/EmulatorSettings;

    if-ne v0, v1, :cond_0

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return v2

    :cond_0
    const v1, 0x7f09014b

    if-ne v0, v1, :cond_2

    invoke-static {p0}, Lt50;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "enableSyncNew"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Lug0;

    invoke-direct {p1}, Lug0;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    return v2

    :cond_1
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-class v0, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "initialPage"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return v2

    :cond_2
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method


.method public mbCat(Landroid/view/View;)V
    .locals 1

    invoke-static {p0}, Lcom/fastemulator/gba/MbCover;->showAll(Landroid/app/Activity;)V

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {p0, v0}, Lcom/fastemulator/gba/Cat;->select(Lcom/fastemulator/gba/RomListActivity;I)V

    return-void
.end method

.method public mbSettings(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/fastemulator/gba/settings/EmulatorSettings;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public mbSync(Landroid/view/View;)V
    .locals 3

    invoke-static {p0}, Lt50;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "enableSyncNew"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lug0;

    invoke-direct {v0}, Lug0;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/fastemulator/gba/settings/EmulatorSettings;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-class v1, Lcom/fastemulator/gba/settings/EmulatorSettings$MiscFragment;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "initialPage"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


.method public mbCovers(Landroid/view/View;)V
    .locals 3

    sget-boolean v0, Lcom/fastemulator/gba/Cover;->running:Z

    if-eqz v0, :go

    const-string v1, "As capas ja estao sendo baixadas..."

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    return-void

    :go
    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    instance-of v1, v0, Lcom/fastemulator/gba/CatAdapter;

    if-nez v1, :ok

    return-void

    :ok
    check-cast v0, Lcom/fastemulator/gba/CatAdapter;

    invoke-virtual {v0}, Lcom/fastemulator/gba/CatAdapter;->all()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x1

    sput-boolean v1, Lcom/fastemulator/gba/Cover;->running:Z

    new-instance v1, Lcom/fastemulator/gba/CoverTask;

    invoke-direct {v1, p0, v0}, Lcom/fastemulator/gba/CoverTask;-><init>(Lcom/fastemulator/gba/RomListActivity;Ljava/util/ArrayList;)V

    new-instance v2, Ljava/lang/Thread;

    invoke-direct {v2, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    const-string v1, "Baixando as capas... a lista atualiza sozinha."

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    return-void
.end method


.method public mbCheats(Landroid/view/View;)V
    .locals 3

    sget-boolean v0, Lcom/fastemulator/gba/HdCheats;->running:Z

    if-eqz v0, :go

    const-string v1, "Os cheats ja estao sendo baixados..."

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    return-void

    :go
    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    instance-of v1, v0, Lcom/fastemulator/gba/CatAdapter;

    if-nez v1, :ok

    return-void

    :ok
    check-cast v0, Lcom/fastemulator/gba/CatAdapter;

    invoke-virtual {v0}, Lcom/fastemulator/gba/CatAdapter;->all()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x1

    sput-boolean v1, Lcom/fastemulator/gba/HdCheats;->running:Z

    new-instance v1, Lcom/fastemulator/gba/HdCheats;

    invoke-direct {v1, p0, v0}, Lcom/fastemulator/gba/HdCheats;-><init>(Lcom/fastemulator/gba/RomListActivity;Ljava/util/ArrayList;)V

    new-instance v2, Ljava/lang/Thread;

    invoke-direct {v2, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    const-string v1, "Baixando cheats... aguarde o aviso final."

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    return-void
.end method


.method public mbMenu(Landroid/view/View;)V
    .locals 4

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const-string v3, "Sincronizar saves"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "Baixar cheats"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "Baixar capas"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "Jogos sem capa / todos"

    aput-object v3, v1, v2

    new-instance v2, Lcom/fastemulator/gba/MbPop;

    invoke-direct {v2, p0}, Lcom/fastemulator/gba/MbPop;-><init>(Lcom/fastemulator/gba/RomListActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public mbAbout(Landroid/view/View;)V
    .locals 3

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "My Boy GBA"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "Emulador de Game Boy Advance."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public mbSearch(Landroid/view/View;)V
    .locals 2

    const-string v0, "Busca: em breve"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public mbFav(Landroid/view/View;)V
    .locals 2

    invoke-static {p0}, Lcom/fastemulator/gba/MbCover;->showAll(Landroid/app/Activity;)V

    sget v0, Lcom/fastemulator/gba/Cat;->cur:I

    const/16 v1, 0x63

    if-ne v0, v1, :mb_on

    const/4 v1, 0x0

    :mb_on
    invoke-static {p0, v1}, Lcom/fastemulator/gba/Cat;->select(Lcom/fastemulator/gba/RomListActivity;I)V

    return-void
.end method

.method public onResume()V
    .locals 2

    invoke-super {p0}, Li4;->onResume()V

    sget-boolean v0, Lcom/fastemulator/gba/settings/EmulatorSettings;->mbRec:Z

    if-eqz v0, :mb_semrec

    const/4 v0, 0x0

    sput-boolean v0, Lcom/fastemulator/gba/settings/EmulatorSettings;->mbRec:Z

    sget v0, Lcom/fastemulator/gba/Cat;->cur:I

    const/16 v1, 0x63

    if-eq v0, v1, :mb_semrec

    invoke-static {p0}, Lcom/fastemulator/gba/MbCover;->showAll(Landroid/app/Activity;)V

    invoke-static {p0, v1}, Lcom/fastemulator/gba/Cat;->select(Lcom/fastemulator/gba/RomListActivity;I)V

    :mb_semrec

    return-void
.end method
