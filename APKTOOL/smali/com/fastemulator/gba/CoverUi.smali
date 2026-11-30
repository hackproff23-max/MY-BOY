.class public final Lcom/fastemulator/gba/CoverUi;
.super Ljava/lang/Object;
.source "MyBoy"

.implements Ljava/lang/Runnable;


# instance fields
.field public a:Lcom/fastemulator/gba/RomListActivity;

.field public m:Ljava/lang/String;

.field public w:I


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/RomListActivity;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fastemulator/gba/CoverUi;->a:Lcom/fastemulator/gba/RomListActivity;

    iput p2, p0, Lcom/fastemulator/gba/CoverUi;->w:I

    iput-object p3, p0, Lcom/fastemulator/gba/CoverUi;->m:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/fastemulator/gba/CoverUi;->a:Lcom/fastemulator/gba/RomListActivity;

    iget v1, p0, Lcom/fastemulator/gba/CoverUi;->w:I

    const/4 v2, 0x1

    if-ne v1, v2, :toast

    iget-object v1, v0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    if-eqz v1, :out

    invoke-virtual {v1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    :out
    return-void

    :toast
    iget-object v1, p0, Lcom/fastemulator/gba/CoverUi;->m:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
