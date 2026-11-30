.class public abstract synthetic Lv90;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lkn0;


# static fields
.field public static final a:Ljava/lang/Object;

.field public static final b:Lio;

.field public static final c:[Ljava/lang/String;

.field public static final d:Lio;

.field public static final e:[B

.field public static final f:[B

.field public static final g:[B

.field public static final h:[B

.field public static final i:[B

.field public static final j:[B

.field public static final k:[B

.field public static final l:Lio;

.field public static final m:Lpc;

.field public static final n:Lpc;

.field public static final o:Lpc;

.field public static p:Z

.field public static q:Ljava/lang/reflect/Method;

.field public static r:Z

.field public static s:Ljava/lang/reflect/Field;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lv90;->a:Ljava/lang/Object;

    new-instance v0, Lio;

    const-string v1, "CLOSED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lv90;->b:Lio;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lv90;->c:[Ljava/lang/String;

    new-instance v0, Lio;

    const-string v1, "NO_OWNER"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lv90;->d:Lio;

    new-array v0, v2, [B

    fill-array-data v0, :array_0

    sput-object v0, Lv90;->e:[B

    new-array v0, v2, [B

    fill-array-data v0, :array_1

    sput-object v0, Lv90;->f:[B

    new-array v0, v2, [B

    fill-array-data v0, :array_2

    sput-object v0, Lv90;->g:[B

    new-array v0, v2, [B

    fill-array-data v0, :array_3

    sput-object v0, Lv90;->h:[B

    new-array v0, v2, [B

    fill-array-data v0, :array_4

    sput-object v0, Lv90;->i:[B

    new-array v0, v2, [B

    fill-array-data v0, :array_5

    sput-object v0, Lv90;->j:[B

    new-array v0, v2, [B

    fill-array-data v0, :array_6

    sput-object v0, Lv90;->k:[B

    new-instance v0, Lio;

    const-string v1, "NO_THREAD_ELEMENTS"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lv90;->l:Lio;

    new-instance v0, Lpc;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lpc;-><init>(I)V

    sput-object v0, Lv90;->m:Lpc;

    new-instance v0, Lpc;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lpc;-><init>(I)V

    sput-object v0, Lv90;->n:Lpc;

    new-instance v0, Lpc;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lpc;-><init>(I)V

    sput-object v0, Lv90;->o:Lpc;

    return-void

    nop

    :array_0
    .array-data 1
        0x30t
        0x31t
        0x35t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        0x30t
        0x31t
        0x30t
        0x0t
    .end array-data

    :array_2
    .array-data 1
        0x30t
        0x30t
        0x39t
        0x0t
    .end array-data

    :array_3
    .array-data 1
        0x30t
        0x30t
        0x35t
        0x0t
    .end array-data

    :array_4
    .array-data 1
        0x30t
        0x30t
        0x31t
        0x0t
    .end array-data

    :array_5
    .array-data 1
        0x30t
        0x30t
        0x31t
        0x0t
    .end array-data

    :array_6
    .array-data 1
        0x30t
        0x30t
        0x32t
        0x0t
    .end array-data
.end method

.method public static A(Lqf;)Lqf;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p0, Lrf;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Lrf;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    iget-object p0, v0, Lrf;->f:Lqf;

    if-nez p0, :cond_2

    invoke-virtual {v0}, Lrf;->d()Ldg;

    move-result-object p0

    sget-object v1, Lk3;->f:Lk3;

    invoke-interface {p0, v1}, Ldg;->k(Lcg;)Lbg;

    move-result-object p0

    check-cast p0, Lgg;

    if-eqz p0, :cond_1

    new-instance v1, Lvi;

    invoke-direct {v1, p0, v0}, Lvi;-><init>(Lgg;Lrf;)V

    goto :goto_1

    :cond_1
    move-object v1, v0

    :goto_1
    iput-object v1, v0, Lrf;->f:Lqf;

    return-object v1

    :cond_2
    return-object p0
.end method

.method public static B(I)Z
    .locals 1

    const/16 v0, 0x1c

    if-lt p0, v0, :cond_0

    const/16 v0, 0x1f

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static C(Ljava/lang/Object;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public static D(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;Landroid/animation/ObjectAnimator;Lorg/xmlpull/v1/XmlPullParser;)Landroid/animation/ValueAnimator;
    .locals 20

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    sget-object v4, Lhu;->g:[I

    invoke-static {v0, v1, v2, v4}, Lv90;->F(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v4

    sget-object v5, Lhu;->k:[I

    invoke-static {v0, v1, v2, v5}, Lv90;->F(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    if-nez p4, :cond_0

    new-instance v1, Landroid/animation/ValueAnimator;

    invoke-direct {v1}, Landroid/animation/ValueAnimator;-><init>()V

    goto :goto_0

    :cond_0
    move-object/from16 v1, p4

    :goto_0
    const-string v2, "duration"

    invoke-static {v3, v2}, Lv90;->z(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v2

    const/4 v5, 0x1

    const/16 v6, 0x12c

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v4, v5, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    :goto_1
    int-to-long v6, v6

    const-string v2, "startOffset"

    const-string v8, "http://schemas.android.com/apk/res/android"

    invoke-interface {v3, v8, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x2

    const/4 v10, 0x0

    if-eqz v2, :cond_2

    invoke-virtual {v4, v9, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    goto :goto_2

    :cond_2
    move v2, v10

    :goto_2
    int-to-long v11, v2

    const-string v2, "valueType"

    invoke-interface {v3, v8, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v13, 0x4

    if-eqz v2, :cond_3

    const/4 v2, 0x7

    invoke-virtual {v4, v2, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    goto :goto_3

    :cond_3
    move v2, v13

    :goto_3
    const-string v14, "valueFrom"

    invoke-interface {v3, v8, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x3

    if-eqz v14, :cond_c

    const-string v14, "valueTo"

    invoke-interface {v3, v8, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_c

    const/4 v14, 0x6

    const/4 v9, 0x5

    if-ne v2, v13, :cond_b

    invoke-virtual {v4, v9}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v2

    if-eqz v2, :cond_4

    move/from16 v16, v5

    goto :goto_4

    :cond_4
    move/from16 v16, v10

    :goto_4
    if-eqz v16, :cond_5

    iget v2, v2, Landroid/util/TypedValue;->type:I

    goto :goto_5

    :cond_5
    move v2, v10

    :goto_5
    invoke-virtual {v4, v14}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v13

    if-eqz v13, :cond_6

    move/from16 v17, v5

    goto :goto_6

    :cond_6
    move/from16 v17, v10

    :goto_6
    if-eqz v17, :cond_7

    iget v13, v13, Landroid/util/TypedValue;->type:I

    goto :goto_7

    :cond_7
    move v13, v10

    :goto_7
    if-eqz v16, :cond_8

    invoke-static {v2}, Lv90;->B(I)Z

    move-result v2

    if-nez v2, :cond_9

    :cond_8
    if-eqz v17, :cond_a

    invoke-static {v13}, Lv90;->B(I)Z

    move-result v2

    if-eqz v2, :cond_a

    :cond_9
    move v2, v15

    goto :goto_8

    :cond_a
    move v2, v10

    :cond_b
    :goto_8
    const-string v13, ""

    invoke-static {v4, v2, v9, v14, v13}, Lv90;->v(Landroid/content/res/TypedArray;IIILjava/lang/String;)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    if-eqz v9, :cond_c

    new-array v13, v5, [Landroid/animation/PropertyValuesHolder;

    aput-object v9, v13, v10

    invoke-virtual {v1, v13}, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    :cond_c
    invoke-virtual {v1, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v11, v12}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    const-string v6, "repeatCount"

    invoke-interface {v3, v8, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_d

    invoke-virtual {v4, v15, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    goto :goto_9

    :cond_d
    move v6, v10

    :goto_9
    invoke-virtual {v1, v6}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    const-string v6, "repeatMode"

    invoke-interface {v3, v8, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_e

    const/4 v6, 0x4

    invoke-virtual {v4, v6, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v7

    goto :goto_a

    :cond_e
    move v7, v5

    :goto_a
    invoke-virtual {v1, v7}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    if-eqz v0, :cond_1a

    move-object v6, v1

    check-cast v6, Landroid/animation/ObjectAnimator;

    const-string v7, "pathData"

    invoke-static {v0, v3, v7, v5}, Lv90;->t(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_19

    const-string v9, "propertyXName"

    const/4 v11, 0x2

    invoke-static {v0, v3, v9, v11}, Lv90;->t(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    const-string v12, "propertyYName"

    invoke-static {v0, v3, v12, v15}, Lv90;->t(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    if-eq v2, v11, :cond_f

    const/4 v11, 0x4

    :cond_f
    if-nez v9, :cond_11

    if-eqz v12, :cond_10

    goto :goto_b

    :cond_10
    new-instance v1, Landroid/view/InflateException;

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getPositionDescription()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " propertyXName or propertyYName is needed for PathData"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_11
    :goto_b
    invoke-static {v7}, Lmk0;->v(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object v2

    new-instance v7, Landroid/graphics/PathMeasure;

    invoke-direct {v7, v2, v10}, Landroid/graphics/PathMeasure;-><init>(Landroid/graphics/Path;Z)V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const/4 v13, 0x0

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v14, v13

    :goto_c
    invoke-virtual {v7}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v15

    add-float/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Landroid/graphics/PathMeasure;->nextContour()Z

    move-result v15

    if-nez v15, :cond_18

    new-instance v7, Landroid/graphics/PathMeasure;

    invoke-direct {v7, v2, v10}, Landroid/graphics/PathMeasure;-><init>(Landroid/graphics/Path;Z)V

    const/high16 v2, 0x3f000000    # 0.5f

    div-float v2, v14, v2

    float-to-int v2, v2

    add-int/2addr v2, v5

    const/16 v15, 0x64

    invoke-static {v15, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    new-array v15, v2, [F

    new-array v13, v2, [F

    move/from16 p4, v5

    move/from16 p3, v10

    const/4 v10, 0x2

    new-array v5, v10, [F

    add-int/lit8 v10, v2, -0x1

    int-to-float v10, v10

    div-float/2addr v14, v10

    move/from16 v10, p3

    move-object/from16 v17, v1

    move/from16 v16, v14

    const/16 p2, 0x0

    move v14, v10

    :goto_d
    const/4 v1, 0x0

    if-ge v10, v2, :cond_13

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Float;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Float;->floatValue()F

    move-result v18

    move/from16 v19, v2

    sub-float v2, p2, v18

    invoke-virtual {v7, v2, v5, v1}, Landroid/graphics/PathMeasure;->getPosTan(F[F[F)Z

    aget v1, v5, p3

    aput v1, v15, v10

    aget v1, v5, p4

    aput v1, v13, v10

    add-float v1, p2, v16

    add-int/lit8 v2, v14, 0x1

    move/from16 p2, v1

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v2, v1, :cond_12

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, p2, v1

    if-lez v1, :cond_12

    invoke-virtual {v7}, Landroid/graphics/PathMeasure;->nextContour()Z

    move v14, v2

    :cond_12
    add-int/lit8 v10, v10, 0x1

    move/from16 v2, v19

    goto :goto_d

    :cond_13
    if-eqz v9, :cond_14

    invoke-static {v9, v15}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    goto :goto_e

    :cond_14
    move-object v2, v1

    :goto_e
    if-eqz v12, :cond_15

    invoke-static {v12, v13}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    :cond_15
    if-nez v2, :cond_16

    move/from16 v5, p4

    new-array v2, v5, [Landroid/animation/PropertyValuesHolder;

    aput-object v1, v2, p3

    invoke-virtual {v6, v2}, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    :goto_f
    move/from16 v2, p3

    goto :goto_10

    :cond_16
    move/from16 v5, p4

    if-nez v1, :cond_17

    new-array v1, v5, [Landroid/animation/PropertyValuesHolder;

    aput-object v2, v1, p3

    invoke-virtual {v6, v1}, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    goto :goto_f

    :cond_17
    const/4 v10, 0x2

    new-array v7, v10, [Landroid/animation/PropertyValuesHolder;

    aput-object v2, v7, p3

    aput-object v1, v7, v5

    invoke-virtual {v6, v7}, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    goto :goto_f

    :cond_18
    move/from16 p3, v10

    goto/16 :goto_c

    :cond_19
    move-object/from16 v17, v1

    move/from16 p3, v10

    const-string v1, "propertyName"

    move/from16 v2, p3

    invoke-static {v0, v3, v1, v2}, Lv90;->t(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/animation/ObjectAnimator;->setPropertyName(Ljava/lang/String;)V

    goto :goto_10

    :cond_1a
    move-object/from16 v17, v1

    move v2, v10

    :goto_10
    const-string v1, "interpolator"

    invoke-interface {v3, v8, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1b

    invoke-virtual {v4, v2, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v10

    goto :goto_11

    :cond_1b
    move v10, v2

    :goto_11
    if-lez v10, :cond_1c

    move-object/from16 v1, p0

    invoke-static {v1, v10}, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;

    move-result-object v1

    move-object/from16 v2, v17

    invoke-virtual {v2, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    goto :goto_12

    :cond_1c
    move-object/from16 v2, v17

    :goto_12
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    :cond_1d
    return-object v2
.end method

.method public static E(Lbg;Lcg;)Ldg;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p0}, Lbg;->getKey()Lcg;

    move-result-object v0

    invoke-static {v0, p1}, Lhu;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p0, Lol;->c:Lol;

    :cond_0
    return-object p0
.end method

.method public static F(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    .locals 0

    if-nez p1, :cond_0

    invoke-virtual {p0, p2, p3}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    invoke-virtual {p1, p2, p3, p0, p0}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p0

    return-object p0
.end method

.method public static G(Landroid/content/ContentResolver;Lrn;Lq;)Ljava/io/InputStream;
    .locals 6

    iget-object v0, p1, Lrn;->b:Ljava/lang/String;

    iget-object v1, p1, Lrn;->a:Landroid/net/Uri;

    const-string v2, "application/zip"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/util/zip/ZipInputStream;

    invoke-virtual {p0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v4

    invoke-virtual {p2, v3, v4, v5}, Lq;->a(Ljava/lang/String;J)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_0

    return-object v0

    :catch_0
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V

    :cond_2
    iget-object v0, p1, Lrn;->c:Ljava/lang/String;

    iget-wide v2, p1, Lrn;->d:J

    invoke-virtual {p2, v0, v2, v3}, Lq;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "file not supported"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final H(Lt90;ZZLir;)Ljava/lang/Object;
    .locals 10

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lt90;->h:Ljava/lang/ThreadLocal;

    iget-boolean v1, p0, Lt90;->g:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    if-eq v1, v3, :cond_5

    :goto_0
    invoke-virtual {p0}, Lt90;->g()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lt90;->h()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldg;

    if-eqz v1, :cond_1

    sget-object v3, Lzi0;->d:Lb60;

    invoke-interface {v1, v3}, Ldg;->k(Lcg;)Lbg;

    move-result-object v1

    check-cast v1, Lzi0;

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    const-string p0, "Cannot access database on a different coroutine context inherited from a suspending transaction."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-object v2

    :cond_3
    :goto_2
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldg;

    sget-object v1, Lol;->c:Lol;

    if-nez v0, :cond_4

    move-object v4, v1

    goto :goto_3

    :cond_4
    move-object v4, v0

    :goto_3
    new-instance v3, Lyg;

    const/4 v9, 0x0

    move-object v5, p0

    move v7, p1

    move v6, p2

    move-object v8, p3

    invoke-direct/range {v3 .. v9}, Lyg;-><init>(Ldg;Lt90;ZZLir;Lqf;)V

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    new-instance p0, Lvg;

    invoke-direct {p0, v3, v2}, Lvg;-><init>(Lwr;Lqf;)V

    invoke-static {v1, p0}, Llq0;->J(Ldg;Lwr;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_5
    const-string p0, "Cannot access database on the main thread since it may potentially lock the UI for a long period of time."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-object v2
.end method

.method public static I(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5

    sget-object v0, Lv90;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p1, "androidx.appcompat.app.AppCompatDelegate.application_locales_record_file"

    invoke-virtual {p0, p1}, Landroid/content/Context;->deleteFile(Ljava/lang/String;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    goto :goto_4

    :cond_0
    :try_start_1
    const-string v1, "androidx.appcompat.app.AppCompatDelegate.application_locales_record_file"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p0
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v2, 0x0

    :try_start_3
    invoke-interface {v1, p0, v2}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    const-string v3, "UTF-8"

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, v3, v4}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    const-string v3, "locales"

    invoke-interface {v1, v2, v3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v3, "application_locales"

    invoke-interface {v1, v2, v3, p1}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string p1, "locales"

    invoke-interface {v1, v2, p1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz p0, :cond_1

    :goto_0
    :try_start_4
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    :try_start_5
    const-string v1, "AppLocalesStorageHelper"

    const-string v2, "Storing App Locales : Failed to persist app-locales in storage "

    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz p0, :cond_1

    goto :goto_0

    :catch_1
    :cond_1
    :goto_1
    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_3

    :goto_2
    if-eqz p0, :cond_2

    :try_start_7
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :catch_2
    :cond_2
    :try_start_8
    throw p1

    :catch_3
    const-string p0, "AppLocalesStorageHelper"

    const-string p1, "Storing App Locales : FileNotFoundException: Cannot open file androidx.appcompat.app.AppCompatDelegate.application_locales_record_file for writing "

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v0

    :goto_3
    return-void

    :goto_4
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    throw p0
.end method

.method public static J(Lbg;Ldg;)Ldg;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, p1}, Lhu;->w(Ldg;Ldg;)Ldg;

    move-result-object p0

    return-object p0
.end method

.method public static K(Ljava/io/InputStream;I)[B
    .locals 3

    new-array v0, p1, [B

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_1

    sub-int v2, p1, v1

    invoke-virtual {p0, v0, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-ltz v2, :cond_0

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    const-string p0, "Not enough bytes to read: "

    invoke-static {p1, p0}, Lae0;->d(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public static L(Ljava/io/FileInputStream;II)[B
    .locals 8

    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0}, Ljava/util/zip/Inflater;-><init>()V

    :try_start_0
    new-array v1, p2, [B

    const/16 v2, 0x800

    new-array v2, v2, [B

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v6

    if-nez v6, :cond_1

    if-ge v4, p1, :cond_1

    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-ltz v6, :cond_0

    invoke-virtual {v0, v2, v3, v6}, Ljava/util/zip/Inflater;->setInput([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-int v7, p2, v5

    :try_start_1
    invoke-virtual {v0, v1, v5, v7}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v7
    :try_end_1
    .catch Ljava/util/zip/DataFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/2addr v5, v7

    add-int/2addr v4, v6

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Invalid zip data. Stream ended after $totalBytesRead bytes. Expected "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " bytes"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    if-ne v4, p1, :cond_3

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p0, :cond_2

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    return-object v1

    :cond_2
    :try_start_3
    const-string p0, "Inflater did not finish"

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Didn\'t read enough bytes during decompression. expected="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " actual="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_1
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    throw p0
.end method

.method public static final M(Lka0;)Ljava/util/List;
    .locals 10

    const-string v0, "id"

    invoke-static {p0, v0}, Lch;->i(Lka0;Ljava/lang/String;)I

    move-result v0

    const-string v1, "seq"

    invoke-static {p0, v1}, Lch;->i(Lka0;Ljava/lang/String;)I

    move-result v1

    const-string v2, "from"

    invoke-static {p0, v2}, Lch;->i(Lka0;Ljava/lang/String;)I

    move-result v2

    const-string v3, "to"

    invoke-static {p0, v3}, Lch;->i(Lka0;Ljava/lang/String;)I

    move-result v3

    invoke-static {}, Lv90;->l()Llw;

    move-result-object v4

    :goto_0
    invoke-interface {p0}, Lka0;->q()Z

    move-result v5

    if-eqz v5, :cond_0

    new-instance v5, Lcp;

    invoke-interface {p0, v0}, Lka0;->getLong(I)J

    move-result-wide v6

    long-to-int v6, v6

    invoke-interface {p0, v1}, Lka0;->getLong(I)J

    move-result-wide v7

    long-to-int v7, v7

    invoke-interface {p0, v2}, Lka0;->c(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {p0, v3}, Lka0;->c(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v5, v8, v6, v7, v9}, Lcp;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    invoke-virtual {v4, v5}, Llw;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-static {v4}, Lv90;->d(Llw;)Llw;

    move-result-object p0

    invoke-static {p0}, Lfc;->l0(Ljava/util/AbstractList;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final N(Lia0;Ljava/lang/String;Z)Lch0;
    .locals 13

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PRAGMA index_xinfo(`"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "`)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object p0

    :try_start_0
    const-string v0, "seqno"

    invoke-static {p0, v0}, Lch;->i(Lka0;Ljava/lang/String;)I

    move-result v0

    const-string v1, "cid"

    invoke-static {p0, v1}, Lch;->i(Lka0;Ljava/lang/String;)I

    move-result v1

    const-string v2, "name"

    invoke-static {p0, v2}, Lch;->i(Lka0;Ljava/lang/String;)I

    move-result v2

    const-string v3, "desc"

    invoke-static {p0, v3}, Lch;->i(Lka0;Ljava/lang/String;)I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eq v0, v4, :cond_6

    if-eq v1, v4, :cond_6

    if-eq v2, v4, :cond_6

    if-ne v3, v4, :cond_0

    goto/16 :goto_4

    :cond_0
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    :goto_0
    invoke-interface {p0}, Lka0;->q()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {p0, v1}, Lka0;->getLong(I)J

    move-result-wide v7

    long-to-int v7, v7

    if-gez v7, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {p0, v0}, Lka0;->getLong(I)J

    move-result-wide v7

    long-to-int v7, v7

    invoke-interface {p0, v2}, Lka0;->c(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {p0, v3}, Lka0;->getLong(I)J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    if-lez v9, :cond_2

    const-string v9, "DESC"

    goto :goto_1

    :catchall_0
    move-exception p1

    goto/16 :goto_5

    :cond_2
    const-string v9, "ASC"

    :goto_1
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v4, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Lzf;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lzf;-><init>(I)V

    invoke-static {v0, v1}, Lfc;->m0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lhc;->c0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    invoke-static {v1}, Lfc;->o0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    new-instance v3, Lzf;

    const/4 v4, 0x4

    invoke-direct {v3, v4}, Lzf;-><init>(I)V

    invoke-static {v1, v3}, Lfc;->m0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v1, v2}, Lhc;->c0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_5
    invoke-static {v3}, Lfc;->o0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lch0;

    invoke-direct {v2, p1, p2, v0, v1}, Lch0;-><init>(Ljava/lang/String;ZLjava/util/List;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {p0, v5}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    return-object v2

    :cond_6
    :goto_4
    invoke-static {p0, v5}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    return-object v5

    :goto_5
    :try_start_1
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p2

    invoke-static {p0, p1}, Lv90;->g(Lka0;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public static O(Landroid/content/Context;)Ljava/lang/String;
    .locals 8

    sget-object v0, Lv90;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const-string v1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v2, "androidx.appcompat.app.AppCompatDelegate.application_locales_record_file"

    invoke-virtual {p0, v2}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v2
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-interface {v3, v2, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v4

    :cond_0
    :goto_0
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_3

    const/4 v6, 0x3

    if-ne v5, v6, :cond_1

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v7

    if-le v7, v4, :cond_3

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_5

    :cond_1
    :goto_1
    if-eq v5, v6, :cond_0

    const/4 v6, 0x4

    if-ne v5, v6, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "locales"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v4, "application_locales"

    const/4 v5, 0x0

    invoke-interface {v3, v5, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_3
    if-eqz v2, :cond_4

    :goto_2
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p0

    goto :goto_6

    :catch_0
    :try_start_4
    const-string v3, "AppLocalesStorageHelper"

    const-string v4, "Reading app Locales : Unable to parse through file :androidx.appcompat.app.AppCompatDelegate.application_locales_record_file"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v2, :cond_4

    goto :goto_2

    :catch_1
    :cond_4
    :goto_3
    :try_start_5
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_4

    :cond_5
    const-string v2, "androidx.appcompat.app.AppCompatDelegate.application_locales_record_file"

    invoke-virtual {p0, v2}, Landroid/content/Context;->deleteFile(Ljava/lang/String;)Z

    :goto_4
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    return-object v1

    :goto_5
    if-eqz v2, :cond_6

    :try_start_6
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catch_2
    :cond_6
    :try_start_7
    throw p0

    :catch_3
    monitor-exit v0

    return-object v1

    :goto_6
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    throw p0
.end method

.method public static P(Ljava/io/InputStream;I)J
    .locals 6

    invoke-static {p0, p1}, Lv90;->K(Ljava/io/InputStream;I)[B

    move-result-object p0

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_0

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    int-to-long v3, v3

    mul-int/lit8 v5, v2, 0x8

    shl-long/2addr v3, v5

    add-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public static final Q(Ldg;Ljava/lang/Object;)V
    .locals 4

    sget-object v0, Lv90;->l:Lio;

    if-ne p1, v0, :cond_0

    goto :goto_1

    :cond_0
    instance-of v0, p1, Luh0;

    if-eqz v0, :cond_3

    check-cast p1, Luh0;

    iget-object p0, p1, Luh0;->c:[Lqh0;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_2

    :goto_0
    add-int/lit8 v1, v0, -0x1

    aget-object v2, p0, v0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p1, Luh0;->b:[Ljava/lang/Object;

    aget-object v0, v3, v0

    iget-object v2, v2, Lqh0;->d:Ljava/lang/ThreadLocal;

    invoke-virtual {v2, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    if-gez v1, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    goto :goto_0

    :cond_2
    :goto_1
    return-void

    :cond_3
    const/4 v0, 0x0

    sget-object v1, Lv90;->n:Lpc;

    invoke-interface {p0, v0, v1}, Ldg;->f(Ljava/lang/Object;Lwr;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p0, Lqh0;

    iget-object p0, p0, Lqh0;->d:Ljava/lang/ThreadLocal;

    invoke-virtual {p0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public static R(Landroid/view/View;Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/16 p1, 0x1706

    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void

    :cond_0
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method public static S(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;II)V
    .locals 2

    iget-object v0, p0, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    if-nez v0, :cond_0

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    :cond_0
    if-eqz p1, :cond_1

    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object p1, p0, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    const-string v1, "androidx.core.view.inputmethod.EditorInfoCompat.CONTENT_SURROUNDING_TEXT"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    iget-object p1, p0, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    const-string v0, "androidx.core.view.inputmethod.EditorInfoCompat.CONTENT_SELECTION_HEAD"

    invoke-virtual {p1, v0, p2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget-object p0, p0, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    const-string p1, "androidx.core.view.inputmethod.EditorInfoCompat.CONTENT_SELECTION_END"

    invoke-virtual {p0, p1, p3}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method

.method public static final T(IFLag;)Lca0;
    .locals 11

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    const/4 v2, 0x0

    if-lez v1, :cond_2

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v3, p1, v1

    if-gez v3, :cond_1

    mul-int/lit8 v3, p0, 0x4

    new-array v3, v3, [F

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v4, p0, :cond_0

    sget v6, Ldl0;->b:F

    int-to-float v7, p0

    div-float/2addr v6, v7

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v7, v6

    int-to-float v8, v4

    mul-float/2addr v7, v8

    invoke-static {v1, v7}, Ldl0;->e(FF)J

    move-result-wide v7

    add-int/lit8 v9, v5, 0x1

    invoke-static {v7, v8}, Lch;->w(J)F

    move-result v10

    add-float/2addr v10, v0

    aput v10, v3, v5

    add-int/lit8 v10, v5, 0x2

    invoke-static {v7, v8}, Lch;->x(J)F

    move-result v7

    add-float/2addr v7, v0

    aput v7, v3, v9

    mul-int/lit8 v7, v4, 0x2

    add-int/lit8 v7, v7, 0x1

    int-to-float v7, v7

    mul-float/2addr v6, v7

    invoke-static {p1, v6}, Ldl0;->e(FF)J

    move-result-wide v6

    add-int/lit8 v8, v5, 0x3

    invoke-static {v6, v7}, Lch;->w(J)F

    move-result v9

    add-float/2addr v9, v0

    aput v9, v3, v10

    add-int/lit8 v5, v5, 0x4

    invoke-static {v6, v7}, Lch;->x(J)F

    move-result v6

    add-float/2addr v6, v0

    aput v6, v3, v8

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    invoke-static {v3, p2, v2, v0, v0}, Lv90;->c([FLag;Ljava/util/List;FF)Lca0;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "innerRadius must be less than radius"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-object v2

    :cond_2
    const-string p0, "Star radii must both be greater than 0"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-object v2
.end method

.method public static U(Landroid/content/Context;I)I
    .locals 1

    const v0, 0x1030001

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p0

    const/4 p1, 0x0

    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return p1
.end method

.method public static final V(JLfk;)J
    .locals 5

    iget-object p2, p2, Lfk;->c:Ljava/util/concurrent/TimeUnit;

    const-wide v0, 0x3ffffffffffa14bfL    # 1.9999999999138678

    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p2, v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v0

    neg-long v3, v0

    cmp-long v3, v3, p0

    if-gtz v3, :cond_0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    invoke-virtual {v2, p0, p1, p2}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide p0

    const/4 p2, 0x1

    shl-long/2addr p0, p2

    sget p2, Ldk;->f:I

    sget p2, Lek;->a:I

    return-wide p0

    :cond_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p0, p1, p2}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide p0

    invoke-static {p0, p1}, Lmk0;->j(J)J

    move-result-wide p0

    invoke-static {p0, p1}, Lv90;->n(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final W(Ldg;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-nez p1, :cond_0

    sget-object p1, Lv90;->m:Lpc;

    invoke-interface {p0, v0, p1}, Ldg;->f(Ljava/lang/Object;Lwr;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_0
    if-ne p1, v0, :cond_1

    sget-object p0, Lv90;->l:Lio;

    return-object p0

    :cond_1
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_2

    new-instance v0, Luh0;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-direct {v0, p1, p0}, Luh0;-><init>(ILdg;)V

    sget-object p1, Lv90;->o:Lpc;

    invoke-interface {p0, v0, p1}, Ldg;->f(Ljava/lang/Object;Lwr;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_2
    check-cast p1, Lqh0;

    iget-object p0, p1, Lqh0;->d:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p1, Lqh0;->c:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static final X(JLl40;Lk40;)Ljava/lang/Object;
    .locals 10

    sget v0, Ldk;->f:I

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lez v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    const/4 v5, 0x0

    if-ne v2, v4, :cond_e

    const-wide/32 v6, 0xf423f

    sget-object v2, Lfk;->d:Lfk;

    invoke-static {v6, v7, v2}, Lv90;->V(JLfk;)J

    move-result-wide v6

    invoke-static {p0, p1}, Ldk;->b(J)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-static {v6, v7}, Ldk;->b(J)Z

    move-result v8

    if-eqz v8, :cond_9

    xor-long/2addr v6, p0

    cmp-long v6, v6, v0

    if-ltz v6, :cond_1

    goto/16 :goto_1

    :cond_1
    const-string p0, "Summing infinite durations of different signs yields an undefined result."

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-object v5

    :cond_2
    invoke-static {v6, v7}, Ldk;->b(J)Z

    move-result v8

    if-eqz v8, :cond_3

    move-wide p0, v6

    goto :goto_1

    :cond_3
    long-to-int v8, p0

    and-int/2addr v8, v4

    long-to-int v9, v6

    and-int/2addr v9, v4

    if-ne v8, v9, :cond_7

    shr-long/2addr p0, v4

    shr-long/2addr v6, v4

    add-long/2addr p0, v6

    const-wide/32 v6, 0xf4240

    if-nez v8, :cond_5

    const-wide v8, -0x3ffffffffffa14bfL    # -2.0000000001722644

    cmp-long v8, v8, p0

    if-gtz v8, :cond_4

    const-wide v8, 0x3ffffffffffa14c0L    # 1.999999999913868

    cmp-long v8, p0, v8

    if-gez v8, :cond_4

    shl-long/2addr p0, v4

    sget v6, Lek;->a:I

    goto :goto_1

    :cond_4
    div-long/2addr p0, v6

    invoke-static {p0, p1}, Lv90;->n(J)J

    move-result-wide p0

    goto :goto_1

    :cond_5
    const-wide v8, -0x431bde82d7aL

    cmp-long v8, v8, p0

    if-gtz v8, :cond_6

    const-wide v8, 0x431bde82d7bL

    cmp-long v8, p0, v8

    if-gez v8, :cond_6

    mul-long/2addr p0, v6

    shl-long/2addr p0, v4

    sget v6, Lek;->a:I

    goto :goto_1

    :cond_6
    invoke-static {p0, p1}, Lmk0;->j(J)J

    move-result-wide p0

    invoke-static {p0, p1}, Lv90;->n(J)J

    move-result-wide p0

    goto :goto_1

    :cond_7
    if-ne v8, v4, :cond_8

    shr-long/2addr p0, v4

    shr-long/2addr v6, v4

    invoke-static {p0, p1, v6, v7}, Ldk;->a(JJ)J

    move-result-wide p0

    goto :goto_1

    :cond_8
    shr-long/2addr v6, v4

    shr-long/2addr p0, v4

    invoke-static {v6, v7, p0, p1}, Ldk;->a(JJ)J

    move-result-wide p0

    :cond_9
    :goto_1
    long-to-int v6, p0

    and-int/2addr v6, v4

    if-ne v6, v4, :cond_a

    invoke-static {p0, p1}, Ldk;->b(J)Z

    move-result v7

    if-nez v7, :cond_a

    shr-long/2addr p0, v4

    goto :goto_3

    :cond_a
    sget-wide v7, Ldk;->c:J

    cmp-long v7, p0, v7

    if-nez v7, :cond_b

    const-wide p0, 0x7fffffffffffffffL

    goto :goto_3

    :cond_b
    sget-wide v7, Ldk;->d:J

    cmp-long v7, p0, v7

    if-nez v7, :cond_c

    const-wide/high16 p0, -0x8000000000000000L

    goto :goto_3

    :cond_c
    shr-long/2addr p0, v4

    if-nez v6, :cond_d

    goto :goto_2

    :cond_d
    sget-object v2, Lfk;->f:Lfk;

    :goto_2
    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget-object v2, v2, Lfk;->c:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, p0, p1, v2}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide p0

    goto :goto_3

    :cond_e
    if-nez v2, :cond_15

    move-wide p0, v0

    :goto_3
    cmp-long v0, p0, v0

    if-lez v0, :cond_14

    new-instance v0, Lxh0;

    invoke-direct {v0, p0, p1, p3}, Lxh0;-><init>(JLk40;)V

    iget-object p0, v0, Lpb0;->g:Lqf;

    invoke-interface {p0}, Lqf;->d()Ldg;

    move-result-object p0

    invoke-static {p0}, Llq0;->q(Ldg;)Lfi;

    move-result-object p0

    iget-wide v1, v0, Lxh0;->i:J

    iget-object p1, v0, Lf;->f:Ldg;

    invoke-interface {p0, v1, v2, v0, p1}, Lfi;->d(JLxh0;Ldg;)Lej;

    move-result-object p0

    new-instance p1, Lgj;

    invoke-direct {p1, p0}, Lgj;-><init>(Lej;)V

    invoke-static {v0, v4, p1}, Llq0;->x(Luu;ZLqu;)Lej;

    const/4 p0, 0x2

    :try_start_0
    invoke-static {p0, p2}, Lmk0;->b(ILjava/lang/Object;)V

    invoke-virtual {p2, v0, v0}, Ll40;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception p0

    new-instance p1, Lxc;

    invoke-direct {p1, v3, p0}, Lxc;-><init>(ZLjava/lang/Throwable;)V

    move-object p0, p1

    :goto_4
    sget-object p1, Lng;->c:Lng;

    if-ne p0, p1, :cond_f

    goto :goto_6

    :cond_f
    invoke-virtual {v0, p0}, Luu;->G(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    sget-object p3, Llq0;->d:Lio;

    if-ne p2, p3, :cond_10

    goto :goto_6

    :cond_10
    instance-of p1, p2, Lxc;

    if-eqz p1, :cond_13

    check-cast p2, Lxc;

    iget-object p1, p2, Lxc;->a:Ljava/lang/Throwable;

    instance-of p2, p1, Lwh0;

    if-eqz p2, :cond_12

    move-object p2, p1

    check-cast p2, Lwh0;

    iget-object p2, p2, Lwh0;->c:Luu;

    if-ne p2, v0, :cond_12

    instance-of p1, p0, Lxc;

    if-nez p1, :cond_11

    goto :goto_5

    :cond_11
    check-cast p0, Lxc;

    iget-object p0, p0, Lxc;->a:Ljava/lang/Throwable;

    throw p0

    :cond_12
    throw p1

    :cond_13
    invoke-static {p2}, Llq0;->R(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_5
    move-object p1, p0

    :goto_6
    return-object p1

    :cond_14
    new-instance p0, Lwh0;

    const-string p1, "Timed out immediately"

    invoke-direct {p0, p1, v5}, Lwh0;-><init>(Ljava/lang/String;Lxh0;)V

    throw p0

    :cond_15
    new-instance p0, Lyc;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0
.end method

.method public static Y(Ljava/io/OutputStream;JI)V
    .locals 6

    new-array v0, p3, [B

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p3, :cond_0

    mul-int/lit8 v2, v1, 0x8

    shr-long v2, p1, v2

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public static Z(Ljava/io/ByteArrayOutputStream;I)V
    .locals 2

    int-to-long v0, p1

    const/4 p1, 0x2

    invoke-static {p0, v0, v1, p1}, Lv90;->Y(Ljava/io/OutputStream;JI)V

    return-void
.end method

.method public static final b(IFLag;Ljava/util/List;)Lca0;
    .locals 8

    mul-int/lit8 v0, p0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x0

    if-ge v1, p0, :cond_0

    sget v4, Ldl0;->b:F

    int-to-float v5, p0

    div-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v4, v5

    int-to-float v5, v1

    mul-float/2addr v4, v5

    invoke-static {p1, v4}, Ldl0;->e(FF)J

    move-result-wide v4

    invoke-static {v3, v3}, Lwn;->a(FF)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Lch;->I(JJ)J

    move-result-wide v3

    add-int/lit8 v5, v2, 0x1

    invoke-static {v3, v4}, Lch;->w(J)F

    move-result v6

    aput v6, v0, v2

    add-int/lit8 v2, v2, 0x2

    invoke-static {v3, v4}, Lch;->x(J)F

    move-result v3

    aput v3, v0, v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-static {v0, p2, p3, v3, v3}, Lv90;->c([FLag;Ljava/util/List;FF)Lca0;

    move-result-object p0

    return-object p0
.end method

.method public static final c([FLag;Ljava/util/List;FF)Lca0;
    .locals 41

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v4, v0

    const/4 v5, 0x6

    const/4 v6, 0x0

    if-lt v4, v5, :cond_18

    array-length v4, v0

    const/4 v5, 0x2

    rem-int/2addr v4, v5

    const/4 v7, 0x1

    if-eq v4, v7, :cond_17

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    mul-int/2addr v4, v5

    array-length v8, v0

    if-ne v4, v8, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "perVertexRounding list should be either null or the same size as the number of vertices (vertices.size / 2)"

    invoke-static {v0}, Lbv;->k(Ljava/lang/String;)V

    return-object v6

    :cond_1
    :goto_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    array-length v8, v0

    div-int/2addr v8, v5

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const/4 v10, 0x0

    move v11, v10

    :goto_1
    if-ge v11, v8, :cond_4

    if-eqz v1, :cond_3

    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lag;

    if-nez v12, :cond_2

    goto :goto_2

    :cond_2
    move-object/from16 v20, v12

    goto :goto_3

    :cond_3
    :goto_2
    move-object/from16 v20, p1

    :goto_3
    add-int v12, v11, v8

    sub-int/2addr v12, v7

    rem-int/2addr v12, v8

    mul-int/2addr v12, v5

    add-int/lit8 v21, v11, 0x1

    rem-int v13, v21, v8

    mul-int/2addr v13, v5

    move v14, v13

    new-instance v13, Laa0;

    aget v15, v0, v12

    add-int/2addr v12, v7

    aget v12, v0, v12

    invoke-static {v15, v12}, Lwn;->a(FF)J

    move-result-wide v15

    mul-int/lit8 v11, v11, 0x2

    aget v12, v0, v11

    add-int/2addr v11, v7

    aget v11, v0, v11

    invoke-static {v12, v11}, Lwn;->a(FF)J

    move-result-wide v11

    move/from16 v22, v2

    aget v2, v0, v14

    add-int/2addr v14, v7

    aget v14, v0, v14

    invoke-static {v2, v14}, Lwn;->a(FF)J

    move-result-wide v18

    move-wide v14, v15

    move-wide/from16 v16, v11

    invoke-direct/range {v13 .. v20}, Laa0;-><init>(JJJLag;)V

    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v11, v21

    move/from16 v2, v22

    goto :goto_1

    :cond_4
    move/from16 v22, v2

    invoke-static {v10, v8}, Lmk0;->X(II)Lfu;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v1, v11}, Lhc;->c0(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v2, v11}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1}, Lfu;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    move-object v11, v1

    check-cast v11, Leu;

    iget-boolean v12, v11, Leu;->f:Z

    const/4 v13, 0x0

    if-eqz v12, :cond_7

    invoke-virtual {v11}, Leu;->nextInt()I

    move-result v11

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Laa0;

    iget v12, v12, Laa0;->h:F

    add-int/lit8 v14, v11, 0x1

    rem-int/2addr v14, v8

    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Laa0;

    iget v15, v15, Laa0;->h:F

    add-float/2addr v12, v15

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Laa0;

    invoke-virtual {v15}, Laa0;->c()F

    move-result v15

    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Laa0;

    invoke-virtual/range {v16 .. v16}, Laa0;->c()F

    move-result v16

    add-float v16, v16, v15

    mul-int/2addr v11, v5

    aget v15, v0, v11

    add-int/2addr v11, v7

    aget v11, v0, v11

    mul-int/2addr v14, v5

    aget v17, v0, v14

    add-int/2addr v14, v7

    aget v14, v0, v14

    sub-float v15, v15, v17

    sub-float/2addr v11, v14

    sget v14, Ldl0;->b:F

    mul-float/2addr v15, v15

    mul-float/2addr v11, v11

    add-float/2addr v11, v15

    float-to-double v14, v11

    invoke-static {v14, v15}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v14

    double-to-float v11, v14

    cmpl-float v14, v12, v11

    if-lez v14, :cond_5

    div-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    new-instance v13, Lq30;

    invoke-direct {v13, v11, v12}, Lq30;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_5

    :cond_5
    cmpl-float v13, v16, v11

    if-lez v13, :cond_6

    sub-float/2addr v11, v12

    sub-float v16, v16, v12

    div-float v11, v11, v16

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    new-instance v13, Lq30;

    invoke-direct {v13, v3, v11}, Lq30;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_5

    :cond_6
    new-instance v13, Lq30;

    invoke-direct {v13, v3, v3}, Lq30;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_5
    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_7
    move v1, v10

    :goto_6
    if-ge v1, v8, :cond_11

    new-array v14, v5, [F

    move-object/from16 v16, v6

    move v6, v10

    move v15, v6

    move/from16 v17, v15

    :goto_7
    if-ge v15, v5, :cond_9

    add-int v18, v1, v8

    add-int/lit8 v18, v18, -0x1

    add-int v18, v18, v15

    move/from16 v19, v5

    rem-int v5, v18, v8

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lq30;

    move/from16 p1, v13

    iget-object v13, v5, Lq30;->c:Ljava/lang/Object;

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->floatValue()F

    move-result v13

    iget-object v5, v5, Lq30;->d:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    const/16 p2, 0x3

    move-object/from16 v10, v18

    check-cast v10, Laa0;

    iget v10, v10, Laa0;->h:F

    mul-float/2addr v10, v13

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Laa0;

    invoke-virtual {v13}, Laa0;->c()F

    move-result v13

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v12, v18

    check-cast v12, Laa0;

    iget v12, v12, Laa0;->h:F

    invoke-static {v13, v12, v5, v10}, Lae0;->c(FFFF)F

    move-result v5

    add-int/lit8 v10, v6, 0x1

    array-length v12, v14

    if-ge v12, v10, :cond_8

    array-length v12, v14

    mul-int/lit8 v12, v12, 0x3

    div-int/lit8 v12, v12, 0x2

    invoke-static {v10, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-static {v14, v12}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v14

    :cond_8
    move-object v12, v14

    aput v5, v14, v6

    add-int/lit8 v15, v15, 0x1

    move/from16 v13, p1

    move v6, v10

    move-object v14, v12

    move/from16 v5, v19

    goto :goto_7

    :cond_9
    move/from16 v19, v5

    move/from16 p1, v13

    const/16 p2, 0x3

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Laa0;

    const-string v10, "Index must be between 0 and size"

    if-lez v6, :cond_10

    aget v12, v14, v17

    if-ge v7, v6, :cond_f

    aget v6, v14, v7

    iget-wide v13, v5, Laa0;->e:J

    move v15, v7

    move/from16 v18, v8

    iget-wide v7, v5, Laa0;->d:J

    iget v10, v5, Laa0;->f:F

    move-object/from16 v21, v4

    iget-wide v3, v5, Laa0;->b:J

    move/from16 v24, v15

    invoke-static {v12, v6}, Ljava/lang/Math;->min(FF)F

    move-result v15

    iget v11, v5, Laa0;->h:F

    const v25, 0x38d1b717    # 1.0E-4f

    cmpg-float v26, v11, v25

    if-ltz v26, :cond_a

    cmpg-float v26, v15, v25

    if-ltz v26, :cond_a

    cmpg-float v25, v10, v25

    if-gez v25, :cond_b

    :cond_a
    move/from16 v25, v1

    move-object v15, v2

    goto/16 :goto_d

    :cond_b
    invoke-static {v15, v11}, Ljava/lang/Math;->min(FF)F

    move-result v15

    invoke-virtual {v5, v12}, Laa0;->a(F)F

    move-result v27

    invoke-virtual {v5, v6}, Laa0;->a(F)F

    move-result v6

    mul-float/2addr v10, v15

    div-float v38, v10, v11

    sget v10, Ldl0;->b:F

    mul-float v10, v38, v38

    mul-float v11, v15, v15

    add-float/2addr v11, v10

    float-to-double v10, v11

    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v10, v10

    invoke-static {v7, v8, v13, v14}, Lch;->I(JJ)J

    move-result-wide v11

    move/from16 v25, v1

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v11, v12, v1}, Lch;->k(JF)J

    move-result-wide v11

    invoke-static {v11, v12}, Lch;->p(J)J

    move-result-wide v11

    invoke-static {v11, v12, v10}, Lch;->T(JF)J

    move-result-wide v10

    invoke-static {v3, v4, v10, v11}, Lch;->I(JJ)J

    move-result-wide v10

    iput-wide v10, v5, Laa0;->i:J

    invoke-static {v7, v8, v15}, Lch;->T(JF)J

    move-result-wide v7

    invoke-static {v3, v4, v7, v8}, Lch;->I(JJ)J

    move-result-wide v32

    invoke-static {v13, v14, v15}, Lch;->T(JF)J

    move-result-wide v7

    invoke-static {v3, v4, v7, v8}, Lch;->I(JJ)J

    move-result-wide v34

    iget-wide v3, v5, Laa0;->b:J

    iget-wide v7, v5, Laa0;->a:J

    iget-wide v10, v5, Laa0;->i:J

    move-wide/from16 v28, v3

    move-wide/from16 v30, v7

    move-wide/from16 v36, v10

    move/from16 v26, v15

    invoke-static/range {v26 .. v38}, Laa0;->b(FFJJJJJF)Ltg;

    move-result-object v1

    iget-wide v3, v5, Laa0;->b:J

    iget-wide v7, v5, Laa0;->c:J

    iget-wide v10, v5, Laa0;->i:J

    move-wide/from16 v27, v34

    move-wide/from16 v34, v32

    move-wide/from16 v32, v27

    move-wide/from16 v28, v3

    move/from16 v27, v6

    move-wide/from16 v30, v7

    move-wide/from16 v36, v10

    invoke-static/range {v26 .. v38}, Laa0;->b(FFJJJJJF)Ltg;

    move-result-object v3

    invoke-virtual {v3}, Ltg;->a()F

    move-result v26

    invoke-virtual {v3}, Ltg;->b()F

    move-result v27

    iget-object v3, v3, Ltg;->a:[F

    const/4 v4, 0x4

    aget v28, v3, v4

    const/4 v4, 0x5

    aget v29, v3, v4

    aget v30, v3, v19

    aget v31, v3, p2

    aget v32, v3, v17

    aget v33, v3, v24

    invoke-static/range {v26 .. v33}, Lhu;->a(FFFFFFFF)Ltg;

    move-result-object v3

    iget-wide v6, v5, Laa0;->i:J

    invoke-static {v6, v7}, Lch;->w(J)F

    move-result v4

    iget-wide v5, v5, Laa0;->i:J

    invoke-static {v5, v6}, Lch;->x(J)F

    move-result v5

    invoke-virtual {v1}, Ltg;->a()F

    move-result v6

    invoke-virtual {v1}, Ltg;->b()F

    move-result v7

    iget-object v8, v3, Ltg;->a:[F

    aget v10, v8, v17

    aget v8, v8, v24

    sub-float v11, v6, v4

    sub-float v12, v7, v5

    invoke-static {v11, v12}, Ldl0;->b(FF)J

    move-result-wide v13

    sub-float v4, v10, v4

    sub-float v5, v8, v5

    move-object/from16 v34, v1

    move-object v15, v2

    invoke-static {v4, v5}, Ldl0;->b(FF)J

    move-result-wide v1

    move-object/from16 v35, v3

    invoke-static {v13, v14}, Lch;->x(J)F

    move-result v3

    neg-float v3, v3

    move/from16 v26, v4

    invoke-static {v13, v14}, Lch;->w(J)F

    move-result v4

    invoke-static {v3, v4}, Lwn;->a(FF)J

    move-result-wide v3

    move-wide/from16 v27, v3

    invoke-static {v1, v2}, Lch;->x(J)F

    move-result v3

    neg-float v3, v3

    invoke-static {v1, v2}, Lch;->w(J)F

    move-result v4

    invoke-static {v3, v4}, Lwn;->a(FF)J

    move-result-wide v3

    invoke-static/range {v27 .. v28}, Lch;->w(J)F

    move-result v29

    mul-float v29, v29, v26

    invoke-static/range {v27 .. v28}, Lch;->x(J)F

    move-result v26

    mul-float v26, v26, v5

    add-float v26, v26, v29

    cmpl-float v5, v26, p1

    if-ltz v5, :cond_c

    move/from16 v5, v24

    goto :goto_8

    :cond_c
    move/from16 v5, v17

    :goto_8
    invoke-static {v13, v14, v1, v2}, Lch;->l(JJ)F

    move-result v1

    const v2, 0x3f7fbe77    # 0.999f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_d

    const v2, 0x3eaaaaab

    invoke-static {v6, v10, v2}, Ldl0;->c(FFF)F

    move-result v28

    invoke-static {v7, v8, v2}, Ldl0;->c(FFF)F

    move-result v29

    const v1, 0x3f2aaaab

    invoke-static {v6, v10, v1}, Ldl0;->c(FFF)F

    move-result v30

    invoke-static {v7, v8, v1}, Ldl0;->c(FFF)F

    move-result v31

    move/from16 v26, v6

    move/from16 v27, v7

    move/from16 v33, v8

    move/from16 v32, v10

    invoke-static/range {v26 .. v33}, Lhu;->a(FFFFFFFF)Ltg;

    move-result-object v1

    :goto_9
    move/from16 v2, p2

    goto :goto_b

    :cond_d
    move/from16 v26, v6

    move/from16 v33, v8

    move/from16 v32, v10

    move-wide/from16 v39, v27

    move/from16 v27, v7

    move-wide/from16 v6, v39

    mul-float/2addr v11, v11

    mul-float/2addr v12, v12

    add-float/2addr v12, v11

    float-to-double v10, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v2, v10

    const/high16 v8, 0x40800000    # 4.0f

    mul-float/2addr v2, v8

    const/high16 v8, 0x40400000    # 3.0f

    div-float/2addr v2, v8

    sub-float v8, v22, v1

    const/high16 v23, 0x40000000    # 2.0f

    mul-float v10, v23, v8

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v10, v10

    mul-float/2addr v1, v1

    sub-float v1, v22, v1

    float-to-double v11, v1

    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    double-to-float v1, v11

    sub-float/2addr v10, v1

    mul-float/2addr v10, v2

    div-float/2addr v10, v8

    if-eqz v5, :cond_e

    move/from16 v1, v22

    goto :goto_a

    :cond_e
    const/high16 v1, -0x40800000    # -1.0f

    :goto_a
    mul-float/2addr v10, v1

    invoke-static {v6, v7}, Lch;->w(J)F

    move-result v1

    mul-float/2addr v1, v10

    add-float v28, v1, v26

    invoke-static {v6, v7}, Lch;->x(J)F

    move-result v1

    mul-float/2addr v1, v10

    add-float v29, v1, v27

    invoke-static {v3, v4}, Lch;->w(J)F

    move-result v1

    mul-float/2addr v1, v10

    sub-float v30, v32, v1

    invoke-static {v3, v4}, Lch;->x(J)F

    move-result v1

    mul-float/2addr v1, v10

    sub-float v31, v33, v1

    invoke-static/range {v26 .. v33}, Lhu;->a(FFFFFFFF)Ltg;

    move-result-object v1

    goto :goto_9

    :goto_b
    new-array v2, v2, [Ltg;

    aput-object v34, v2, v17

    aput-object v1, v2, v24

    aput-object v35, v2, v19

    invoke-static {v2}, Lgc;->a0([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    :goto_c
    move-object/from16 v2, v21

    goto :goto_e

    :goto_d
    iput-wide v3, v5, Laa0;->i:J

    invoke-static {v3, v4}, Lch;->w(J)F

    move-result v1

    invoke-static {v3, v4}, Lch;->x(J)F

    move-result v2

    invoke-static {v3, v4}, Lch;->w(J)F

    move-result v5

    invoke-static {v3, v4}, Lch;->x(J)F

    move-result v3

    const v4, 0x3eaaaaab

    invoke-static {v1, v5, v4}, Ldl0;->c(FFF)F

    move-result v28

    invoke-static {v2, v3, v4}, Ldl0;->c(FFF)F

    move-result v29

    const v4, 0x3f2aaaab

    invoke-static {v1, v5, v4}, Ldl0;->c(FFF)F

    move-result v30

    invoke-static {v2, v3, v4}, Ldl0;->c(FFF)F

    move-result v31

    move/from16 v26, v1

    move/from16 v27, v2

    move/from16 v33, v3

    move/from16 v32, v5

    invoke-static/range {v26 .. v33}, Lhu;->a(FFFFFFFF)Ltg;

    move-result-object v1

    invoke-static {v1}, Lv90;->C(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    goto :goto_c

    :goto_e
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v25, 0x1

    move/from16 v13, p1

    move-object v4, v2

    move-object v2, v15

    move-object/from16 v6, v16

    move/from16 v10, v17

    move/from16 v8, v18

    move/from16 v5, v19

    move/from16 v7, v24

    goto/16 :goto_6

    :cond_f
    invoke-static {v10}, Lq;->s(Ljava/lang/String;)V

    return-object v16

    :cond_10
    invoke-static {v10}, Lq;->s(Ljava/lang/String;)V

    return-object v16

    :cond_11
    move-object v2, v4

    move/from16 v19, v5

    move/from16 v24, v7

    move/from16 v18, v8

    move/from16 v17, v10

    move/from16 p1, v13

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move/from16 v3, v17

    :goto_f
    if-ge v3, v8, :cond_13

    add-int v4, v3, v8

    add-int/lit8 v4, v4, -0x1

    rem-int/2addr v4, v8

    add-int/lit8 v5, v3, 0x1

    rem-int v6, v5, v8

    mul-int/lit8 v7, v3, 0x2

    aget v10, v0, v7

    add-int/lit8 v7, v7, 0x1

    aget v7, v0, v7

    invoke-static {v10, v7}, Lwn;->a(FF)J

    move-result-wide v10

    mul-int/lit8 v4, v4, 0x2

    aget v7, v0, v4

    add-int/lit8 v4, v4, 0x1

    aget v4, v0, v4

    invoke-static {v7, v4}, Lwn;->a(FF)J

    move-result-wide v12

    mul-int/lit8 v4, v6, 0x2

    aget v7, v0, v4

    add-int/lit8 v4, v4, 0x1

    aget v4, v0, v4

    invoke-static {v7, v4}, Lwn;->a(FF)J

    move-result-wide v14

    invoke-static {v10, v11, v12, v13}, Lch;->G(JJ)J

    move-result-wide v12

    invoke-static {v14, v15, v10, v11}, Lch;->G(JJ)J

    move-result-wide v14

    invoke-static {v12, v13}, Lch;->w(J)F

    move-result v4

    invoke-static {v14, v15}, Lch;->x(J)F

    move-result v7

    mul-float/2addr v7, v4

    invoke-static {v12, v13}, Lch;->x(J)F

    move-result v4

    invoke-static {v14, v15}, Lch;->w(J)F

    move-result v12

    mul-float/2addr v12, v4

    sub-float/2addr v7, v12

    cmpl-float v4, v7, p1

    if-lez v4, :cond_12

    move/from16 v31, v24

    goto :goto_10

    :cond_12
    move/from16 v31, v17

    :goto_10
    new-instance v25, Lnn;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v26, v4

    check-cast v26, Ljava/util/List;

    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Laa0;

    iget-wide v12, v4, Laa0;->i:J

    move-wide/from16 v27, v10

    move-wide/from16 v29, v12

    invoke-direct/range {v25 .. v31}, Lnn;-><init>(Ljava/util/List;JJZ)V

    move-object/from16 v4, v25

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Lon;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v7}, Lfc;->k0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ltg;

    invoke-virtual {v7}, Ltg;->a()F

    move-result v7

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lfc;->k0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ltg;

    invoke-virtual {v3}, Ltg;->b()F

    move-result v3

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    invoke-static {v10}, Lfc;->f0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ltg;

    iget-object v10, v10, Ltg;->a:[F

    aget v10, v10, v17

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-static {v6}, Lfc;->f0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ltg;

    iget-object v6, v6, Ltg;->a:[F

    aget v6, v6, v24

    const v11, 0x3eaaaaab

    invoke-static {v7, v10, v11}, Ldl0;->c(FFF)F

    move-result v27

    invoke-static {v3, v6, v11}, Ldl0;->c(FFF)F

    move-result v28

    const v12, 0x3f2aaaab

    invoke-static {v7, v10, v12}, Ldl0;->c(FFF)F

    move-result v29

    invoke-static {v3, v6, v12}, Ldl0;->c(FFF)F

    move-result v30

    move/from16 v26, v3

    move/from16 v32, v6

    move/from16 v25, v7

    move/from16 v31, v10

    invoke-static/range {v25 .. v32}, Lhu;->a(FFFFFFFF)Ltg;

    move-result-object v3

    invoke-static {v3}, Lv90;->C(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v4, v3}, Lpn;-><init>(Ljava/util/List;)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v3, v5

    goto/16 :goto_f

    :cond_13
    const/4 v2, 0x1

    cmpg-float v3, p3, v2

    if-nez v3, :cond_14

    goto :goto_11

    :cond_14
    cmpg-float v2, p4, v2

    if-nez v2, :cond_16

    :goto_11
    move/from16 v2, p1

    move v13, v2

    move/from16 v10, v17

    :goto_12
    array-length v3, v0

    if-ge v10, v3, :cond_15

    add-int/lit8 v3, v10, 0x1

    aget v4, v0, v10

    add-float/2addr v13, v4

    add-int/lit8 v10, v10, 0x2

    aget v3, v0, v3

    add-float/2addr v2, v3

    goto :goto_12

    :cond_15
    array-length v3, v0

    int-to-float v3, v3

    div-float/2addr v13, v3

    const/high16 v23, 0x40000000    # 2.0f

    div-float v13, v13, v23

    array-length v0, v0

    int-to-float v0, v0

    div-float/2addr v2, v0

    div-float v2, v2, v23

    invoke-static {v13, v2}, Lwn;->a(FF)J

    move-result-wide v2

    goto :goto_13

    :cond_16
    invoke-static/range {p3 .. p4}, Lwn;->a(FF)J

    move-result-wide v2

    :goto_13
    const/16 v0, 0x20

    shr-long v4, v2, v0

    long-to-int v0, v4

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    new-instance v3, Lca0;

    invoke-direct {v3, v1, v0, v2}, Lca0;-><init>(Ljava/util/AbstractList;FF)V

    return-object v3

    :cond_17
    move-object/from16 v16, v6

    const-string v0, "The vertices array should have even size"

    invoke-static {v0}, Lbv;->k(Ljava/lang/String;)V

    return-object v16

    :cond_18
    move-object/from16 v16, v6

    const-string v0, "Polygons must have at least 3 vertices"

    invoke-static {v0}, Lbv;->k(Ljava/lang/String;)V

    return-object v16
.end method

.method public static d(Llw;)Llw;
    .locals 1

    invoke-virtual {p0}, Llw;->f()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Llw;->f:Z

    iget v0, p0, Llw;->d:I

    if-lez v0, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Llw;->g:Llw;

    return-object p0
.end method

.method public static e(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lq;->h(Ljava/lang/String;)V

    return-void
.end method

.method public static f(I)Lca0;
    .locals 3

    and-int/lit8 p0, p0, 0x1

    if-eqz p0, :cond_0

    const/16 p0, 0x8

    goto :goto_0

    :cond_0
    const/16 p0, 0xa

    :goto_0
    sget v0, Ldl0;->b:F

    int-to-float v1, p0

    div-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr v1, v0

    new-instance v0, Lag;

    const/4 v2, 0x2

    invoke-direct {v0, v2}, Lag;-><init>(I)V

    const/4 v2, 0x0

    invoke-static {p0, v1, v0, v2}, Lv90;->b(IFLag;Ljava/util/List;)Lca0;

    move-result-object p0

    return-object p0
.end method

.method public static final g(Lka0;Ljava/lang/Throwable;)V
    .locals 0

    if-eqz p0, :cond_8

    if-nez p1, :cond_7

    instance-of p1, p0, Ljava/lang/AutoCloseable;

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V

    return-void

    :cond_0
    instance-of p1, p0, Ljava/util/concurrent/ExecutorService;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/util/concurrent/ExecutorService;

    invoke-static {p0}, Lgj0;->m(Ljava/util/concurrent/ExecutorService;)V

    return-void

    :cond_1
    instance-of p1, p0, Landroid/content/res/TypedArray;

    if-eqz p1, :cond_2

    check-cast p0, Landroid/content/res/TypedArray;

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :cond_2
    instance-of p1, p0, Landroid/media/MediaMetadataRetriever;

    if-eqz p1, :cond_3

    check-cast p0, Landroid/media/MediaMetadataRetriever;

    invoke-virtual {p0}, Landroid/media/MediaMetadataRetriever;->release()V

    return-void

    :cond_3
    instance-of p1, p0, Landroid/media/MediaDrm;

    if-eqz p1, :cond_4

    check-cast p0, Landroid/media/MediaDrm;

    invoke-virtual {p0}, Landroid/media/MediaDrm;->release()V

    return-void

    :cond_4
    instance-of p1, p0, Landroid/drm/DrmManagerClient;

    if-eqz p1, :cond_5

    check-cast p0, Landroid/drm/DrmManagerClient;

    invoke-virtual {p0}, Landroid/drm/DrmManagerClient;->release()V

    return-void

    :cond_5
    instance-of p1, p0, Landroid/content/ContentProviderClient;

    if-eqz p1, :cond_6

    check-cast p0, Landroid/content/ContentProviderClient;

    invoke-virtual {p0}, Landroid/content/ContentProviderClient;->release()Z

    return-void

    :cond_6
    invoke-static {}, Lq;->k()V

    return-void

    :cond_7
    :try_start_0
    invoke-static {p0}, Lae0;->l(Lka0;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    invoke-static {p1, p0}, Llq0;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_8
    return-void
.end method

.method public static final h(Lt90;Lir;Lqf;)Ljava/lang/Object;
    .locals 3

    invoke-virtual {p0}, Lt90;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lt90;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lt90;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1, p2}, Lir;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-interface {p2}, Lqf;->d()Ldg;

    move-result-object v0

    sget-object v1, Lw90;->d:Lw90;

    invoke-interface {v0, v1}, Ldg;->k(Lcg;)Lbg;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-interface {p1, p2}, Lir;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v0, Lxd;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1}, Lxd;-><init>(Lqf;Lir;)V

    invoke-interface {p2}, Lqf;->d()Ldg;

    move-result-object p1

    sget-object v2, Lzi0;->d:Lb60;

    invoke-interface {p1, v2}, Ldg;->k(Lcg;)Lbg;

    move-result-object p1

    check-cast p1, Lzi0;

    if-eqz p1, :cond_2

    iget-object p1, p1, Lzi0;->c:Lgg;

    goto :goto_0

    :cond_2
    move-object p1, v1

    :goto_0
    if-eqz p1, :cond_3

    invoke-static {p1, v0, p2}, Lch;->X(Ldg;Lwr;Lqf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_3
    new-instance p1, Ly9;

    invoke-static {p2}, Lv90;->A(Lqf;)Lqf;

    move-result-object p2

    const/4 v2, 0x1

    invoke-direct {p1, v2, p2}, Ly9;-><init>(ILqf;)V

    invoke-virtual {p1}, Ly9;->v()V

    :try_start_0
    iget-object p2, p0, Lt90;->c:Lv4;

    if-eqz p2, :cond_4

    new-instance v1, Lm80;

    invoke-direct {v1, p1, p0, v0}, Lm80;-><init>(Ly9;Lt90;Lxd;)V

    invoke-virtual {p2, v1}, Lv4;->execute(Ljava/lang/Runnable;)V

    goto :goto_2

    :catch_0
    move-exception p0

    goto :goto_1

    :cond_4
    const-string p0, "internalTransactionExecutor"

    invoke-static {p0}, Lhu;->U(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "Unable to acquire a thread to perform the database transaction."

    invoke-direct {p2, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p1, p2}, Ly9;->q(Ljava/lang/Throwable;)Z

    :goto_2
    invoke-virtual {p1}, Ly9;->u()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static i([B)[B
    .locals 3

    new-instance v0, Ljava/util/zip/Deflater;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/zip/Deflater;-><init>(I)V

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :try_start_0
    new-instance v2, Ljava/util/zip/DeflaterOutputStream;

    invoke-direct {v2, v1, v0}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v2, p0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v2}, Ljava/util/zip/DeflaterOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_3
    invoke-virtual {v2}, Ljava/util/zip/DeflaterOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_1
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    throw p0
.end method

.method public static j(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/animation/AnimatorSet;I)Landroid/animation/Animator;
    .locals 26

    move-object/from16 v7, p5

    invoke-interface/range {p3 .. p3}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v8

    const/4 v0, 0x0

    const/4 v10, 0x0

    :goto_0
    invoke-interface/range {p3 .. p3}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x3

    const/4 v11, 0x0

    if-ne v1, v2, :cond_1

    invoke-interface/range {p3 .. p3}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v3

    if-le v3, v8, :cond_0

    goto :goto_1

    :cond_0
    move v8, v11

    goto/16 :goto_24

    :cond_1
    :goto_1
    const/4 v3, 0x1

    if-eq v1, v3, :cond_0

    const/4 v4, 0x2

    if-eq v1, v4, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface/range {p3 .. p3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v5, "objectAnimator"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    new-instance v4, Landroid/animation/ObjectAnimator;

    invoke-direct {v4}, Landroid/animation/ObjectAnimator;-><init>()V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v5, p3

    move-object/from16 v3, p4

    invoke-static/range {v0 .. v5}, Lv90;->D(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;Landroid/animation/ObjectAnimator;Lorg/xmlpull/v1/XmlPullParser;)Landroid/animation/ValueAnimator;

    :goto_2
    move-object v0, v4

    :goto_3
    move/from16 v21, v8

    goto/16 :goto_23

    :cond_3
    const-string v5, "animator"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v5, p3

    move-object/from16 v3, p4

    invoke-static/range {v0 .. v5}, Lv90;->D(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;Landroid/animation/ObjectAnimator;Lorg/xmlpull/v1/XmlPullParser;)Landroid/animation/ValueAnimator;

    move-result-object v4

    move-object v6, v2

    move-object v12, v5

    move-object v5, v1

    goto :goto_2

    :cond_4
    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move-object/from16 v12, p3

    const-string v13, "set"

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const-string v14, "http://schemas.android.com/apk/res/android"

    if-eqz v13, :cond_6

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    sget-object v1, Lhu;->h:[I

    move-object/from16 v3, p4

    invoke-static {v5, v6, v3, v1}, Lv90;->F(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v13

    const-string v1, "ordering"

    invoke-interface {v12, v14, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v13, v11, v11}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    move-object v2, v6

    move v6, v1

    move-object v4, v3

    move-object v3, v12

    move-object v1, v5

    :goto_4
    move-object v5, v0

    move-object/from16 v0, p0

    goto :goto_5

    :cond_5
    move-object v2, v6

    move v6, v11

    move-object v4, v3

    move-object v1, v5

    move-object v3, v12

    goto :goto_4

    :goto_5
    invoke-static/range {v0 .. v6}, Lv90;->j(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/animation/AnimatorSet;I)Landroid/animation/Animator;

    move-object v6, v2

    move-object v12, v3

    move-object v0, v5

    move-object v5, v1

    invoke-virtual {v13}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_3

    :cond_6
    const-string v13, "propertyValuesHolder"

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-static {v12}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v1

    const/4 v15, 0x0

    :goto_6
    invoke-interface {v12}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v9

    if-eq v9, v2, :cond_32

    if-eq v9, v3, :cond_32

    if-eq v9, v4, :cond_7

    invoke-interface {v12}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    goto :goto_6

    :cond_7
    invoke-interface {v12}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_31

    sget-object v9, Lhu;->i:[I

    invoke-static {v5, v6, v1, v9}, Lv90;->F(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v9

    const-string v11, "propertyName"

    invoke-static {v9, v12, v11, v2}, Lv90;->t(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    const-string v3, "valueType"

    invoke-interface {v12, v14, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v2, 0x4

    if-eqz v3, :cond_8

    invoke-virtual {v9, v4, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    :goto_7
    move/from16 v17, v4

    goto :goto_8

    :cond_8
    move v3, v2

    goto :goto_7

    :goto_8
    sget-object v4, Lhu;->j:[I

    move-object/from16 v19, v1

    move v1, v3

    const/16 v18, 0x0

    :goto_9
    invoke-interface {v12}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    move/from16 v21, v8

    const/4 v8, 0x3

    if-eq v2, v8, :cond_1c

    const/4 v8, 0x1

    if-eq v2, v8, :cond_1c

    invoke-interface {v12}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v8, "keyframe"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const-string v2, "value"

    const/4 v8, 0x4

    if-ne v1, v8, :cond_b

    invoke-static {v12}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v1

    invoke-static {v5, v6, v1, v4}, Lv90;->F(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v1

    invoke-static {v12, v2}, Lv90;->z(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_9

    const/4 v8, 0x0

    goto :goto_a

    :cond_9
    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v23

    move-object/from16 v8, v23

    :goto_a
    if-eqz v8, :cond_a

    iget v8, v8, Landroid/util/TypedValue;->type:I

    invoke-static {v8}, Lv90;->B(I)Z

    move-result v8

    if-eqz v8, :cond_a

    const/4 v8, 0x3

    goto :goto_b

    :cond_a
    const/4 v8, 0x0

    :goto_b
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    move v1, v8

    :cond_b
    invoke-static {v12}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v8

    invoke-static {v5, v6, v8, v4}, Lv90;->F(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v8

    move-object/from16 v23, v4

    const-string v4, "fraction"

    invoke-static {v12, v4}, Lv90;->z(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    move/from16 v24, v4

    const/high16 v4, -0x40800000    # -1.0f

    if-nez v24, :cond_c

    goto :goto_c

    :cond_c
    const/4 v5, 0x3

    invoke-virtual {v8, v5, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v4

    :goto_c
    invoke-static {v12, v2}, Lv90;->z(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_d

    const/4 v5, 0x0

    goto :goto_d

    :cond_d
    const/4 v5, 0x0

    invoke-virtual {v8, v5}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v24

    move-object/from16 v5, v24

    :goto_d
    if-eqz v5, :cond_e

    const/16 v20, 0x1

    :goto_e
    const/4 v6, 0x4

    goto :goto_f

    :cond_e
    const/16 v20, 0x0

    goto :goto_e

    :goto_f
    if-ne v1, v6, :cond_10

    if-eqz v20, :cond_f

    iget v5, v5, Landroid/util/TypedValue;->type:I

    invoke-static {v5}, Lv90;->B(I)Z

    move-result v5

    if-eqz v5, :cond_f

    const/4 v5, 0x3

    goto :goto_10

    :cond_f
    const/4 v5, 0x0

    goto :goto_10

    :cond_10
    move v5, v1

    :goto_10
    if-eqz v20, :cond_15

    if-eqz v5, :cond_13

    const/4 v6, 0x1

    if-eq v5, v6, :cond_11

    const/4 v6, 0x3

    if-eq v5, v6, :cond_11

    const/4 v2, 0x0

    goto :goto_13

    :cond_11
    invoke-interface {v12, v14, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_12

    const/4 v5, 0x0

    invoke-virtual {v8, v5, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v16

    move/from16 v2, v16

    goto :goto_11

    :cond_12
    const/4 v5, 0x0

    move v2, v5

    :goto_11
    invoke-static {v4, v2}, Landroid/animation/Keyframe;->ofInt(FI)Landroid/animation/Keyframe;

    move-result-object v2

    goto :goto_13

    :cond_13
    const/4 v5, 0x0

    invoke-interface {v12, v14, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_14

    const/4 v2, 0x0

    invoke-virtual {v8, v5, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    goto :goto_12

    :cond_14
    const/4 v2, 0x0

    :goto_12
    invoke-static {v4, v2}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v2

    goto :goto_13

    :cond_15
    if-nez v5, :cond_16

    invoke-static {v4}, Landroid/animation/Keyframe;->ofFloat(F)Landroid/animation/Keyframe;

    move-result-object v2

    goto :goto_13

    :cond_16
    invoke-static {v4}, Landroid/animation/Keyframe;->ofInt(F)Landroid/animation/Keyframe;

    move-result-object v2

    :goto_13
    const-string v4, "interpolator"

    invoke-interface {v12, v14, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_17

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-virtual {v8, v6, v5}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    goto :goto_14

    :cond_17
    const/4 v4, 0x0

    :goto_14
    move-object/from16 v5, p0

    if-lez v4, :cond_18

    invoke-static {v5, v4}, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/animation/Keyframe;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    :cond_18
    invoke-virtual {v8}, Landroid/content/res/TypedArray;->recycle()V

    move-object/from16 v4, v18

    if-eqz v2, :cond_1a

    if-nez v4, :cond_19

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :cond_19
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v18, v4

    :cond_1a
    invoke-interface {v12}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    goto :goto_15

    :cond_1b
    move-object/from16 v5, p0

    move-object/from16 v23, v4

    move-object/from16 v4, v18

    :goto_15
    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move/from16 v8, v21

    move-object/from16 v4, v23

    goto/16 :goto_9

    :cond_1c
    move-object/from16 v5, p0

    move-object/from16 v4, v18

    if-eqz v4, :cond_2c

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_2c

    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/animation/Keyframe;

    add-int/lit8 v8, v2, -0x1

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/animation/Keyframe;

    invoke-virtual {v8}, Landroid/animation/Keyframe;->getFraction()F

    move-result v18

    move/from16 v20, v2

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v23, v18, v2

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-gez v23, :cond_20

    const/16 v22, 0x0

    cmpg-float v18, v18, v22

    if-gez v18, :cond_1d

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-virtual {v8, v12}, Landroid/animation/Keyframe;->setFraction(F)V

    goto :goto_17

    :cond_1d
    const/high16 v24, 0x3f800000    # 1.0f

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v12

    move-object/from16 v18, v8

    invoke-virtual/range {v18 .. v18}, Landroid/animation/Keyframe;->getType()Ljava/lang/Class;

    move-result-object v8

    if-ne v8, v5, :cond_1e

    invoke-static/range {v24 .. v24}, Landroid/animation/Keyframe;->ofFloat(F)Landroid/animation/Keyframe;

    move-result-object v8

    goto :goto_16

    :cond_1e
    invoke-virtual/range {v18 .. v18}, Landroid/animation/Keyframe;->getType()Ljava/lang/Class;

    move-result-object v8

    if-ne v8, v2, :cond_1f

    invoke-static/range {v24 .. v24}, Landroid/animation/Keyframe;->ofInt(F)Landroid/animation/Keyframe;

    move-result-object v8

    goto :goto_16

    :cond_1f
    invoke-static/range {v24 .. v24}, Landroid/animation/Keyframe;->ofObject(F)Landroid/animation/Keyframe;

    move-result-object v8

    :goto_16
    invoke-virtual {v4, v12, v8}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v8, v20, 0x1

    move/from16 v20, v8

    :cond_20
    :goto_17
    invoke-virtual {v6}, Landroid/animation/Keyframe;->getFraction()F

    move-result v8

    const/4 v12, 0x0

    cmpl-float v18, v8, v12

    if-eqz v18, :cond_24

    cmpg-float v8, v8, v12

    if-gez v8, :cond_21

    invoke-virtual {v6, v12}, Landroid/animation/Keyframe;->setFraction(F)V

    goto :goto_1a

    :cond_21
    invoke-virtual {v6}, Landroid/animation/Keyframe;->getType()Ljava/lang/Class;

    move-result-object v8

    if-ne v8, v5, :cond_22

    invoke-static {v12}, Landroid/animation/Keyframe;->ofFloat(F)Landroid/animation/Keyframe;

    move-result-object v2

    :goto_18
    const/4 v5, 0x0

    goto :goto_19

    :cond_22
    invoke-virtual {v6}, Landroid/animation/Keyframe;->getType()Ljava/lang/Class;

    move-result-object v5

    if-ne v5, v2, :cond_23

    invoke-static {v12}, Landroid/animation/Keyframe;->ofInt(F)Landroid/animation/Keyframe;

    move-result-object v2

    goto :goto_18

    :cond_23
    invoke-static {v12}, Landroid/animation/Keyframe;->ofObject(F)Landroid/animation/Keyframe;

    move-result-object v2

    goto :goto_18

    :goto_19
    invoke-virtual {v4, v5, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v20, v20, 0x1

    :cond_24
    :goto_1a
    move/from16 v2, v20

    new-array v5, v2, [Landroid/animation/Keyframe;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    const/4 v8, 0x0

    :goto_1b
    if-ge v8, v2, :cond_2b

    aget-object v4, v5, v8

    invoke-virtual {v4}, Landroid/animation/Keyframe;->getFraction()F

    move-result v6

    const/4 v12, 0x0

    cmpg-float v6, v6, v12

    if-gez v6, :cond_25

    if-nez v8, :cond_26

    invoke-virtual {v4, v12}, Landroid/animation/Keyframe;->setFraction(F)V

    :cond_25
    move/from16 v18, v2

    move/from16 v22, v12

    goto :goto_1f

    :cond_26
    add-int/lit8 v6, v2, -0x1

    if-ne v8, v6, :cond_27

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-virtual {v4, v12}, Landroid/animation/Keyframe;->setFraction(F)V

    move/from16 v18, v2

    const/16 v22, 0x0

    goto :goto_1f

    :cond_27
    const/high16 v12, 0x3f800000    # 1.0f

    add-int/lit8 v4, v8, 0x1

    move v12, v8

    :goto_1c
    if-ge v4, v6, :cond_29

    aget-object v18, v5, v4

    invoke-virtual/range {v18 .. v18}, Landroid/animation/Keyframe;->getFraction()F

    move-result v18

    const/16 v22, 0x0

    cmpl-float v18, v18, v22

    if-ltz v18, :cond_28

    goto :goto_1d

    :cond_28
    add-int/lit8 v12, v4, 0x1

    move/from16 v25, v12

    move v12, v4

    move/from16 v4, v25

    goto :goto_1c

    :cond_29
    const/16 v22, 0x0

    :goto_1d
    add-int/lit8 v4, v12, 0x1

    aget-object v4, v5, v4

    invoke-virtual {v4}, Landroid/animation/Keyframe;->getFraction()F

    move-result v4

    add-int/lit8 v6, v8, -0x1

    aget-object v6, v5, v6

    invoke-virtual {v6}, Landroid/animation/Keyframe;->getFraction()F

    move-result v6

    sub-float/2addr v4, v6

    sub-int v6, v12, v8

    add-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    div-float/2addr v4, v6

    move v6, v8

    :goto_1e
    if-gt v6, v12, :cond_2a

    move/from16 v18, v2

    aget-object v2, v5, v6

    add-int/lit8 v20, v6, -0x1

    aget-object v20, v5, v20

    invoke-virtual/range {v20 .. v20}, Landroid/animation/Keyframe;->getFraction()F

    move-result v20

    move/from16 v23, v4

    add-float v4, v20, v23

    invoke-virtual {v2, v4}, Landroid/animation/Keyframe;->setFraction(F)V

    add-int/lit8 v6, v6, 0x1

    move/from16 v2, v18

    move/from16 v4, v23

    goto :goto_1e

    :cond_2a
    move/from16 v18, v2

    :goto_1f
    add-int/lit8 v8, v8, 0x1

    move/from16 v2, v18

    goto :goto_1b

    :cond_2b
    invoke-static {v11, v5}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    const/4 v5, 0x3

    if-ne v1, v5, :cond_2d

    sget-object v1, Lq7;->a:Lq7;

    invoke-virtual {v2, v1}, Landroid/animation/PropertyValuesHolder;->setEvaluator(Landroid/animation/TypeEvaluator;)V

    goto :goto_20

    :cond_2c
    const/4 v5, 0x3

    const/4 v2, 0x0

    :cond_2d
    :goto_20
    const/4 v6, 0x1

    const/4 v8, 0x0

    if-nez v2, :cond_2e

    invoke-static {v9, v3, v8, v6, v11}, Lv90;->v(Landroid/content/res/TypedArray;IIILjava/lang/String;)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    :cond_2e
    if-eqz v2, :cond_30

    if-nez v15, :cond_2f

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v15, v1

    :cond_2f
    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_30
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_21

    :cond_31
    move-object/from16 v19, v1

    move v5, v2

    move v6, v3

    move/from16 v17, v4

    move/from16 v21, v8

    move v8, v11

    :goto_21
    invoke-interface/range {p3 .. p3}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-object/from16 v12, p3

    move v2, v5

    move v3, v6

    move v11, v8

    move/from16 v4, v17

    move-object/from16 v1, v19

    move/from16 v8, v21

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    goto/16 :goto_6

    :cond_32
    move v6, v3

    move/from16 v21, v8

    move v8, v11

    if-eqz v15, :cond_33

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v2, v1, [Landroid/animation/PropertyValuesHolder;

    move v11, v8

    :goto_22
    if-ge v11, v1, :cond_34

    invoke-virtual {v15, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/animation/PropertyValuesHolder;

    aput-object v3, v2, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_22

    :cond_33
    const/4 v2, 0x0

    :cond_34
    if-eqz v2, :cond_35

    instance-of v1, v0, Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_35

    move-object v1, v0

    check-cast v1, Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    :cond_35
    move v11, v6

    :goto_23
    if-eqz v7, :cond_37

    if-nez v11, :cond_37

    if-nez v10, :cond_36

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    :cond_36
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_37
    move/from16 v8, v21

    goto/16 :goto_0

    :cond_38
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-interface/range {p3 .. p3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown animator name: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_24
    if-eqz v7, :cond_3b

    if-eqz v10, :cond_3b

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Landroid/animation/Animator;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v11, v8

    :goto_25
    if-ge v8, v2, :cond_39

    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v8, v8, 0x1

    check-cast v3, Landroid/animation/Animator;

    add-int/lit8 v4, v11, 0x1

    aput-object v3, v1, v11

    move v11, v4

    goto :goto_25

    :cond_39
    if-nez p6, :cond_3a

    invoke-virtual {v7, v1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    return-object v0

    :cond_3a
    invoke-virtual {v7, v1}, Landroid/animation/AnimatorSet;->playSequentially([Landroid/animation/Animator;)V

    :cond_3b
    return-object v0
.end method

.method public static k(Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 3

    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/util/ServiceConfigurationError;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Provider "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " could not be instantiated."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Ljava/util/ServiceConfigurationError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static l()Llw;
    .locals 2

    new-instance v0, Llw;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Llw;-><init>(I)V

    return-object v0
.end method

.method public static m(Lxu;Landroid/view/View;Landroid/view/Window$Callback;Landroid/view/KeyEvent;)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto/16 :goto_4

    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_1

    invoke-interface {p0, p3}, Lxu;->superDispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_1
    instance-of v1, p2, Landroid/app/Activity;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_9

    check-cast p2, Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->onUserInteraction()V

    invoke-virtual {p2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/Window;->hasFeature(I)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p2}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    const/16 v4, 0x52

    if-ne v1, v4, :cond_5

    if-eqz p1, :cond_5

    sget-boolean v1, Lv90;->p:Z

    if-nez v1, :cond_2

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v4, "onMenuKeyEvent"

    new-array v5, v3, [Ljava/lang/Class;

    const-class v6, Landroid/view/KeyEvent;

    aput-object v6, v5, v0

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lv90;->q:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    sput-boolean v3, Lv90;->p:Z

    :cond_2
    sget-object v1, Lv90;->q:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_4

    :try_start_1
    new-array v4, v3, [Ljava/lang/Object;

    aput-object p3, v4, v0

    invoke-virtual {v1, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_4
    :goto_0
    if-eqz v0, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {p0, p3}, Landroid/view/Window;->superDispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_1

    :cond_6
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, p3}, Lpm0;->c(Landroid/view/View;Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_1

    :cond_7
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    move-result-object v2

    :cond_8
    invoke-virtual {p3, p2, v2, p2}, Landroid/view/KeyEvent;->dispatch(Landroid/view/KeyEvent$Callback;Landroid/view/KeyEvent$DispatcherState;Ljava/lang/Object;)Z

    move-result v3

    :goto_1
    return v3

    :cond_9
    instance-of v1, p2, Landroid/app/Dialog;

    if-eqz v1, :cond_10

    check-cast p2, Landroid/app/Dialog;

    sget-boolean p0, Lv90;->r:Z

    if-nez p0, :cond_a

    :try_start_2
    const-class p0, Landroid/app/Dialog;

    const-string p1, "mOnKeyListener"

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Lv90;->s:Ljava/lang/reflect/Field;

    invoke-virtual {p0, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    sput-boolean v3, Lv90;->r:Z

    :cond_a
    sget-object p0, Lv90;->s:Ljava/lang/reflect/Field;

    if-eqz p0, :cond_b

    :try_start_3
    invoke-virtual {p0, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/DialogInterface$OnKeyListener;
    :try_end_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_2

    :catch_3
    :cond_b
    move-object p0, v2

    :goto_2
    if-eqz p0, :cond_c

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-interface {p0, p2, p1, p3}, Landroid/content/DialogInterface$OnKeyListener;->onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_c

    goto :goto_3

    :cond_c
    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, p3}, Landroid/view/Window;->superDispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_3

    :cond_d
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, p3}, Lpm0;->c(Landroid/view/View;Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_e

    goto :goto_3

    :cond_e
    if-eqz p0, :cond_f

    invoke-virtual {p0}, Landroid/view/View;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    move-result-object v2

    :cond_f
    invoke-virtual {p3, p2, v2, p2}, Landroid/view/KeyEvent;->dispatch(Landroid/view/KeyEvent$Callback;Landroid/view/KeyEvent$DispatcherState;Ljava/lang/Object;)Z

    move-result v3

    :goto_3
    return v3

    :cond_10
    if-eqz p1, :cond_11

    invoke-static {p1, p3}, Lpm0;->c(Landroid/view/View;Landroid/view/KeyEvent;)Z

    move-result p1

    if-nez p1, :cond_12

    :cond_11
    invoke-interface {p0, p3}, Lxu;->superDispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_13

    :cond_12
    return v3

    :cond_13
    :goto_4
    return v0
.end method

.method public static final n(J)J
    .locals 2

    const/4 v0, 0x1

    shl-long/2addr p0, v0

    const-wide/16 v0, 0x1

    add-long/2addr p0, v0

    sget v0, Ldk;->f:I

    sget v0, Lek;->a:I

    return-wide p0
.end method

.method public static final o(Lfc0;JLwr;)Ljava/lang/Object;
    .locals 6

    :goto_0
    move-object v1, p0

    :goto_1
    iget-wide v2, v1, Lfc0;->d:J

    cmp-long p0, v2, p1

    if-ltz p0, :cond_1

    invoke-virtual {v1}, Lfc0;->c()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_2

    :cond_0
    return-object v1

    :cond_1
    :goto_2
    sget-object p0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Lpd;->a:J

    invoke-virtual {p0, v1, v2, v3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    sget-object v0, Lv90;->b:Lio;

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    check-cast p0, Lpd;

    check-cast p0, Lfc0;

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    iget-wide v2, v1, Lfc0;->d:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {p3, p0, v1}, Lwr;->g(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v5, p0

    check-cast v5, Lfc0;

    :cond_4
    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v2, Lpd;->a:J

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    invoke-virtual {v1}, Lfc0;->c()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-virtual {v1}, Lpd;->d()V

    :cond_5
    move-object v1, v5

    goto :goto_1

    :cond_6
    invoke-virtual {v0, v1, v2, v3}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_4

    goto :goto_1
.end method

.method public static p(Lbg;Lcg;)Lbg;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p0}, Lbg;->getKey()Lcg;

    move-result-object v0

    invoke-static {v0, p1}, Lhu;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static q(Landroid/content/Context;II)I
    .locals 2

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget p0, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p0, :cond_0

    return p1

    :cond_0
    return p2
.end method

.method public static r(Landroid/content/ContentResolver;Landroid/net/Uri;)Lrn;
    .locals 9

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "file"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :mb_content

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :mb_found

    new-instance v0, Ljava/io/IOException;

    const-string v1, "file not found"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :mb_found
    new-instance v0, Lrn;

    invoke-direct {v0, p1}, Lrn;-><init>(Landroid/net/Uri;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lrn;->c:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ".zip"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "application/octet-stream"

    if-eqz v2, :mb_mime

    const-string v3, "application/zip"

    :mb_mime
    iput-object v3, v0, Lrn;->b:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    iput-wide v2, v0, Lrn;->d:J

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    iput-wide v2, v0, Lrn;->e:J

    return-object v0

    :mb_content

    const-string v0, "_display_name"

    const-string v1, "_size"

    const-string v2, "mime_type"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v3, p0

    move-object v4, p1

    :try_start_0
    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Lrn;

    invoke-direct {p1, v4}, Lrn;-><init>(Landroid/net/Uri;)V

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lrn;->b:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lrn;->c:Ljava/lang/String;

    const/4 v0, 0x2

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, p1, Lrn;->d:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p0, v0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1

    :cond_0
    if-eqz p0, :cond_1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p0, v0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "file not found"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static s(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources$Theme;Ljava/lang/String;I)Lzc;
    .locals 3

    const-string v0, "http://schemas.android.com/apk/res/android"

    invoke-interface {p1, v0, p3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    new-instance p1, Landroid/util/TypedValue;

    invoke-direct {p1}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0, p4, p1}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    iget v1, p1, Landroid/util/TypedValue;->type:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_0

    const/16 v2, 0x1f

    if-gt v1, v2, :cond_0

    iget p0, p1, Landroid/util/TypedValue;->data:I

    new-instance p1, Lzc;

    invoke-direct {p1, p3, p3, p0}, Lzc;-><init>(Landroid/graphics/Shader;Landroid/content/res/ColorStateList;I)V

    return-object p1

    :cond_0
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p0, p4, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p0

    :try_start_0
    invoke-static {p1, p0, p2}, Lzc;->a(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Lzc;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "ComplexColorCompat"

    const-string p2, "Failed to inflate ComplexColor."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object p0, p3

    :goto_0
    if-eqz p0, :cond_1

    return-object p0

    :cond_1
    new-instance p0, Lzc;

    invoke-direct {p0, p3, p3, v0}, Lzc;-><init>(Landroid/graphics/Shader;Landroid/content/res/ColorStateList;I)V

    return-object p0
.end method

.method public static t(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    invoke-static {p1, p2}, Lv90;->z(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final u(Lqf;)Ly9;
    .locals 9

    instance-of v0, p0, Lvi;

    if-nez v0, :cond_0

    new-instance v0, Ly9;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Ly9;-><init>(ILqf;)V

    return-object v0

    :cond_0
    move-object v3, p0

    check-cast v3, Lvi;

    sget-object v7, Lch;->d:Lio;

    sget-wide v0, Lvi;->p:J

    :cond_1
    :goto_0
    sget-object v2, Ld8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v2, v3, v0, v1}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    const/4 v8, 0x0

    if-nez v6, :cond_2

    invoke-virtual {v2, v3, v0, v1, v7}, Lsun/misc/Unsafe;->putObjectVolatile(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v6, v8

    goto :goto_1

    :cond_2
    instance-of v2, v6, Ly9;

    if-eqz v2, :cond_8

    :cond_3
    sget-object v2, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v4, Lvi;->p:J

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    check-cast v6, Ly9;

    :goto_1
    if-eqz v6, :cond_6

    sget-wide v0, Ly9;->p:J

    invoke-virtual {v2, v6, v0, v1}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lvc;

    if-eqz v4, :cond_4

    check-cast v3, Lvc;

    iget-object v3, v3, Lvc;->d:Ljava/lang/Object;

    if-eqz v3, :cond_4

    invoke-virtual {v6}, Ly9;->r()V

    goto :goto_2

    :cond_4
    const v3, 0x1fffffff

    sget-wide v4, Ly9;->j:J

    invoke-virtual {v2, v6, v4, v5, v3}, Lsun/misc/Unsafe;->putIntVolatile(Ljava/lang/Object;JI)V

    sget-object v3, Lg2;->a:Lg2;

    invoke-virtual {v2, v6, v0, v1, v3}, Lsun/misc/Unsafe;->putObjectVolatile(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v8, v6

    :goto_2
    if-nez v8, :cond_5

    goto :goto_3

    :cond_5
    return-object v8

    :cond_6
    :goto_3
    new-instance v0, Ly9;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Ly9;-><init>(ILqf;)V

    return-object v0

    :cond_7
    invoke-virtual {v2, v3, v0, v1}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v6, :cond_3

    goto :goto_0

    :cond_8
    if-eq v6, v7, :cond_1

    instance-of v2, v6, Ljava/lang/Throwable;

    if-eqz v2, :cond_9

    goto :goto_0

    :cond_9
    const-string p0, "Inconsistent state "

    invoke-static {v6, p0}, Lq;->t(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v8
.end method

.method public static v(Landroid/content/res/TypedArray;IIILjava/lang/String;)Landroid/animation/PropertyValuesHolder;
    .locals 11

    invoke-virtual {p0, p2}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-eqz v3, :cond_1

    iget v0, v0, Landroid/util/TypedValue;->type:I

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    invoke-virtual {p0, p3}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v4

    if-eqz v4, :cond_2

    move v5, v1

    goto :goto_2

    :cond_2
    move v5, v2

    :goto_2
    if-eqz v5, :cond_3

    iget v4, v4, Landroid/util/TypedValue;->type:I

    goto :goto_3

    :cond_3
    move v4, v2

    :goto_3
    const/4 v6, 0x4

    const/4 v7, 0x3

    if-ne p1, v6, :cond_7

    if-eqz v3, :cond_4

    invoke-static {v0}, Lv90;->B(I)Z

    move-result p1

    if-nez p1, :cond_5

    :cond_4
    if-eqz v5, :cond_6

    invoke-static {v4}, Lv90;->B(I)Z

    move-result p1

    if-eqz p1, :cond_6

    :cond_5
    move p1, v7

    goto :goto_4

    :cond_6
    move p1, v2

    :cond_7
    :goto_4
    if-nez p1, :cond_8

    move v6, v1

    goto :goto_5

    :cond_8
    move v6, v2

    :goto_5
    const/4 v8, 0x2

    const/4 v9, 0x0

    if-ne p1, v8, :cond_e

    invoke-virtual {p0, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lmk0;->u(Ljava/lang/String;)[Lb40;

    move-result-object p2

    invoke-static {p0}, Lmk0;->u(Ljava/lang/String;)[Lb40;

    move-result-object p3

    if-nez p2, :cond_9

    if-eqz p3, :cond_d

    :cond_9
    if-eqz p2, :cond_c

    new-instance v0, Lc4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    if-eqz p3, :cond_b

    invoke-static {p2, p3}, Lmk0;->f([Lb40;[Lb40;)Z

    move-result v3

    if-eqz v3, :cond_a

    new-array p0, v8, [Ljava/lang/Object;

    aput-object p2, p0, v2

    aput-object p3, p0, v1

    invoke-static {p4, v0, p0}, Landroid/animation/PropertyValuesHolder;->ofObject(Ljava/lang/String;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;

    move-result-object p0

    return-object p0

    :cond_a
    new-instance p2, Landroid/view/InflateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, " Can\'t morph from "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " to "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_b
    new-array p0, v1, [Ljava/lang/Object;

    aput-object p2, p0, v2

    invoke-static {p4, v0, p0}, Landroid/animation/PropertyValuesHolder;->ofObject(Ljava/lang/String;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;

    move-result-object p0

    return-object p0

    :cond_c
    if-eqz p3, :cond_d

    new-instance p0, Lc4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array p1, v1, [Ljava/lang/Object;

    aput-object p3, p1, v2

    invoke-static {p4, p0, p1}, Landroid/animation/PropertyValuesHolder;->ofObject(Ljava/lang/String;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;

    move-result-object p0

    return-object p0

    :cond_d
    return-object v9

    :cond_e
    if-ne p1, v7, :cond_f

    sget-object p1, Lq7;->a:Lq7;

    goto :goto_6

    :cond_f
    move-object p1, v9

    :goto_6
    const/4 v7, 0x5

    const/4 v10, 0x0

    if-eqz v6, :cond_15

    if-eqz v3, :cond_13

    if-ne v0, v7, :cond_10

    invoke-virtual {p0, p2, v10}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    goto :goto_7

    :cond_10
    invoke-virtual {p0, p2, v10}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    :goto_7
    if-eqz v5, :cond_12

    if-ne v4, v7, :cond_11

    invoke-virtual {p0, p3, v10}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p0

    goto :goto_8

    :cond_11
    invoke-virtual {p0, p3, v10}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p0

    :goto_8
    new-array p3, v8, [F

    aput p2, p3, v2

    aput p0, p3, v1

    invoke-static {p4, p3}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object p0

    :goto_9
    move-object v9, p0

    goto/16 :goto_e

    :cond_12
    new-array p0, v1, [F

    aput p2, p0, v2

    invoke-static {p4, p0}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object p0

    goto :goto_9

    :cond_13
    if-ne v4, v7, :cond_14

    invoke-virtual {p0, p3, v10}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p0

    goto :goto_a

    :cond_14
    invoke-virtual {p0, p3, v10}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p0

    :goto_a
    new-array p2, v1, [F

    aput p0, p2, v2

    invoke-static {p4, p2}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object p0

    goto :goto_9

    :cond_15
    if-eqz v3, :cond_1b

    if-ne v0, v7, :cond_16

    invoke-virtual {p0, p2, v10}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    float-to-int p2, p2

    goto :goto_b

    :cond_16
    invoke-static {v0}, Lv90;->B(I)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {p0, p2, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    goto :goto_b

    :cond_17
    invoke-virtual {p0, p2, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    :goto_b
    if-eqz v5, :cond_1a

    if-ne v4, v7, :cond_18

    invoke-virtual {p0, p3, v10}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p0

    float-to-int p0, p0

    goto :goto_c

    :cond_18
    invoke-static {v4}, Lv90;->B(I)Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {p0, p3, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p0

    goto :goto_c

    :cond_19
    invoke-virtual {p0, p3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p0

    :goto_c
    filled-new-array {p2, p0}, [I

    move-result-object p0

    invoke-static {p4, p0}, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    goto :goto_e

    :cond_1a
    filled-new-array {p2}, [I

    move-result-object p0

    invoke-static {p4, p0}, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    goto :goto_e

    :cond_1b
    if-eqz v5, :cond_1e

    if-ne v4, v7, :cond_1c

    invoke-virtual {p0, p3, v10}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p0

    float-to-int p0, p0

    goto :goto_d

    :cond_1c
    invoke-static {v4}, Lv90;->B(I)Z

    move-result p2

    if-eqz p2, :cond_1d

    invoke-virtual {p0, p3, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p0

    goto :goto_d

    :cond_1d
    invoke-virtual {p0, p3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p0

    :goto_d
    filled-new-array {p0}, [I

    move-result-object p0

    invoke-static {p4, p0}, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    :cond_1e
    :goto_e
    if-eqz v9, :cond_1f

    if-eqz p1, :cond_1f

    invoke-virtual {v9, p1}, Landroid/animation/PropertyValuesHolder;->setEvaluator(Landroid/animation/TypeEvaluator;)V

    :cond_1f
    return-object v9
.end method

.method public static w(Li4;)Landroid/content/Intent;
    .locals 3

    invoke-virtual {p0}, Landroid/app/Activity;->getParentActivityIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-static {p0, v1}, Lv90;->y(Landroid/content/Context;Landroid/content/ComponentName;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    new-instance v2, Landroid/content/ComponentName;

    invoke-direct {v2, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    :try_start_1
    invoke-static {p0, v2}, Lv90;->y(Landroid/content/Context;Landroid/content/ComponentName;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    invoke-static {v2}, Landroid/content/Intent;->makeMainActivity(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    return-object p0

    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "getParentActivityIntent: bad parentActivityName \'"

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' in manifest"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "NavUtils"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :catch_1
    move-exception p0

    invoke-static {p0}, Lbv;->m(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public static x(Li4;Landroid/content/ComponentName;)Landroid/content/Intent;
    .locals 2

    invoke-static {p0, p1}, Lv90;->y(Landroid/content/Context;Landroid/content/ComponentName;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v1, Landroid/content/ComponentName;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v1}, Lv90;->y(Landroid/content/Context;Landroid/content/ComponentName;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    invoke-static {v1}, Landroid/content/Intent;->makeMainActivity(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static y(Landroid/content/Context;Landroid/content/ComponentName;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_0

    const v1, 0x100c0280

    goto :goto_0

    :cond_0
    const/16 v2, 0x18

    if-lt v1, v2, :cond_1

    const v1, 0xc0280

    goto :goto_0

    :cond_1
    const/16 v1, 0x280

    :goto_0
    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object p1

    iget-object v0, p1, Landroid/content/pm/ActivityInfo;->parentActivityName:Ljava/lang/String;

    if-eqz v0, :cond_2

    return-object v0

    :cond_2
    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;

    const/4 v0, 0x0

    if-nez p1, :cond_3

    return-object v0

    :cond_3
    const-string v1, "android.support.PARENT_ACTIVITY"

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2e

    if-ne v0, v1, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    return-object p1
.end method

.method public static z(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z
    .locals 1

    const-string v0, "http://schemas.android.com/apk/res/android"

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public a()V
    .locals 0

    return-void
.end method

.method public onAnimationCancel()V
    .locals 0

    return-void
.end method
