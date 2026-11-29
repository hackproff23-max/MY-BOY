.class public final Ls30;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lw60;
.implements Ln40;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Ls30;->a:I

    iput-object p1, p0, Ls30;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/String;Lir;Lrf;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Ls30;->a:I

    iget-object p0, p0, Ls30;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lu40;

    invoke-virtual {p0, p1, p2, p3}, Lu40;->b(Ljava/lang/String;Lir;Lrf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast p0, Lx30;

    invoke-virtual {p0, p1, p2, p3}, Lx30;->b(Ljava/lang/String;Lir;Lrf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c()Lia0;
    .locals 1

    iget v0, p0, Ls30;->a:I

    iget-object p0, p0, Ls30;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lu40;

    iget-object p0, p0, Lu40;->b:Lbe;

    return-object p0

    :pswitch_0
    check-cast p0, Lx30;

    iget-object p0, p0, Lx30;->b:Lia0;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
