.class public final Lu50;
.super Lh0;
.source "MyBoy"


# instance fields
.field public final synthetic a:Lv50;


# direct methods
.method public constructor <init>(Lv50;)V
    .locals 0

    iput-object p1, p0, Lu50;->a:Lv50;

    invoke-direct {p0}, Lh0;-><init>()V

    return-void
.end method


# virtual methods
.method public final onInitializeAccessibilityNodeInfo(Landroid/view/View;Lv0;)V
    .locals 1

    iget-object p0, p0, Lu50;->a:Lv50;

    iget-object v0, p0, Lv50;->b:Lh0;

    invoke-virtual {v0, p1, p2}, Lh0;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lv0;)V

    iget-object p0, p0, Lv50;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/f;

    move-result-object p0

    instance-of p2, p0, Lo50;

    if-nez p2, :cond_0

    return-void

    :cond_0
    check-cast p0, Lo50;

    invoke-virtual {p0, p1}, Lo50;->c(I)Landroidx/preference/Preference;

    return-void
.end method

.method public final performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
    .locals 0

    iget-object p0, p0, Lu50;->a:Lv50;

    iget-object p0, p0, Lv50;->b:Lh0;

    invoke-virtual {p0, p1, p2, p3}, Lh0;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method
