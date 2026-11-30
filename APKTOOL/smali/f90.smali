.class public final synthetic Lf90;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ll2;
.implements Ll20;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Lcom/fastemulator/gba/RomListActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/fastemulator/gba/RomListActivity;I)V
    .locals 0

    iput p2, p0, Lf90;->c:I

    iput-object p1, p0, Lf90;->d:Lcom/fastemulator/gba/RomListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Ljava/lang/Object;)V
    .locals 10

    iget v0, p0, Lf90;->c:I

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/4 v3, 0x0

    check-cast p1, Lk2;

    packed-switch v0, :pswitch_data_0

    sget v0, Lcom/fastemulator/gba/RomListActivity;->I:I

    iget v0, p1, Lk2;->c:I

    if-ne v0, v2, :cond_0

    iget-object p1, p1, Lk2;->d:Landroid/content/Intent;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v7

    iget-object v5, p0, Lf90;->d:Lcom/fastemulator/gba/RomListActivity;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    invoke-virtual {v6, v7, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    iget-object p0, v5, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {p0, v3}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    const p0, 0x7f0901bb

    invoke-virtual {v5, p0}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/ProgressBar;

    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    new-instance v9, Lg10;

    invoke-direct {v9}, Lex;-><init>()V

    new-instance p1, Le9;

    const/16 v0, 0xc

    invoke-direct {p1, p0, v0}, Le9;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v9, v5, p1}, Lex;->d(Luv;Ll20;)V

    new-instance v8, Lg10;

    invoke-direct {v8}, Lex;-><init>()V

    new-instance p1, Lcm;

    const/4 v0, 0x2

    invoke-direct {p1, v0, v5, p0}, Lcm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v8, v5, p1}, Lex;->d(Luv;Ll20;)V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    new-instance v4, Le90;

    invoke-direct/range {v4 .. v9}, Le90;-><init>(Lcom/fastemulator/gba/RomListActivity;Landroid/content/ContentResolver;Landroid/net/Uri;Lg10;Lg10;)V

    invoke-interface {p0, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void

    :pswitch_0
    sget v0, Lcom/fastemulator/gba/RomListActivity;->I:I

    iget v0, p1, Lk2;->c:I

    if-ne v0, v2, :cond_2

    iget-object p1, p1, Lk2;->d:Landroid/content/Intent;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iget-object p0, p0, Lf90;->d:Lcom/fastemulator/gba/RomListActivity;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    :try_start_0
    invoke-static {v0, p1}, Lv90;->r(Landroid/content/ContentResolver;Landroid/net/Uri;)Lrn;

    move-result-object v2

    iget-object v4, p0, Lcom/fastemulator/gba/RomListActivity;->f:Landroid/widget/ListView;

    invoke-virtual {p0, v0, v2}, Lcom/fastemulator/gba/RomListActivity;->j(Landroid/content/ContentResolver;Lrn;)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/ListView;->setSelection(I)V

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    invoke-virtual {p0}, Lcom/fastemulator/gba/RomListActivity;->l()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    move-object p1, v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object p1, v0

    goto :goto_1

    :goto_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    new-instance p1, Lcom/fastemulator/gba/RomListActivity$a;

    invoke-direct {p1}, Lcom/fastemulator/gba/RomListActivity$a;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    goto :goto_2

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_2

    :goto_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const p1, 0x7f1000bf

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_2
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public p(Ljava/lang/Object;)V
    .locals 3

    check-cast p1, Ljava/util/List;

    sget v0, Lcom/fastemulator/gba/RomListActivity;->I:I

    new-instance v0, Lcom/fastemulator/gba/CatAdapter;

    const v1, 0x7f0c0100

    const v2, 0x1020014

    iget-object p0, p0, Lf90;->d:Lcom/fastemulator/gba/RomListActivity;

    invoke-direct {v0, p0, v1, v2, p1}, Lcom/fastemulator/gba/CatAdapter;-><init>(Landroid/content/Context;IILjava/util/List;)V

    iput-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    iget-object p1, p0, Lcom/fastemulator/gba/RomListActivity;->j:Lmo;

    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->sort(Ljava/util/Comparator;)V

    iget-object p1, p0, Lcom/fastemulator/gba/RomListActivity;->f:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {p0}, Lcom/fastemulator/gba/RomListActivity;->l()V

    return-void
.end method
