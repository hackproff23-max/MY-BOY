.class public final synthetic Ls90;
.super Lfs;
.source "MyBoy"

# interfaces
.implements Lwr;


# instance fields
.field public final synthetic q:I


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    iput p7, p0, Ls90;->q:I

    invoke-direct/range {p0 .. p6}, Lfs;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Ls90;->q:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lir;

    check-cast p2, Lqf;

    iget-object p0, p0, Lp9;->d:Ljava/lang/Object;

    check-cast p0, Lt90;

    invoke-static {p0, p1, p2}, Lv90;->h(Lt90;Lir;Lqf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast p1, Lir;

    check-cast p2, Lqf;

    iget-object p0, p0, Lp9;->d:Ljava/lang/Object;

    check-cast p0, Lt90;

    invoke-static {p0, p1, p2}, Lv90;->h(Lt90;Lir;Lqf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
