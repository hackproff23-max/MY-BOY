.class public Lcom/fastemulator/gba/CheatsActivity;
.super Li4;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fastemulator/gba/CheatsActivity$a;
    }
.end annotation


# static fields
.field public static final synthetic j:I


# instance fields
.field public d:Landroid/widget/ListView;

.field public final f:Ll90;

.field public g:Landroid/widget/ArrayAdapter;

.field public i:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Li4;-><init>()V

    sget-object v0, Lcom/fastemulator/gba/Link;->c:Lcom/fastemulator/gba/Link;

    if-nez v0, :cond_0

    new-instance v0, Lcom/fastemulator/gba/Link;

    invoke-direct {v0}, Lcom/fastemulator/gba/Link;-><init>()V

    sput-object v0, Lcom/fastemulator/gba/Link;->c:Lcom/fastemulator/gba/Link;

    :cond_0
    iget-object v0, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iget-object v0, v0, Lcom/fastemulator/gba/Console;->d:Ll90;

    iput-object v0, p0, Lcom/fastemulator/gba/CheatsActivity;->f:Ll90;

    return-void
.end method


# virtual methods
.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 11

    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/t;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v0, 0x3

    if-ne p1, v0, :orig_ok

    invoke-virtual {p0}, Lcom/fastemulator/gba/CheatsActivity;->mbSync()V

    return-void

    :orig_ok
    new-instance p2, Leb;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    const-string v0, "cheatName"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Leb;->b:Ljava/lang/String;

    const-string v0, "cheatType"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Leb;->c:Ljava/lang/String;

    const-string v0, "cheatCode"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Leb;->d:[Ljava/lang/String;

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/fastemulator/gba/CheatsActivity;->f:Ll90;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v0, :cond_1

    const-string v0, "cheatIndex"

    invoke-virtual {p3, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p3

    iget-object v0, v1, Ll90;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Leb;

    iget-object v0, p2, Leb;->b:Ljava/lang/String;

    iput-object v0, p3, Leb;->b:Ljava/lang/String;

    invoke-virtual {p3, p2}, Leb;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p2, Leb;->c:Ljava/lang/String;

    iput-object v0, p3, Leb;->c:Ljava/lang/String;

    iget-object p2, p2, Leb;->d:[Ljava/lang/String;

    iput-object p2, p3, Leb;->d:[Ljava/lang/String;

    iget-object p2, v1, Ll90;->a:Ljava/lang/Object;

    check-cast p2, Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p3

    :goto_0
    if-ge v2, p3, :cond_4

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v2, v2, 0x1

    check-cast v0, Lcom/fastemulator/gba/Console;

    invoke-virtual {v1, v0}, Ll90;->B(Lcom/fastemulator/gba/Console;)V

    goto :goto_0

    :cond_1
    iput-boolean v3, p2, Leb;->a:Z

    iget-object p3, v1, Ll90;->b:Ljava/lang/Object;

    check-cast p3, Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p3, v1, Ll90;->a:Ljava/lang/Object;

    check-cast p3, Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    move v1, v2

    move v4, v1

    :goto_1
    if-ge v4, v0, :cond_3

    invoke-virtual {p3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lcom/fastemulator/gba/Console;

    move v6, v2

    move v7, v6

    :goto_2
    iget-object v8, p2, Leb;->d:[Ljava/lang/String;

    array-length v9, v8

    if-ge v6, v9, :cond_2

    aget-object v8, v8, v6

    iget-object v9, p2, Leb;->c:Ljava/lang/String;

    iget-boolean v10, p2, Leb;->a:Z

    invoke-virtual {v5, v8, v9, v10}, Lcom/fastemulator/gba/Console;->addCheat(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v8

    or-int/2addr v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_2
    or-int/2addr v1, v7

    goto :goto_1

    :cond_3
    and-int/lit8 p2, v1, 0x1

    if-eqz p2, :cond_4

    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p3, 0x1040014

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const p3, 0x1080027

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const p3, 0x7f100056

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const p3, 0x104000a

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_4
    iget-object p2, p0, Lcom/fastemulator/gba/CheatsActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {p2}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    iput-boolean v3, p0, Lcom/fastemulator/gba/CheatsActivity;->i:Z

    if-ne p1, v3, :cond_5

    iget-object p1, p0, Lcom/fastemulator/gba/CheatsActivity;->d:Landroid/widget/ListView;

    iget-object p0, p0, Lcom/fastemulator/gba/CheatsActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result p0

    sub-int/2addr p0, v3

    invoke-virtual {p1, p0, v3}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    :cond_5
    :goto_3
    return-void
.end method

.method public final onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 6

    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v0

    check-cast v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const v2, 0x7f09009f

    const/4 v3, 0x1

    if-eq v1, v2, :cond_1

    const v2, 0x7f0900bf

    if-eq v1, v2, :cond_0

    invoke-super {p0, p1}, Landroid/app/Activity;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0

    :cond_0
    iget-object p1, p0, Lcom/fastemulator/gba/CheatsActivity;->g:Landroid/widget/ArrayAdapter;

    iget v1, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-virtual {p1, v1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Leb;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/fastemulator/gba/EditCheatActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "cheatIndex"

    iget v0, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "cheatType"

    iget-object v2, p1, Leb;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "cheatName"

    iget-object v2, p1, Leb;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "cheatCode"

    iget-object p1, p1, Leb;->d:[Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lld;->startActivityForResult(Landroid/content/Intent;I)V

    return v3

    :cond_1
    iget p1, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    iget-object v0, p0, Lcom/fastemulator/gba/CheatsActivity;->f:Ll90;

    iget-object v1, v0, Ll90;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object p1, v0, Ll90;->a:Ljava/lang/Object;

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v4, v2

    :goto_0
    if-ge v4, v1, :cond_2

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lcom/fastemulator/gba/Console;

    invoke-virtual {v0, v5}, Ll90;->B(Lcom/fastemulator/gba/Console;)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/fastemulator/gba/CheatsActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    iput-boolean v3, p0, Lcom/fastemulator/gba/CheatsActivity;->i:Z

    iget-object p1, p0, Lcom/fastemulator/gba/CheatsActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result p1

    :goto_1
    if-ge v2, p1, :cond_3

    iget-object v0, p0, Lcom/fastemulator/gba/CheatsActivity;->d:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/fastemulator/gba/CheatsActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Leb;

    iget-boolean v1, v1, Leb;->a:Z

    invoke-virtual {v0, v2, v1}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    return v3
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 4

    invoke-super {p0, p1}, Landroidx/fragment/app/t;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0c0020

    invoke-virtual {p0, v0}, Li4;->setContentView(I)V

    const v0, 0x7f09008a

    invoke-virtual {p0, v0}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lq;

    const/4 v2, 0x6

    invoke-direct {v1, v2}, Lq;-><init>(I)V

    sget-object v2, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0, v1}, Lgm0;->c(Landroid/view/View;Ln20;)V

    const v0, 0x7f09007a

    invoke-virtual {p0, v0}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/fastemulator/gba/CheatsActivity;->d:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnCreateContextMenuListener(Landroid/view/View$OnCreateContextMenuListener;)V

    iget-object v0, p0, Lcom/fastemulator/gba/CheatsActivity;->d:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setItemsCanFocus(Z)V

    iget-object v0, p0, Lcom/fastemulator/gba/CheatsActivity;->d:Landroid/widget/ListView;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    iget-object v0, p0, Lcom/fastemulator/gba/CheatsActivity;->d:Landroid/widget/ListView;

    new-instance v2, Lfb;

    invoke-direct {v2, p0, v1}, Lfb;-><init>(Li4;I)V

    invoke-virtual {v0, v2}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance v0, Landroid/widget/ArrayAdapter;

    iget-object v2, p0, Lcom/fastemulator/gba/CheatsActivity;->f:Ll90;

    invoke-virtual {v2}, Ll90;->u()Ljava/util/List;

    move-result-object v2

    const v3, 0x1090010

    invoke-direct {v0, p0, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/fastemulator/gba/CheatsActivity;->g:Landroid/widget/ArrayAdapter;

    iget-object v2, p0, Lcom/fastemulator/gba/CheatsActivity;->d:Landroid/widget/ListView;

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/fastemulator/gba/CheatsActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Lcom/fastemulator/gba/CheatsActivity;->d:Landroid/widget/ListView;

    iget-object v3, p0, Lcom/fastemulator/gba/CheatsActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {v3, v1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Leb;

    iget-boolean v3, v3, Leb;->a:Z

    invoke-virtual {v2, v1, v3}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const v0, 0x7f090181

    invoke-virtual {p0, v0}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lc9;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lc9;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-nez p1, :cond_1

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "enableCheats"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_1

    new-instance p1, Lcom/fastemulator/gba/CheatsActivity$a;

    invoke-direct {p1}, Lcom/fastemulator/gba/CheatsActivity$a;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 0

    invoke-virtual {p0}, Li4;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p0

    const/high16 p2, 0x7f0e0000

    invoke-virtual {p0, p2, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    return-void
.end method

.method public final onStop()V
    .locals 15

    invoke-super {p0}, Li4;->onStop()V

    iget-boolean v0, p0, Lcom/fastemulator/gba/CheatsActivity;->i:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/fastemulator/gba/CheatsActivity;->f:Ll90;

    iget-object v1, v0, Ll90;->c:Ljava/lang/Object;

    check-cast v1, Ljava/io/File;

    iget-object v0, v0, Ll90;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    const-string v2, "code"

    const-string v3, "cheat"

    const-string v4, "cheats"

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto/16 :goto_6

    :cond_0
    :try_start_0
    new-instance v5, Ljava/io/BufferedOutputStream;

    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v5, v7}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    const-string v7, "http://xmlpull.org/v1/doc/features.html#indent-output"

    const/4 v8, 0x1

    invoke-interface {v1, v7, v8}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_0
    :goto_0
    :try_start_3
    const-string v7, "UTF-8"

    invoke-interface {v1, v5, v7}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    const/4 v7, 0x0

    invoke-interface {v1, v7, v7}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    invoke-interface {v1, v7, v4}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    move v9, v6

    :goto_1
    if-ge v9, v8, :cond_4

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Leb;

    invoke-interface {v1, v7, v3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v11, "type"

    iget-object v12, v10, Leb;->c:Ljava/lang/String;

    invoke-interface {v1, v7, v11, v12}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    iget-object v11, v10, Leb;->b:Ljava/lang/String;

    if-eqz v11, :cond_1

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_1

    const-string v11, "name"

    iget-object v12, v10, Leb;->b:Ljava/lang/String;

    invoke-interface {v1, v7, v11, v12}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_1
    iget-boolean v11, v10, Leb;->a:Z

    if-nez v11, :cond_2

    const-string v11, "enabled"

    const-string v12, "false"

    invoke-interface {v1, v7, v11, v12}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_2
    iget-object v10, v10, Leb;->d:[Ljava/lang/String;

    array-length v11, v10

    move v12, v6

    :goto_2
    if-ge v12, v11, :cond_3

    aget-object v13, v10, v12

    invoke-interface {v1, v7, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v14

    invoke-interface {v14, v13}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v13

    invoke-interface {v13, v7, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_3
    invoke-interface {v1, v7, v3}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_1

    :cond_4
    invoke-interface {v1, v7, v4}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V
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
    iput-boolean v6, p0, Lcom/fastemulator/gba/CheatsActivity;->i:Z

    :cond_5
    return-void
.end method


.method public mbLib(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/fastemulator/gba/CheatLibActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lld;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public final mbSync()V
    .locals 6

    iget-object v0, p0, Lcom/fastemulator/gba/CheatsActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/fastemulator/gba/CheatsActivity;->i:Z

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v1

    const/4 v2, 0x0

    :lp
    if-ge v2, v1, :dn

    iget-object v3, p0, Lcom/fastemulator/gba/CheatsActivity;->d:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Leb;

    iget-boolean v4, v4, Leb;->a:Z

    invoke-virtual {v3, v2, v4}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    add-int/lit8 v2, v2, 0x1

    goto :lp

    :dn
    return-void
.end method
