.class public Lk3;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lcg;
.implements Lb00;
.implements Lfo;
.implements Lgo;
.implements Ldn0;
.implements Lis;


# static fields
.field public static final I:Lk3;

.field public static final synthetic J:I

.field public static K:Lk3;

.field public static L:Lk3;

.field public static final d:Lk3;

.field public static final synthetic f:Lk3;

.field public static final synthetic g:Lk3;

.field public static final i:Lk3;

.field public static final synthetic j:Lk3;

.field public static final o:Lk3;

.field public static final p:Lk3;

.field public static final q:Lk3;


# instance fields
.field public final synthetic c:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lk3;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    sput-object v0, Lk3;->d:Lk3;

    new-instance v0, Lk3;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    sput-object v0, Lk3;->f:Lk3;

    new-instance v0, Lk3;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    sput-object v0, Lk3;->g:Lk3;

    new-instance v0, Lk3;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    sput-object v0, Lk3;->i:Lk3;

    new-instance v0, Lk3;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    sput-object v0, Lk3;->j:Lk3;

    new-instance v0, Lk3;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    sput-object v0, Lk3;->o:Lk3;

    new-instance v0, Lk3;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    sput-object v0, Lk3;->p:Lk3;

    new-instance v0, Lk3;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    sput-object v0, Lk3;->q:Lk3;

    new-instance v0, Lk3;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    sput-object v0, Lk3;->I:Lk3;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lk3;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static g(Landroid/app/Activity;)Landroid/graphics/Rect;
    .locals 11

    const-string v0, "k3"

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_0
    const-class v5, Landroid/content/res/Configuration;

    const-string v6, "windowConfiguration"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v5, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0}, Ln;->y(Landroid/app/Activity;)Z

    move-result v5
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, "null cannot be cast to non-null type android.graphics.Rect"

    if-eqz v5, :cond_1

    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v7, "getBounds"

    invoke-virtual {v5, v7, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    check-cast v2, Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_4

    :catch_0
    move-exception v2

    goto :goto_0

    :catch_1
    move-exception v2

    goto :goto_1

    :catch_2
    move-exception v2

    goto :goto_2

    :catch_3
    move-exception v2

    goto :goto_3

    :cond_0
    new-instance v2, Ljava/lang/NullPointerException;

    invoke-direct {v2, v6}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v7, "getAppBounds"

    invoke-virtual {v5, v7, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    check-cast v2, Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_4

    :cond_2
    new-instance v2, Ljava/lang/NullPointerException;

    invoke-direct {v2, v6}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRectSize(Landroid/graphics/Rect;)V

    goto :goto_4

    :goto_1
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRectSize(Landroid/graphics/Rect;)V

    goto :goto_4

    :goto_2
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRectSize(Landroid/graphics/Rect;)V

    goto :goto_4

    :goto_3
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRectSize(Landroid/graphics/Rect;)V

    :goto_4
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2, v5}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    invoke-static {p0}, Ln;->y(Landroid/app/Activity;)Z

    move-result v6

    const/4 v7, 0x0

    if-nez v6, :cond_6

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const-string v8, "dimen"

    const-string v9, "android"

    const-string v10, "navigation_bar_height"

    invoke-virtual {v6, v10, v8, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_3

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    goto :goto_5

    :cond_3
    move v6, v7

    :goto_5
    iget v8, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v8, v6

    iget v9, v5, Landroid/graphics/Point;->y:I

    if-ne v8, v9, :cond_4

    iput v8, v1, Landroid/graphics/Rect;->bottom:I

    goto :goto_6

    :cond_4
    iget v8, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr v8, v6

    iget v9, v5, Landroid/graphics/Point;->x:I

    if-ne v8, v9, :cond_5

    iput v8, v1, Landroid/graphics/Rect;->right:I

    goto :goto_6

    :cond_5
    iget v8, v1, Landroid/graphics/Rect;->left:I

    if-ne v8, v6, :cond_6

    iput v7, v1, Landroid/graphics/Rect;->left:I

    :cond_6
    :goto_6
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v6

    iget v8, v5, Landroid/graphics/Point;->x:I

    if-lt v6, v8, :cond_7

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v6

    iget v8, v5, Landroid/graphics/Point;->y:I

    if-ge v6, v8, :cond_c

    :cond_7
    invoke-static {p0}, Ln;->y(Landroid/app/Activity;)Z

    move-result p0

    if-nez p0, :cond_c

    :try_start_2
    const-string p0, "android.view.DisplayInfo"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {p0, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v8, "getDisplayInfo"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    new-array v10, v3, [Ljava/lang/Class;

    aput-object v9, v10, v7

    invoke-virtual {v6, v8, v10}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    new-array v8, v3, [Ljava/lang/Object;

    aput-object p0, v8, v7

    invoke-virtual {v6, v2, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v6, "displayCutout"

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lhq0;->b(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-static {p0}, Lhq0;->a(Ljava/lang/Object;)Landroid/view/DisplayCutout;

    move-result-object v4
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_9
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_2} :catch_8
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_7
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_6
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/lang/InstantiationException; {:try_start_2 .. :try_end_2} :catch_4

    goto :goto_d

    :catch_4
    move-exception p0

    goto :goto_7

    :catch_5
    move-exception p0

    goto :goto_8

    :catch_6
    move-exception p0

    goto :goto_9

    :catch_7
    move-exception p0

    goto :goto_a

    :catch_8
    move-exception p0

    goto :goto_b

    :catch_9
    move-exception p0

    goto :goto_c

    :goto_7
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_d

    :goto_8
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_d

    :goto_9
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_d

    :goto_a
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_d

    :goto_b
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_d

    :goto_c
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_8
    :goto_d
    if-eqz v4, :cond_c

    iget p0, v1, Landroid/graphics/Rect;->left:I

    invoke-static {v4}, Li0;->A(Landroid/view/DisplayCutout;)I

    move-result v0

    if-ne p0, v0, :cond_9

    iput v7, v1, Landroid/graphics/Rect;->left:I

    :cond_9
    iget p0, v5, Landroid/graphics/Point;->x:I

    iget v0, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr p0, v0

    invoke-static {v4}, Li0;->c(Landroid/view/DisplayCutout;)I

    move-result v0

    if-ne p0, v0, :cond_a

    iget p0, v1, Landroid/graphics/Rect;->right:I

    invoke-static {v4}, Li0;->c(Landroid/view/DisplayCutout;)I

    move-result v0

    add-int/2addr v0, p0

    iput v0, v1, Landroid/graphics/Rect;->right:I

    :cond_a
    iget p0, v1, Landroid/graphics/Rect;->top:I

    invoke-static {v4}, Li0;->B(Landroid/view/DisplayCutout;)I

    move-result v0

    if-ne p0, v0, :cond_b

    iput v7, v1, Landroid/graphics/Rect;->top:I

    :cond_b
    iget p0, v5, Landroid/graphics/Point;->y:I

    iget v0, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p0, v0

    invoke-static {v4}, Li0;->w(Landroid/view/DisplayCutout;)I

    move-result v0

    if-ne p0, v0, :cond_c

    iget p0, v1, Landroid/graphics/Rect;->bottom:I

    invoke-static {v4}, Li0;->w(Landroid/view/DisplayCutout;)I

    move-result v0

    add-int/2addr v0, p0

    iput v0, v1, Landroid/graphics/Rect;->bottom:I

    :cond_c
    return-object v1
.end method


# virtual methods
.method public a(Ljava/lang/Class;)Lan0;
    .locals 0

    iget p0, p0, Lk3;->c:I

    packed-switch p0, :pswitch_data_0

    new-instance p0, Lmx;

    invoke-direct {p0}, Lmx;-><init>()V

    return-object p0

    :pswitch_0
    new-instance p0, Landroidx/fragment/app/z;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Landroidx/fragment/app/z;-><init>(Z)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x18
        :pswitch_0
    .end packed-switch
.end method

.method public b()V
    .locals 0

    const/16 p0, 0xde1

    invoke-static {p0}, Landroid/opengl/GLES10;->glEnable(I)V

    const p0, 0x8074

    invoke-static {p0}, Landroid/opengl/GLES10;->glEnableClientState(I)V

    const p0, 0x8078

    invoke-static {p0}, Landroid/opengl/GLES10;->glEnableClientState(I)V

    return-void
.end method

.method public c(Lks;)V
    .locals 2

    const/4 p0, 0x0

    const/4 p1, 0x2

    const/16 v0, 0x1406

    const/16 v1, 0x10

    invoke-static {p1, v0, v1, p0}, Landroid/opengl/GLES11;->glVertexPointer(IIII)V

    const/16 p0, 0x8

    invoke-static {p1, v0, v1, p0}, Landroid/opengl/GLES11;->glTexCoordPointer(IIII)V

    return-void
.end method

.method public d(Ljava/lang/Class;Ld10;)Lan0;
    .locals 0

    iget p2, p0, Lk3;->c:I

    packed-switch p2, :pswitch_data_0

    invoke-virtual {p0, p1}, Lk3;->a(Ljava/lang/Class;)Lan0;

    move-result-object p0

    return-object p0

    :pswitch_0
    invoke-virtual {p0, p1}, Lk3;->a(Ljava/lang/Class;)Lan0;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x18
        :pswitch_0
    .end packed-switch
.end method

.method public e(Ljs;)V
    .locals 0

    return-void
.end method

.method public f(Lpb;Ld10;)Lan0;
    .locals 1

    iget v0, p0, Lk3;->c:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    iget-object p1, p1, Lpb;->a:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, p1, p2}, Lk3;->d(Ljava/lang/Class;Ld10;)Lan0;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x18
        :pswitch_0
    .end packed-switch
.end method

.method public h(Landroid/content/pm/PackageManager;Ljava/lang/String;)[Landroid/content/pm/Signature;
    .locals 0

    const/16 p0, 0x40

    invoke-virtual {p1, p2, p0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    return-object p0
.end method

.method public i(Landroidx/preference/Preference;)Ljava/lang/CharSequence;
    .locals 3

    iget p0, p0, Lk3;->c:I

    const v0, 0x7f10017a

    packed-switch p0, :pswitch_data_0

    check-cast p1, Landroidx/preference/ListPreference;

    iget-object p0, p1, Landroidx/preference/ListPreference;->v0:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroidx/preference/ListPreference;->D(Ljava/lang/String;)I

    move-result p0

    const/4 v1, 0x0

    if-ltz p0, :cond_0

    iget-object v2, p1, Landroidx/preference/ListPreference;->t0:[Ljava/lang/CharSequence;

    if-eqz v2, :cond_0

    aget-object p0, v2, p0

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    iget-object p0, p1, Landroidx/preference/Preference;->c:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    iget-object p0, p1, Landroidx/preference/ListPreference;->v0:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroidx/preference/ListPreference;->D(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_2

    iget-object p1, p1, Landroidx/preference/ListPreference;->t0:[Ljava/lang/CharSequence;

    if-eqz p1, :cond_2

    aget-object v1, p1, p0

    :cond_2
    :goto_1
    return-object v1

    :pswitch_0
    check-cast p1, Landroidx/preference/EditTextPreference;

    iget-object p0, p1, Landroidx/preference/EditTextPreference;->t0:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    iget-object p0, p1, Landroidx/preference/Preference;->c:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_3
    iget-object p0, p1, Landroidx/preference/EditTextPreference;->t0:Ljava/lang/String;

    :goto_2
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0xf
        :pswitch_0
    .end packed-switch
.end method

.method public o(Lfz;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onCloseMenu(Lfz;Z)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget v0, p0, Lk3;->c:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    const-string p0, "opencensus-trace-span-key"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0xc
        :pswitch_0
    .end packed-switch
.end method
