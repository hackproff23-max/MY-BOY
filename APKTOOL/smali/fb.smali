.class public final synthetic Lfb;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Li4;


# direct methods
.method public synthetic constructor <init>(Li4;I)V
    .locals 0

    iput p2, p0, Lfb;->c:I

    iput-object p1, p0, Lfb;->d:Li4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 7

    iget p1, p0, Lfb;->c:I

    iget-object p0, p0, Lfb;->d:Li4;

    packed-switch p1, :pswitch_data_0

    check-cast p0, Lcom/fastemulator/gba/RomPickerActivity;

    sget p1, Lcom/fastemulator/gba/RomPickerActivity;->g:I

    iget-object p1, p0, Lcom/fastemulator/gba/RomPickerActivity;->f:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ld90;

    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    iget-object p1, p1, Ld90;->b:Landroid/net/Uri;

    invoke-virtual {p2, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/4 p1, -0x1

    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :pswitch_0
    check-cast p0, Lcom/fastemulator/gba/RomListActivity;

    sget p1, Lcom/fastemulator/gba/RomListActivity;->I:I

    iget-object p1, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ld90;

    invoke-static {p0, p1}, Lcom/fastemulator/gba/MbRecent;->mark(Landroid/content/Context;Ljava/lang/Object;)V

    iget-object p1, p1, Ld90;->b:Landroid/net/Uri;

    new-instance p2, Landroid/content/Intent;

    const-string p3, "android.intent.action.VIEW"

    const-class p4, Lcom/fastemulator/gba/EmulatorActivity;

    invoke-direct {p2, p3, p1, p0, p4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    :pswitch_1
    check-cast p0, Lf60;

    iget-object p1, p0, Lf60;->f:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lf60;->l(Ljava/lang/String;)V

    return-void

    :pswitch_2
    check-cast p0, Lcom/fastemulator/gba/CheatsActivity;

    sget p1, Lcom/fastemulator/gba/CheatsActivity;->j:I

    iget-object p1, p0, Lcom/fastemulator/gba/CheatsActivity;->f:Ll90;

    iget-object p2, p0, Lcom/fastemulator/gba/CheatsActivity;->d:Landroid/widget/ListView;

    invoke-virtual {p2, p3}, Landroid/widget/AbsListView;->isItemChecked(I)Z

    move-result p2

    iget-object p4, p1, Ll90;->b:Ljava/lang/Object;

    check-cast p4, Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Leb;

    iget-boolean p5, p4, Leb;->a:Z

    if-eq p5, p2, :cond_2

    iput-boolean p2, p4, Leb;->a:Z

    iget-object p2, p1, Ll90;->a:Ljava/lang/Object;

    check-cast p2, Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p5

    const/4 v0, 0x0

    move v1, v0

    :cond_0
    if-ge v1, p5, :cond_2

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Lcom/fastemulator/gba/Console;

    move v3, v0

    move v4, v3

    :goto_0
    if-ge v3, p3, :cond_1

    iget-object v5, p1, Ll90;->b:Ljava/lang/Object;

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Leb;

    iget-object v5, v5, Leb;->d:[Ljava/lang/String;

    array-length v5, v5

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    move v3, v0

    :goto_1
    iget-object v5, p4, Leb;->d:[Ljava/lang/String;

    array-length v5, v5

    if-ge v3, v5, :cond_0

    add-int v5, v4, v3

    iget-boolean v6, p4, Leb;->a:Z

    invoke-virtual {v2, v5, v6}, Lcom/fastemulator/gba/Console;->enableCheat(IZ)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/fastemulator/gba/CheatsActivity;->i:Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
