.class public abstract Lsf;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public a:I

.field public b:Landroid/graphics/RectF;

.field public c:Landroid/graphics/Rect;

.field public d:Lf80;

.field public volatile p:Z

.field public q:Z

.field public k:I

.field public m:I

.field public r:I

.field public t:[Lf80;


# virtual methods
.method public final a(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 1

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lsf;->b:Landroid/graphics/RectF;

    new-instance p3, Landroid/graphics/Rect;

    const/16 v0, -0x7d0

    const/16 p2, -0x7cf

    invoke-direct {p3, v0, v0, p2, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p3, p0, Lsf;->c:Landroid/graphics/Rect;

    iput p1, p0, Lsf;->a:I

    return-void
.end method

.method public abstract b(FF)I
.end method
