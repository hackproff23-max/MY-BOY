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
    .locals 4

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lsf;->b:Landroid/graphics/RectF;

    # FIX controles: a regiao da textura (p3) volta a ser a original do atlas.
    # Antes TODO controle era trocado por um retangulo fora do atlas (-2000),
    # que amostrava o pixel opaco do canto e virava bloco preto.
    # Somente os botoes A e B dos cantos (zonas de toque nos ombros vermelhos
    # da moldura, que ja trazem a letra desenhada) ficam sem desenho: usam uma
    # area 100% transparente do atlas (256 x 256 -> x 100..104, y 140..144).
    sget-object v0, Lev;->e:Landroid/graphics/Rect;

    if-eq p3, v0, :mb_hide

    sget-object v0, Lev;->h:Landroid/graphics/Rect;

    if-ne p3, v0, :mb_keep

    :mb_hide
    new-instance p3, Landroid/graphics/Rect;

    const/16 v0, 0x64

    const/16 v1, 0x8c

    const/16 v2, 0x68

    const/16 v3, 0x90

    invoke-direct {p3, v0, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    :mb_keep
    iput-object p3, p0, Lsf;->c:Landroid/graphics/Rect;

    iput p1, p0, Lsf;->a:I

    return-void
.end method

.method public abstract b(FF)I
.end method
