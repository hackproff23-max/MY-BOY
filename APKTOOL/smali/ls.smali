.class public final Lls;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lg80;


# instance fields
.field public a:Ljavax/microedition/khronos/egl/EGL10;

.field public b:Ljavax/microedition/khronos/egl/EGLDisplay;

.field public c:Ljavax/microedition/khronos/egl/EGLSurface;

.field public d:Ljavax/microedition/khronos/egl/EGLContext;

.field public e:Ljs;

.field public final f:Lis;

.field public g:F

.field public h:F

.field public final i:Z

.field public final j:Ljava/util/ArrayList;

.field public final k:[I


# direct methods
.method public constructor <init>(Landroid/view/SurfaceHolder;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lls;->j:Ljava/util/ArrayList;

    const/4 v0, 0x1

    new-array v1, v0, [I

    iput-object v1, p0, Lls;->k:[I

    invoke-static {}, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;

    move-result-object v1

    check-cast v1, Ljavax/microedition/khronos/egl/EGL10;

    iput-object v1, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_DEFAULT_DISPLAY:Ljava/lang/Object;

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglGetDisplay(Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, Lls;->b:Ljavax/microedition/khronos/egl/EGLDisplay;

    const/4 v2, 0x2

    new-array v3, v2, [I

    iget-object v4, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v4, v1, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglInitialize(Ljavax/microedition/khronos/egl/EGLDisplay;[I)Z

    iget-object v1, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lls;->b:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-static {v1, v3, v2}, Lls;->c(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;I)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v1

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    if-eqz v1, :cond_0

    const/16 v4, 0x3098

    const/16 v5, 0x3038

    filled-new-array {v4, v2, v5}, [I

    move-result-object v2

    iget-object v4, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v5, p0, Lls;->b:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v4, v5, v1, v3, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v2

    iput-object v2, p0, Lls;->d:Ljavax/microedition/khronos/egl/EGLContext;

    :cond_0
    iget-object v2, p0, Lls;->d:Ljavax/microedition/khronos/egl/EGLContext;

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    new-instance v2, Lhs;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lls;->f:Lis;

    goto :goto_0

    :cond_1
    const-string v1, "myboy"

    const-string v2, "OpenGL ES 2.0 is not supported! Fall back to 1.1."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Lk3;

    const/16 v1, 0x1a

    invoke-direct {v2, v1}, Lk3;-><init>(I)V

    iput-object v2, p0, Lls;->f:Lis;

    iget-object v1, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v5, p0, Lls;->b:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-static {v1, v5, v0}, Lls;->c(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;I)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v1

    iget-object v5, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v6, p0, Lls;->b:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v5, v6, v1, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v3

    iput-object v3, p0, Lls;->d:Ljavax/microedition/khronos/egl/EGLContext;

    :goto_0
    iget-object v3, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v5, p0, Lls;->b:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v3, v5, v1, p1, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateWindowSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;[I)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object p1

    iput-object p1, p0, Lls;->c:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v1, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lls;->b:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v4, p0, Lls;->d:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v3, p1, p1, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    const/16 p1, 0x1f01

    invoke-static {p1}, Landroid/opengl/GLES10;->glGetString(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v1, "Android PixelFlinger"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lls;->i:Z

    const/16 p0, 0x302

    const/16 p1, 0x303

    invoke-static {p0, p1}, Landroid/opengl/GLES10;->glBlendFunc(II)V

    invoke-interface {v2}, Lis;->b()V

    return-void
.end method

.method public static c(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;I)Ljavax/microedition/khronos/egl/EGLConfig;
    .locals 20

    const/16 v0, 0xf

    new-array v2, v0, [I

    const/4 v6, 0x0

    const/16 v7, 0x3024

    aput v7, v2, v6

    const/4 v0, 0x1

    const/4 v8, 0x5

    aput v8, v2, v0

    const/4 v1, 0x2

    const/16 v9, 0x3023

    aput v9, v2, v1

    const/4 v3, 0x3

    const/4 v10, 0x6

    aput v10, v2, v3

    const/4 v3, 0x4

    const/16 v11, 0x3022

    aput v11, v2, v3

    aput v8, v2, v8

    const/16 v12, 0x3021

    aput v12, v2, v10

    const/4 v4, 0x7

    aput v6, v2, v4

    const/16 v4, 0x8

    const/16 v13, 0x3025

    aput v13, v2, v4

    const/16 v4, 0x9

    aput v6, v2, v4

    const/16 v4, 0xa

    const/16 v14, 0x3026

    aput v14, v2, v4

    const/16 v4, 0xb

    aput v6, v2, v4

    const/16 v4, 0x3040

    const/16 v5, 0xc

    aput v4, v2, v5

    const/16 v4, 0xd

    aput v3, v2, v4

    const/16 v3, 0xe

    const/16 v4, 0x3038

    aput v4, v2, v3

    move/from16 v3, p2

    if-ge v3, v1, :cond_0

    aput v4, v2, v5

    :cond_0
    new-array v5, v0, [I

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-interface/range {v0 .. v5}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    aget v4, v5, v6

    const/4 v15, 0x0

    if-gtz v4, :cond_1

    return-object v15

    :cond_1
    new-array v3, v4, [Ljavax/microedition/khronos/egl/EGLConfig;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-interface/range {v0 .. v5}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    const/16 v2, 0x3e8

    :goto_0
    if-ge v6, v4, :cond_3

    aget-object v5, v3, v6

    invoke-static {v0, v1, v5, v13}, Lls;->g(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I)I

    move-result v16

    invoke-static {v0, v1, v5, v14}, Lls;->g(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I)I

    move-result v17

    if-ltz v16, :cond_2

    if-ltz v17, :cond_2

    invoke-static {v0, v1, v5, v7}, Lls;->g(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I)I

    move-result v16

    invoke-static {v0, v1, v5, v9}, Lls;->g(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I)I

    move-result v17

    invoke-static {v0, v1, v5, v11}, Lls;->g(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I)I

    move-result v18

    invoke-static {v0, v1, v5, v12}, Lls;->g(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I)I

    move-result v19

    add-int/lit8 v16, v16, -0x5

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->abs(I)I

    move-result v16

    add-int/lit8 v17, v17, -0x6

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->abs(I)I

    move-result v17

    add-int v17, v17, v16

    add-int/lit8 v18, v18, -0x5

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->abs(I)I

    move-result v16

    add-int v16, v16, v17

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->abs(I)I

    move-result v17

    add-int v7, v17, v16

    if-ge v7, v2, :cond_2

    move-object v15, v5

    move v2, v7

    :cond_2
    add-int/lit8 v6, v6, 0x1

    const/16 v7, 0x3024

    goto :goto_0

    :cond_3
    return-object v15
.end method

.method public static g(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I)I
    .locals 1

    const/4 v0, 0x1

    new-array v0, v0, [I

    invoke-interface {p0, p1, p2, p3, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result p0

    const/4 p1, 0x0

    if-eqz p0, :cond_0

    aget p0, v0, p1

    return p0

    :cond_0
    return p1
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object v0, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lls;->b:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object p0, p0, Lls;->c:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, p0}, Ljavax/microedition/khronos/egl/EGL10;->eglSwapBuffers(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    return-void
.end method

.method public final b(Lf80;)V
    .locals 0

    check-cast p1, Lks;

    iget p1, p1, Lks;->a:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lls;->j:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final d(II)V
    .locals 1

    div-int/lit8 v0, p1, 0x2

    int-to-float v0, v0

    iput v0, p0, Lls;->g:F

    div-int/lit8 v0, p2, 0x2

    int-to-float v0, v0

    iput v0, p0, Lls;->h:F

    const/4 p0, 0x0

    invoke-static {p0, p0, p1, p2}, Landroid/opengl/GLES10;->glViewport(IIII)V

    return-void
.end method

.method public final destroy()V
    .locals 4

    iget-object v0, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lls;->b:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    iget-object v0, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lls;->b:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lls;->c:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    iget-object v0, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lls;->b:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lls;->d:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z

    iget-object v0, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lls;->b:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglTerminate(Ljavax/microedition/khronos/egl/EGLDisplay;)Z

    const/4 v0, 0x0

    iput-object v0, p0, Lls;->c:Ljavax/microedition/khronos/egl/EGLSurface;

    iput-object v0, p0, Lls;->d:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object v0, p0, Lls;->b:Ljavax/microedition/khronos/egl/EGLDisplay;

    iput-object v0, p0, Lls;->a:Ljavax/microedition/khronos/egl/EGL10;

    return-void
.end method

.method public final e()Lhs;
    .locals 1

    iget-object p0, p0, Lls;->f:Lis;

    instance-of v0, p0, Lhs;

    if-eqz v0, :cond_0

    check-cast p0, Lhs;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final f(IIZ)Ljs;
    .locals 5

    const/4 v0, 0x1

    move v1, v0

    :goto_0
    if-ge v1, p1, :cond_0

    shl-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_1
    if-ge v2, p2, :cond_1

    shl-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lls;->k:[I

    const/4 v3, 0x0

    invoke-static {v0, p0, v3}, Landroid/opengl/GLES10;->glGenTextures(I[II)V

    aget p0, p0, v3

    const/16 v0, 0xde1

    invoke-static {v0, p0}, Landroid/opengl/GLES10;->glBindTexture(II)V

    if-eqz p3, :cond_2

    const/16 p3, 0x2601

    goto :goto_2

    :cond_2
    const/16 p3, 0x2600

    :goto_2
    const/16 v3, 0x2801

    invoke-static {v0, v3, p3}, Landroid/opengl/GLES11;->glTexParameteri(III)V

    const/16 v3, 0x2800

    invoke-static {v0, v3, p3}, Landroid/opengl/GLES11;->glTexParameteri(III)V

    const/16 v3, 0x2802

    const/16 v4, 0x2901

    invoke-static {v0, v3, v4}, Landroid/opengl/GLES11;->glTexParameteri(III)V

    const/16 v3, 0x2803

    invoke-static {v0, v3, v4}, Landroid/opengl/GLES11;->glTexParameteri(III)V

    new-instance v0, Ljs;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput p0, v0, Ljs;->a:I

    iput p3, v0, Ljs;->b:I

    iput v1, v0, Ljs;->d:I

    iput v2, v0, Ljs;->e:I

    iput p1, v0, Ljs;->f:I

    iput p2, v0, Ljs;->g:I

    return-object v0
.end method

.method public final h(Z)Le80;
    .locals 9

    const/16 v0, 0xf0

    const/16 v1, 0xa0

    invoke-virtual {p0, v0, v1, p1}, Lls;->f(IIZ)Ljs;

    move-result-object p0

    iget p1, p0, Ljs;->d:I

    iget v0, p0, Ljs;->f:I

    if-ne p1, v0, :cond_1

    iget v0, p0, Ljs;->e:I

    iget v1, p0, Ljs;->g:I

    if-eq v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    :goto_0
    move-object v8, p1

    goto :goto_2

    :cond_1
    :goto_1
    iget v0, p0, Ljs;->e:I

    mul-int/2addr p1, v0

    new-array p1, p1, [S

    invoke-static {p1}, Ljava/nio/ShortBuffer;->wrap([S)Ljava/nio/ShortBuffer;

    move-result-object p1

    goto :goto_0

    :goto_2
    iget v3, p0, Ljs;->d:I

    iget v4, p0, Ljs;->e:I

    const/16 v6, 0x1907

    const v7, 0x8363

    const/16 v0, 0xde1

    const/4 v1, 0x0

    const/16 v2, 0x1907

    const/4 v5, 0x0

    invoke-static/range {v0 .. v8}, Landroid/opengl/GLES10;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    return-object p0
.end method

.method public final j(Lf80;Landroid/graphics/RectF;Landroid/graphics/Rect;Le80;)Lf80;
    .locals 11

    check-cast p4, Ljs;

    iget v0, p4, Ljs;->d:I

    int-to-float v0, v0

    iget v1, p4, Ljs;->e:I

    int-to-float v1, v1

    if-nez p3, :cond_0

    iget p3, p4, Ljs;->f:I

    int-to-float p3, p3

    div-float/2addr p3, v0

    iget p4, p4, Ljs;->g:I

    int-to-float p4, p4

    div-float/2addr p4, v1

    const/4 v0, 0x0

    move v2, v0

    goto :goto_0

    :cond_0
    iget p4, p3, Landroid/graphics/Rect;->left:I

    int-to-float p4, p4

    div-float/2addr p4, v0

    iget v2, p3, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    div-float v0, v2, v0

    iget v2, p3, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget p3, p3, Landroid/graphics/Rect;->bottom:I

    int-to-float p3, p3

    div-float/2addr p3, v1

    move v10, p4

    move p4, p3

    move p3, v0

    move v0, v10

    :goto_0
    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget v3, p0, Lls;->g:F

    sub-float/2addr v1, v3

    div-float/2addr v1, v3

    iget v4, p2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v3

    div-float/2addr v4, v3

    iget v3, p0, Lls;->h:F

    iget v5, p2, Landroid/graphics/RectF;->top:F

    sub-float v5, v3, v5

    div-float/2addr v5, v3

    iget v6, p2, Landroid/graphics/RectF;->bottom:F

    sub-float v6, v3, v6

    div-float/2addr v6, v3

    const/16 v3, 0x10

    new-array v3, v3, [F

    const/4 v7, 0x0

    aput v1, v3, v7

    const/4 v8, 0x1

    aput v5, v3, v8

    const/4 v9, 0x2

    aput v0, v3, v9

    const/4 v9, 0x3

    aput v2, v3, v9

    const/4 v9, 0x4

    aput v4, v3, v9

    const/4 v9, 0x5

    aput v5, v3, v9

    const/4 v5, 0x6

    aput p3, v3, v5

    const/4 v5, 0x7

    aput v2, v3, v5

    const/16 v2, 0x8

    aput v1, v3, v2

    const/16 v1, 0x9

    aput v6, v3, v1

    const/16 v1, 0xa

    aput v0, v3, v1

    const/16 v0, 0xb

    aput p4, v3, v0

    const/16 v0, 0xc

    aput v4, v3, v0

    const/16 v0, 0xd

    aput v6, v3, v0

    const/16 v0, 0xe

    aput p3, v3, v0

    const/16 p3, 0xf

    aput p4, v3, p3

    const/16 p3, 0x40

    invoke-static {p3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p4

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p4

    invoke-virtual {p4}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p4

    invoke-virtual {p4, v3}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    check-cast p1, Lks;

    const v0, 0x8892

    if-nez p1, :cond_2

    iget-object p1, p0, Lls;->j:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    sub-int/2addr p0, v8

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lls;->k:[I

    invoke-static {v8, p0, v7}, Landroid/opengl/GLES11;->glGenBuffers(I[II)V

    aget p0, p0, v7

    :goto_1
    invoke-static {v0, p0}, Landroid/opengl/GLES11;->glBindBuffer(II)V

    const/4 p1, 0x0

    const v1, 0x88e4

    invoke-static {v0, p3, p1, v1}, Landroid/opengl/GLES11;->glBufferData(IILjava/nio/Buffer;I)V

    new-instance p1, Lks;

    invoke-direct {p1, p0}, Lks;-><init>(I)V

    :cond_2
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p0

    iput p0, p1, Lks;->b:F

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p0

    iput p0, p1, Lks;->c:F

    iget p0, p1, Lks;->a:I

    invoke-static {v0, p0}, Landroid/opengl/GLES11;->glBindBuffer(II)V

    invoke-static {v0, v7, p3, p4}, Landroid/opengl/GLES11;->glBufferSubData(IIILjava/nio/Buffer;)V

    return-object p1
.end method

.method public final k(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/16 p0, 0x4000

    invoke-static {p0}, Landroid/opengl/GLES10;->glClear(I)V

    :cond_0
    return-void
.end method

.method public final m(Le80;)V
    .locals 1

    check-cast p1, Ljs;

    iput-object p1, p0, Lls;->e:Ljs;

    iget-object v0, p0, Lls;->f:Lis;

    invoke-interface {v0, p1}, Lis;->e(Ljs;)V

    iget-object p1, p0, Lls;->e:Ljs;

    iget p1, p1, Ljs;->a:I

    const/16 v0, 0xde1

    invoke-static {v0, p1}, Landroid/opengl/GLES10;->glBindTexture(II)V

    iget-object p0, p0, Lls;->e:Ljs;

    iget-boolean p0, p0, Ljs;->c:Z

    const/16 p1, 0xbe2

    if-eqz p0, :cond_0

    invoke-static {p1}, Landroid/opengl/GLES10;->glEnable(I)V

    return-void

    :cond_0
    # FIX blend nos controles: antes desligava o blend aqui e os botoes
    # (textura vkeypad com alfa) viravam blocos pretos opacos por cima
    # do jogo. Blend sempre ligado; o quadro do jogo e opaco (alfa 1.0),
    # entao ligar o blend nao muda o jogo nem a moldura.
    invoke-static {p1}, Landroid/opengl/GLES10;->glEnable(I)V

    return-void
.end method

.method public final n(Landroid/graphics/Bitmap;)Le80;
    .locals 9

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lls;->f(IIZ)Ljs;

    move-result-object p0

    iget v3, p0, Ljs;->d:I

    iget v4, p0, Ljs;->e:I

    const/16 v7, 0x1401

    const/4 v8, 0x0

    const/16 v0, 0xde1

    const/4 v1, 0x0

    const/16 v2, 0x1908

    const/4 v5, 0x0

    const/16 v6, 0x1908

    invoke-static/range {v0 .. v8}, Landroid/opengl/GLES10;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    const/16 v0, 0xde1

    const/4 v1, 0x0

    :try_start_0
    invoke-static {v0, v1, v1, v1, p1}, Landroid/opengl/GLUtils;->texSubImage2D(IIIILandroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v3, p1, v5, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-static {v0, v1, v1, v1, v2}, Landroid/opengl/GLUtils;->texSubImage2D(IIIILandroid/graphics/Bitmap;)V

    move-object p1, v2

    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->hasAlpha()Z

    move-result p1

    iput-boolean p1, p0, Ljs;->c:Z

    return-object p0
.end method

.method public final o(Lf80;)V
    .locals 2

    check-cast p1, Lks;

    const v0, 0x8892

    iget v1, p1, Lks;->a:I

    invoke-static {v0, v1}, Landroid/opengl/GLES11;->glBindBuffer(II)V

    iget-object p0, p0, Lls;->f:Lis;

    invoke-interface {p0, p1}, Lis;->c(Lks;)V

    const/4 p0, 0x0

    const/4 p1, 0x4

    const/4 v0, 0x5

    invoke-static {v0, p0, p1}, Landroid/opengl/GLES10;->glDrawArrays(III)V

    return-void
.end method

.method public final p(Ljava/nio/Buffer;)V
    .locals 9

    iget-object p0, p0, Lls;->e:Ljs;

    iget v4, p0, Ljs;->f:I

    iget v5, p0, Ljs;->g:I

    const/16 v6, 0x1907

    const v7, 0x8363

    const/16 v0, 0xde1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v8, p1

    invoke-static/range {v0 .. v8}, Landroid/opengl/GLES10;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V

    return-void
.end method
