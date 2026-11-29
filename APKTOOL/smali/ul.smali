.class public final synthetic Lul;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Lcom/fastemulator/gba/EmulatorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/fastemulator/gba/EmulatorActivity;I)V
    .locals 0

    iput p2, p0, Lul;->c:I

    iput-object p1, p0, Lul;->d:Lcom/fastemulator/gba/EmulatorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget v0, p0, Lul;->c:I

    iget-object p0, p0, Lul;->d:Lcom/fastemulator/gba/EmulatorActivity;

    packed-switch v0, :pswitch_data_0

    sget p1, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/fastemulator/gba/RomPickerActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "title"

    const v0, 0x7f1000ed

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p2, 0x3

    invoke-virtual {p0, p1, p2}, Lld;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :pswitch_0
    sget p1, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object p1, p1, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/fastemulator/gba/Console;

    iget-object p2, p1, Lcom/fastemulator/gba/Console;->b:Lcom/fastemulator/gba/Link;

    invoke-virtual {p1}, Lcom/fastemulator/gba/Console;->getRomHash()Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {p2, v1, v0}, Lcom/fastemulator/gba/Link;->c(ILjava/lang/String;)Lcom/fastemulator/gba/Console;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p2, p2, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    iget-object p2, p1, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    iput-object p2, v0, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    iget-object p1, p1, Lcom/fastemulator/gba/Console;->d:Ll90;

    iput-object p1, v0, Lcom/fastemulator/gba/Console;->d:Ll90;

    invoke-virtual {v0}, Lcom/fastemulator/gba/Console;->a()V

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/EmulatorActivity;->o(Lcom/fastemulator/gba/Console;)V

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/EmulatorActivity;->A(Lcom/fastemulator/gba/Console;)V

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/EmulatorActivity;->C(Lcom/fastemulator/gba/Console;)V

    return-void

    :pswitch_1
    sget v0, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v0, v0, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/fastemulator/gba/Console;

    invoke-virtual {p0, p2}, Lcom/fastemulator/gba/EmulatorActivity;->A(Lcom/fastemulator/gba/Console;)V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void

    :pswitch_2
    sget p1, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->P:Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->t()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
