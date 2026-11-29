.class public final synthetic Lh90;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Lcom/fastemulator/gba/RomListActivity$c;

.field public final synthetic f:Ld90;


# direct methods
.method public synthetic constructor <init>(Lcom/fastemulator/gba/RomListActivity$c;Ld90;I)V
    .locals 0

    iput p3, p0, Lh90;->c:I

    iput-object p1, p0, Lh90;->d:Lcom/fastemulator/gba/RomListActivity$c;

    iput-object p2, p0, Lh90;->f:Ld90;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget v0, p0, Lh90;->c:I

    iget-object v1, p0, Lh90;->f:Ld90;

    iget-object p0, p0, Lh90;->d:Lcom/fastemulator/gba/RomListActivity$c;

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    iget-object p0, p0, Lcom/fastemulator/gba/RomListActivity$c;->d:Ll90;

    iget-object v0, p0, Ll90;->a:Ljava/lang/Object;

    check-cast v0, Lt90;

    new-instance v4, Lj90;

    invoke-direct {v4, p0, v1, v3}, Lj90;-><init>(Ll90;Ld90;I)V

    invoke-static {v0, v3, v2, v4}, Lv90;->H(Lt90;ZZLir;)Ljava/lang/Object;

    return-void

    :pswitch_0
    iget-object p0, p0, Lcom/fastemulator/gba/RomListActivity$c;->d:Ll90;

    iget-object v0, p0, Ll90;->a:Ljava/lang/Object;

    check-cast v0, Lt90;

    new-instance v4, Lj90;

    invoke-direct {v4, p0, v1, v2}, Lj90;-><init>(Ll90;Ld90;I)V

    invoke-static {v0, v3, v2, v4}, Lv90;->H(Lt90;ZZLir;)Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
