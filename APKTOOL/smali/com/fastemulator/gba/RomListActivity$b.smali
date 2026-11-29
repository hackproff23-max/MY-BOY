.class public Lcom/fastemulator/gba/RomListActivity$b;
.super Landroidx/fragment/app/i;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fastemulator/gba/RomListActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/fragment/app/i;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 1

    new-instance p1, Lf3;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {p1, p0}, Lf3;-><init>(Landroid/content/Context;)V

    const p0, 0x7f080077

    invoke-virtual {p1, p0}, Lf3;->setIcon(I)Lf3;

    const p0, 0x7f100028

    invoke-virtual {p1, p0}, Lf3;->setTitle(I)Lf3;

    const p0, 0x7f100027

    invoke-virtual {p1, p0}, Lf3;->setMessage(I)Lf3;

    const p0, 0x104000a

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Lf3;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lf3;

    invoke-virtual {p1}, Lf3;->create()Lg3;

    move-result-object p0

    return-object p0
.end method
