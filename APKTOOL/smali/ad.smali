.class public final synthetic Lad;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lgr;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Lad;->c:I

    iput-object p1, p0, Lad;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 7

    iget v0, p0, Lad;->c:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object p0, p0, Lad;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Llb0;

    invoke-interface {p0}, Luv;->getLifecycle()Lpv;

    move-result-object v0

    new-instance v1, Lx60;

    invoke-direct {v1, p0, v2}, Lx60;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Lpv;->a(Ltv;)V

    sget-object p0, Lzk0;->a:Lzk0;

    return-object p0

    :pswitch_0
    check-cast p0, Lfn0;

    invoke-static {p0}, Llq0;->s(Lfn0;)Leb0;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p0, Lz30;

    iget-object v0, p0, Lz30;->c:Lja0;

    iget-object p0, p0, Lz30;->d:Ljava/lang/String;

    invoke-interface {v0, p0}, Lja0;->b(Ljava/lang/String;)Lia0;

    move-result-object p0

    return-object p0

    :pswitch_2
    check-cast p0, Lju;

    iget-object p0, p0, Lju;->a:Lcom/fastemulator/gba/db/RomDatabase_Impl;

    invoke-virtual {p0}, Lt90;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lt90;->i()Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 v2, 0x1

    :cond_1
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_3
    check-cast p0, Lcr;

    new-instance v0, Lbr;

    iget-object v3, p0, Lcr;->c:Landroid/content/Context;

    iget-object v4, p0, Lcr;->d:Ljava/lang/String;

    new-instance v5, Lx1;

    const/16 v6, 0xf

    invoke-direct {v5, v2, v6}, Lx1;-><init>(BI)V

    iput-object v1, v5, Lx1;->d:Ljava/lang/Object;

    iget-object v1, p0, Lcr;->f:Lxl;

    invoke-direct {v0, v3, v4, v5, v1}, Lbr;-><init>(Landroid/content/Context;Ljava/lang/String;Lx1;Lxl;)V

    iget-boolean p0, p0, Lcr;->i:Z

    invoke-virtual {v0, p0}, Landroid/database/sqlite/SQLiteOpenHelper;->setWriteAheadLoggingEnabled(Z)V

    return-object v0

    :pswitch_4
    check-cast p0, Lm90;

    const-string v0, ":memory:"

    invoke-virtual {p0, v0}, Lm90;->b(Ljava/lang/String;)Lia0;

    move-result-object p0

    return-object p0

    :pswitch_5
    check-cast p0, Landroidx/fragment/app/t;

    invoke-virtual {p0}, Lld;->reportFullyDrawn()V

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
