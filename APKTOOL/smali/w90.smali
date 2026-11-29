.class public final Lw90;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lbg;
.implements Lcg;


# static fields
.field public static final d:Lw90;

.field public static final f:Lw90;


# instance fields
.field public final synthetic c:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lw90;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lw90;-><init>(I)V

    sput-object v0, Lw90;->d:Lw90;

    new-instance v0, Lw90;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lw90;-><init>(I)V

    sput-object v0, Lw90;->f:Lw90;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lw90;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;Lwr;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lw90;->c:I

    packed-switch v0, :pswitch_data_0

    invoke-interface {p2, p1, p0}, Lwr;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_0
    invoke-interface {p2, p1, p0}, Lwr;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final getKey()Lcg;
    .locals 1

    iget v0, p0, Lw90;->c:I

    packed-switch v0, :pswitch_data_0

    return-object p0

    :pswitch_0
    sget-object p0, Lw90;->d:Lw90;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final h(Ldg;)Ldg;
    .locals 1

    iget v0, p0, Lw90;->c:I

    packed-switch v0, :pswitch_data_0

    invoke-static {p0, p1}, Lv90;->J(Lbg;Ldg;)Ldg;

    move-result-object p0

    return-object p0

    :pswitch_0
    invoke-static {p0, p1}, Lv90;->J(Lbg;Ldg;)Ldg;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Lcg;)Lbg;
    .locals 1

    iget v0, p0, Lw90;->c:I

    packed-switch v0, :pswitch_data_0

    invoke-static {p0, p1}, Lv90;->p(Lbg;Lcg;)Lbg;

    move-result-object p0

    return-object p0

    :pswitch_0
    invoke-static {p0, p1}, Lv90;->p(Lbg;Lcg;)Lbg;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final o(Lcg;)Ldg;
    .locals 1

    iget v0, p0, Lw90;->c:I

    packed-switch v0, :pswitch_data_0

    invoke-static {p0, p1}, Lv90;->E(Lbg;Lcg;)Ldg;

    move-result-object p0

    return-object p0

    :pswitch_0
    invoke-static {p0, p1}, Lv90;->E(Lbg;Lcg;)Ldg;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
