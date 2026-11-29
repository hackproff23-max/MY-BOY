.class public final synthetic Lcm;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lf50;
.implements Ll20;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcm;->c:I

    iput-object p2, p0, Lcm;->d:Ljava/lang/Object;

    iput-object p3, p0, Lcm;->f:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public c(Landroidx/preference/Preference;)V
    .locals 4

    iget-object p1, p0, Lcm;->d:Ljava/lang/Object;

    check-cast p1, Lcom/fastemulator/gba/settings/EmulatorSettings$AdvancedFragment;

    iget-object p0, p0, Lcm;->f:Ljava/lang/Object;

    check-cast p0, Landroid/content/SharedPreferences;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.extra.LOCAL_ONLY"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v1, v3, :cond_0

    const-string v1, "biosUri"

    const/4 v3, 0x0

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v1, "android.provider.extra.INITIAL_URI"

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    :cond_0
    invoke-virtual {p1, v0, v2}, Landroidx/fragment/app/o;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public p(Ljava/lang/Object;)V
    .locals 5

    iget v0, p0, Lcm;->c:I

    const/16 v1, 0x8

    iget-object v2, p0, Lcm;->f:Ljava/lang/Object;

    iget-object p0, p0, Lcm;->d:Ljava/lang/Object;

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lcom/fastemulator/gba/RomListActivity;

    check-cast v2, Landroid/widget/ProgressBar;

    check-cast p1, Ljava/lang/Integer;

    sget v0, Lcom/fastemulator/gba/RomListActivity;->I:I

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gez v0, :cond_0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p1, v0, :cond_1

    new-instance p1, Lcom/fastemulator/gba/RomListActivity$a;

    invoke-direct {p1}, Lcom/fastemulator/gba/RomListActivity$a;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v3}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/fastemulator/gba/RomListActivity;->l()V

    new-array v0, v3, [Ljava/lang/Object;

    aput-object p1, v0, v4

    const p1, 0x7f1000b9

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_1
    :goto_0
    return-void

    :pswitch_0
    check-cast p0, Lcom/fastemulator/gba/settings/ImportConfigDialog;

    check-cast v2, Lg3;

    check-cast p1, Ljava/lang/Integer;

    new-array v0, v3, [Ljava/lang/Object;

    aput-object p1, v0, v4

    const p1, 0x7f1000b1

    invoke-virtual {p0, p1, v0}, Landroidx/fragment/app/o;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    iget-object p1, v2, Lg3;->c:Le3;

    iput-object p0, p1, Le3;->f:Ljava/lang/CharSequence;

    iget-object p1, p1, Le3;->F:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    const/4 p0, -0x1

    invoke-virtual {v2, p0}, Lg3;->b(I)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    const/4 p0, -0x2

    invoke-virtual {v2, p0}, Lg3;->b(I)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
