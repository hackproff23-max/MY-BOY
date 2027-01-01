.class public final synthetic Lc9;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Lc9;->c:I

    iput-object p1, p0, Lc9;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 8

    iget v0, p0, Lc9;->c:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object p0, p0, Lc9;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lug0;

    invoke-virtual {p0}, Lug0;->h()V

    return-void

    :pswitch_0
    check-cast p0, Lcom/google/android/material/snackbar/Snackbar;

    invoke-static {p0, p1}, Lcom/google/android/material/snackbar/Snackbar;->b(Lcom/google/android/material/snackbar/Snackbar;Landroid/view/View;)V

    return-void

    :pswitch_1
    move-object v3, p0

    check-cast v3, Lcom/fastemulator/gba/RomListActivity;

    sget p0, Lcom/fastemulator/gba/RomListActivity;->I:I

    iget-object p0, v3, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v3, p1}, Lcom/fastemulator/gba/MbCover;->addMenu(Landroid/app/Activity;Landroid/view/View;)V

    return-void

    new-instance v2, Lz40;

    const v6, 0x7f040432

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v4, p1

    invoke-direct/range {v2 .. v7}, Lz40;-><init>(Landroid/content/Context;Landroid/view/View;III)V

    new-instance p0, Ldg0;

    invoke-direct {p0, v3}, Ldg0;-><init>(Landroid/content/Context;)V

    iget-object p1, v2, Lz40;->a:Lfz;

    const v0, 0x7f0e0009

    invoke-virtual {p0, v0, p1}, Ldg0;->inflate(ILandroid/view/Menu;)V

    new-instance p0, Lf90;

    const/4 p1, 0x3

    invoke-direct {p0, v3, p1}, Lf90;-><init>(Lcom/fastemulator/gba/RomListActivity;I)V

    iput-object p0, v2, Lz40;->c:Lf90;

    iget-object p0, v2, Lz40;->b:Lwz;

    invoke-virtual {p0}, Lwz;->b()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lwz;->f:Landroid/view/View;

    if-eqz p1, :cond_2

    invoke-virtual {p0, v1, v1, v1, v1}, Lwz;->d(IIZZ)V

    goto :goto_0

    :cond_2
    const-string p0, "MenuPopupHelper cannot be used without an anchor"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    :goto_0
    return-void

    :pswitch_2
    check-cast p0, Lf60;

    new-instance p1, Lcom/fastemulator/gba/settings/ProfilesActivity$NewProfileDialog;

    invoke-direct {p1}, Lcom/fastemulator/gba/settings/ProfilesActivity$NewProfileDialog;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    return-void

    :pswitch_3
    move-object v4, p1

    check-cast p0, Lcom/google/android/material/button/MaterialButtonGroup;

    invoke-static {p0, v4}, Lcom/google/android/material/button/MaterialButtonGroup;->c(Lcom/google/android/material/button/MaterialButtonGroup;Landroid/view/View;)V

    return-void

    :pswitch_4
    check-cast p0, Lst;

    iput-boolean v2, p0, Lst;->i:Z

    return-void

    :pswitch_5
    check-cast p0, Lcom/fastemulator/gba/settings/ImportConfigDialog;

    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.extra.LOCAL_ONLY"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object p0, p0, Lcom/fastemulator/gba/settings/ImportConfigDialog;->f:Lo2;

    invoke-virtual {p0, p1}, Lo2;->a(Ljava/lang/Object;)V

    return-void

    :pswitch_6
    check-cast p0, Lcom/fastemulator/gba/settings/EmulatorSettings$AboutDialog;

    new-instance p1, Landroid/content/Intent;

    const-string v0, "https://sites.google.com/site/fastemulator/#privacy-policy"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Landroidx/fragment/app/o;->startActivity(Landroid/content/Intent;)V

    return-void

    :pswitch_7
    check-cast p0, Lcom/fastemulator/gba/EmulatorActivity;

    sget p1, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.bluetooth.adapter.action.REQUEST_DISCOVERABLE"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    :pswitch_8
    check-cast p0, Lcom/fastemulator/gba/CheatsActivity;

    sget p1, Lcom/fastemulator/gba/CheatsActivity;->j:I

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/fastemulator/gba/EditCheatActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1, v2}, Lld;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :pswitch_9
    move-object v4, p1

    check-cast p0, Lcom/fastemulator/gba/BluetoothDeviceListActivity;

    sget p1, Lcom/fastemulator/gba/BluetoothDeviceListActivity;->i:I

    invoke-virtual {p0, v2}, Landroid/app/Activity;->setProgressBarIndeterminateVisibility(Z)V

    const p1, 0x7f1001a1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setTitle(I)V

    const p1, 0x7f090234

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/fastemulator/gba/BluetoothDeviceListActivity;->c:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->isDiscovering()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/fastemulator/gba/BluetoothDeviceListActivity;->c:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    :cond_3
    iget-object p0, p0, Lcom/fastemulator/gba/BluetoothDeviceListActivity;->c:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->startDiscovery()Z

    const/16 p0, 0x8

    invoke-virtual {v4, p0}, Landroid/view/View;->setVisibility(I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
