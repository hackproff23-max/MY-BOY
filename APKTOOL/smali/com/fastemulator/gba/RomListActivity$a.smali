.class public Lcom/fastemulator/gba/RomListActivity$a;
.super Landroidx/fragment/app/i;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fastemulator/gba/RomListActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/fragment/app/i;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 2

    new-instance p1, Lf3;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lf3;-><init>(Landroid/content/Context;)V

    const v0, 0x1080027

    invoke-virtual {p1, v0}, Lf3;->setIcon(I)Lf3;

    const v0, 0x7f100022

    invoke-virtual {p1, v0}, Lf3;->setTitle(I)Lf3;

    const v0, 0x7f100020

    invoke-virtual {p1, v0}, Lf3;->setMessage(I)Lf3;

    new-instance v0, Ldm;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Ldm;-><init>(Landroidx/fragment/app/i;I)V

    const p0, 0x7f100021

    invoke-virtual {p1, p0, v0}, Lf3;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lf3;

    const/high16 p0, 0x1040000

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Lf3;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lf3;

    invoke-virtual {p1}, Lf3;->create()Lg3;

    move-result-object p0

    return-object p0
.end method


.method public onStart()V
    .locals 2

    invoke-super {p0}, Landroidx/fragment/app/i;->onStart()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :mb_done

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-eqz v0, :mb_done

    invoke-virtual {p0}, Landroidx/fragment/app/i;->dismissAllowingStateLoss()V

    :mb_done
    return-void
.end method
