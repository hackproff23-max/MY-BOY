.class public Lc7;
.super Landroid/widget/TextView;
.source "MyBoy"

# interfaces
.implements Ldi0;


# instance fields
.field private final mBackgroundTintHelper:Lk4;

.field private mEmojiTextViewHelper:Lu5;

.field private mIsSetTypefaceProcessing:Z

.field private mPrecomputedTextFuture:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "Lc50;",
            ">;"
        }
    .end annotation
.end field

.field private mSuperCaller:Lz6;

.field private final mTextClassifierHelper:Lr6;

.field private final mTextHelper:Ly6;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x1010084

    invoke-direct {p0, p1, p2, v0}, Lc7;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-static {p1}, Lyh0;->a(Landroid/content/Context;)V

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lc7;->mIsSetTypefaceProcessing:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lc7;->mSuperCaller:Lz6;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p0, p1}, Loh0;->a(Landroid/view/View;Landroid/content/Context;)V

    new-instance p1, Lk4;

    invoke-direct {p1, p0}, Lk4;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lc7;->mBackgroundTintHelper:Lk4;

    invoke-virtual {p1, p2, p3}, Lk4;->d(Landroid/util/AttributeSet;I)V

    new-instance p1, Ly6;

    invoke-direct {p1, p0}, Ly6;-><init>(Landroid/widget/TextView;)V

    iput-object p1, p0, Lc7;->mTextHelper:Ly6;

    invoke-virtual {p1, p2, p3}, Ly6;->f(Landroid/util/AttributeSet;I)V

    invoke-virtual {p1}, Ly6;->b()V

    new-instance p1, Lr6;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p0, p1, Lr6;->a:Landroid/widget/TextView;

    iput-object p1, p0, Lc7;->mTextClassifierHelper:Lr6;

    invoke-direct {p0}, Lc7;->getEmojiTextViewHelper()Lu5;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Lu5;->c(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static synthetic access$001(Lc7;)I
    .locals 0

    invoke-super {p0}, Landroid/widget/TextView;->getAutoSizeMaxTextSize()I

    move-result p0

    return p0
.end method

.method public static synthetic access$1001(Lc7;I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/TextView;->setFirstBaselineToTopHeight(I)V

    return-void
.end method

.method public static synthetic access$101(Lc7;)I
    .locals 0

    invoke-super {p0}, Landroid/widget/TextView;->getAutoSizeMinTextSize()I

    move-result p0

    return p0
.end method

.method public static synthetic access$1101(Lc7;I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/TextView;->setLastBaselineToBottomHeight(I)V

    return-void
.end method

.method public static synthetic access$1201(Lc7;IF)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->setLineHeight(IF)V

    return-void
.end method

.method public static synthetic access$201(Lc7;)I
    .locals 0

    invoke-super {p0}, Landroid/widget/TextView;->getAutoSizeStepGranularity()I

    move-result p0

    return p0
.end method

.method public static synthetic access$301(Lc7;)[I
    .locals 0

    invoke-super {p0}, Landroid/widget/TextView;->getAutoSizeTextAvailableSizes()[I

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$401(Lc7;)I
    .locals 0

    invoke-super {p0}, Landroid/widget/TextView;->getAutoSizeTextType()I

    move-result p0

    return p0
.end method

.method public static synthetic access$501(Lc7;)Landroid/view/textclassifier/TextClassifier;
    .locals 0

    invoke-super {p0}, Landroid/widget/TextView;->getTextClassifier()Landroid/view/textclassifier/TextClassifier;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$601(Lc7;IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    return-void
.end method

.method public static synthetic access$701(Lc7;[II)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithPresetSizes([II)V

    return-void
.end method

.method public static synthetic access$801(Lc7;I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/TextView;->setAutoSizeTextTypeWithDefaults(I)V

    return-void
.end method

.method public static synthetic access$901(Lc7;Landroid/view/textclassifier/TextClassifier;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/TextView;->setTextClassifier(Landroid/view/textclassifier/TextClassifier;)V

    return-void
.end method

.method private getEmojiTextViewHelper()Lu5;
    .locals 1

    iget-object v0, p0, Lc7;->mEmojiTextViewHelper:Lu5;

    if-nez v0, :cond_0

    new-instance v0, Lu5;

    invoke-direct {v0, p0}, Lu5;-><init>(Landroid/widget/TextView;)V

    iput-object v0, p0, Lc7;->mEmojiTextViewHelper:Lu5;

    :cond_0
    return-object v0
.end method


# virtual methods
.method public drawableStateChanged()V
    .locals 1

    invoke-super {p0}, Landroid/widget/TextView;->drawableStateChanged()V

    iget-object v0, p0, Lc7;->mBackgroundTintHelper:Lk4;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lk4;->a()V

    :cond_0
    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ly6;->b()V

    :cond_1
    return-void
.end method

.method public getAutoSizeMaxTextSize()I
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lc7;->getSuperCaller()Lz6;

    move-result-object p0

    check-cast p0, Lx1;

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lc7;

    invoke-static {p0}, Lc7;->access$001(Lc7;)I

    move-result p0

    return p0

    :cond_0
    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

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

    invoke-virtual {p0}, Lc7;->getSuperCaller()Lz6;

    move-result-object p0

    check-cast p0, Lx1;

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lc7;

    invoke-static {p0}, Lc7;->access$101(Lc7;)I

    move-result p0

    return p0

    :cond_0
    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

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

    invoke-virtual {p0}, Lc7;->getSuperCaller()Lz6;

    move-result-object p0

    check-cast p0, Lx1;

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lc7;

    invoke-static {p0}, Lc7;->access$201(Lc7;)I

    move-result p0

    return p0

    :cond_0
    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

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

    invoke-virtual {p0}, Lc7;->getSuperCaller()Lz6;

    move-result-object p0

    check-cast p0, Lx1;

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lc7;

    invoke-static {p0}, Lc7;->access$301(Lc7;)[I

    move-result-object p0

    return-object p0

    :cond_0
    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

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

    invoke-virtual {p0}, Lc7;->getSuperCaller()Lz6;

    move-result-object p0

    check-cast p0, Lx1;

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lc7;

    invoke-static {p0}, Lc7;->access$401(Lc7;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    return v0

    :cond_0
    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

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

    invoke-super {p0}, Landroid/widget/TextView;->getCustomSelectionActionModeCallback()Landroid/view/ActionMode$Callback;

    move-result-object p0

    invoke-static {p0}, Lch;->W(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode$Callback;

    move-result-object p0

    return-object p0
.end method

.method public getFirstBaselineToTopHeight()I
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public getLastBaselineToBottomHeight()I
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    add-int/2addr v0, p0

    return v0
.end method

.method public getSuperCaller()Lz6;
    .locals 3

    iget-object v0, p0, Lc7;->mSuperCaller:Lz6;

    if-nez v0, :cond_2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_0

    new-instance v0, Lb7;

    invoke-direct {v0, p0}, Lb7;-><init>(Lc7;)V

    iput-object v0, p0, Lc7;->mSuperCaller:Lz6;

    return-object v0

    :cond_0
    const/16 v2, 0x1c

    if-lt v1, v2, :cond_1

    new-instance v0, La7;

    invoke-direct {v0, p0}, La7;-><init>(Lc7;)V

    iput-object v0, p0, Lc7;->mSuperCaller:Lz6;

    return-object v0

    :cond_1
    const/16 v2, 0x1a

    if-lt v1, v2, :cond_2

    new-instance v0, Lx1;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lx1;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lc7;->mSuperCaller:Lz6;

    :cond_2
    return-object v0
.end method

.method public getSupportBackgroundTintList()Landroid/content/res/ColorStateList;
    .locals 0

    iget-object p0, p0, Lc7;->mBackgroundTintHelper:Lk4;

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

    iget-object p0, p0, Lc7;->mBackgroundTintHelper:Lk4;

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

    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    invoke-virtual {p0}, Ly6;->d()Landroid/content/res/ColorStateList;

    move-result-object p0

    return-object p0
.end method

.method public getSupportCompoundDrawablesTintMode()Landroid/graphics/PorterDuff$Mode;
    .locals 0

    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    invoke-virtual {p0}, Ly6;->e()Landroid/graphics/PorterDuff$Mode;

    move-result-object p0

    return-object p0
.end method

.method public getText()Ljava/lang/CharSequence;
    .locals 3

    iget-object v0, p0, Lc7;->mPrecomputedTextFuture:Ljava/util/concurrent/Future;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    iput-object v1, p0, Lc7;->mPrecomputedTextFuture:Ljava/util/concurrent/Future;

    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_1

    throw v1

    :cond_1
    invoke-static {p0}, Lch;->v(Lc7;)Lb50;

    throw v1

    :cond_2
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    invoke-super {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public getTextClassifier()Landroid/view/textclassifier/TextClassifier;
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_2

    iget-object v0, p0, Lc7;->mTextClassifierHelper:Lr6;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, v0, Lr6;->b:Landroid/view/textclassifier/TextClassifier;

    if-nez p0, :cond_1

    iget-object p0, v0, Lr6;->a:Landroid/widget/TextView;

    invoke-static {p0}, Lq6;->a(Landroid/widget/TextView;)Landroid/view/textclassifier/TextClassifier;

    move-result-object p0

    :cond_1
    return-object p0

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lc7;->getSuperCaller()Lz6;

    move-result-object p0

    check-cast p0, Lx1;

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lc7;

    invoke-static {p0}, Lc7;->access$501(Lc7;)Landroid/view/textclassifier/TextClassifier;

    move-result-object p0

    return-object p0
.end method

.method public getTextMetricsParamsCompat()Lb50;
    .locals 0

    invoke-static {p0}, Lch;->v(Lc7;)Lb50;

    move-result-object p0

    return-object p0
.end method

.method public isEmojiCompatEnabled()Z
    .locals 0

    invoke-direct {p0}, Lc7;->getEmojiTextViewHelper()Lu5;

    move-result-object p0

    invoke-virtual {p0}, Lu5;->b()Z

    move-result p0

    return p0
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 2

    invoke-super {p0, p1}, Landroid/widget/TextView;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    iget-object v1, p0, Lc7;->mTextHelper:Ly6;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v0, p0}, Ly6;->h(Landroid/view/inputmethod/EditorInfo;Landroid/view/inputmethod/InputConnection;Landroid/widget/TextView;)V

    invoke-static {p1, v0, p0}, Lmk0;->O(Landroid/view/inputmethod/EditorInfo;Landroid/view/inputmethod/InputConnection;Landroid/widget/TextView;)V

    return-object v0
.end method

.method public onDetachedFromWindow()V
    .locals 2

    invoke-super {p0}, Landroid/widget/TextView;->onDetachedFromWindow()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->onCheckIsTextEditor()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, p0}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    :cond_0
    return-void
.end method

.method public onLayout(ZIIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Landroid/widget/TextView;->onLayout(ZIIII)V

    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    if-eqz p0, :cond_0

    sget-boolean p1, Lpn0;->c:Z

    if-nez p1, :cond_0

    iget-object p0, p0, Ly6;->i:Lh7;

    invoke-virtual {p0}, Lh7;->a()V

    :cond_0
    return-void
.end method

.method public onMeasure(II)V
    .locals 3

    iget-object v0, p0, Lc7;->mPrecomputedTextFuture:Ljava/util/concurrent/Future;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    iput-object v1, p0, Lc7;->mPrecomputedTextFuture:Ljava/util/concurrent/Future;

    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_1

    throw v1

    :cond_1
    invoke-static {p0}, Lch;->v(Lc7;)Lb50;

    throw v1

    :cond_2
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onMeasure(II)V

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->onTextChanged(Ljava/lang/CharSequence;III)V

    iget-object p1, p0, Lc7;->mTextHelper:Ly6;

    if-eqz p1, :cond_0

    sget-boolean p2, Lpn0;->c:Z

    if-nez p2, :cond_0

    iget-object p1, p1, Ly6;->i:Lh7;

    invoke-virtual {p1}, Lh7;->f()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    iget-object p0, p0, Ly6;->i:Lh7;

    invoke-virtual {p0}, Lh7;->a()V

    :cond_0
    return-void
.end method

.method public setAllCaps(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/TextView;->setAllCaps(Z)V

    invoke-direct {p0}, Lc7;->getEmojiTextViewHelper()Lu5;

    move-result-object p0

    invoke-virtual {p0, p1}, Lu5;->d(Z)V

    return-void
.end method

.method public setAutoSizeTextTypeUniformWithConfiguration(IIII)V
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lc7;->getSuperCaller()Lz6;

    move-result-object p0

    check-cast p0, Lx1;

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lc7;

    invoke-static {p0, p1, p2, p3, p4}, Lc7;->access$601(Lc7;IIII)V

    return-void

    :cond_0
    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1, p2, p3, p4}, Ly6;->i(IIII)V

    :cond_1
    return-void
.end method

.method public setAutoSizeTextTypeUniformWithPresetSizes([II)V
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lc7;->getSuperCaller()Lz6;

    move-result-object p0

    check-cast p0, Lx1;

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lc7;

    invoke-static {p0, p1, p2}, Lc7;->access$701(Lc7;[II)V

    return-void

    :cond_0
    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1, p2}, Ly6;->j([II)V

    :cond_1
    return-void
.end method

.method public setAutoSizeTextTypeWithDefaults(I)V
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lc7;->getSuperCaller()Lz6;

    move-result-object p0

    check-cast p0, Lx1;

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lc7;

    invoke-static {p0, p1}, Lc7;->access$801(Lc7;I)V

    return-void

    :cond_0
    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Ly6;->k(I)V

    :cond_1
    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, Lc7;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lk4;->e()V

    :cond_0
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    iget-object p0, p0, Lc7;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lk4;->f(I)V

    :cond_0
    return-void
.end method

.method public setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ly6;->b()V

    :cond_0
    return-void
.end method

.method public setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ly6;->b()V

    :cond_0
    return-void
.end method

.method public setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    invoke-static {v0, p1}, Llq0;->r(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    if-eqz p2, :cond_1

    invoke-static {v0, p2}, Llq0;->r(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    goto :goto_1

    :cond_1
    move-object p2, v1

    :goto_1
    if-eqz p3, :cond_2

    invoke-static {v0, p3}, Llq0;->r(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    goto :goto_2

    :cond_2
    move-object p3, v1

    :goto_2
    if-eqz p4, :cond_3

    invoke-static {v0, p4}, Llq0;->r(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_3
    invoke-virtual {p0, p1, p2, p3, v1}, Lc7;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ly6;->b()V

    :cond_4
    return-void
.end method

.method public setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ly6;->b()V

    :cond_0
    return-void
.end method

.method public setCompoundDrawablesWithIntrinsicBounds(IIII)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    invoke-static {v0, p1}, Llq0;->r(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    if-eqz p2, :cond_1

    invoke-static {v0, p2}, Llq0;->r(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    goto :goto_1

    :cond_1
    move-object p2, v1

    :goto_1
    if-eqz p3, :cond_2

    invoke-static {v0, p3}, Llq0;->r(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    goto :goto_2

    :cond_2
    move-object p3, v1

    :goto_2
    if-eqz p4, :cond_3

    invoke-static {v0, p4}, Llq0;->r(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_3
    invoke-virtual {p0, p1, p2, p3, v1}, Lc7;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ly6;->b()V

    :cond_4
    return-void
.end method

.method public setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ly6;->b()V

    :cond_0
    return-void
.end method

.method public setCustomSelectionActionModeCallback(Landroid/view/ActionMode$Callback;)V
    .locals 0

    invoke-static {p1, p0}, Lch;->Y(Landroid/view/ActionMode$Callback;Landroid/widget/TextView;)Landroid/view/ActionMode$Callback;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/widget/TextView;->setCustomSelectionActionModeCallback(Landroid/view/ActionMode$Callback;)V

    return-void
.end method

.method public setEmojiCompatEnabled(Z)V
    .locals 0

    invoke-direct {p0}, Lc7;->getEmojiTextViewHelper()Lu5;

    move-result-object p0

    invoke-virtual {p0, p1}, Lu5;->e(Z)V

    return-void
.end method

.method public setFilters([Landroid/text/InputFilter;)V
    .locals 1

    invoke-direct {p0}, Lc7;->getEmojiTextViewHelper()Lu5;

    move-result-object v0

    invoke-virtual {v0, p1}, Lu5;->a([Landroid/text/InputFilter;)[Landroid/text/InputFilter;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    return-void
.end method

.method public setFirstBaselineToTopHeight(I)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lc7;->getSuperCaller()Lz6;

    move-result-object p0

    invoke-interface {p0, p1}, Lz6;->k(I)V

    return-void

    :cond_0
    invoke-static {p0, p1}, Lch;->O(Landroid/widget/TextView;I)V

    return-void
.end method

.method public setLastBaselineToBottomHeight(I)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lc7;->getSuperCaller()Lz6;

    move-result-object p0

    invoke-interface {p0, p1}, Lz6;->c(I)V

    return-void

    :cond_0
    invoke-static {p0, p1}, Lch;->P(Landroid/widget/TextView;I)V

    return-void
.end method

.method public setLineHeight(I)V
    .locals 0

    invoke-static {p0, p1}, Lch;->Q(Landroid/widget/TextView;I)V

    return-void
.end method

.method public setLineHeight(IF)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lc7;->getSuperCaller()Lz6;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lz6;->n(IF)V

    return-void

    :cond_0
    if-lt v0, v1, :cond_1

    invoke-static {p0, p1, p2}, Lr0;->h(Landroid/widget/TextView;IF)V

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    invoke-static {p1, p2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p0, p1}, Lch;->Q(Landroid/widget/TextView;I)V

    return-void
.end method

.method public setPrecomputedText(Lc50;)V
    .locals 2

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    const/4 v1, 0x0

    if-lt p1, v0, :cond_0

    throw v1

    :cond_0
    invoke-static {p0}, Lch;->v(Lc7;)Lb50;

    throw v1
.end method

.method public setSupportBackgroundTintList(Landroid/content/res/ColorStateList;)V
    .locals 0

    iget-object p0, p0, Lc7;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lk4;->h(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method public setSupportBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .locals 0

    iget-object p0, p0, Lc7;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lk4;->i(Landroid/graphics/PorterDuff$Mode;)V

    :cond_0
    return-void
.end method

.method public setSupportCompoundDrawablesTintList(Landroid/content/res/ColorStateList;)V
    .locals 1

    iget-object v0, p0, Lc7;->mTextHelper:Ly6;

    invoke-virtual {v0, p1}, Ly6;->l(Landroid/content/res/ColorStateList;)V

    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    invoke-virtual {p0}, Ly6;->b()V

    return-void
.end method

.method public setSupportCompoundDrawablesTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .locals 1

    iget-object v0, p0, Lc7;->mTextHelper:Ly6;

    invoke-virtual {v0, p1}, Ly6;->m(Landroid/graphics/PorterDuff$Mode;)V

    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    invoke-virtual {p0}, Ly6;->b()V

    return-void
.end method

.method public setTextAppearance(Landroid/content/Context;I)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2}, Ly6;->g(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

.method public setTextClassifier(Landroid/view/textclassifier/TextClassifier;)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lc7;->mTextClassifierHelper:Lr6;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iput-object p1, v0, Lr6;->b:Landroid/view/textclassifier/TextClassifier;

    return-void

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lc7;->getSuperCaller()Lz6;

    move-result-object p0

    check-cast p0, Lx1;

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lc7;

    invoke-static {p0, p1}, Lc7;->access$901(Lc7;Landroid/view/textclassifier/TextClassifier;)V

    return-void
.end method

.method public setTextFuture(Ljava/util/concurrent/Future;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "Lc50;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lc7;->mPrecomputedTextFuture:Ljava/util/concurrent/Future;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_0
    return-void
.end method

.method public setTextMetricsParamsCompat(Lb50;)V
    .locals 5

    iget-object v0, p1, Lb50;->b:Landroid/text/TextDirectionHeuristic;

    sget-object v1, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_RTL:Landroid/text/TextDirectionHeuristic;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v3, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_LTR:Landroid/text/TextDirectionHeuristic;

    if-ne v0, v3, :cond_1

    goto :goto_0

    :cond_1
    sget-object v4, Landroid/text/TextDirectionHeuristics;->ANYRTL_LTR:Landroid/text/TextDirectionHeuristic;

    if-ne v0, v4, :cond_2

    const/4 v2, 0x2

    goto :goto_0

    :cond_2
    sget-object v4, Landroid/text/TextDirectionHeuristics;->LTR:Landroid/text/TextDirectionHeuristic;

    if-ne v0, v4, :cond_3

    const/4 v2, 0x3

    goto :goto_0

    :cond_3
    sget-object v4, Landroid/text/TextDirectionHeuristics;->RTL:Landroid/text/TextDirectionHeuristic;

    if-ne v0, v4, :cond_4

    const/4 v2, 0x4

    goto :goto_0

    :cond_4
    sget-object v4, Landroid/text/TextDirectionHeuristics;->LOCALE:Landroid/text/TextDirectionHeuristic;

    if-ne v0, v4, :cond_5

    const/4 v2, 0x5

    goto :goto_0

    :cond_5
    if-ne v0, v3, :cond_6

    const/4 v2, 0x6

    goto :goto_0

    :cond_6
    if-ne v0, v1, :cond_7

    const/4 v2, 0x7

    :cond_7
    :goto_0
    invoke-virtual {p0, v2}, Landroid/view/View;->setTextDirection(I)V

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    iget-object v1, p1, Lb50;->a:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    iget v0, p1, Lb50;->c:I

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBreakStrategy(I)V

    iget p1, p1, Lb50;->d:I

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setHyphenationFrequency(I)V

    return-void
.end method

.method public setTextSize(IF)V
    .locals 1

    sget-boolean v0, Lpn0;->c:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void

    :cond_0
    iget-object p0, p0, Lc7;->mTextHelper:Ly6;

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

.method public setTypeface(Landroid/graphics/Typeface;I)V
    .locals 2

    iget-boolean v0, p0, Lc7;->mIsSetTypefaceProcessing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_2

    if-lez p2, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lok0;->a:Lmk0;

    if-eqz v0, :cond_1

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string p0, "Context cannot be null"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-void

    :cond_2
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lc7;->mIsSetTypefaceProcessing:Z

    if-eqz v0, :cond_3

    move-object p1, v0

    :cond_3
    const/4 v0, 0x0

    :try_start_0
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-boolean v0, p0, Lc7;->mIsSetTypefaceProcessing:Z

    return-void

    :catchall_0
    move-exception p1

    iput-boolean v0, p0, Lc7;->mIsSetTypefaceProcessing:Z

    throw p1
.end method
