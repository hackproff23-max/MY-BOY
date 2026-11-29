.class public final Lq20;
.super Lav;
.source "MyBoy"

# interfaces
.implements Lgr;


# instance fields
.field public final synthetic d:I

.field public final synthetic f:Lx20;


# direct methods
.method public synthetic constructor <init>(Lx20;I)V
    .locals 0

    iput p2, p0, Lq20;->d:I

    iput-object p1, p0, Lq20;->f:Lx20;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lav;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 5

    iget v0, p0, Lq20;->d:I

    sget-object v1, Lzk0;->a:Lzk0;

    iget-object p0, p0, Lq20;->f:Lx20;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Lx20;->b()V

    return-object v1

    :pswitch_0
    iget-object v0, p0, Lx20;->c:Lo20;

    const/4 v2, 0x0

    if-nez v0, :cond_2

    iget-object v0, p0, Lx20;->b:Ls7;

    invoke-virtual {v0}, Ls7;->a()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/util/AbstractList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lo20;

    iget-boolean v4, v4, Lo20;->a:Z

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_1
    move-object v3, v2

    :goto_0
    move-object v0, v3

    check-cast v0, Lo20;

    :cond_2
    iput-object v2, p0, Lx20;->c:Lo20;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lo20;->a()V

    :cond_3
    return-object v1

    :pswitch_1
    invoke-virtual {p0}, Lx20;->b()V

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
