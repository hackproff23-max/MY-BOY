.class public final synthetic Ltl;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ll2;
.implements Lcom/fastemulator/gba/Console$GameSaveListener;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Lcom/fastemulator/gba/EmulatorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/fastemulator/gba/EmulatorActivity;I)V
    .locals 0

    iput p2, p0, Ltl;->c:I

    iput-object p1, p0, Ltl;->d:Lcom/fastemulator/gba/EmulatorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Ltl;->c:I

    iget-object p0, p0, Ltl;->d:Lcom/fastemulator/gba/EmulatorActivity;

    check-cast p1, Ljava/util/Map;

    packed-switch v0, :pswitch_data_0

    sget v0, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->i(I)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->s()V

    :cond_0
    return-void

    :pswitch_0
    sget v0, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->i(I)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/fastemulator/gba/BluetoothDeviceListActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x6

    invoke-virtual {p0, p1, v0}, Lld;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public onGameSaved(Z)V
    .locals 2

    sget v0, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    iget-object p0, p0, Ltl;->d:Lcom/fastemulator/gba/EmulatorActivity;

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->g:Landroid/view/SurfaceView;

    new-instance v0, Lh2;

    const/16 v1, 0xc

    invoke-direct {v0, p0, v1}, Lh2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->y()V

    return-void
.end method
