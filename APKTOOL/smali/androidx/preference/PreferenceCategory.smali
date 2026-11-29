.class public Landroidx/preference/PreferenceCategory;
.super Landroidx/preference/PreferenceGroup;
.source "MyBoy"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const v0, 0x7f040436

    const v1, 0x101008c

    invoke-static {p1, v0, v1}, Lv90;->q(Landroid/content/Context;II)I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Landroidx/preference/PreferenceGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method


# virtual methods
.method public final B()Z
    .locals 0

    invoke-super {p0}, Landroidx/preference/Preference;->i()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final i()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final n(Lw50;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/preference/Preference;->n(Lw50;)V

    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p0, v0, :cond_0

    iget-object p0, p1, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    invoke-static {p0}, Li0;->n(Landroid/view/View;)V

    :cond_0
    return-void
.end method
