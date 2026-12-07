.class public final Lcom/fastemulator/gba/MbHole;
.super Ljava/lang/Object;
.source "MyBoy"


# Retangulo do jogo = buraco transparente da imagem do GBA (so em paisagem).
# Respeita a opcao stretchToFit: ligada preenche o buraco todo, desligada mantem a proporcao 3:2.
.method public static rect(IILandroid/graphics/Rect;Lcom/fastemulator/gba/EmulatorActivity;)Landroid/graphics/Rect;
    .locals 9

    if-ge p0, p1, :mb_land

    return-object p2

    :mb_land
    const/16 v0, 0x2710

    const/16 v1, 0x795

    mul-int/2addr v1, p0

    div-int/2addr v1, v0

    const/16 v2, 0x37c

    mul-int/2addr v2, p1

    div-int/2addr v2, v0

    const/16 v3, 0x1f75

    mul-int/2addr v3, p0

    div-int/2addr v3, v0

    const/16 v4, 0x2341

    mul-int/2addr v4, p1

    div-int/2addr v4, v0

    iget-object v5, p3, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    if-eqz v5, :mb_mk

    const-string v6, "stretchToFit"

    const/4 v7, 0x0

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :mb_mk

    sub-int v5, v3, v1

    sub-int v6, v4, v2

    mul-int/lit8 v7, v6, 0x3

    div-int/lit8 v7, v7, 0x2

    if-ge v5, v7, :mb_fh

    mul-int/lit8 v8, v5, 0x2

    div-int/lit8 v8, v8, 0x3

    sub-int v7, v6, v8

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v2, v7

    add-int v4, v2, v8

    goto :mb_mk

    :mb_fh
    sub-int v8, v5, v7

    div-int/lit8 v8, v8, 0x2

    add-int/2addr v1, v8

    add-int v3, v1, v7

    :mb_mk
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v5
.end method

.method private static put(Ljava/util/Map;Ljava/lang/String;IIIIII)V
    .locals 2

    const/16 v0, 0x2710

    mul-int/2addr p4, p2

    div-int/2addr p4, v0

    mul-int/2addr p6, p2

    div-int/2addr p6, v0

    mul-int/2addr p5, p3

    div-int/2addr p5, v0

    mul-int/2addr p7, p3

    div-int/2addr p7, v0

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, p4, p5, p6, p7}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

# Areas de toque = botoes desenhados na imagem (so em paisagem).
.method public static fix(Ljava/util/Map;II)V
    .locals 8

    if-ge p1, p2, :mb_ok

    return-void

    :mb_ok
    move-object v0, p0

    move v2, p1

    move v3, p2

    const-string v1, "dpad"

    const/16 v4, 0xd6

    const/16 v5, 0xcea

    const/16 v6, 0x6af

    const/16 v7, 0x19df

    invoke-static/range {v0 .. v7}, Lcom/fastemulator/gba/MbHole;->put(Ljava/util/Map;Ljava/lang/String;IIIIII)V

    const-string v1, "ab"

    const/16 v4, 0x1fb6

    const/16 v5, 0x118f

    const/16 v6, 0x26eb

    const/16 v7, 0x1bd2

    invoke-static/range {v0 .. v7}, Lcom/fastemulator/gba/MbHole;->put(Ljava/util/Map;Ljava/lang/String;IIIIII)V

    const-string v1, "tl"

    const/16 v4, 0x20

    const/16 v5, 0x47

    const/16 v6, 0x69a

    const/16 v7, 0x681

    invoke-static/range {v0 .. v7}, Lcom/fastemulator/gba/MbHole;->put(Ljava/util/Map;Ljava/lang/String;IIIIII)V

    const-string v1, "tr"

    const/16 v4, 0x2076

    const/16 v5, 0x47

    const/16 v6, 0x26f0

    const/16 v7, 0x681

    invoke-static/range {v0 .. v7}, Lcom/fastemulator/gba/MbHole;->put(Ljava/util/Map;Ljava/lang/String;IIIIII)V

    const-string v1, "start"

    const/16 v4, 0x141

    const/16 v5, 0x1a7a

    const/16 v6, 0x589

    const/16 v7, 0x200c

    invoke-static/range {v0 .. v7}, Lcom/fastemulator/gba/MbHole;->put(Ljava/util/Map;Ljava/lang/String;IIIIII)V

    const-string v1, "select"

    const/16 v4, 0x2187

    const/16 v5, 0x1a7a

    const/16 v6, 0x25cf

    const/16 v7, 0x200c

    invoke-static/range {v0 .. v7}, Lcom/fastemulator/gba/MbHole;->put(Ljava/util/Map;Ljava/lang/String;IIIIII)V

    const-string v1, "menu"

    const/16 v4, 0x20d6

    const/16 v5, 0xd90

    const/16 v6, 0x22f3

    const/16 v7, 0x127c

    invoke-static/range {v0 .. v7}, Lcom/fastemulator/gba/MbHole;->put(Ljava/util/Map;Ljava/lang/String;IIIIII)V

    const-string v1, "ff"

    const/16 v4, 0x22d2

    const/16 v5, 0xc67

    const/16 v6, 0x2514

    const/16 v7, 0x116b

    invoke-static/range {v0 .. v7}, Lcom/fastemulator/gba/MbHole;->put(Ljava/util/Map;Ljava/lang/String;IIIIII)V

    const-string v1, "a"

    const/16 v4, 0x2081

    const/16 v5, 0x2083

    const/16 v6, 0x26f0

    const/16 v7, 0x265e

    invoke-static/range {v0 .. v7}, Lcom/fastemulator/gba/MbHole;->put(Ljava/util/Map;Ljava/lang/String;IIIIII)V

    const-string v1, "b"

    const/16 v4, 0x20

    const/16 v5, 0x2083

    const/16 v6, 0x68f

    const/16 v7, 0x265e

    invoke-static/range {v0 .. v7}, Lcom/fastemulator/gba/MbHole;->put(Ljava/util/Map;Ljava/lang/String;IIIIII)V

    return-void
.end method
