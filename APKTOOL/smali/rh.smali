.class public final Lrh;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lsv;


# instance fields
.field public final synthetic c:I

.field public final d:Ljava/lang/Object;

.field public final f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lrh;->c:I

    iput-object p2, p0, Lrh;->d:Ljava/lang/Object;

    iput-object p3, p0, Lrh;->f:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x2

    iput v0, p0, Lrh;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh;->d:Ljava/lang/Object;

    sget-object v0, Lsb;->c:Lsb;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    iget-object v1, v0, Lsb;->a:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lqb;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lsb;->a(Ljava/lang/Class;[Ljava/lang/reflect/Method;)Lqb;

    move-result-object v1

    :goto_0
    iput-object v1, p0, Lrh;->f:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final d(Luv;Lnv;)V
    .locals 5

    iget v0, p0, Lrh;->c:I

    iget-object v1, p0, Lrh;->d:Ljava/lang/Object;

    iget-object v2, p0, Lrh;->f:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast v2, Lqb;

    iget-object p0, v2, Lqb;->a:Ljava/util/HashMap;

    invoke-virtual {p0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0, p1, p2, v1}, Lqb;->a(Ljava/util/List;Luv;Lnv;Ljava/lang/Object;)V

    sget-object v0, Lnv;->ON_ANY:Lnv;

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-static {p0, p1, p2, v1}, Lqb;->a(Ljava/util/List;Luv;Lnv;Ljava/lang/Object;)V

    return-void

    :pswitch_0
    sget-object p1, Lnv;->ON_START:Lnv;

    if-ne p2, p1, :cond_0

    check-cast v1, Lpv;

    invoke-virtual {v1, p0}, Lpv;->b(Ltv;)V

    check-cast v2, Lhb0;

    invoke-virtual {v2}, Lhb0;->d()V

    :cond_0
    return-void

    :pswitch_1
    check-cast v1, Lwk;

    sget-object p0, Lqh;->a:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget p0, p0, v0

    packed-switch p0, :pswitch_data_1

    new-instance p0, Lyc;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :pswitch_2
    const-string p0, "ON_ANY must not been send by anybody"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    goto :goto_1

    :pswitch_3
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p0, v0, :cond_1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {p0}, Lod;->a(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object p0

    goto :goto_0

    :cond_1
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    :goto_0
    new-instance v0, Lyk;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v3, 0x1f4

    invoke-virtual {p0, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object p0, v1, Lwk;->c:Lpv;

    invoke-virtual {p0, v1}, Lpv;->b(Ltv;)V

    :pswitch_4
    check-cast v2, Lsv;

    if-eqz v2, :cond_2

    invoke-interface {v2, p1, p2}, Lsv;->d(Luv;Lnv;)V

    :cond_2
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_2
    .end packed-switch
.end method
