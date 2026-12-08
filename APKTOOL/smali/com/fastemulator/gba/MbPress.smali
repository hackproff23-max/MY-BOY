.class public final Lcom/fastemulator/gba/MbPress;
.super Ljava/lang/Object;
.source "MyBoy"


# Efeito de apertar: o botao apertado e redesenhado ENCOLHIDO (7%) a partir da
# propria moldura (mb_shell.png), sobre um fundo preto, parecendo afundar.
# Retorna true quando tratou o controle (nao precisa do desenho antigo).

# Retangulo (em pixels da moldura) correspondente a area de toque do controle
.method private static shellRect(Lsf;)Landroid/graphics/Rect;
    .locals 12

    sget v0, Lcom/fastemulator/gba/HdPad;->shBW:I

    sget v1, Lcom/fastemulator/gba/HdPad;->shBH:I

    int-to-float v2, v0

    sget v3, Lcom/fastemulator/gba/MbHole;->fw:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    int-to-float v4, v1

    sget v5, Lcom/fastemulator/gba/MbHole;->fh:I

    int-to-float v5, v5

    div-float/2addr v4, v5

    sget v5, Lcom/fastemulator/gba/MbHole;->fx:I

    int-to-float v5, v5

    sget v6, Lcom/fastemulator/gba/MbHole;->fy:I

    int-to-float v6, v6

    iget-object v7, p0, Lsf;->b:Landroid/graphics/RectF;

    iget v8, v7, Landroid/graphics/RectF;->left:F

    sub-float/2addr v8, v5

    mul-float/2addr v8, v2

    float-to-int v8, v8

    const/4 v9, 0x0

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    iget v10, v7, Landroid/graphics/RectF;->top:F

    sub-float/2addr v10, v6

    mul-float/2addr v10, v4

    float-to-int v10, v10

    invoke-static {v10, v9}, Ljava/lang/Math;->max(II)I

    move-result v10

    iget v11, v7, Landroid/graphics/RectF;->right:F

    sub-float/2addr v11, v5

    mul-float/2addr v11, v2

    float-to-int v11, v11

    invoke-static {v11, v0}, Ljava/lang/Math;->min(II)I

    move-result v11

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v7, v6

    mul-float/2addr v7, v4

    float-to-int v7, v7

    invoke-static {v7, v1}, Ljava/lang/Math;->min(II)I

    move-result v7

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2, v8, v10, v11, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v2
.end method

# Faixa de plastico preto da moldura (x 17%..17,6%, y 17%..79%) usada de fundo
.method private static black()Landroid/graphics/Rect;
    .locals 7

    sget v0, Lcom/fastemulator/gba/HdPad;->shBW:I

    sget v1, Lcom/fastemulator/gba/HdPad;->shBH:I

    const/16 v2, 0x2710

    const/16 v3, 0x6a4

    mul-int/2addr v3, v0

    div-int/2addr v3, v2

    const/16 v4, 0x6e0

    mul-int/2addr v4, v0

    div-int/2addr v4, v2

    const/16 v5, 0x6a4

    mul-int/2addr v5, v1

    div-int/2addr v5, v2

    const/16 v6, 0x1ed8

    mul-int/2addr v6, v1

    div-int/2addr v6, v2

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, v3, v5, v4, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

# copia do retangulo encolhida 7% em cada lado
.method private static ins(Landroid/graphics/RectF;F)Landroid/graphics/RectF;
    .locals 4

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v1, p1

    mul-float/2addr v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    return-object v0
.end method

.method private static step(Lsf;Z)V
    .locals 3

    iget v0, p0, Lsf;->an:F

    const v1, 0x3e99999a    # 0.3f

    if-eqz p1, :s_down

    add-float/2addr v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v2

    if-lez v1, :s_st

    move v0, v2

    goto :s_st

    :s_down
    sub-float/2addr v0, v1

    const/4 v2, 0x0

    cmpg-float v1, v0, v2

    if-gez v1, :s_st

    move v0, v2

    :s_st
    iput v0, p0, Lsf;->an:F

    const/high16 v1, 0x40000000    # 2.0f

    sub-float/2addr v1, v0

    mul-float/2addr v1, v0

    const v2, 0x3d8f5c29    # 0.07f

    mul-float/2addr v1, v2

    iput v1, p0, Lsf;->af:F

    return-void
