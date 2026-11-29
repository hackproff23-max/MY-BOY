.class public final Loe;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public a:I

.field public final b:Lre;

.field public final c:Lqe;

.field public final d:Lpe;

.field public final e:Lse;

.field public f:Ljava/util/HashMap;


# direct methods
.method public constructor <init>()V
    .locals 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lre;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput v1, v0, Lre;->a:I

    iput v1, v0, Lre;->b:I

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Lre;->c:F

    const/high16 v3, 0x7fc00000    # Float.NaN

    iput v3, v0, Lre;->d:F

    iput-object v0, p0, Loe;->b:Lre;

    new-instance v0, Lqe;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v4, -0x1

    iput v4, v0, Lqe;->a:I

    iput v1, v0, Lqe;->b:I

    iput v4, v0, Lqe;->c:I

    iput v3, v0, Lqe;->d:F

    iput v3, v0, Lqe;->e:F

    iput v3, v0, Lqe;->f:F

    iput v4, v0, Lqe;->g:I

    const/4 v5, 0x0

    iput-object v5, v0, Lqe;->h:Ljava/lang/String;

    iput v4, v0, Lqe;->i:I

    iput-object v0, p0, Loe;->c:Lqe;

    new-instance v0, Lpe;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-boolean v1, v0, Lpe;->a:Z

    iput v4, v0, Lpe;->d:I

    iput v4, v0, Lpe;->e:I

    const/high16 v6, -0x40800000    # -1.0f

    iput v6, v0, Lpe;->f:F

    const/4 v7, 0x1

    iput-boolean v7, v0, Lpe;->g:Z

    iput v4, v0, Lpe;->h:I

    iput v4, v0, Lpe;->i:I

    iput v4, v0, Lpe;->j:I

    iput v4, v0, Lpe;->k:I

    iput v4, v0, Lpe;->l:I

    iput v4, v0, Lpe;->m:I

    iput v4, v0, Lpe;->n:I

    iput v4, v0, Lpe;->o:I

    iput v4, v0, Lpe;->p:I

    iput v4, v0, Lpe;->q:I

    iput v4, v0, Lpe;->r:I

    iput v4, v0, Lpe;->s:I

    iput v4, v0, Lpe;->t:I

    iput v4, v0, Lpe;->u:I

    iput v4, v0, Lpe;->v:I

    const/high16 v8, 0x3f000000    # 0.5f

    iput v8, v0, Lpe;->w:F

    iput v8, v0, Lpe;->x:F

    iput-object v5, v0, Lpe;->y:Ljava/lang/String;

    iput v4, v0, Lpe;->z:I

    iput v1, v0, Lpe;->A:I

    const/4 v5, 0x0

    iput v5, v0, Lpe;->B:F

    iput v4, v0, Lpe;->C:I

    iput v4, v0, Lpe;->D:I

    iput v4, v0, Lpe;->E:I

    iput v1, v0, Lpe;->F:I

    iput v1, v0, Lpe;->G:I

    iput v1, v0, Lpe;->H:I

    iput v1, v0, Lpe;->I:I

    iput v1, v0, Lpe;->J:I

    iput v1, v0, Lpe;->K:I

    iput v1, v0, Lpe;->L:I

    const/high16 v8, -0x80000000

    iput v8, v0, Lpe;->M:I

    iput v8, v0, Lpe;->N:I

    iput v8, v0, Lpe;->O:I

    iput v8, v0, Lpe;->P:I

    iput v8, v0, Lpe;->Q:I

    iput v8, v0, Lpe;->R:I

    iput v8, v0, Lpe;->S:I

    iput v6, v0, Lpe;->T:F

    iput v6, v0, Lpe;->U:F

    iput v1, v0, Lpe;->V:I

    iput v1, v0, Lpe;->W:I

    iput v1, v0, Lpe;->X:I

    iput v1, v0, Lpe;->Y:I

    iput v1, v0, Lpe;->Z:I

    iput v1, v0, Lpe;->a0:I

    iput v1, v0, Lpe;->b0:I

    iput v1, v0, Lpe;->c0:I

    iput v2, v0, Lpe;->d0:F

    iput v2, v0, Lpe;->e0:F

    iput v4, v0, Lpe;->f0:I

    iput v1, v0, Lpe;->g0:I

    iput v4, v0, Lpe;->h0:I

    iput-boolean v1, v0, Lpe;->l0:Z

    iput-boolean v1, v0, Lpe;->m0:Z

    iput-boolean v7, v0, Lpe;->n0:Z

    iput v1, v0, Lpe;->o0:I

    iput-object v0, p0, Loe;->d:Lpe;

    new-instance v0, Lse;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput v5, v0, Lse;->a:F

    iput v5, v0, Lse;->b:F

    iput v5, v0, Lse;->c:F

    iput v2, v0, Lse;->d:F

    iput v2, v0, Lse;->e:F

    iput v3, v0, Lse;->f:F

    iput v3, v0, Lse;->g:F

    iput v4, v0, Lse;->h:I

    iput v5, v0, Lse;->i:F

    iput v5, v0, Lse;->j:F

    iput v5, v0, Lse;->k:F

    iput-boolean v1, v0, Lse;->l:Z

    iput v5, v0, Lse;->m:F

    iput-object v0, p0, Loe;->e:Lse;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Loe;->f:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final a(Lhe;)V
    .locals 1

    iget-object p0, p0, Loe;->d:Lpe;

    iget v0, p0, Lpe;->h:I

    iput v0, p1, Lhe;->e:I

    iget v0, p0, Lpe;->i:I

    iput v0, p1, Lhe;->f:I

    iget v0, p0, Lpe;->j:I

    iput v0, p1, Lhe;->g:I

    iget v0, p0, Lpe;->k:I

    iput v0, p1, Lhe;->h:I

    iget v0, p0, Lpe;->l:I

    iput v0, p1, Lhe;->i:I

    iget v0, p0, Lpe;->m:I

    iput v0, p1, Lhe;->j:I

    iget v0, p0, Lpe;->n:I

    iput v0, p1, Lhe;->k:I

    iget v0, p0, Lpe;->o:I

    iput v0, p1, Lhe;->l:I

    iget v0, p0, Lpe;->p:I

    iput v0, p1, Lhe;->m:I

    iget v0, p0, Lpe;->q:I

    iput v0, p1, Lhe;->n:I

    iget v0, p0, Lpe;->r:I

    iput v0, p1, Lhe;->o:I

    iget v0, p0, Lpe;->s:I

    iput v0, p1, Lhe;->s:I

    iget v0, p0, Lpe;->t:I

    iput v0, p1, Lhe;->t:I

    iget v0, p0, Lpe;->u:I

    iput v0, p1, Lhe;->u:I

    iget v0, p0, Lpe;->v:I

    iput v0, p1, Lhe;->v:I

    iget v0, p0, Lpe;->F:I

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v0, p0, Lpe;->G:I

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget v0, p0, Lpe;->H:I

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v0, p0, Lpe;->I:I

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iget v0, p0, Lpe;->R:I

    iput v0, p1, Lhe;->A:I

    iget v0, p0, Lpe;->Q:I

    iput v0, p1, Lhe;->B:I

    iget v0, p0, Lpe;->N:I

    iput v0, p1, Lhe;->x:I

    iget v0, p0, Lpe;->P:I

    iput v0, p1, Lhe;->z:I

    iget v0, p0, Lpe;->w:F

    iput v0, p1, Lhe;->E:F

    iget v0, p0, Lpe;->x:F

    iput v0, p1, Lhe;->F:F

    iget v0, p0, Lpe;->z:I

    iput v0, p1, Lhe;->p:I

    iget v0, p0, Lpe;->A:I

    iput v0, p1, Lhe;->q:I

    iget v0, p0, Lpe;->B:F

    iput v0, p1, Lhe;->r:F

    iget-object v0, p0, Lpe;->y:Ljava/lang/String;

    iput-object v0, p1, Lhe;->G:Ljava/lang/String;

    iget v0, p0, Lpe;->C:I

    iput v0, p1, Lhe;->T:I

    iget v0, p0, Lpe;->D:I

    iput v0, p1, Lhe;->U:I

    iget v0, p0, Lpe;->T:F

    iput v0, p1, Lhe;->I:F

    iget v0, p0, Lpe;->U:F

    iput v0, p1, Lhe;->H:F

    iget v0, p0, Lpe;->W:I

    iput v0, p1, Lhe;->K:I

    iget v0, p0, Lpe;->V:I

    iput v0, p1, Lhe;->J:I

    iget-boolean v0, p0, Lpe;->l0:Z

    iput-boolean v0, p1, Lhe;->W:Z

    iget-boolean v0, p0, Lpe;->m0:Z

    iput-boolean v0, p1, Lhe;->X:Z

    iget v0, p0, Lpe;->X:I

    iput v0, p1, Lhe;->L:I

    iget v0, p0, Lpe;->Y:I

    iput v0, p1, Lhe;->M:I

    iget v0, p0, Lpe;->Z:I

    iput v0, p1, Lhe;->P:I

    iget v0, p0, Lpe;->a0:I

    iput v0, p1, Lhe;->Q:I

    iget v0, p0, Lpe;->b0:I

    iput v0, p1, Lhe;->N:I

    iget v0, p0, Lpe;->c0:I

    iput v0, p1, Lhe;->O:I

    iget v0, p0, Lpe;->d0:F

    iput v0, p1, Lhe;->R:F

    iget v0, p0, Lpe;->e0:F

    iput v0, p1, Lhe;->S:F

    iget v0, p0, Lpe;->E:I

    iput v0, p1, Lhe;->V:I

    iget v0, p0, Lpe;->f:F

    iput v0, p1, Lhe;->c:F

    iget v0, p0, Lpe;->d:I

    iput v0, p1, Lhe;->a:I

    iget v0, p0, Lpe;->e:I

    iput v0, p1, Lhe;->b:I

    iget v0, p0, Lpe;->b:I

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iget v0, p0, Lpe;->c:I

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iget-object v0, p0, Lpe;->k0:Ljava/lang/String;

    if-eqz v0, :cond_0

    iput-object v0, p1, Lhe;->Y:Ljava/lang/String;

    :cond_0
    iget v0, p0, Lpe;->o0:I

    iput v0, p1, Lhe;->Z:I

    iget v0, p0, Lpe;->K:I

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget p0, p0, Lpe;->J:I

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {p1}, Lhe;->a()V

    return-void
