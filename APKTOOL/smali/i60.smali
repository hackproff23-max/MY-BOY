.class public abstract Li60;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lh60;

.field public b:Ldu;

.field public c:Ldu;

.field public d:Lj60;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v3, 0x3f19999a    # 0.6f

    invoke-direct {v0, v3, v1, v2, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v3, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v1, v1, v3, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v3, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v3, v1, v2, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lh60;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, -0x1

    iput v1, v0, Lh60;->a:I

    sget-object v1, Ldu;->e:Ldu;

    iput-object v1, v0, Lh60;->b:Ldu;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lh60;->c:Z

    const/4 v2, 0x0

    iput-object v2, v0, Lh60;->d:Landroid/graphics/drawable/GradientDrawable;

    const/4 v3, 0x0

    iput v3, v0, Lh60;->e:F

    iput v3, v0, Lh60;->f:F

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, v0, Lh60;->g:F

    iput-object v0, p0, Li60;->a:Lh60;

    iput-object v1, p0, Li60;->b:Ldu;

    iput-object v1, p0, Li60;->c:Ldu;

    iput-object v2, p0, Li60;->d:Lj60;

    return-void
.end method


# virtual methods
.method public final a(F)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float/2addr p1, v0

    iget-object p0, p0, Li60;->a:Lh60;

    iget v0, p0, Lh60;->g:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    iput p1, p0, Lh60;->g:F

    iget-object p0, p0, Lh60;->h:Lm90;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lm90;->f:Ljava/lang/Object;

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void
.end method

.method public final b(F)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float/2addr p1, v0

    sub-float/2addr v0, p1

    iget-object p0, p0, Li60;->a:Lh60;

    iget p1, p0, Lh60;->a:I

    int-to-float p1, p1

    mul-float/2addr v0, p1

    iget p1, p0, Lh60;->f:F

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_0

    iput v0, p0, Lh60;->f:F

    iget-object p0, p0, Lh60;->h:Lm90;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lm90;->f:Ljava/lang/Object;

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    :cond_0
    return-void
.end method
