.class public final Lkk0;
.super Lsf;
.source "MyBoy"


# instance fields
.field public final e:I

.field public final f:I

.field public g:Z


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lkk0;->e:I

    iput p2, p0, Lkk0;->f:I

    return-void
.end method


# virtual methods
.method public final b(FF)I
    .locals 2

    # MyBoy: Start em cima, Select embaixo (e=4, f=8): divide pelo y
    iget v0, p0, Lkk0;->e:I

    const/4 v1, 0x4

    if-ne v0, v1, :mb_norm

    iget v0, p0, Lkk0;->f:I

    const/16 v1, 0x8

    if-ne v0, v1, :mb_norm

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gez v0, :mb_sel

    const/16 v0, 0x8

    return v0

    :mb_sel
    const/4 v0, 0x4

    return v0

    :mb_norm
    iget-boolean p2, p0, Lkk0;->g:Z

    iget v0, p0, Lkk0;->f:I

    iget p0, p0, Lkk0;->e:I

    if-eqz p2, :cond_2

    const p2, 0x3e4ccccd    # 0.2f

    cmpg-float p2, p1, p2

    if-gez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const p2, -0x41b33333    # -0.2f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_1

    or-int/2addr p0, v0

    :cond_1
    return p0

    :cond_2
    const/4 p2, 0x0

    cmpg-float p1, p1, p2

    if-gez p1, :cond_3

    return p0

    :cond_3
    return v0
.end method
