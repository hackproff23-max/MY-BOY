.class public final synthetic Le;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lir;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Le;->c:I

    iput-object p1, p0, Le;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lk10;Lj10;)V
    .locals 0

    const/4 p2, 0x1

    iput p2, p0, Le;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Le;->c:I

    sget-object v1, Lzk0;->a:Lzk0;

    iget-object p0, p0, Le;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lii;

    check-cast p1, Lxq;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lii;->h:Ljava/lang/Object;

    return-object v1

    :pswitch_0
    check-cast p0, Lk10;

    check-cast p1, Ljava/lang/Throwable;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lk10;->d(Ljava/lang/Object;)V

    return-object v1

    :pswitch_1
    check-cast p0, Lm;

    if-ne p1, p0, :cond_0

    const-string p0, "(this Collection)"

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
