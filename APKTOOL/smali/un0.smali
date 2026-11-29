.class public Lun0;
.super Lmk0;
.source "MyBoy"


# static fields
.field public static q:Z = true

.field public static r:Z = true

.field public static s:Z = true

.field public static t:Z = true


# virtual methods
.method public b0(Landroid/view/View;IIII)V
    .locals 0

    sget-boolean p0, Lun0;->s:Z

    if-eqz p0, :cond_0

    :try_start_0
    invoke-static {p1, p2, p3, p4, p5}, Lsn0;->a(Landroid/view/View;IIII)V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 p0, 0x0

    sput-boolean p0, Lun0;->s:Z

    :cond_0
    return-void
.end method

.method public c0(Landroid/view/View;I)V
    .locals 2

    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-ne p0, v0, :cond_1

    sget-boolean p0, Lmk0;->p:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    :try_start_0
    const-class v0, Landroid/view/View;

    const-string v1, "mViewFlags"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lmk0;->o:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "ViewUtilsApi19"

    const-string v1, "fetchViewFlagsField: "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    sput-boolean p0, Lmk0;->p:Z

    :cond_0
    sget-object p0, Lmk0;->o:Ljava/lang/reflect/Field;

    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0

    sget-object v0, Lmk0;->o:Ljava/lang/reflect/Field;

    and-int/lit8 p0, p0, -0xd

    or-int/2addr p0, p2

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    :cond_1
    sget-boolean p0, Lun0;->t:Z

    if-eqz p0, :cond_2

    :try_start_2
    invoke-static {p1, p2}, Ltn0;->a(Landroid/view/View;I)V
    :try_end_2
    .catch Ljava/lang/NoSuchMethodError; {:try_start_2 .. :try_end_2} :catch_1

    return-void

    :catch_1
    const/4 p0, 0x0

    sput-boolean p0, Lun0;->t:Z

    :catch_2
    :cond_2
    :goto_1
    return-void
.end method

.method public d0(Landroid/view/View;Landroid/graphics/Matrix;)V
    .locals 0

    sget-boolean p0, Lun0;->q:Z

    if-eqz p0, :cond_0

    :try_start_0
    invoke-static {p1, p2}, Lrn0;->b(Landroid/view/View;Landroid/graphics/Matrix;)V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 p0, 0x0

    sput-boolean p0, Lun0;->q:Z

    :cond_0
    return-void
.end method

.method public e0(Landroid/view/ViewGroup;Landroid/graphics/Matrix;)V
    .locals 0

    sget-boolean p0, Lun0;->r:Z

    if-eqz p0, :cond_0

    :try_start_0
    invoke-static {p1, p2}, Lrn0;->c(Landroid/view/View;Landroid/graphics/Matrix;)V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 p0, 0x0

    sput-boolean p0, Lun0;->r:Z

    :cond_0
    return-void
.end method
