.class public final Lk90;
.super Lmk0;
.source "MyBoy"


# instance fields
.field public final synthetic q:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lk90;->q:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final e(Lka0;Ljava/lang/Object;)V
    .locals 3

    iget p0, p0, Lk90;->q:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x2

    packed-switch p0, :pswitch_data_0

    check-cast p2, Ln90;

    iget-object p0, p2, Ln90;->a:Ljava/lang/String;

    if-nez p0, :cond_0

    invoke-interface {p1, v1}, Lka0;->a(I)V

    goto :goto_0

    :cond_0
    invoke-interface {p1, v1, p0}, Lka0;->l(ILjava/lang/String;)V

    :goto_0
    iget-object p0, p2, Ln90;->b:Landroid/net/Uri;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    if-nez v0, :cond_2

    invoke-interface {p1, v2}, Lka0;->a(I)V

    goto :goto_2

    :cond_2
    invoke-interface {p1, v2, v0}, Lka0;->l(ILjava/lang/String;)V

    :goto_2
    return-void

    :pswitch_0
    check-cast p2, Ld90;

    iget-object p0, p2, Ld90;->a:Ljava/lang/String;

    if-nez p0, :cond_3

    invoke-interface {p1, v1}, Lka0;->a(I)V

    goto :goto_3

    :cond_3
    invoke-interface {p1, v1, p0}, Lka0;->l(ILjava/lang/String;)V

    :goto_3
    iget-object p0, p2, Ld90;->b:Landroid/net/Uri;

    if-nez p0, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4
    if-nez v0, :cond_5

    invoke-interface {p1, v2}, Lka0;->a(I)V

    goto :goto_5

    :cond_5
    invoke-interface {p1, v2, v0}, Lka0;->l(ILjava/lang/String;)V

    :goto_5
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final w()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lk90;->q:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "INSERT OR REPLACE INTO `rom_patch` (`name`,`uri`) VALUES (?,?)"

    return-object p0

    :pswitch_0
    const-string p0, "INSERT OR REPLACE INTO `rom_list` (`name`,`uri`) VALUES (?,?)"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