.end method

.method public static draw(Lg80;Lsf;)Z
    .locals 14

    sget-object v0, Lcom/fastemulator/gba/HdPad;->shT:Le80;

    if-eqz v0, :no

    sget-object v1, Lcom/fastemulator/gba/HdPad;->shG:Lg80;

    if-ne v1, p0, :no

    sget v1, Lcom/fastemulator/gba/HdPad;->shBW:I

    if-lez v1, :no

    sget v1, Lcom/fastemulator/gba/MbHole;->fw:I

    if-lez v1, :no

    instance-of v1, p1, Lkk0;

    if-nez v1, :tiled

    instance-of v1, p1, Lmj;

    if-nez v1, :tiled

    iget-boolean v1, p1, Lsf;->p:Z

    invoke-static {p1, v1}, Lcom/fastemulator/gba/MbPress;->step(Lsf;Z)V

    iget v2, p1, Lsf;->an:F

    if-nez v1, :np_go

    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-nez v3, :np_go

    const/4 v3, 0x0

    iput-boolean v3, p1, Lsf;->q:Z

    goto :yes

    :np_go
    iget-boolean v1, p1, Lsf;->q:Z

    if-eqz v1, :np_rb

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v3, v2, v3

    if-eqz v3, :draw1

    :np_rb
    invoke-static {p1}, Lcom/fastemulator/gba/MbPress;->shellRect(Lsf;)Landroid/graphics/Rect;

    move-result-object v2

    iget-object v3, p1, Lsf;->b:Landroid/graphics/RectF;

    iget v4, p1, Lsf;->af:F

    invoke-static {v3, v4}, Lcom/fastemulator/gba/MbPress;->ins(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object v4

    iget-object v5, p1, Lsf;->d:Lf80;

    invoke-interface {p0, v5, v4, v2, v0}, Lg80;->j(Lf80;Landroid/graphics/RectF;Landroid/graphics/Rect;Le80;)Lf80;

    move-result-object v5

    iput-object v5, p1, Lsf;->d:Lf80;

    invoke-static {}, Lcom/fastemulator/gba/MbPress;->black()Landroid/graphics/Rect;

    move-result-object v2

    iget-object v5, p1, Lsf;->t:[Lf80;

    if-nez v5, :t_ok

    const/4 v6, 0x1

    new-array v5, v6, [Lf80;

    iput-object v5, p1, Lsf;->t:[Lf80;

    :t_ok
    const/4 v6, 0x0

    aget-object v7, v5, v6

    invoke-interface {p0, v7, v3, v2, v0}, Lg80;->j(Lf80;Landroid/graphics/RectF;Landroid/graphics/Rect;Le80;)Lf80;

    move-result-object v7

    aput-object v7, v5, v6

    const/4 v1, 0x1

    iput-boolean v1, p1, Lsf;->q:Z

    :draw1
    invoke-interface {p0, v0}, Lg80;->m(Le80;)V

    iget-object v5, p1, Lsf;->t:[Lf80;

    const/4 v6, 0x0

    aget-object v7, v5, v6

    invoke-interface {p0, v7}, Lg80;->o(Lf80;)V

    iget-object v7, p1, Lsf;->d:Lf80;

    invoke-interface {p0, v7}, Lg80;->o(Lf80;)V

    goto :yes

    :tiled
    invoke-static {p1}, Lcom/fastemulator/gba/HdPad;->pm(Lsf;)I

    move-result v1

    if-eqz v1, :t_rel

    const/4 v2, 0x1

    invoke-static {p1, v2}, Lcom/fastemulator/gba/MbPress;->step(Lsf;Z)V

    goto :t_go

    :t_rel
    const/4 v2, 0x0

    invoke-static {p1, v2}, Lcom/fastemulator/gba/MbPress;->step(Lsf;Z)V

    iget v2, p1, Lsf;->an:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-nez v2, :t_hold

    const/4 v2, 0x0

    iput v2, p1, Lsf;->r:I

    goto :yes

    :t_hold
    iget v1, p1, Lsf;->r:I

    if-eqz v1, :yes

    :t_go

    instance-of v2, p1, Lkk0;

    const/4 v3, 0x3

    const/4 v4, 0x3

    if-eqz v2, :dims

    const/4 v3, 0x2

    const/4 v4, 0x1

    :dims
    mul-int v5, v3, v4

    iget v6, p1, Lsf;->an:F

    const/high16 v7, 0x3f800000    # 1.0f

    cmpl-float v6, v6, v7

    if-nez v6, :build

    iget v6, p1, Lsf;->r:I

    if-ne v6, v1, :build

    iget-object v6, p1, Lsf;->t:[Lf80;

    if-eqz v6, :build

    array-length v7, v6

    mul-int/lit8 v8, v5, 0x2

    if-lt v7, v8, :build

    goto :tdraw

    :build
    iget-object v6, p1, Lsf;->t:[Lf80;

    mul-int/lit8 v7, v5, 0x2

    if-eqz v6, :alloc

    array-length v8, v6

    if-ge v8, v7, :have

    :alloc
    new-array v6, v7, [Lf80;

    iput-object v6, p1, Lsf;->t:[Lf80;

    :have
    invoke-static {p1}, Lcom/fastemulator/gba/MbPress;->shellRect(Lsf;)Landroid/graphics/Rect;

    move-result-object v7

    invoke-static {}, Lcom/fastemulator/gba/MbPress;->black()Landroid/graphics/Rect;

    move-result-object v8

    const/4 v9, 0x0

    :bl
    if-ge v9, v5, :bdone

    shr-int v10, v1, v9

    and-int/lit8 v10, v10, 0x1

    if-eqz v10, :bnext

    rem-int v10, v9, v3

    div-int v11, v9, v3

    iget-object v12, p1, Lsf;->b:Landroid/graphics/RectF;

    invoke-static {v12, v10, v3, v11, v4}, Lcom/fastemulator/gba/HdPad;->tileDst(Landroid/graphics/RectF;IIII)Landroid/graphics/RectF;

    move-result-object v12

    invoke-static {v7, v10, v3, v11, v4}, Lcom/fastemulator/gba/HdPad;->tileSrc(Landroid/graphics/Rect;IIII)Landroid/graphics/Rect;

    move-result-object v13

    iget v2, p1, Lsf;->af:F

    invoke-static {v12, v2}, Lcom/fastemulator/gba/MbPress;->ins(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object v2

    aget-object v10, v6, v9

    invoke-interface {p0, v10, v2, v13, v0}, Lg80;->j(Lf80;Landroid/graphics/RectF;Landroid/graphics/Rect;Le80;)Lf80;

    move-result-object v10

    aput-object v10, v6, v9

    add-int v2, v9, v5

    aget-object v10, v6, v2

    invoke-interface {p0, v10, v12, v8, v0}, Lg80;->j(Lf80;Landroid/graphics/RectF;Landroid/graphics/Rect;Le80;)Lf80;

    move-result-object v10

    aput-object v10, v6, v2

    :bnext
    add-int/lit8 v9, v9, 0x1

    goto :bl

    :bdone
    iput v1, p1, Lsf;->r:I

    :tdraw
    invoke-interface {p0, v0}, Lg80;->m(Le80;)V

    iget-object v6, p1, Lsf;->t:[Lf80;

    if-eqz v6, :yes

    const/4 v9, 0x0

    :dl
    if-ge v9, v5, :yes

    shr-int v10, v1, v9

    and-int/lit8 v10, v10, 0x1

    if-eqz v10, :dnext

    add-int v2, v9, v5

    aget-object v10, v6, v2

    invoke-interface {p0, v10}, Lg80;->o(Lf80;)V

    aget-object v10, v6, v9

    invoke-interface {p0, v10}, Lg80;->o(Lf80;)V

    :dnext
    add-int/lit8 v9, v9, 0x1

    goto :dl

    :yes
    const/4 v0, 0x1

    return v0

    :no
    const/4 v0, 0x0

    return v0
.end method
