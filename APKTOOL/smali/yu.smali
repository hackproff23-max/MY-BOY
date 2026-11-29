.class public final synthetic Lyu;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# instance fields
.field public final synthetic c:Lcom/fastemulator/gba/settings/KeyMappingPreference$PreferenceDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/fastemulator/gba/settings/KeyMappingPreference$PreferenceDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lyu;->c:Lcom/fastemulator/gba/settings/KeyMappingPreference$PreferenceDialog;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p2

    iget-object p0, p0, Lyu;->c:Lcom/fastemulator/gba/settings/KeyMappingPreference$PreferenceDialog;

    iput p2, p0, Lcom/fastemulator/gba/settings/KeyMappingPreference$PreferenceDialog;->q:I

    const/4 p2, -0x1

    iput p2, p0, Li50;->p:I

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    const/4 p0, 0x1

    return p0
.end method
