.class public abstract Lsf;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public an:F

.field public af:F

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

    # Os botoes ja vem DESENHADOS na imagem da moldura (mb_shell.png).
    # Entao nenhum controle e desenhado por cima: todos usam uma area 100%
    # transparente do atlas (256 x 256 -> x 100..104, y 140..144).
    # As zonas de toque usam o retangulo de destino (b), nao esta regiao.
    new-instance p3, Landroid/graphics/Rect;

    const/16 v0, 0x64

    const/16 v1, 0x8c

    const/16 v2, 0x68

    const/16 v3, 0x90

    invoke-direct {p3, v0, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p3, p0, Lsf;->c:Landroid/graphics/Rect;

    iput p1, p0, Lsf;->a:I

    return-void
.end method

.method public abstract b(FF)I
.end method
