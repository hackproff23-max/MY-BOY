.class public final Lq3;
.super Lhu;
.source "MyBoy"


# instance fields
.field public final synthetic t:I

.field public final u:Landroid/graphics/drawable/Animatable;


# direct methods
.method public synthetic constructor <init>(Landroid/graphics/drawable/Animatable;I)V
    .locals 0

    iput p2, p0, Lq3;->t:I

    iput-object p1, p0, Lq3;->u:Landroid/graphics/drawable/Animatable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final N()V
    .locals 1

    iget v0, p0, Lq3;->t:I

    packed-switch v0, :pswitch_data_0

    iget-object p0, p0, Lq3;->u:Landroid/graphics/drawable/Animatable;

    check-cast p0, Ly3;

    invoke-virtual {p0}, Ly3;->start()V

    return-void

    :pswitch_0
    iget-object p0, p0, Lq3;->u:Landroid/graphics/drawable/Animatable;

    invoke-interface {p0}, Landroid/graphics/drawable/Animatable;->start()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final O()V
    .locals 1

    iget v0, p0, Lq3;->t:I

    packed-switch v0, :pswitch_data_0

    iget-object p0, p0, Lq3;->u:Landroid/graphics/drawable/Animatable;

    check-cast p0, Ly3;

    invoke-virtual {p0}, Ly3;->stop()V

    return-void

    :pswitch_0
    iget-object p0, p0, Lq3;->u:Landroid/graphics/drawable/Animatable;

    invoke-interface {p0}, Landroid/graphics/drawable/Animatable;->stop()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
