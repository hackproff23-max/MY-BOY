.class public final Low;
.super Landroid/widget/BaseAdapter;
.source "MyBoy"


# instance fields
.field public a:I

.field public final synthetic b:Lpw;


# direct methods
.method public constructor <init>(Lpw;)V
    .locals 0

    iput-object p1, p0, Low;->b:Lpw;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 p1, -0x1

    iput p1, p0, Low;->a:I

    invoke-virtual {p0}, Low;->a()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget-object v0, p0, Low;->b:Lpw;

    iget-object v1, v0, Lpw;->f:Lfz;

    invoke-virtual {v1}, Lfz;->getExpandedItem()Lpz;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v0, v0, Lpw;->f:Lfz;

    invoke-virtual {v0}, Lfz;->getNonActionItems()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lpz;

    if-ne v4, v1, :cond_0

    iput v3, p0, Low;->a:I

    return-void

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    iput v0, p0, Low;->a:I

    return-void
.end method

.method public final b(I)Lpz;
    .locals 2

    iget-object v0, p0, Low;->b:Lpw;

    iget-object v1, v0, Lpw;->f:Lfz;

    invoke-virtual {v1}, Lfz;->getNonActionItems()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p0, p0, Low;->a:I

    if-ltz p0, :cond_0

    if-lt p1, p0, :cond_0

    add-int/lit8 p1, p1, 0x1

    :cond_0
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lpz;

    return-object p0
.end method

.method public final getCount()I
    .locals 2

    iget-object v0, p0, Low;->b:Lpw;

    iget-object v1, v0, Lpw;->f:Lfz;

    invoke-virtual {v1}, Lfz;->getNonActionItems()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p0, p0, Low;->a:I

    if-gez p0, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, -0x1

    return v1
.end method

.method public final bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0, p1}, Low;->b(I)Lpz;

    move-result-object p0

    return-object p0
.end method

.method public final getItemId(I)J
    .locals 0

    int-to-long p0, p1

    return-wide p0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    iget-object p2, p0, Low;->b:Lpw;

    iget-object p2, p2, Lpw;->d:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0010

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    :cond_0
    move-object p3, p2

    check-cast p3, Le00;

    invoke-virtual {p0, p1}, Low;->b(I)Lpz;

    move-result-object p0

    invoke-interface {p3, p0, v0}, Le00;->initialize(Lpz;I)V

    return-object p2
.end method

.method public final notifyDataSetChanged()V
    .locals 0

    invoke-virtual {p0}, Low;->a()V

    invoke-super {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method
