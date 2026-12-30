.class public Lcom/fastemulator/gba/CatAdapter;
.super Landroid/widget/ArrayAdapter;
.source "MyBoy"


# instance fields
.field public map:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;IILjava/util/List;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;IILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public final rebuild()V
    .locals 7

    invoke-static {p0}, Lcom/fastemulator/gba/MbCover;->filter(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :mb_all

    return-void

    :mb_all

    sget v0, Lcom/fastemulator/gba/Cat;->cur:I

    if-nez v0, :filt

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fastemulator/gba/CatAdapter;->map:[I

    return-void

    :filt
    const/16 v1, 0x63

    if-ne v0, v1, :mb_norm

    invoke-virtual {p0}, Lcom/fastemulator/gba/CatAdapter;->mbRecent()V

    return-void

    :mb_norm
    invoke-super {p0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v1

    new-array v2, v1, [I

    const/4 v3, 0x0

    const/4 v4, 0x0

    :lp
    if-ge v3, v1, :done

    invoke-super {p0, v3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/fastemulator/gba/Cat;->of(Ljava/lang/String;)I

    move-result v5

    sget v6, Lcom/fastemulator/gba/Cat;->cur:I

    if-ne v5, v6, :nx

    aput v3, v2, v4

    add-int/lit8 v4, v4, 0x1

    :nx
    add-int/lit8 v3, v3, 0x1

    goto :lp

    :done
    invoke-static {v2, v4}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    iput-object v2, p0, Lcom/fastemulator/gba/CatAdapter;->map:[I

    return-void
.end method

.method public final getCount()I
    .locals 1

    iget-object v0, p0, Lcom/fastemulator/gba/CatAdapter;->map:[I

    if-nez v0, :a

    invoke-super {p0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v0

    return v0

    :a
    array-length v0, v0

    return v0
.end method

.method public final getItem(I)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/fastemulator/gba/CatAdapter;->map:[I

    if-eqz v0, :a

    aget p1, v0, p1

    :a
    invoke-super {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/CatAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/fastemulator/gba/Cat;->of(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    const-string v0, "mb_thumb"

    const-string v1, "id"

    invoke-static {p3, v0, v1}, Lcom/fastemulator/gba/Cat;->rid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/ImageView;

    if-eqz v1, :done

    check-cast v0, Landroid/widget/ImageView;

    const-string v1, "mb_cat_"

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-static {p3, v1, v2}, Lcom/fastemulator/gba/Cat;->rid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    

    :done
    invoke-static {p2, v4}, Lcom/fastemulator/gba/MbRow;->fill(Landroid/view/View;Ljava/lang/Object;)V

    return-object p2
.end method

.method public final all()Ljava/util/ArrayList;
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-super {p0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v1

    const/4 v2, 0x0

    :lp
    if-ge v2, v1, :dn

    invoke-super {p0, v2}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :lp

    :dn
    return-object v0
.end method


.method public notifyDataSetChanged()V
    .locals 0

    invoke-virtual {p0}, Lcom/fastemulator/gba/CatAdapter;->rebuild()V

    invoke-super {p0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method


.method public final mbRecent()V
    .locals 4

    invoke-super {p0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v0

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :mb_lp
    if-ge v2, v0, :mb_dn

    invoke-super {p0, v2}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :mb_lp

    :mb_dn
    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/fastemulator/gba/MbRecent;->build(Landroid/content/Context;[Ljava/lang/String;)[I

    move-result-object v2

    iput-object v2, p0, Lcom/fastemulator/gba/CatAdapter;->map:[I

    return-void
.end method
