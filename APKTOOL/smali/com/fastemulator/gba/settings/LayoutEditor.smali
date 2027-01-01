.class public Lcom/fastemulator/gba/settings/LayoutEditor;
.super Landroidx/fragment/app/t;
.source "MyBoy"

# interfaces
.implements Lgz;
.implements Lia;
.implements Lha;


# static fields
.field public static final I:[Landroid/graphics/Rect;

.field public static o:Ljava/util/HashMap;

.field public static final p:[Ljava/lang/String;

.field public static final q:[I


# instance fields
.field public c:Z

.field public d:Lm90;

.field public f:Lcom/fastemulator/gba/settings/CanvasView;

.field public g:Landroid/util/DisplayMetrics;

.field public i:Z

.field public j:Z


# direct methods
.method static constructor <clinit>()V
    .locals 20

    const-string v18, "ss"

    const-string v19, "menu"

    const-string v1, "dpad"

    const-string v2, "ab"

    const-string v3, "turbo_ab"

    const-string v4, "start"

    const-string v5, "tl"

    const-string v6, "tr"

    const-string v7, "a"

    const-string v8, "b"

    const-string v9, "a+b"

    const-string v10, "tl+tr"

    const-string v11, "tl+a"

    const-string v12, "tl+b"

    const-string v13, "tr+a"

    const-string v14, "tr+b"

    const-string v15, "load"

    const-string v16, "save"

    const-string v17, "ff"

    filled-new-array/range {v1 .. v19}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fastemulator/gba/settings/LayoutEditor;->p:[Ljava/lang/String;

    const/16 v1, 0x13

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    sput-object v2, Lcom/fastemulator/gba/settings/LayoutEditor;->q:[I

    new-array v1, v1, [Landroid/graphics/Rect;

    sget-object v3, Lev;->a:Landroid/graphics/Rect;

    const/4 v4, 0x0

    aput-object v3, v1, v4

    sget-object v3, Lev;->b:Landroid/graphics/Rect;

    const/4 v4, 0x1

    aput-object v3, v1, v4

    sget-object v3, Lev;->k:Landroid/graphics/Rect;

    const/4 v4, 0x2

    aput-object v3, v1, v4

    sget-object v3, Lev;->l:Landroid/graphics/Rect;

    const/4 v4, 0x3

    aput-object v3, v1, v4

    sget-object v3, Lev;->m:Landroid/graphics/Rect;

    const/4 v4, 0x4

    aput-object v3, v1, v4

    sget-object v3, Lev;->n:Landroid/graphics/Rect;

    const/4 v4, 0x5

    aput-object v3, v1, v4

    sget-object v3, Lev;->e:Landroid/graphics/Rect;

    const/4 v4, 0x6

    aput-object v3, v1, v4

    sget-object v3, Lev;->h:Landroid/graphics/Rect;

    const/4 v4, 0x7

    aput-object v3, v1, v4

    sget-object v3, Lev;->r:Landroid/graphics/Rect;

    const/16 v4, 0x8

    aput-object v3, v1, v4

    sget-object v3, Lev;->s:Landroid/graphics/Rect;

    const/16 v4, 0x9

    aput-object v3, v1, v4

    sget-object v3, Lev;->t:Landroid/graphics/Rect;

    const/16 v4, 0xa

    aput-object v3, v1, v4

    sget-object v3, Lev;->u:Landroid/graphics/Rect;

    const/16 v4, 0xb

    aput-object v3, v1, v4

    sget-object v3, Lev;->v:Landroid/graphics/Rect;

    const/16 v4, 0xc

    aput-object v3, v1, v4

    sget-object v3, Lev;->w:Landroid/graphics/Rect;

    const/16 v4, 0xd

    aput-object v3, v1, v4

    sget-object v3, Lev;->y:Landroid/graphics/Rect;

    const/16 v4, 0xe

    aput-object v3, v1, v4

    sget-object v3, Lev;->z:Landroid/graphics/Rect;

    const/16 v4, 0xf

    aput-object v3, v1, v4

    sget-object v3, Lev;->x:Landroid/graphics/Rect;

    const/16 v4, 0x10

    aput-object v3, v1, v4

    sget-object v3, Lev;->B:Landroid/graphics/Rect;

    const/16 v4, 0x11

    aput-object v3, v1, v4

    sget-object v3, Lev;->A:Landroid/graphics/Rect;

    const/16 v4, 0x12

    aput-object v3, v1, v4

    sput-object v1, Lcom/fastemulator/gba/settings/LayoutEditor;->I:[Landroid/graphics/Rect;

    array-length v0, v0

    array-length v2, v2

    if-ne v2, v0, :cond_0

    array-length v1, v1

    if-ne v1, v0, :cond_0

    return-void

    :cond_0
    const-string v0, "Controls are not consistent"

    invoke-static {v0}, Lq;->d(Ljava/lang/Object;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x7f1000a8
        0x7f1000a6
        0x7f1000a7
        0x7f1000a9
        0x7f1000c7
        0x7f1000cb
        0x7f1000c3
        0x7f1000c5
        0x7f1000c4
        0x7f1000ca
        0x7f1000c8
        0x7f1000c9
        0x7f1000cc
        0x7f1000cd
        0x7f10018b
        0x7f10018c
        0x7f10009d
        0x7f1001a6
        0x7f1000d4
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/fragment/app/t;-><init>()V

    return-void
.end method

.method public static j(Landroid/graphics/Rect;)Ljava/lang/String;
    .locals 4

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v0, p0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Landroid/graphics/Rect;->top:I

    iget v2, p0, Landroid/graphics/Rect;->right:I

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final b(I)V
    .locals 5

    const v0, 0x7f090133

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f10001e

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Ldv;

    invoke-direct {v0, p0}, Ldv;-><init>(Lcom/fastemulator/gba/settings/LayoutEditor;)V

    new-instance v2, Lcv;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcv;-><init>(Lcom/fastemulator/gba/settings/LayoutEditor;I)V

    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const/high16 p1, 0x1040000

    invoke-virtual {p0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void

    :cond_0
    const v0, 0x7f090144

    const v2, 0x1040009

    const v3, 0x1040013

    if-ne p1, v0, :cond_1

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f100192

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f100193

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcv;

    const/4 v4, 0x2

    invoke-direct {v0, p0, v4}, Lcv;-><init>(Lcom/fastemulator/gba/settings/LayoutEditor;I)V

    invoke-virtual {p1, v3, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void

    :cond_1
    const v0, 0x7f090142

    if-ne p1, v0, :cond_2

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f10018e

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f10018f

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcv;

    const/4 v4, 0x1

    invoke-direct {v0, p0, v4}, Lcv;-><init>(Lcom/fastemulator/gba/settings/LayoutEditor;I)V

    invoke-virtual {p1, v3, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void

    :cond_2
    const v0, 0x7f090141

    if-ne p1, v0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_3
    return-void
.end method

.method public final c(Lhz;I)V
    .locals 0

    const p0, 0x7f090133

    const p2, 0x7f10001e

    invoke-virtual {p1, p0, p2}, Lhz;->h(II)V

    const p0, 0x7f090144

    const p2, 0x7f100192

    invoke-virtual {p1, p0, p2}, Lhz;->h(II)V

    const p0, 0x7f090142

    const p2, 0x7f10018e

    invoke-virtual {p1, p0, p2}, Lhz;->h(II)V

    const p0, 0x7f090141

    const p2, 0x7f10005c

    invoke-virtual {p1, p0, p2}, Lhz;->h(II)V

    return-void
.end method

.method public final g(Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Lfa;
    .locals 3

    iget-object v0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lfa;

    invoke-direct {v1, v0, p2, p3}, Lfa;-><init>(Lcom/fastemulator/gba/settings/CanvasView;Landroid/graphics/Bitmap;Landroid/graphics/Rect;)V

    iget-object v2, v0, Lcom/fastemulator/gba/settings/CanvasView;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, p3}, Landroid/view/View;->invalidate(Landroid/graphics/Rect;)V

    iput-object p1, v1, Lfa;->c:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    iget-object p3, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->g:Landroid/util/DisplayMetrics;

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p3

    float-to-int p1, p1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    iget-object p0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->g:Landroid/util/DisplayMetrics;

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p2, p0

    float-to-int p0, p2

    iput p1, v1, Lfa;->e:I

    iput p0, v1, Lfa;->f:I

    return-object v1
.end method

.method public final h()I
    .locals 5

    iget-object v0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget-object p0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    const/16 v1, 0xf0

    const/16 v2, 0xa0

    const/4 v3, 0x1

    move v4, v3

    :goto_0
    shl-int/2addr v1, v3

    shl-int/2addr v2, v3

    if-gt v1, v0, :cond_1

    if-le v2, p0, :cond_0

    goto :goto_1

    :cond_0
    shl-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v4
.end method

.method public final i(II)V
    .locals 7

    const-string v0, "control"

    const-string v1, "screen"

    iget-boolean v2, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->c:Z

    if-nez v2, :cond_0

    goto/16 :goto_4

    :cond_0
    :try_start_0
    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    iget-object v4, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->d:Lm90;

    iget-boolean v5, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->j:Z

    invoke-virtual {v4, p1, p2, v5}, Lm90;->w(IIZ)Ljava/io/File;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    const-string p2, "http://xmlpull.org/v1/doc/features.html#indent-output"

    const/4 v3, 0x1

    invoke-interface {p1, p2, v3}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    :goto_0
    :try_start_3
    const-string p2, "UTF-8"

    invoke-interface {p1, v2, p2}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-interface {p1, p2, p2}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    invoke-interface {p1, p2, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    iget-object v3, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v3}, Lcom/fastemulator/gba/settings/CanvasView;->getAllItems()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lfa;

    invoke-interface {p1, p2, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v5, "type"

    iget-object v6, v4, Lfa;->c:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p1, p2, v5, v6}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v5, "bounds"

    iget-object v4, v4, Lfa;->b:Landroid/graphics/Rect;

    invoke-static {v4}, Lcom/fastemulator/gba/settings/LayoutEditor;->j(Landroid/graphics/Rect;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, p2, v5, v4}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {p1, p2, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_1

    :cond_1
    invoke-interface {p1, p2, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->c:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_4

    :goto_2
    :try_start_5
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_4
    return-void
.end method

.method public final k(Ljava/util/Map;)V
    .locals 5

    iget-object v0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    iget-object v1, v0, Lcom/fastemulator/gba/settings/CanvasView;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/fastemulator/gba/settings/CanvasView;->i:Lfa;

    iput-object v1, v0, Lcom/fastemulator/gba/settings/CanvasView;->j:Lea;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v3, Lcom/fastemulator/gba/settings/LayoutEditor;->o:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    if-eqz v3, :cond_0

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Rect;

    invoke-virtual {p0, v2, v3, v4}, Lcom/fastemulator/gba/settings/LayoutEditor;->g(Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Lfa;

    move-result-object v3

    if-nez v1, :cond_0

    const-string v4, "video"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v1, v3

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_3

    iget-object p1, v1, Lfa;->b:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v2, v1, Lfa;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    mul-int/2addr v3, v0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/2addr v3, v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    const/4 v0, 0x0

    if-ne v3, p1, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    move p1, v0

    :goto_1
    iput-boolean p1, v1, Lfa;->d:Z

    iget-object p0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    iget-object p1, p0, Lcom/fastemulator/gba/settings/CanvasView;->c:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p1, v0, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {p0, v1}, Lcom/fastemulator/gba/settings/CanvasView;->b(Lfa;)V

    :cond_3
    return-void
.end method

.method public final onBackPressed()V
    .locals 0

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/LayoutEditor;->openOptionsMenu()V

    return-void
.end method

.method public final onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 5

    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v0

    check-cast v0, Lda;

    iget-object v0, v0, Lda;->a:Lfa;

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_4

    const/4 v3, 0x2

    if-eq v1, v3, :cond_3

    const/4 v4, 0x3

    if-eq v1, v4, :cond_2

    const/4 v4, 0x4

    if-eq v1, v4, :cond_1

    const/4 v4, 0x5

    if-eq v1, v4, :cond_0

    invoke-super {p0, p1}, Landroid/app/Activity;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/LayoutEditor;->h()I

    move-result p1

    mul-int/lit16 v1, p1, 0xf0

    mul-int/lit16 p1, p1, 0xa0

    iget-object v4, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    sub-int/2addr v4, v1

    div-int/2addr v4, v3

    iget-object p0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    sub-int/2addr p0, p1

    div-int/2addr p0, v3

    invoke-virtual {v0, v4, p0, v1, p1}, Lfa;->a(IIII)V

    return v2

    :cond_1
    iget-object p1, v0, Lfa;->b:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v4

    sub-int/2addr v1, v4

    div-int/2addr v1, v3

    iget-object p0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v4

    sub-int/2addr p0, v4

    div-int/2addr p0, v3

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    invoke-virtual {v0, v1, p0, v3, p1}, Lfa;->a(IIII)V

    return v2

    :cond_2
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lfa;->b(Z)V

    iget-object v1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    iget-object p0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    invoke-virtual {v0, p1, p1, v1, p0}, Lfa;->a(IIII)V

    return v2

    :cond_3
    iget-boolean p0, v0, Lfa;->d:Z

    xor-int/2addr p0, v2

    invoke-virtual {v0, p0}, Lfa;->b(Z)V

    return v2

    :cond_4
    iput-boolean v2, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->c:Z

    iget-object p0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/settings/CanvasView;->b(Lfa;)V

    iget-object p1, p0, Lcom/fastemulator/gba/settings/CanvasView;->c:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/fastemulator/gba/settings/CanvasView;->i:Lfa;

    if-ne p1, v0, :cond_5

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/fastemulator/gba/settings/CanvasView;->i:Lfa;

    iput-object p1, p0, Lcom/fastemulator/gba/settings/CanvasView;->j:Lea;

    :cond_5
    return v2
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 9

    invoke-super {p0, p1}, Landroidx/fragment/app/t;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iput-object p1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->g:Landroid/util/DisplayMetrics;

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "screenOrientation"

    const-string v1, "sensor"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/fastemulator/gba/settings/EmulatorSettings;->h(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    const-string v0, "fullScreenMode"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->i:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v2, 0x400

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    :cond_0
    iget-boolean v0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->i:Z

    const-string v2, "fullScreenImmersive"

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    and-int/2addr p1, v0

    iput-boolean p1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->i:Z

    const p1, 0x7f0c0038

    invoke-virtual {p0, p1}, Lld;->setContentView(I)V

    invoke-static {p0}, Lcom/fastemulator/gba/MbPad;->editor(Landroid/app/Activity;)V

    const p1, 0x7f09008a

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lbv;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lbv;-><init>(I)V

    sget-object v3, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1, v0}, Lgm0;->c(Landroid/view/View;Ln20;)V

    const p1, 0x7f09010b

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/fastemulator/gba/settings/CanvasView;

    iput-object p1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    iget-object v0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->g:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v0

    float-to-int v0, v3

    invoke-virtual {p1, v0}, Lcom/fastemulator/gba/settings/CanvasView;->setGridSize(I)V

    invoke-virtual {p1, p0}, Lcom/fastemulator/gba/settings/CanvasView;->setOnSizeChangeListener(Lia;)V

    invoke-virtual {p1, p0}, Lcom/fastemulator/gba/settings/CanvasView;->setOnItemChangeListener(Lha;)V

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->registerForContextMenu(Landroid/view/View;)V

    iget-boolean v0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->i:Z

    invoke-static {p1, v0}, Lv90;->R(Landroid/view/View;Z)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v3, v0, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    if-ne v3, v1, :cond_1

    goto :goto_0

    :cond_1
    iget v0, v0, Landroid/content/res/Configuration;->navigationHidden:I

    if-ne v0, v1, :cond_2

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_0
    iput-boolean v1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->j:Z

    new-instance v0, Lm90;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "profile-name"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lx1;

    const/16 v4, 0x8

    invoke-direct {v3, p0, v4}, Lx1;-><init>(Landroid/content/Context;I)V

    const/16 v4, 0x9

    invoke-direct {v0, v1, v4, v3, v2}, Lm90;-><init>(Ljava/lang/Object;ILjava/lang/Object;Z)V

    iput-object v0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->d:Lm90;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/fastemulator/gba/HdPad;->c:Landroid/content/Context;

    sget-object p0, Lcom/fastemulator/gba/settings/LayoutEditor;->o:Ljava/util/HashMap;

    invoke-static {}, Lcom/fastemulator/gba/HdPad;->consumeDirty()Z

    move-result v0

    if-nez v0, :hd_force

    if-nez p0, :cond_4

    :hd_force

    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    const/16 v1, 0xa0

    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inDensity:I

    const v1, 0x7f080148

    invoke-static {p1, v1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v3, "video"

    invoke-virtual {p0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/fastemulator/gba/HdPad;->loadRes(Landroid/content/res/Resources;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    move v0, v2

    :goto_1
    const/16 v1, 0x13

    if-ge v0, v1, :cond_3

    sget-object v1, Lcom/fastemulator/gba/settings/LayoutEditor;->p:[Ljava/lang/String;

    aget-object v1, v1, v0

    sget-object v3, Lcom/fastemulator/gba/settings/LayoutEditor;->I:[Landroid/graphics/Rect;

    aget-object v3, v3, v0

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v5

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getDensity()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Bitmap;->setDensity(I)V

    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v6, Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v7

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v8

    invoke-direct {v6, v2, v2, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-static {p1, v3, v4}, Lcom/fastemulator/gba/HdPad;->crop(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    sput-object p0, Lcom/fastemulator/gba/settings/LayoutEditor;->o:Ljava/util/HashMap;

    :cond_4
    return-void
.end method

.method public final onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 3

    check-cast p3, Lda;

    iget-object p2, p3, Lda;->a:Lfa;

    const-string p3, "video"

    iget-object v0, p2, Lfa;->c:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p3, :cond_0

    const p0, 0x7f10018d

    invoke-interface {p1, v1, v0, v1, p0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    return-void

    :cond_0
    const/4 p3, 0x3

    const v2, 0x7f100109

    invoke-interface {p1, v1, p3, v1, v2}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    const/4 p3, 0x4

    const v2, 0x7f100107

    invoke-interface {p1, v1, p3, v1, v2}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/LayoutEditor;->h()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p3, v0, v1

    const p3, 0x7f100030

    invoke-virtual {p0, p3, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p3, 0x5

    invoke-interface {p1, v1, p3, v1, p0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    iget-boolean p0, p2, Lfa;->d:Z

    if-eqz p0, :cond_1

    const p0, 0x7f100041

    goto :goto_0

    :cond_1
    const p0, 0x7f1000c2

    :goto_0
    const/4 p2, 0x2

    invoke-interface {p1, v1, p2, v1, p0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    return-void
.end method

.method public final onDestroy()V
    .locals 0

    invoke-super {p0}, Landroidx/fragment/app/t;->onDestroy()V

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    sput-object p0, Lcom/fastemulator/gba/settings/LayoutEditor;->o:Ljava/util/HashMap;

    :cond_0
    return-void
.end method

.method public final onPause()V
    .locals 2

    invoke-super {p0}, Landroidx/fragment/app/t;->onPause()V

    iget-object v0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/fastemulator/gba/settings/LayoutEditor;->i(II)V

    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->f:Lcom/fastemulator/gba/settings/CanvasView;

    iget-boolean p0, p0, Lcom/fastemulator/gba/settings/LayoutEditor;->i:Z

    invoke-static {p1, p0}, Lv90;->R(Landroid/view/View;Z)V

    :cond_0
    return-void
.end method

.method public final openOptionsMenu()V
    .locals 2

    const/4 v0, 0x0

    invoke-static {v0}, Lhz;->i(I)Lhz;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    return-void
.end method
