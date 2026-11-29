.class public La6;
.super Landroid/widget/RadioButton;
.source "MyBoy"

# interfaces
.implements Lci0;
.implements Ldi0;


# instance fields
.field private mAppCompatEmojiTextHelper:Lu5;

.field private final mBackgroundTintHelper:Lk4;

.field private final mCompoundButtonHelper:Lq4;

.field private final mTextHelper:Ly6;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-static {p1}, Lyh0;->a(Landroid/content/Context;)V

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p0, p1}, Loh0;->a(Landroid/view/View;Landroid/content/Context;)V

    new-instance p1, Lq4;

    invoke-direct {p1, p0}, Lq4;-><init>(Landroid/widget/CompoundButton;)V

    iput-object p1, p0, La6;->mCompoundButtonHelper:Lq4;

    invoke-virtual {p1, p2, p3}, Lq4;->b(Landroid/util/AttributeSet;I)V

    new-instance p1, Lk4;

    invoke-direct {p1, p0}, Lk4;-><init>(Landroid/view/View;)V

    iput-object p1, p0, La6;->mBackgroundTintHelper:Lk4;

    invoke-virtual {p1, p2, p3}, Lk4;->d(Landroid/util/AttributeSet;I)V

    new-instance p1, Ly6;

    invoke-direct {p1, p0}, Ly6;-><init>(Landroid/widget/TextView;)V

    iput-object p1, p0, La6;->mTextHelper:Ly6;

    invoke-virtual {p1, p2, p3}, Ly6;->f(Landroid/util/AttributeSet;I)V

    invoke-direct {p0}, La6;->getEmojiTextViewHelper()Lu5;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Lu5;->c(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private getEmojiTextViewHelper()Lu5;
    .locals 1

    iget-object v0, p0, La6;->mAppCompatEmojiTextHelper:Lu5;

    if-nez v0, :cond_0

    new-instance v0, Lu5;

    invoke-direct {v0, p0}, Lu5;-><init>(Landroid/widget/TextView;)V

    iput-object v0, p0, La6;->mAppCompatEmojiTextHelper:Lu5;

    :cond_0
    return-object v0
.end method


# virtual methods
.method public drawableStateChanged()V
    .locals 1

    invoke-super {p0}, Landroid/widget/RadioButton;->drawableStateChanged()V

    iget-object v0, p0, La6;->mBackgroundTintHelper:Lk4;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lk4;->a()V

    :cond_0
    iget-object p0, p0, La6;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ly6;->b()V

    :cond_1
    return-void
.end method

.method public getSupportBackgroundTintList()Landroid/content/res/ColorStateList;
    .locals 0

    iget-object p0, p0, La6;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lk4;->b()Landroid/content/res/ColorStateList;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSupportBackgroundTintMode()Landroid/graphics/PorterDuff$Mode;
    .locals 0

    iget-object p0, p0, La6;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lk4;->c()Landroid/graphics/PorterDuff$Mode;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSupportButtonTintList()Landroid/content/res/ColorStateList;
    .locals 0

    iget-object p0, p0, La6;->mCompoundButtonHelper:Lq4;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lq4;->b:Landroid/content/res/ColorStateList;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSupportButtonTintMode()Landroid/graphics/PorterDuff$Mode;
    .locals 0

    iget-object p0, p0, La6;->mCompoundButtonHelper:Lq4;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lq4;->c:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSupportCompoundDrawablesTintList()Landroid/content/res/ColorStateList;
    .locals 0

    iget-object p0, p0, La6;->mTextHelper:Ly6;

    invoke-virtual {p0}, Ly6;->d()Landroid/content/res/ColorStateList;

    move-result-object p0

    return-object p0
.end method

.method public getSupportCompoundDrawablesTintMode()Landroid/graphics/PorterDuff$Mode;
    .locals 0

    iget-object p0, p0, La6;->mTextHelper:Ly6;

    invoke-virtual {p0}, Ly6;->e()Landroid/graphics/PorterDuff$Mode;

    move-result-object p0

    return-object p0
.end method

.method public isEmojiCompatEnabled()Z
    .locals 0

    invoke-direct {p0}, La6;->getEmojiTextViewHelper()Lu5;

    move-result-object p0

    invoke-virtual {p0}, Lu5;->b()Z

    move-result p0

    return p0
.end method

.method public setAllCaps(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/RadioButton;->setAllCaps(Z)V

    invoke-direct {p0}, La6;->getEmojiTextViewHelper()Lu5;

    move-result-object p0

    invoke-virtual {p0, p1}, Lu5;->d(Z)V

    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/RadioButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, La6;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lk4;->e()V

    :cond_0
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/RadioButton;->setBackgroundResource(I)V

    iget-object p0, p0, La6;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lk4;->f(I)V

    :cond_0
    return-void
.end method

.method public setButtonDrawable(I)V
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Llq0;->r(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, La6;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setButtonDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/RadioButton;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, La6;->mCompoundButtonHelper:Lq4;

    if-eqz p0, :cond_1

    iget-boolean p1, p0, Lq4;->f:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lq4;->f:Z

    return-void

    :cond_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lq4;->f:Z

    invoke-virtual {p0}, Lq4;->a()V

    :cond_1
    return-void
.end method

.method public setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/RadioButton;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, La6;->mTextHelper:Ly6;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ly6;->b()V

    :cond_0
    return-void
.end method

.method public setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/RadioButton;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, La6;->mTextHelper:Ly6;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ly6;->b()V

    :cond_0
    return-void
.end method

.method public setEmojiCompatEnabled(Z)V
    .locals 0

    invoke-direct {p0}, La6;->getEmojiTextViewHelper()Lu5;

    move-result-object p0

    invoke-virtual {p0, p1}, Lu5;->e(Z)V

    return-void
.end method

.method public setFilters([Landroid/text/InputFilter;)V
    .locals 1

    invoke-direct {p0}, La6;->getEmojiTextViewHelper()Lu5;

    move-result-object v0

    invoke-virtual {v0, p1}, Lu5;->a([Landroid/text/InputFilter;)[Landroid/text/InputFilter;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/widget/RadioButton;->setFilters([Landroid/text/InputFilter;)V

    return-void
.end method

.method public setSupportBackgroundTintList(Landroid/content/res/ColorStateList;)V
    .locals 0

    iget-object p0, p0, La6;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lk4;->h(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method public setSupportBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .locals 0

    iget-object p0, p0, La6;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lk4;->i(Landroid/graphics/PorterDuff$Mode;)V

    :cond_0
    return-void
.end method

.method public setSupportButtonTintList(Landroid/content/res/ColorStateList;)V
    .locals 0

    iget-object p0, p0, La6;->mCompoundButtonHelper:Lq4;

    if-eqz p0, :cond_0

    iput-object p1, p0, Lq4;->b:Landroid/content/res/ColorStateList;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lq4;->d:Z

    invoke-virtual {p0}, Lq4;->a()V

    :cond_0
    return-void
.end method

.method public setSupportButtonTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .locals 0

    iget-object p0, p0, La6;->mCompoundButtonHelper:Lq4;

    if-eqz p0, :cond_0

    iput-object p1, p0, Lq4;->c:Landroid/graphics/PorterDuff$Mode;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lq4;->e:Z

    invoke-virtual {p0}, Lq4;->a()V

    :cond_0
    return-void
.end method

.method public setSupportCompoundDrawablesTintList(Landroid/content/res/ColorStateList;)V
    .locals 1

    iget-object v0, p0, La6;->mTextHelper:Ly6;

    invoke-virtual {v0, p1}, Ly6;->l(Landroid/content/res/ColorStateList;)V

    iget-object p0, p0, La6;->mTextHelper:Ly6;

    invoke-virtual {p0}, Ly6;->b()V

    return-void
.end method

.method public setSupportCompoundDrawablesTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .locals 1

    iget-object v0, p0, La6;->mTextHelper:Ly6;

    invoke-virtual {v0, p1}, Ly6;->m(Landroid/graphics/PorterDuff$Mode;)V

    iget-object p0, p0, La6;->mTextHelper:Ly6;

    invoke-virtual {p0}, Ly6;->b()V

    return-void
.end method
