.class public final Lvs;
.super Lio0;
.source "MyBoy"


# virtual methods
.method public final a(Lhi;)V
    .locals 2

    iget-object p1, p0, Lio0;->h:Lji;

    iget-boolean v0, p1, Lji;->c:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p1, Lji;->j:Z

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    iget-object v0, p1, Lji;->l:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lji;

    iget-object p0, p0, Lio0;->b:Lue;

    check-cast p0, Lus;

    iget v0, v0, Lji;->g:I

    int-to-float v0, v0

    iget p0, p0, Lus;->q0:F

    mul-float/2addr v0, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr v0, p0

    float-to-int p0, v0

    invoke-virtual {p1, p0}, Lji;->d(I)V

    return-void
.end method

.method public final d()V
    .locals 7

    iget-object v0, p0, Lio0;->b:Lue;

    move-object v1, v0

    check-cast v1, Lus;

    iget v2, v1, Lus;->r0:I

    iget v3, v1, Lus;->s0:I

    iget v1, v1, Lus;->u0:I

    const/4 v4, -0x1

    iget-object v5, p0, Lio0;->h:Lji;

    const/4 v6, 0x1

    if-ne v1, v6, :cond_2

    if-eq v2, v4, :cond_0

    iget-object v1, v5, Lji;->l:Ljava/util/ArrayList;

    iget-object v0, v0, Lue;->T:Lve;

    iget-object v0, v0, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->h:Lji;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lio0;->b:Lue;

    iget-object v0, v0, Lue;->T:Lve;

    iget-object v0, v0, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->h:Lji;

    iget-object v0, v0, Lji;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput v2, v5, Lji;->f:I

    goto :goto_0

    :cond_0
    if-eq v3, v4, :cond_1

    iget-object v1, v5, Lji;->l:Ljava/util/ArrayList;

    iget-object v0, v0, Lue;->T:Lve;

    iget-object v0, v0, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->i:Lji;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lio0;->b:Lue;

    iget-object v0, v0, Lue;->T:Lve;

    iget-object v0, v0, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->i:Lji;

    iget-object v0, v0, Lji;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    neg-int v0, v3

    iput v0, v5, Lji;->f:I

    goto :goto_0

    :cond_1
    iput-boolean v6, v5, Lji;->b:Z

    iget-object v1, v5, Lji;->l:Ljava/util/ArrayList;

    iget-object v0, v0, Lue;->T:Lve;

    iget-object v0, v0, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->i:Lji;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lio0;->b:Lue;

    iget-object v0, v0, Lue;->T:Lve;

    iget-object v0, v0, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->i:Lji;

    iget-object v0, v0, Lji;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_0
    iget-object v0, p0, Lio0;->b:Lue;

    iget-object v0, v0, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->h:Lji;

    invoke-virtual {p0, v0}, Lvs;->m(Lji;)V

    iget-object v0, p0, Lio0;->b:Lue;

    iget-object v0, v0, Lue;->d:Lft;

    iget-object v0, v0, Lio0;->i:Lji;

    invoke-virtual {p0, v0}, Lvs;->m(Lji;)V

    return-void

    :cond_2
    if-eq v2, v4, :cond_3

    iget-object v1, v5, Lji;->l:Ljava/util/ArrayList;

    iget-object v0, v0, Lue;->T:Lve;

    iget-object v0, v0, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->h:Lji;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lio0;->b:Lue;

    iget-object v0, v0, Lue;->T:Lve;

    iget-object v0, v0, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->h:Lji;

    iget-object v0, v0, Lji;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput v2, v5, Lji;->f:I

    goto :goto_1

    :cond_3
    if-eq v3, v4, :cond_4

    iget-object v1, v5, Lji;->l:Ljava/util/ArrayList;

    iget-object v0, v0, Lue;->T:Lve;

    iget-object v0, v0, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->i:Lji;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lio0;->b:Lue;

    iget-object v0, v0, Lue;->T:Lve;

    iget-object v0, v0, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->i:Lji;

    iget-object v0, v0, Lji;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    neg-int v0, v3

    iput v0, v5, Lji;->f:I

    goto :goto_1

    :cond_4
    iput-boolean v6, v5, Lji;->b:Z

    iget-object v1, v5, Lji;->l:Ljava/util/ArrayList;

    iget-object v0, v0, Lue;->T:Lve;

    iget-object v0, v0, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->i:Lji;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lio0;->b:Lue;

    iget-object v0, v0, Lue;->T:Lve;

    iget-object v0, v0, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->i:Lji;

    iget-object v0, v0, Lji;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    iget-object v0, p0, Lio0;->b:Lue;

    iget-object v0, v0, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->h:Lji;

    invoke-virtual {p0, v0}, Lvs;->m(Lji;)V

    iget-object v0, p0, Lio0;->b:Lue;

    iget-object v0, v0, Lue;->e:Lxl0;

    iget-object v0, v0, Lio0;->i:Lji;

    invoke-virtual {p0, v0}, Lvs;->m(Lji;)V

    return-void
.end method

.method public final e()V
    .locals 3

    iget-object v0, p0, Lio0;->b:Lue;

    move-object v1, v0

    check-cast v1, Lus;

    iget v1, v1, Lus;->u0:I

    const/4 v2, 0x1

    iget-object p0, p0, Lio0;->h:Lji;

    if-ne v1, v2, :cond_0

    iget p0, p0, Lji;->g:I

    iput p0, v0, Lue;->Y:I

    return-void

    :cond_0
    iget p0, p0, Lji;->g:I

    iput p0, v0, Lue;->Z:I

    return-void
.end method

.method public final f()V
    .locals 0

    iget-object p0, p0, Lio0;->h:Lji;

    invoke-virtual {p0}, Lji;->c()V

    return-void
.end method

.method public final k()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final m(Lji;)V
    .locals 1

    iget-object p0, p0, Lio0;->h:Lji;

    iget-object v0, p0, Lji;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p1, Lji;->l:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
