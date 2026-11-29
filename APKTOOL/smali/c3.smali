.class public final Lc3;
.super Landroid/os/Handler;
.source "MyBoy"


# instance fields
.field public final synthetic a:I

.field public b:Ljava/lang/ref/WeakReference;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lc3;->a:I

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/fastemulator/gba/EmulatorActivity;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lc3;->a:I

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lc3;->b:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>(Lug0;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lc3;->a:I

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lc3;->b:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 9

    iget v0, p0, Lc3;->a:I

    const v1, 0x104000a

    const/4 v2, -0x2

    const/4 v3, -0x3

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    packed-switch v0, :pswitch_data_0

    iget-object p0, p0, Lc3;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lug0;

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroidx/fragment/app/i;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    iget v8, p1, Landroid/os/Message;->what:I

    if-eqz v8, :cond_4

    if-eq v8, v7, :cond_3

    const-string v1, "file"

    if-eq v8, v5, :cond_2

    if-eq v8, v4, :cond_1

    goto/16 :goto_0

    :cond_1
    iget v2, p0, Lug0;->j:I

    add-int/2addr v2, v7

    iput v2, p0, Lug0;->j:I

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-array v1, v7, [Ljava/lang/Object;

    aput-object p1, v1, v6

    const p1, 0x7f1001d7

    invoke-virtual {p0, p1, v1}, Landroidx/fragment/app/o;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_2
    iget v2, p0, Lug0;->i:I

    add-int/2addr v2, v7

    iput v2, p0, Lug0;->i:I

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-array v1, v7, [Ljava/lang/Object;

    aput-object p1, v1, v6

    const p1, 0x7f1001d2

    invoke-virtual {p0, p1, v1}, Landroidx/fragment/app/o;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_3
    const p1, 0x7f1001d4

    invoke-virtual {p0, p1}, Landroidx/fragment/app/o;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_4
    iget p1, p1, Landroid/os/Message;->arg1:I

    if-eqz p1, :cond_6

    if-eq p1, v7, :cond_5

    const p1, 0x7f1001d3

    invoke-virtual {p0, p1}, Landroidx/fragment/app/o;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p0, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_5
    invoke-virtual {p0}, Lug0;->h()V

    goto :goto_0

    :cond_6
    iget p1, p0, Lug0;->i:I

    if-nez p1, :cond_7

    iget v3, p0, Lug0;->j:I

    if-nez v3, :cond_7

    invoke-virtual {p0}, Landroidx/fragment/app/i;->dismissAllowingStateLoss()V

    goto :goto_0

    :cond_7
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget v3, p0, Lug0;->j:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    aput-object p1, v4, v6

    aput-object v3, v4, v7

    const p1, 0x7f1001d1

    invoke-virtual {p0, p1, v4}, Landroidx/fragment/app/o;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(I)V

    :cond_8
    :goto_0
    return-void

    :pswitch_0
    iget-object p0, p0, Lc3;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/fastemulator/gba/EmulatorActivity;

    if-eqz p0, :cond_17

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    if-nez v2, :cond_9

    goto/16 :goto_7

    :cond_9
    iget-object v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {v2}, Lhm;->b()V

    iget v2, p1, Landroid/os/Message;->what:I

    const/4 v3, 0x5

    const/4 v8, 0x0

    if-eq v2, v7, :cond_14

    if-eq v2, v5, :cond_10

    if-eq v2, v4, :cond_e

    const/4 v1, 0x4

    if-eq v2, v1, :cond_b

    if-eq v2, v3, :cond_a

    goto/16 :goto_6

    :cond_a
    :try_start_0
    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    iget-object v0, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    invoke-virtual {v0}, Lcom/fastemulator/gba/Console;->saveStateToMemory()[B

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v2, v0

    add-int/2addr v2, v1

    const/4 v1, 0x6

    invoke-static {v1, v2}, Ly10;->a(SI)Ljava/nio/ByteBuffer;

    move-result-object v1

    array-length v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object p1, p1, Ly10;->f:Lx10;

    invoke-virtual {p1, v0}, Lx10;->b(Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    goto/16 :goto_6

    :cond_b
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    aget-object v1, p1, v6

    check-cast v1, Ljava/lang/String;

    aget-object p1, p1, v7

    check-cast p1, Landroid/net/Uri;

    invoke-virtual {p0, v1}, Lcom/fastemulator/gba/EmulatorActivity;->x(Ljava/lang/String;)Lcom/fastemulator/gba/Console;

    move-result-object v2

    if-nez v2, :cond_16

    if-eqz p1, :cond_d

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, p1}, Lv90;->r(Landroid/content/ContentResolver;Landroid/net/Uri;)Lrn;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->p(Lrn;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    invoke-virtual {v0, p1}, Lcom/fastemulator/gba/Link;->unloadRom(Ljava/lang/String;)V

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :cond_c
    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->x(Ljava/lang/String;)Lcom/fastemulator/gba/Console;

    move-result-object v8
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :goto_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    if-nez v8, :cond_16

    :cond_d
    new-instance p1, Lcom/fastemulator/gba/EmulatorActivity$d;

    invoke-direct {p1}, Lcom/fastemulator/gba/EmulatorActivity$d;-><init>()V

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->D(Landroidx/fragment/app/i;)V

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->t()V

    goto/16 :goto_6

    :cond_e
    iget-object p1, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iget-object v0, p1, Lcom/fastemulator/gba/Console;->d:Ll90;

    iget-object v0, v0, Ll90;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_3
    if-ge v6, v1, :cond_f

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v6, v6, 0x1

    check-cast v2, Lcom/fastemulator/gba/Console;

    invoke-virtual {v2}, Lcom/fastemulator/gba/Console;->clearCheats()V

    goto :goto_3

    :cond_f
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :try_start_2
    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    invoke-virtual {p1}, Lcom/fastemulator/gba/Console;->getRomHash()Ljava/lang/String;

    move-result-object v1

    iget-object p1, p1, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    array-length v2, v1

    add-int/2addr v2, v5

    array-length v3, p1

    add-int/2addr v2, v3

    invoke-static {v5, v2}, Ly10;->a(SI)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    array-length v2, p1

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v0, v0, Ly10;->f:Lx10;

    invoke-virtual {v0, p1}, Lx10;->b(Ljava/nio/ByteBuffer;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_6

    :cond_10
    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->P:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_13

    iget p1, p1, Landroid/os/Message;->arg1:I

    if-eq p1, v5, :cond_12

    if-eq p1, v4, :cond_11

    const p1, 0x7f1000e6

    goto :goto_4

    :cond_11
    const p1, 0x7f1000e8

    goto :goto_4

    :cond_12
    const p1, 0x7f1000e7

    :goto_4
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f100078

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v2, 0x1080027

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v1, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_5

    :cond_13
    const p1, 0x7f1000e5

    invoke-static {p0, p1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_5
    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->t()V

    goto :goto_6

    :cond_14
    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->P:Landroid/app/ProgressDialog;

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iput-object v8, p0, Lcom/fastemulator/gba/EmulatorActivity;->P:Landroid/app/ProgressDialog;

    :cond_15
    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    iput-object v0, p1, Lhm;->r:Ly10;

    iput-boolean v6, p1, Lhm;->s:Z

    iput v3, p1, Lhm;->t:I

    iget-boolean p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->p:Z

    if-eqz p1, :cond_16

    invoke-virtual {p0, v6}, Lcom/fastemulator/gba/EmulatorActivity;->B(Z)V

    :catch_1
    :cond_16
    :goto_6
    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {p0}, Lhm;->c()V

    :cond_17
    :goto_7
    return-void

    :pswitch_1
    iget v0, p1, Landroid/os/Message;->what:I

    if-eq v0, v3, :cond_19

    if-eq v0, v2, :cond_19

    const/4 v1, -0x1

    if-eq v0, v1, :cond_19

    if-eq v0, v7, :cond_18

    goto :goto_8

    :cond_18
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Landroid/content/DialogInterface;

    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    goto :goto_8

    :cond_19
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    iget-object p0, p0, Lc3;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/DialogInterface;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-interface {v0, p0, p1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :goto_8
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
