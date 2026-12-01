.class public Lcom/fastemulator/gba/MbAdapter;
.super Landroid/widget/ArrayAdapter;
.source "MyBoy"


# instance fields
.field public final a:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;[Ljava/lang/CharSequence;[I)V
    .locals 1

    const v0, 0x1090003

    invoke-direct {p0, p1, v0, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/fastemulator/gba/MbAdapter;->a:[I

    return-void
.end method

.method public static icon(I)Ljava/lang/String;
    .locals 1

    const v0, 0x7f090140

    if-ne p0, v0, :c1

    const-string v0, "mb_m_load"

    return-object v0

    :c1
    const v0, 0x7f090147

    if-ne p0, v0, :c2

    const-string v0, "mb_m_save"

    return-object v0

    :c2
    const v0, 0x7f09013c

    if-ne p0, v0, :c3

    const-string v0, "mb_m_speed"

    return-object v0

    :c3
    const v0, 0x7f090136

    if-ne p0, v0, :c4

    const-string v0, "mb_m_star"

    return-object v0

    :c4
    const v0, 0x7f090149

    if-eq p0, v0, :joy

    const v0, 0x7f09014a

    if-ne p0, v0, :c5

    :joy
    const-string v0, "mb_m_joy"

    return-object v0

    :c5
    const v0, 0x7f09013f

    if-eq p0, v0, :link

    const v0, 0x7f090135

    if-eq p0, v0, :link

    const v0, 0x7f090134

    if-ne p0, v0, :c6

    :link
    const-string v0, "mb_m_link"

    return-object v0

    :c6
    const v0, 0x7f09013e

    if-eq p0, v0, :globe

    const v0, 0x7f09014d

    if-eq p0, v0, :globe

    const v0, 0x7f09014c

    if-ne p0, v0, :c7

    :globe
    const-string v0, "mb_m_globe"

    return-object v0

    :c7
    const v0, 0x7f090148

    if-ne p0, v0, :c8

    const-string v0, "mb_m_shot"

    return-object v0

    :c8
    const v0, 0x7f090143

    if-ne p0, v0, :c9

    const-string v0, "mb_m_reset"

    return-object v0

    :c9
    const v0, 0x7f090137

    if-eq p0, v0, :close

    const v0, 0x7f090138

    if-eq p0, v0, :close

    const v0, 0x7f09013d

    if-ne p0, v0, :c10

    :close
    const-string v0, "mb_m_close"

    return-object v0

    :c10
    const-string v0, "mb_m_gen"

    return-object v0
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    if-nez p2, :have

    const-string v3, "mb_menu_row"

    const-string v4, "layout"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v3, p3, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    :have
    check-cast p2, Landroid/view/ViewGroup;

    const/4 v3, 0x0

    invoke-virtual {p2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    const/4 v4, 0x1

    invoke-virtual {p2, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v5, p0, Lcom/fastemulator/gba/MbAdapter;->a:[I

    aget v5, v5, p1

    invoke-static {v5}, Lcom/fastemulator/gba/MbAdapter;->icon(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "drawable"

    invoke-virtual {v1, v5, v6, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    return-object p2
.end method
