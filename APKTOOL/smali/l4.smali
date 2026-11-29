.class public Ll4;
.super Landroid/widget/Button;
.source "MyBoy"

# interfaces
.implements Ldi0;


# instance fields
.field private mAppCompatEmojiTextHelper:Lu5;

.field private final mBackgroundTintHelper:Lk4;

.field private final mTextHelper:Ly6;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-static {p1}, Lyh0;->a(Landroid/content/Context;)V

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p0, p1}, Loh0;->a(Landroid/view/View;Landroid/content/Context;)V

    new-instance p1, Lk4;

    invoke-direct {p1, p0}, Lk4;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Ll4;->mBackgroundTintHelper:Lk4;

    invoke-virtual {p1, p2, p3}, Lk4;->d(Landroid/util/AttributeSet;I)V

    new-instance p1, Ly6;

    invoke-direct {p1, p0}, Ly6;-><init>(Landroid/widget/TextView;)V

    iput-object p1, p0, Ll4;->mTextHelper:Ly6;

    invoke-virtual {p1, p2, p3}, Ly6;->f(Landroid/util/AttributeSet;I)V

    invoke-virtual {p1}, Ly6;->b()V

    invoke-direct {p0}, Ll4;->getEmojiTextViewHelper()Lu5;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Lu5;->c(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private getEmojiTextViewHelper()Lu5;
    .locals 1

    iget-object v0, p0, Ll4;->mAppCompatEmojiTextHelper:Lu5;

    if-nez v0, :cond_0

    new-instance v0, Lu5;

    invoke-direct {v0, p0}, Lu5;-><init>(Landroid/widget/TextView;)V

    iput-object v0, p0, Ll4;->mAppCompatEmojiTextHelper:Lu5;

    :cond_0
    return-object v0
.end method


# virtual methods
.method public drawableStateChanged()V
    .locals 1

    invoke-super {p0}, Landroid/widget/Button;->drawableStateChanged()V

    iget-object v0, p0, Ll4;->mBackgroundTintHelper:Lk4;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lk4;->a()V

    :cond_0
    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ly6;->b()V

    :cond_1
    return-void
.end method

.method public getAutoSizeMaxTextSize()I
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-super {p0}, Landroid/widget/Button;->getAutoSizeMaxTextSize()I

    move-result p0

    return p0

    :cond_0
    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    iget-object p0, p0, Ly6;->i:Lh7;

    iget p0, p0, Lh7;->e:F

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public getAutoSizeMinTextSize()I
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-super {p0}, Landroid/widget/Button;->getAutoSizeMinTextSize()I

    move-result p0

    return p0

    :cond_0
    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    iget-object p0, p0, Ly6;->i:Lh7;

    iget p0, p0, Lh7;->d:F

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public getAutoSizeStepGranularity()I
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-super {p0}, Landroid/widget/Button;->getAutoSizeStepGranularity()I

    move-result p0

    return p0

    :cond_0
    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    iget-object p0, p0, Ly6;->i:Lh7;

    iget p0, p0, Lh7;->c:F

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public getAutoSizeTextAvailableSizes()[I
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-super {p0}, Landroid/widget/Button;->getAutoSizeTextAvailableSizes()[I

    move-result-object p0

    return-object p0

    :cond_0
    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    iget-object p0, p0, Ly6;->i:Lh7;

    iget-object p0, p0, Lh7;->f:[I

    return-object p0

    :cond_1
    const/4 p0, 0x0

    new-array p0, p0, [I

    return-object p0
.end method

.method public getAutoSizeTextType()I
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-super {p0}, Landroid/widget/Button;->getAutoSizeTextType()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    return v0

    :cond_0
    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    iget-object p0, p0, Ly6;->i:Lh7;

    iget p0, p0, Lh7;->a:I

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getCustomSelectionActionModeCallback()Landroid/view/ActionMode$Callback;
    .locals 0

    invoke-super {p0}, Landroid/widget/Button;->getCustomSelectionActionModeCallback()Landroid/view/ActionMode$Callback;

    move-result-object p0

    invoke-static {p0}, Lch;->W(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode$Callback;

    move-result-object p0

    return-object p0
.end method

.method public getSupportBackgroundTintList()Landroid/content/res/ColorStateList;
    .locals 0

    iget-object p0, p0, Ll4;->mBackgroundTintHelper:Lk4;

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

    iget-object p0, p0, Ll4;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lk4;->c()Landroid/graphics/PorterDuff$Mode;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSupportCompoundDrawablesTintList()Landroid/content/res/ColorStateList;
    .locals 0

    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    invoke-virtual {p0}, Ly6;->d()Landroid/content/res/ColorStateList;

    move-result-object p0

    return-object p0
.end method

.method public getSupportCompoundDrawablesTintMode()Landroid/graphics/PorterDuff$Mode;
    .locals 0

    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    invoke-virtual {p0}, Ly6;->e()Landroid/graphics/PorterDuff$Mode;

    move-result-object p0

    return-object p0
.end method

.method public isEmojiCompatEnabled()Z
    .locals 0

    invoke-direct {p0}, Ll4;->getEmojiTextViewHelper()Lu5;

    move-result-object p0

    invoke-virtual {p0}, Lu5;->b()Z

    move-result p0

    return p0
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/Button;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    const-class p0, Landroid/widget/Button;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityRecord;->setClassName(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/Button;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    const-class p0, Landroid/widget/Button;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onLayout(ZIIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Landroid/widget/Button;->onLayout(ZIIII)V

    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p0, :cond_0

    sget-boolean p1, Lpn0;->c:Z

    if-nez p1, :cond_0

    iget-object p0, p0, Ly6;->i:Lh7;

    invoke-virtual {p0}, Lh7;->a()V

    :cond_0
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/Button;->onTextChanged(Ljava/lang/CharSequence;III)V

    iget-object p1, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p1, :cond_0

    sget-boolean p2, Lpn0;->c:Z

    if-nez p2, :cond_0

    iget-object p1, p1, Ly6;->i:Lh7;

    invoke-virtual {p1}, Lh7;->f()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    iget-object p0, p0, Ly6;->i:Lh7;

    invoke-virtual {p0}, Lh7;->a()V

    :cond_0
    return-void
.end method

.method public setAllCaps(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-direct {p0}, Ll4;->getEmojiTextViewHelper()Lu5;

    move-result-object p0

    invoke-virtual {p0, p1}, Lu5;->d(Z)V

    return-void
.end method

.method public setAutoSizeTextTypeUniformWithConfiguration(IIII)V
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/Button;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    return-void

    :cond_0
    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1, p2, p3, p4}, Ly6;->i(IIII)V

    :cond_1
    return-void
.end method

.method public setAutoSizeTextTypeUniformWithPresetSizes([II)V
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Landroid/widget/Button;->setAutoSizeTextTypeUniformWithPresetSizes([II)V

    return-void

    :cond_0
    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1, p2}, Ly6;->j([II)V

    :cond_1
    return-void
.end method

.method public setAutoSizeTextTypeWithDefaults(I)V
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Landroid/widget/Button;->setAutoSizeTextTypeWithDefaults(I)V

    return-void

    :cond_0
    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Ly6;->k(I)V

    :cond_1
    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, Ll4;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lk4;->e()V

    :cond_0
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/Button;->setBackgroundResource(I)V

    iget-object p0, p0, Ll4;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lk4;->f(I)V

    :cond_0
    return-void
.end method

.method public setCustomSelectionActionModeCallback(Landroid/view/ActionMode$Callback;)V
    .locals 0

    invoke-static {p1, p0}, Lch;->Y(Landroid/view/ActionMode$Callback;Landroid/widget/TextView;)Landroid/view/ActionMode$Callback;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/widget/Button;->setCustomSelectionActionModeCallback(Landroid/view/ActionMode$Callback;)V

    return-void
.end method

.method public setEmojiCompatEnabled(Z)V
    .locals 0

    invoke-direct {p0}, Ll4;->getEmojiTextViewHelper()Lu5;

    move-result-object p0

    invoke-virtual {p0, p1}, Lu5;->e(Z)V

    return-void
.end method

.method public setFilters([Landroid/text/InputFilter;)V
    .locals 1

    invoke-direct {p0}, Ll4;->getEmojiTextViewHelper()Lu5;

    move-result-object v0

    invoke-virtual {v0, p1}, Lu5;->a([Landroid/text/InputFilter;)[Landroid/text/InputFilter;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/widget/Button;->setFilters([Landroid/text/InputFilter;)V

    return-void
.end method

.method public setSupportAllCaps(Z)V
    .locals 0

    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p0, :cond_0

    iget-object p0, p0, Ly6;->a:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setAllCaps(Z)V

    :cond_0
    return-void
.end method

.method public setSupportBackgroundTintList(Landroid/content/res/ColorStateList;)V
    .locals 0

    iget-object p0, p0, Ll4;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lk4;->h(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method public setSupportBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .locals 0

    iget-object p0, p0, Ll4;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lk4;->i(Landroid/graphics/PorterDuff$Mode;)V

    :cond_0
    return-void
.end method

.method public setSupportCompoundDrawablesTintList(Landroid/content/res/ColorStateList;)V
    .locals 1

    iget-object v0, p0, Ll4;->mTextHelper:Ly6;

    invoke-virtual {v0, p1}, Ly6;->l(Landroid/content/res/ColorStateList;)V

    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    invoke-virtual {p0}, Ly6;->b()V

    return-void
.end method

.method public setSupportCompoundDrawablesTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .locals 1

    iget-object v0, p0, Ll4;->mTextHelper:Ly6;

    invoke-virtual {v0, p1}, Ly6;->m(Landroid/graphics/PorterDuff$Mode;)V

    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    invoke-virtual {p0}, Ly6;->b()V

    return-void
.end method

.method public setTextAppearance(Landroid/content/Context;I)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/widget/Button;->setTextAppearance(Landroid/content/Context;I)V

    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2}, Ly6;->g(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

.method public setTextSize(IF)V
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Landroid/widget/Button;->setTextSize(IF)V

    return-void

    :cond_0
    iget-object p0, p0, Ll4;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    iget-object p0, p0, Ly6;->i:Lh7;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lh7;->f()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1, p2}, Lh7;->g(IF)V

    :cond_1
    return-void
.end method
