.class public final Lki0;
.super Lv90;
.source "MyBoy"


# instance fields
.field public final synthetic t:I

.field public u:Z

.field public v:I

.field public final synthetic w:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljn0;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lki0;->t:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lki0;->w:Ljava/lang/Object;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lki0;->u:Z

    iput p1, p0, Lki0;->v:I

    return-void
.end method

.method public constructor <init>(Lli0;I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lki0;->t:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lki0;->w:Ljava/lang/Object;

    iput p2, p0, Lki0;->v:I

    iput-boolean v0, p0, Lki0;->u:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget v0, p0, Lki0;->t:I

    iget-object v1, p0, Lki0;->w:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    iget-boolean v0, p0, Lki0;->u:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lki0;->u:Z

    check-cast v1, Ljn0;

    iget-object p0, v1, Ljn0;->d:Lkn0;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lkn0;->a()V

    :cond_1
    :goto_0
    return-void

    :pswitch_0
    check-cast v1, Lli0;

    iget-object p0, v1, Lli0;->a:Landroidx/appcompat/widget/Toolbar;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public onAnimationCancel()V
    .locals 1

    iget v0, p0, Lki0;->t:I

    packed-switch v0, :pswitch_data_0

    return-void

    :pswitch_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lki0;->u:Z

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationEnd()V
    .locals 3

    iget v0, p0, Lki0;->t:I

    iget-object v1, p0, Lki0;->w:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    iget v0, p0, Lki0;->v:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lki0;->v:I

    check-cast v1, Ljn0;

    iget-object v2, v1, Ljn0;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ne v0, v2, :cond_1

    iget-object v0, v1, Ljn0;->d:Lkn0;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkn0;->onAnimationEnd()V

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lki0;->v:I

    iput-boolean v0, p0, Lki0;->u:Z

    iput-boolean v0, v1, Ljn0;->e:Z

    :cond_1
    return-void

    :pswitch_0
    iget-boolean v0, p0, Lki0;->u:Z

    if-nez v0, :cond_2

    check-cast v1, Lli0;

    iget-object v0, v1, Lli0;->a:Landroidx/appcompat/widget/Toolbar;

    iget p0, p0, Lki0;->v:I

    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
