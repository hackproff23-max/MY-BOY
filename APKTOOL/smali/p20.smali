.class public final Lp20;
.super Lav;
.source "MyBoy"

# interfaces
.implements Lir;


# instance fields
.field public final synthetic d:I

.field public final synthetic f:Lx20;


# direct methods
.method public synthetic constructor <init>(Lx20;I)V
    .locals 0

    iput p2, p0, Lp20;->d:I

    iput-object p1, p0, Lp20;->f:Lx20;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lav;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    iget v0, p0, Lp20;->d:I

    sget-object v1, Lzk0;->a:Lzk0;

    const/4 v2, 0x0

    iget-object p0, p0, Lp20;->f:Lx20;

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lm8;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lx20;->c:Lo20;

    if-nez v0, :cond_2

    iget-object p0, p0, Lx20;->b:Ls7;

    invoke-virtual {p0}, Ls7;->a()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/util/AbstractList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lo20;

    iget-boolean v3, v3, Lo20;->a:Z

    if-eqz v3, :cond_0

    move-object v2, v0

    :cond_1
    move-object v0, v2

    check-cast v0, Lo20;

    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Lo20;->c(Lm8;)V

    :cond_3
    return-object v1

    :pswitch_0
    check-cast p1, Lm8;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lx20;->b:Ls7;

    invoke-virtual {v0}, Ls7;->a()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/util/AbstractList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lo20;

    iget-boolean v4, v4, Lo20;->a:Z

    if-eqz v4, :cond_4

    move-object v2, v3

    :cond_5
    check-cast v2, Lo20;

    iput-object v2, p0, Lx20;->c:Lo20;

    if-eqz v2, :cond_6

    invoke-virtual {v2, p1}, Lo20;->d(Lm8;)V

    :cond_6
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