.end method

.method public final clone()Ljava/lang/Object;
    .locals 5

    new-instance v0, Loe;

    invoke-direct {v0}, Loe;-><init>()V

    iget-object v1, p0, Loe;->d:Lpe;

    iget-boolean v2, v1, Lpe;->a:Z

    iget-object v3, v0, Loe;->d:Lpe;

    iput-boolean v2, v3, Lpe;->a:Z

    iget v2, v1, Lpe;->b:I

    iput v2, v3, Lpe;->b:I

    iget v2, v1, Lpe;->c:I

    iput v2, v3, Lpe;->c:I

    iget v2, v1, Lpe;->d:I

    iput v2, v3, Lpe;->d:I

    iget v2, v1, Lpe;->e:I

    iput v2, v3, Lpe;->e:I

    iget v2, v1, Lpe;->f:F

    iput v2, v3, Lpe;->f:F

    iget-boolean v2, v1, Lpe;->g:Z

    iput-boolean v2, v3, Lpe;->g:Z

    iget v2, v1, Lpe;->h:I

    iput v2, v3, Lpe;->h:I

    iget v2, v1, Lpe;->i:I

    iput v2, v3, Lpe;->i:I

    iget v2, v1, Lpe;->j:I

    iput v2, v3, Lpe;->j:I

    iget v2, v1, Lpe;->k:I

    iput v2, v3, Lpe;->k:I

    iget v2, v1, Lpe;->l:I

    iput v2, v3, Lpe;->l:I

    iget v2, v1, Lpe;->m:I

    iput v2, v3, Lpe;->m:I

    iget v2, v1, Lpe;->n:I

    iput v2, v3, Lpe;->n:I

    iget v2, v1, Lpe;->o:I

    iput v2, v3, Lpe;->o:I

    iget v2, v1, Lpe;->p:I

    iput v2, v3, Lpe;->p:I

    iget v2, v1, Lpe;->q:I

    iput v2, v3, Lpe;->q:I

    iget v2, v1, Lpe;->r:I

    iput v2, v3, Lpe;->r:I

    iget v2, v1, Lpe;->s:I

    iput v2, v3, Lpe;->s:I

    iget v2, v1, Lpe;->t:I

    iput v2, v3, Lpe;->t:I

    iget v2, v1, Lpe;->u:I

    iput v2, v3, Lpe;->u:I

    iget v2, v1, Lpe;->v:I

    iput v2, v3, Lpe;->v:I

    iget v2, v1, Lpe;->w:F

    iput v2, v3, Lpe;->w:F

    iget v2, v1, Lpe;->x:F

    iput v2, v3, Lpe;->x:F

    iget-object v2, v1, Lpe;->y:Ljava/lang/String;

    iput-object v2, v3, Lpe;->y:Ljava/lang/String;

    iget v2, v1, Lpe;->z:I

    iput v2, v3, Lpe;->z:I

    iget v2, v1, Lpe;->A:I

    iput v2, v3, Lpe;->A:I

    iget v2, v1, Lpe;->B:F

    iput v2, v3, Lpe;->B:F

    iget v2, v1, Lpe;->C:I

    iput v2, v3, Lpe;->C:I

    iget v2, v1, Lpe;->D:I

    iput v2, v3, Lpe;->D:I

    iget v2, v1, Lpe;->E:I

    iput v2, v3, Lpe;->E:I

    iget v2, v1, Lpe;->F:I

    iput v2, v3, Lpe;->F:I

    iget v2, v1, Lpe;->G:I

    iput v2, v3, Lpe;->G:I

    iget v2, v1, Lpe;->H:I

    iput v2, v3, Lpe;->H:I

    iget v2, v1, Lpe;->I:I

    iput v2, v3, Lpe;->I:I

    iget v2, v1, Lpe;->J:I

    iput v2, v3, Lpe;->J:I

    iget v2, v1, Lpe;->K:I

    iput v2, v3, Lpe;->K:I

    iget v2, v1, Lpe;->L:I

    iput v2, v3, Lpe;->L:I

    iget v2, v1, Lpe;->M:I

    iput v2, v3, Lpe;->M:I

    iget v2, v1, Lpe;->N:I

    iput v2, v3, Lpe;->N:I

    iget v2, v1, Lpe;->O:I

    iput v2, v3, Lpe;->O:I

    iget v2, v1, Lpe;->P:I

    iput v2, v3, Lpe;->P:I

    iget v2, v1, Lpe;->Q:I

    iput v2, v3, Lpe;->Q:I

    iget v2, v1, Lpe;->R:I

    iput v2, v3, Lpe;->R:I

    iget v2, v1, Lpe;->S:I

    iput v2, v3, Lpe;->S:I

    iget v2, v1, Lpe;->T:F

    iput v2, v3, Lpe;->T:F

    iget v2, v1, Lpe;->U:F

    iput v2, v3, Lpe;->U:F

    iget v2, v1, Lpe;->V:I

    iput v2, v3, Lpe;->V:I

    iget v2, v1, Lpe;->W:I

    iput v2, v3, Lpe;->W:I

    iget v2, v1, Lpe;->X:I

    iput v2, v3, Lpe;->X:I

    iget v2, v1, Lpe;->Y:I

    iput v2, v3, Lpe;->Y:I

    iget v2, v1, Lpe;->Z:I

    iput v2, v3, Lpe;->Z:I

    iget v2, v1, Lpe;->a0:I

    iput v2, v3, Lpe;->a0:I

    iget v2, v1, Lpe;->b0:I

    iput v2, v3, Lpe;->b0:I

    iget v2, v1, Lpe;->c0:I

    iput v2, v3, Lpe;->c0:I

    iget v2, v1, Lpe;->d0:F

    iput v2, v3, Lpe;->d0:F

    iget v2, v1, Lpe;->e0:F

    iput v2, v3, Lpe;->e0:F

    iget v2, v1, Lpe;->f0:I

    iput v2, v3, Lpe;->f0:I

    iget v2, v1, Lpe;->g0:I

    iput v2, v3, Lpe;->g0:I

    iget v2, v1, Lpe;->h0:I

    iput v2, v3, Lpe;->h0:I

    iget-object v2, v1, Lpe;->k0:Ljava/lang/String;

    iput-object v2, v3, Lpe;->k0:Ljava/lang/String;

    iget-object v2, v1, Lpe;->i0:[I

    if-eqz v2, :cond_0

    iget-object v4, v1, Lpe;->j0:Ljava/lang/String;

    if-nez v4, :cond_0

    array-length v4, v2

    invoke-static {v2, v4}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    iput-object v2, v3, Lpe;->i0:[I

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    iput-object v2, v3, Lpe;->i0:[I

    :goto_0
    iget-object v2, v1, Lpe;->j0:Ljava/lang/String;

    iput-object v2, v3, Lpe;->j0:Ljava/lang/String;

    iget-boolean v2, v1, Lpe;->l0:Z

    iput-boolean v2, v3, Lpe;->l0:Z

    iget-boolean v2, v1, Lpe;->m0:Z

    iput-boolean v2, v3, Lpe;->m0:Z

    iget-boolean v2, v1, Lpe;->n0:Z

    iput-boolean v2, v3, Lpe;->n0:Z

    iget v1, v1, Lpe;->o0:I

    iput v1, v3, Lpe;->o0:I

    iget-object v1, p0, Loe;->c:Lqe;

    iget v2, v1, Lqe;->a:I

    iget-object v3, v0, Loe;->c:Lqe;

    iput v2, v3, Lqe;->a:I

    iget v2, v1, Lqe;->c:I

    iput v2, v3, Lqe;->c:I

    iget v2, v1, Lqe;->e:F

    iput v2, v3, Lqe;->e:F

    iget v1, v1, Lqe;->d:F

    iput v1, v3, Lqe;->d:F

    iget-object v1, p0, Loe;->b:Lre;

    iget v2, v1, Lre;->a:I

    iget-object v3, v0, Loe;->b:Lre;

    iput v2, v3, Lre;->a:I

    iget v2, v1, Lre;->c:F

    iput v2, v3, Lre;->c:F

    iget v2, v1, Lre;->d:F

    iput v2, v3, Lre;->d:F

    iget v1, v1, Lre;->b:I

    iput v1, v3, Lre;->b:I

    iget-object v1, p0, Loe;->e:Lse;

    iget v2, v1, Lse;->a:F

    iget-object v3, v0, Loe;->e:Lse;

    iput v2, v3, Lse;->a:F

    iget v2, v1, Lse;->b:F

    iput v2, v3, Lse;->b:F

    iget v2, v1, Lse;->c:F

    iput v2, v3, Lse;->c:F

    iget v2, v1, Lse;->d:F

    iput v2, v3, Lse;->d:F

    iget v2, v1, Lse;->e:F

    iput v2, v3, Lse;->e:F

    iget v2, v1, Lse;->f:F

    iput v2, v3, Lse;->f:F

    iget v2, v1, Lse;->g:F

    iput v2, v3, Lse;->g:F

    iget v2, v1, Lse;->h:I

    iput v2, v3, Lse;->h:I

    iget v2, v1, Lse;->i:F

    iput v2, v3, Lse;->i:F

    iget v2, v1, Lse;->j:F

    iput v2, v3, Lse;->j:F

    iget v2, v1, Lse;->k:F

    iput v2, v3, Lse;->k:F

    iget-boolean v2, v1, Lse;->l:Z

    iput-boolean v2, v3, Lse;->l:Z

    iget v1, v1, Lse;->m:F

    iput v1, v3, Lse;->m:F

    iget p0, p0, Loe;->a:I

    iput p0, v0, Loe;->a:I

    return-object v0
.end method
