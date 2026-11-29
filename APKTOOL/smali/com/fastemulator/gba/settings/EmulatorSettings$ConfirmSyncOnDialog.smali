.class public Lcom/fastemulator/gba/settings/EmulatorSettings$ConfirmSyncOnDialog;
.super Landroidx/fragment/app/i;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fastemulator/gba/settings/EmulatorSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConfirmSyncOnDialog"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/fragment/app/i;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 3

    new-instance p1, Lf3;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lf3;-><init>(Landroid/content/Context;)V

    const v0, 0x7f100076

    invoke-virtual {p1, v0}, Lf3;->setTitle(I)Lf3;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "MyBoy"

    aput-object v2, v0, v1

    const v2, 0x7f100075

    invoke-virtual {p0, v2, v0}, Landroidx/fragment/app/o;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lf3;->setMessage(Ljava/lang/CharSequence;)Lf3;

    const v0, 0x1040009

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Lf3;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lf3;

    new-instance v0, Ldm;

    invoke-direct {v0, p0, v1}, Ldm;-><init>(Landroidx/fragment/app/i;I)V

    const p0, 0x1040013

    invoke-virtual {p1, p0, v0}, Lf3;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lf3;

    invoke-virtual {p1}, Lf3;->create()Lg3;

    move-result-object p0

    return-object p0
.end method
