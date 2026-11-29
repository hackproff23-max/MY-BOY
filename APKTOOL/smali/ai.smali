.class public final Lai;
.super Lav;
.source "MyBoy"

# interfaces
.implements Lgr;


# instance fields
.field public final synthetic d:I

.field public final synthetic f:Landroidx/fragment/app/g;

.field public final synthetic g:Ljava/lang/Object;

.field public final synthetic i:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/g;Landroid/view/ViewGroup;Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lai;->d:I

    iput-object p1, p0, Lai;->f:Landroidx/fragment/app/g;

    iput-object p2, p0, Lai;->i:Landroid/view/ViewGroup;

    iput-object p3, p0, Lai;->g:Ljava/lang/Object;

    invoke-direct {p0, v0}, Lav;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/g;Ljava/lang/Object;Landroid/view/ViewGroup;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lai;->d:I

    iput-object p1, p0, Lai;->f:Landroidx/fragment/app/g;

    iput-object p2, p0, Lai;->g:Ljava/lang/Object;

    iput-object p3, p0, Lai;->i:Landroid/view/ViewGroup;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lav;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 11

    iget v0, p0, Lai;->d:I

    sget-object v1, Lzk0;->a:Lzk0;

    iget-object v2, p0, Lai;->i:Landroid/view/ViewGroup;

    iget-object v3, p0, Lai;->g:Ljava/lang/Object;

    iget-object p0, p0, Lai;->f:Landroidx/fragment/app/g;

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Landroidx/fragment/app/g;->c:Ljava/util/ArrayList;

    iget-object v4, p0, Landroidx/fragment/app/g;->f:Lmq;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    const-string v6, "FragmentManager"

    const/4 v7, 0x2

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v8, 0x0

    move v9, v8

    :cond_1
    if-ge v9, v5, :cond_3

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Lci;

    iget-object v10, v10, Landroidx/fragment/app/f;->a:Landroidx/fragment/app/f0;

    iget-boolean v10, v10, Landroidx/fragment/app/f0;->g:Z

    if-nez v10, :cond_1

    invoke-static {v7}, Landroidx/fragment/app/y;->L(I)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "Completing animating immediately"

    invoke-static {v6, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    new-instance v2, Lz9;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lci;

    iget-object v0, v0, Landroidx/fragment/app/f;->a:Landroidx/fragment/app/f0;

    iget-object v0, v0, Landroidx/fragment/app/f0;->c:Landroidx/fragment/app/o;

    new-instance v5, Lh2;

    const/16 v6, 0xb

    invoke-direct {v5, p0, v6}, Lh2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v0, v3, v2, v5}, Lmq;->u(Landroidx/fragment/app/o;Ljava/lang/Object;Lz9;Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Lz9;->a()V

    goto :goto_1

    :cond_3
    :goto_0
    invoke-static {v7}, Landroidx/fragment/app/y;->L(I)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "Animating to start"

    invoke-static {v6, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    iget-object v0, p0, Landroidx/fragment/app/g;->q:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lu4;

    const/4 v5, 0x4

    invoke-direct {v3, v5, p0, v2}, Lu4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v0, v3}, Lmq;->d(Ljava/lang/Object;Lu4;)V

    :goto_1
    return-object v1

    :pswitch_0
    iget-object p0, p0, Landroidx/fragment/app/g;->f:Lmq;

    invoke-virtual {p0, v2, v3}, Lmq;->e(Landroid/view/ViewGroup;Ljava/lang/Object;)V

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
