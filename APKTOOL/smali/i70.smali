.class public final Li70;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lzl0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroidx/recyclerview/widget/h;


# direct methods
.method public synthetic constructor <init>(Landroidx/recyclerview/widget/h;I)V
    .locals 0

    iput p2, p0, Li70;->a:I

    iput-object p1, p0, Li70;->b:Landroidx/recyclerview/widget/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Li70;->a:I

    iget-object p0, p0, Li70;->b:Landroidx/recyclerview/widget/h;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/h;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/h;->getPaddingBottom()I

    move-result p0

    :goto_0
    sub-int/2addr v0, p0

    return v0

    :pswitch_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/h;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/h;->getPaddingRight()I

    move-result p0

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Landroid/view/View;)I
    .locals 1

    iget v0, p0, Li70;->a:I

    iget-object p0, p0, Li70;->b:Landroidx/recyclerview/widget/h;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Ll70;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/h;->getDecoratedTop(Landroid/view/View;)I

    move-result p0

    iget p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    :goto_0
    sub-int/2addr p0, p1

    return p0

    :pswitch_0
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Ll70;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/h;->getDecoratedLeft(Landroid/view/View;)I

    move-result p0

    iget p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c(I)Landroid/view/View;
    .locals 1

    iget v0, p0, Li70;->a:I

    iget-object p0, p0, Li70;->b:Landroidx/recyclerview/widget/h;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/h;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    return-object p0

    :pswitch_0
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/h;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final d()I
    .locals 1

    iget v0, p0, Li70;->a:I

    iget-object p0, p0, Li70;->b:Landroidx/recyclerview/widget/h;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/h;->getPaddingTop()I

    move-result p0

    return p0

    :pswitch_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/h;->getPaddingLeft()I

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final e(Landroid/view/View;)I
    .locals 1

    iget v0, p0, Li70;->a:I

    iget-object p0, p0, Li70;->b:Landroidx/recyclerview/widget/h;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Ll70;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/h;->getDecoratedBottom(Landroid/view/View;)I

    move-result p0

    iget p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    :goto_0
    add-int/2addr p0, p1

    return p0

    :pswitch_0
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Ll70;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/h;->getDecoratedRight(Landroid/view/View;)I

    move-result p0

    iget p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
