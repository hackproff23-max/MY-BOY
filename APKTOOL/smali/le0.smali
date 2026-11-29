.class public final Lle0;
.super Ljk;
.source "MyBoy"


# instance fields
.field public u:Lme0;

.field public v:F

.field public w:Z


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lxn;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljk;-><init>(Ljava/lang/Object;Lxn;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lle0;->u:Lme0;

    const p1, 0x7f7fffff    # Float.MAX_VALUE

    iput p1, p0, Lle0;->v:F

    const/4 p1, 0x0

    iput-boolean p1, p0, Lle0;->w:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    invoke-static {}, Ljk;->c()Lb4;

    move-result-object v0

    invoke-virtual {v0}, Lb4;->a()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Ljk;->f:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljk;->b(Z)V

    :cond_0
    iget v0, p0, Lle0;->v:F

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpl-float v2, v0, v1

    if-eqz v2, :cond_2

    iget-object v2, p0, Lle0;->u:Lme0;

    if-nez v2, :cond_1

    new-instance v2, Lme0;

    invoke-direct {v2, v0}, Lme0;-><init>(F)V

    iput-object v2, p0, Lle0;->u:Lme0;

    goto :goto_0

    :cond_1
    float-to-double v3, v0

    iput-wide v3, v2, Lme0;->i:D

    :goto_0
    iput v1, p0, Lle0;->v:F

    :cond_2
    return-void

    :cond_3
    new-instance p0, Landroid/util/AndroidRuntimeException;

    const-string v0, "Animations may only be canceled from the same thread as the animation handler"

    invoke-direct {p0, v0}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final f()V
    .locals 5

    iget-object v0, p0, Lle0;->u:Lme0;

    if-eqz v0, :cond_8

    iget-wide v1, v0, Lme0;->i:D

    double-to-float v1, v1

    float-to-double v1, v1

    iget v3, p0, Ljk;->g:F

    float-to-double v3, v3

    cmpl-double v3, v1, v3

    if-gtz v3, :cond_7

    iget v3, p0, Ljk;->h:F

    float-to-double v3, v3

    cmpg-double v1, v1, v3

    if-ltz v1, :cond_6

    iget v1, p0, Ljk;->j:F

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    iput-wide v1, v0, Lme0;->d:D

    const-wide v3, 0x404f400000000000L    # 62.5

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lme0;->e:D

    invoke-static {}, Ljk;->c()Lb4;

    move-result-object v0

    invoke-virtual {v0}, Lb4;->a()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Ljk;->f:Z

    if-nez v0, :cond_4

    if-nez v0, :cond_4

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljk;->f:Z

    iget-boolean v0, p0, Ljk;->c:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Ljk;->e:Lxn;

    iget-object v1, p0, Ljk;->d:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lxn;->getValue(Ljava/lang/Object;)F

    move-result v0

    iput v0, p0, Ljk;->b:F

    :cond_0
    iget v0, p0, Ljk;->b:F

    iget v1, p0, Ljk;->g:F

    cmpl-float v1, v0, v1

    if-gtz v1, :cond_3

    iget v1, p0, Ljk;->h:F

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_3

    invoke-static {}, Ljk;->c()Lb4;

    move-result-object v0

    iget-object v1, v0, Lb4;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v0, Lb4;->e:Lm90;

    iget-object v3, v0, Lb4;->d:Lh2;

    iget-object v2, v2, Lm90;->d:Ljava/lang/Object;

    check-cast v2, Landroid/view/Choreographer;

    new-instance v4, La4;

    invoke-direct {v4, v3}, La4;-><init>(Lh2;)V

    invoke-virtual {v2, v4}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_2

    invoke-static {}, Ln0;->a()F

    move-result v2

    iput v2, v0, Lb4;->g:F

    iget-object v2, v0, Lb4;->h:Lm90;

    if-nez v2, :cond_1

    new-instance v2, Lm90;

    const/4 v3, 0x3

    invoke-direct {v2, v0, v3}, Lm90;-><init>(Ljava/lang/Object;I)V

    iput-object v2, v0, Lb4;->h:Lm90;

    :cond_1
    iget-object v0, v2, Lm90;->d:Ljava/lang/Object;

    check-cast v0, Lz3;

    if-nez v0, :cond_2

    new-instance v0, Lz3;

    invoke-direct {v0, v2}, Lz3;-><init>(Lm90;)V

    iput-object v0, v2, Lm90;->d:Ljava/lang/Object;

    invoke-static {v0}, Ln0;->m(Lz3;)Z

    :cond_2
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_3
    const-string p0, "Starting value need to be in between min value and max value"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    :cond_4
    return-void

    :cond_5
    new-instance p0, Landroid/util/AndroidRuntimeException;

    const-string v0, "Animations may only be started on the same thread as the animation handler"

    invoke-direct {p0, v0}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    const-string p0, "Final position of the spring cannot be less than the min value."

    invoke-static {p0}, Lq;->o(Ljava/lang/String;)V

    return-void

    :cond_7
    const-string p0, "Final position of the spring cannot be greater than the max value."

    invoke-static {p0}, Lq;->o(Ljava/lang/String;)V

    return-void

    :cond_8
    const-string p0, "Incomplete SpringAnimation: Either final position or a spring force needs to be set."

    invoke-static {p0}, Lq;->o(Ljava/lang/String;)V

    return-void
.end method

.method public final g(F)V
    .locals 3

    iget-boolean v0, p0, Ljk;->f:Z

    if-eqz v0, :cond_0

    iput p1, p0, Lle0;->v:F

    return-void

    :cond_0
    iget-object v0, p0, Lle0;->u:Lme0;

    if-nez v0, :cond_1

    new-instance v0, Lme0;

    invoke-direct {v0, p1}, Lme0;-><init>(F)V

    iput-object v0, p0, Lle0;->u:Lme0;

    :cond_1
    float-to-double v1, p1

    iput-wide v1, v0, Lme0;->i:D

    invoke-virtual {p0}, Lle0;->f()V

    return-void
.end method

.method public final h()V
    .locals 4

    iget-object v0, p0, Lle0;->u:Lme0;

    iget-wide v0, v0, Lme0;->b:D

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_2

    invoke-static {}, Ljk;->c()Lb4;

    move-result-object v0

    invoke-virtual {v0}, Lb4;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ljk;->f:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lle0;->w:Z

    :cond_0
    return-void

    :cond_1
    new-instance p0, Landroid/util/AndroidRuntimeException;

    const-string v0, "Animations may only be started on the same thread as the animation handler"

    invoke-direct {p0, v0}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    const-string p0, "Spring animations can only come to an end when there is damping"

    invoke-static {p0}, Lq;->o(Ljava/lang/String;)V

    return-void
.end method
