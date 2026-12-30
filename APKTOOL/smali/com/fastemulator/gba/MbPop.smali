.class public Lcom/fastemulator/gba/MbPop;
.super Ljava/lang/Object;
.source "MyBoy"

.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final a:Lcom/fastemulator/gba/RomListActivity;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/RomListActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fastemulator/gba/MbPop;->a:Lcom/fastemulator/gba/RomListActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Lcom/fastemulator/gba/MbPop;->a:Lcom/fastemulator/gba/RomListActivity;

    const/4 v1, 0x0

    if-nez p2, :mb_c1

    invoke-virtual {v0, v1}, Lcom/fastemulator/gba/RomListActivity;->mbSync(Landroid/view/View;)V

    return-void

    :mb_c1
    const/4 v1, 0x1

    if-ne p2, v1, :mb_c2

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/fastemulator/gba/RomListActivity;->mbCheats(Landroid/view/View;)V

    return-void

    :mb_c2
    const/4 v1, 0x3

    if-ne p2, v1, :mb_c3

    invoke-static {v0}, Lcom/fastemulator/gba/MbCover;->toggleMissing(Landroid/app/Activity;)V

    return-void

    :mb_c3
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/fastemulator/gba/RomListActivity;->mbCovers(Landroid/view/View;)V

    return-void
.end method
