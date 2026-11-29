.class public Lx5;
.super Landroid/widget/ImageView;
.source "MyBoy"


# instance fields
.field private final mBackgroundTintHelper:Lk4;

.field private mHasLevel:Z

.field private final mImageHelper:Lw5;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-static {p1}, Lyh0;->a(Landroid/content/Context;)V

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lx5;->mHasLevel:Z

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p0, p1}, Loh0;->a(Landroid/view/View;Landroid/content/Context;)V

    new-instance p1, Lk4;

    invoke-direct {p1, p0}, Lk4;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lx5;->mBackgroundTintHelper:Lk4;

    invoke-virtual {p1, p2, p3}, Lk4;->d(Landroid/util/AttributeSet;I)V

    new-instance p1, Lw5;

    invoke-direct {p1, p0}, Lw5;-><init>(Landroid/widget/ImageView;)V

    iput-object p1, p0, Lx5;->mImageHelper:Lw5;

    invoke-virtual {p1, p2, p3}, Lw5;->b(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public drawableStateChanged()V
    .locals 1

    invoke-super {p0}, Landroid/widget/ImageView;->drawableStateChanged()V

    iget-object v0, p0, Lx5;->mBackgroundTintHelper:Lk4;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lk4;->a()V

    :cond_0
    iget-object p0, p0, Lx5;->mImageHelper:Lw5;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lw5;->a()V

    :cond_1
    return-void
.end method

.method public getSupportBackgroundTintList()Landroid/content/res/ColorStateList;
    .locals 0

    iget-object p0, p0, Lx5;->mBackgroundTintHelper:Lk4;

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

    iget-object p0, p0, Lx5;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lk4;->c()Landroid/graphics/PorterDuff$Mode;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSupportImageTintList()Landroid/content/res/ColorStateList;
    .locals 1

    iget-object p0, p0, Lx5;->mImageHelper:Lw5;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    iget-object p0, p0, Lw5;->b:Lzh0;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lzh0;->a:Landroid/content/res/ColorStateList;

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getSupportImageTintMode()Landroid/graphics/PorterDuff$Mode;
    .locals 1

    iget-object p0, p0, Lx5;->mImageHelper:Lw5;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    iget-object p0, p0, Lw5;->b:Lzh0;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lzh0;->b:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :cond_0
    return-object v0
.end method

.method public hasOverlappingRendering()Z
    .locals 1

    iget-object v0, p0, Lx5;->mImageHelper:Lw5;

    iget-object v0, v0, Lw5;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Landroid/graphics/drawable/RippleDrawable;

    if-nez v0, :cond_0

    invoke-super {p0}, Landroid/widget/ImageView;->hasOverlappingRendering()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, Lx5;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lk4;->e()V

    :cond_0
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    iget-object p0, p0, Lx5;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lk4;->f(I)V

    :cond_0
    return-void
.end method

.method public setImageBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p0, p0, Lx5;->mImageHelper:Lw5;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lw5;->a()V

    :cond_0
    return-void
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 2

    iget-object v0, p0, Lx5;->mImageHelper:Lw5;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget-boolean v1, p0, Lx5;->mHasLevel:Z

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getLevel()I

    move-result v1

    iput v1, v0, Lw5;->c:I

    :cond_0
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lx5;->mImageHelper:Lw5;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lw5;->a()V

    iget-boolean p1, p0, Lx5;->mHasLevel:Z

    if-nez p1, :cond_1

    iget-object p0, p0, Lx5;->mImageHelper:Lw5;

    iget-object p1, p0, Lw5;->a:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iget p0, p0, Lw5;->c:I

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    :cond_1
    return-void
.end method

.method public setImageLevel(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageLevel(I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lx5;->mHasLevel:Z

    return-void
.end method

.method public setImageResource(I)V
    .locals 0

    iget-object p0, p0, Lx5;->mImageHelper:Lw5;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lw5;->c(I)V

    :cond_0
    return-void
.end method

.method public setImageURI(Landroid/net/Uri;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    iget-object p0, p0, Lx5;->mImageHelper:Lw5;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lw5;->a()V

    :cond_0
    return-void
.end method

.method public setSupportBackgroundTintList(Landroid/content/res/ColorStateList;)V
    .locals 0

    iget-object p0, p0, Lx5;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lk4;->h(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method public setSupportBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .locals 0

    iget-object p0, p0, Lx5;->mBackgroundTintHelper:Lk4;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lk4;->i(Landroid/graphics/PorterDuff$Mode;)V

    :cond_0
    return-void
.end method

.method public setSupportImageTintList(Landroid/content/res/ColorStateList;)V
    .locals 1

    iget-object p0, p0, Lx5;->mImageHelper:Lw5;

    if-eqz p0, :cond_1

    iget-object v0, p0, Lw5;->b:Lzh0;

    if-nez v0, :cond_0

    new-instance v0, Lzh0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lw5;->b:Lzh0;

    :cond_0
    iput-object p1, v0, Lzh0;->a:Landroid/content/res/ColorStateList;

    const/4 p1, 0x1

    iput-boolean p1, v0, Lzh0;->d:Z

    invoke-virtual {p0}, Lw5;->a()V

    :cond_1
    return-void
.end method

.method public setSupportImageTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .locals 1

    iget-object p0, p0, Lx5;->mImageHelper:Lw5;

    if-eqz p0, :cond_1

    iget-object v0, p0, Lw5;->b:Lzh0;

    if-nez v0, :cond_0

    new-instance v0, Lzh0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lw5;->b:Lzh0;

    :cond_0
    iput-object p1, v0, Lzh0;->b:Landroid/graphics/PorterDuff$Mode;

    const/4 p1, 0x1

    iput-boolean p1, v0, Lzh0;->c:Z

    invoke-virtual {p0}, Lw5;->a()V

    :cond_1
    return-void
.end method
