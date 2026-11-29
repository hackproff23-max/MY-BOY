.class public Lcom/fastemulator/gba/settings/ImportConfigDialog;
.super Landroidx/fragment/app/i;
.source "MyBoy"


# instance fields
.field public c:Z

.field public d:Ljava/util/concurrent/ExecutorService;

.field public final f:Lo2;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Landroidx/fragment/app/i;-><init>()V

    new-instance v0, Ln2;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ln2;-><init>(I)V

    new-instance v1, Le9;

    const/4 v2, 0x5

    invoke-direct {v1, p0, v2}, Le9;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p0, v0, v1}, Landroidx/fragment/app/o;->registerForActivityResult(Lm2;Ll2;)Lo2;

    move-result-object v0

    iput-object v0, p0, Lcom/fastemulator/gba/settings/ImportConfigDialog;->f:Lo2;

    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/fragment/app/i;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/fragment/app/i;->setCancelable(Z)V

    return-void
.end method

.method public final onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 1

    new-instance p1, Lf3;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {p1, p0}, Lf3;-><init>(Landroid/content/Context;)V

    const p0, 0x1080027

    invoke-virtual {p1, p0}, Lf3;->setIcon(I)Lf3;

    const p0, 0x7f1000b6

    invoke-virtual {p1, p0}, Lf3;->setTitle(I)Lf3;

    const p0, 0x7f1000b3

    invoke-virtual {p1, p0}, Lf3;->setMessage(I)Lf3;

    const p0, 0x104000a

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Lf3;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lf3;

    const p0, 0x7f1000b4

    invoke-virtual {p1, p0, v0}, Lf3;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lf3;

    const p0, 0x7f1000b0

    invoke-virtual {p1, p0, v0}, Lf3;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Lf3;

    invoke-virtual {p1}, Lf3;->create()Lg3;

    move-result-object p0

    return-object p0
.end method

.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/fragment/app/i;->onDismiss(Landroid/content/DialogInterface;)V

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lt50;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "showImportConfig"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final onResume()V
    .locals 3

    invoke-super {p0}, Landroidx/fragment/app/o;->onResume()V

    iget-boolean v0, p0, Lcom/fastemulator/gba/settings/ImportConfigDialog;->c:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fastemulator/gba/settings/ImportConfigDialog;->c:Z

    invoke-virtual {p0}, Landroidx/fragment/app/i;->requireDialog()Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lg3;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lg3;->b(I)Landroid/widget/Button;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, -0x3

    invoke-virtual {v0, v1}, Lg3;->b(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lc9;

    const/4 v2, 0x4

    invoke-direct {v1, p0, v2}, Lc9;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method
