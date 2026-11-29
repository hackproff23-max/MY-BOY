.class public final synthetic Lx9;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lxr;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Lx9;->c:I

    iput-object p1, p0, Lx9;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lk10;Lj10;)V
    .locals 0

    const/4 p2, 0x1

    iput p2, p0, Lx9;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx9;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lx9;->c:I

    sget-object v1, Lzk0;->a:Lzk0;

    iget-object p0, p0, Lx9;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lic0;

    check-cast p1, Ljava/lang/Throwable;

    check-cast p2, Lzk0;

    check-cast p3, Ldg;

    invoke-virtual {p0}, Lic0;->b()V

    return-object v1

    :pswitch_0
    check-cast p0, Lk10;

    check-cast p1, Ljava/lang/Throwable;

    check-cast p2, Lzk0;

    check-cast p3, Ldg;

    sget-object p1, Lk10;->q:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Lk10;->d(Ljava/lang/Object;)V

    return-object v1

    :pswitch_1
    check-cast p0, Le;

    check-cast p1, Ljava/lang/Throwable;

    check-cast p3, Ldg;

    invoke-virtual {p0, p1}, Le;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
