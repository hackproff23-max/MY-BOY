.class public final synthetic Lvl;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic c:Lcom/fastemulator/gba/EmulatorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/fastemulator/gba/EmulatorActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvl;->c:Lcom/fastemulator/gba/EmulatorActivity;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    sget p1, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    iget-object p0, p0, Lvl;->c:Lcom/fastemulator/gba/EmulatorActivity;

    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->Q:Lh5;

    invoke-virtual {p0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
