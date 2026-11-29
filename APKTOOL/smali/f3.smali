.class public Lf3;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field private final P:Lb3;

.field private final mTheme:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lg3;->c(Landroid/content/Context;I)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lf3;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lb3;

    new-instance v1, Landroid/view/ContextThemeWrapper;

    invoke-static {p1, p2}, Lg3;->c(Landroid/content/Context;I)I

    move-result v2

    invoke-direct {v1, p1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {v0, v1}, Lb3;-><init>(Landroid/view/ContextThemeWrapper;)V

    iput-object v0, p0, Lf3;->P:Lb3;

    iput p2, p0, Lf3;->mTheme:I

    return-void
.end method


# virtual methods
.method public create()Lg3;
    .locals 14

    new-instance v0, Lg3;

    iget-object v1, p0, Lf3;->P:Lb3;

    iget-object v1, v1, Lb3;->a:Landroid/view/ContextThemeWrapper;

    iget v2, p0, Lf3;->mTheme:I

    invoke-direct {v0, v1, v2}, Lg3;-><init>(Landroid/view/ContextThemeWrapper;I)V

    iget-object v4, p0, Lf3;->P:Lb3;

    iget-object v1, v4, Lb3;->f:Landroid/view/View;

    iget-object v5, v4, Lb3;->a:Landroid/view/ContextThemeWrapper;

    iget-object v2, v0, Lg3;->c:Le3;

    const/4 v11, 0x0

    if-eqz v1, :cond_0

    iput-object v1, v2, Le3;->G:Landroid/view/View;

    goto :goto_0

    :cond_0
    iget-object v1, v4, Lb3;->e:Ljava/lang/CharSequence;

    if-eqz v1, :cond_1

    iput-object v1, v2, Le3;->e:Ljava/lang/CharSequence;

    iget-object v3, v2, Le3;->E:Landroid/widget/TextView;

    if-eqz v3, :cond_1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    iget-object v1, v4, Lb3;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_2

    iput-object v1, v2, Le3;->C:Landroid/graphics/drawable/Drawable;

    iput v11, v2, Le3;->B:I

    iget-object v3, v2, Le3;->D:Landroid/widget/ImageView;

    if-eqz v3, :cond_2

    invoke-virtual {v3, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v3, v2, Le3;->D:Landroid/widget/ImageView;

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    iget v1, v4, Lb3;->c:I

    if-eqz v1, :cond_3

    invoke-virtual {v2, v1}, Le3;->d(I)V

    :cond_3
    :goto_0
    iget-object v1, v4, Lb3;->g:Ljava/lang/CharSequence;

    if-eqz v1, :cond_4

    iput-object v1, v2, Le3;->f:Ljava/lang/CharSequence;

    iget-object v3, v2, Le3;->F:Landroid/widget/TextView;

    if-eqz v3, :cond_4

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    iget-object v1, v4, Lb3;->h:Ljava/lang/CharSequence;

    if-nez v1, :cond_5

    iget-object v3, v4, Lb3;->i:Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_6

    :cond_5
    iget-object v3, v4, Lb3;->j:Landroid/content/DialogInterface$OnClickListener;

    iget-object v6, v4, Lb3;->i:Landroid/graphics/drawable/Drawable;

    const/4 v7, -0x1

    invoke-virtual {v2, v7, v1, v3, v6}, Le3;->c(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/graphics/drawable/Drawable;)V

    :cond_6
    iget-object v1, v4, Lb3;->k:Ljava/lang/CharSequence;

    if-nez v1, :cond_7

    iget-object v3, v4, Lb3;->l:Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_8

    :cond_7
    iget-object v3, v4, Lb3;->m:Landroid/content/DialogInterface$OnClickListener;

    iget-object v6, v4, Lb3;->l:Landroid/graphics/drawable/Drawable;

    const/4 v7, -0x2

    invoke-virtual {v2, v7, v1, v3, v6}, Le3;->c(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/graphics/drawable/Drawable;)V

    :cond_8
    iget-object v1, v4, Lb3;->n:Ljava/lang/CharSequence;

    if-nez v1, :cond_9

    iget-object v3, v4, Lb3;->o:Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_a

    :cond_9
    iget-object v3, v4, Lb3;->p:Landroid/content/DialogInterface$OnClickListener;

    iget-object v6, v4, Lb3;->o:Landroid/graphics/drawable/Drawable;

    const/4 v7, -0x3

    invoke-virtual {v2, v7, v1, v3, v6}, Le3;->c(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/graphics/drawable/Drawable;)V

    :cond_a
    iget-object v1, v4, Lb3;->u:[Ljava/lang/CharSequence;

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-nez v1, :cond_b

    iget-object v1, v4, Lb3;->J:Landroid/database/Cursor;

    if-nez v1, :cond_b

    iget-object v1, v4, Lb3;->v:Landroid/widget/ListAdapter;

    if-eqz v1, :cond_16

    :cond_b
    iget-object v1, v4, Lb3;->b:Landroid/view/LayoutInflater;

    iget v3, v2, Le3;->K:I

    invoke-virtual {v1, v3, v13}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroidx/appcompat/app/AlertController$RecycleListView;

    iget-boolean v1, v4, Lb3;->F:Z

    if-eqz v1, :cond_d

    iget-object v1, v4, Lb3;->J:Landroid/database/Cursor;

    if-nez v1, :cond_c

    new-instance v3, Lx2;

    iget v6, v2, Le3;->L:I

    move-object v8, v7

    iget-object v7, v4, Lb3;->u:[Ljava/lang/CharSequence;

    invoke-direct/range {v3 .. v8}, Lx2;-><init>(Lb3;Landroid/view/ContextThemeWrapper;I[Ljava/lang/CharSequence;Landroidx/appcompat/app/AlertController$RecycleListView;)V

    move-object v1, v8

    goto :goto_4

    :cond_c
    move-object v8, v7

    new-instance v3, Ly2;

    iget-object v6, v4, Lb3;->J:Landroid/database/Cursor;

    move-object v8, v2

    invoke-direct/range {v3 .. v8}, Ly2;-><init>(Lb3;Landroid/view/ContextThemeWrapper;Landroid/database/Cursor;Landroidx/appcompat/app/AlertController$RecycleListView;Le3;)V

    move-object v1, v7

    goto :goto_4

    :cond_d
    move-object v1, v7

    iget-boolean v3, v4, Lb3;->G:Z

    if-eqz v3, :cond_e

    iget v3, v2, Le3;->M:I

    :goto_1
    move v7, v3

    goto :goto_2

    :cond_e
    iget v3, v2, Le3;->N:I

    goto :goto_1

    :goto_2
    iget-object v3, v4, Lb3;->J:Landroid/database/Cursor;

    const v6, 0x1020014

    if-eqz v3, :cond_f

    move v3, v6

    move-object v6, v5

    new-instance v5, Landroid/widget/SimpleCursorAdapter;

    iget-object v8, v4, Lb3;->J:Landroid/database/Cursor;

    iget-object v9, v4, Lb3;->K:Ljava/lang/String;

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v9

    filled-new-array {v3}, [I

    move-result-object v10

    invoke-direct/range {v5 .. v10}, Landroid/widget/SimpleCursorAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[I)V

    move-object v3, v5

    goto :goto_4

    :cond_f
    move v3, v6

    iget-object v6, v4, Lb3;->v:Landroid/widget/ListAdapter;

    if-eqz v6, :cond_10

    :goto_3
    move-object v3, v6

    goto :goto_4

    :cond_10
    new-instance v6, Ld3;

    iget-object v8, v4, Lb3;->u:[Ljava/lang/CharSequence;

    invoke-direct {v6, v5, v7, v3, v8}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;II[Ljava/lang/Object;)V

    goto :goto_3

    :goto_4
    iput-object v3, v2, Le3;->H:Landroid/widget/ListAdapter;

    iget v3, v4, Lb3;->H:I

    iput v3, v2, Le3;->I:I

    iget-object v3, v4, Lb3;->w:Landroid/content/DialogInterface$OnClickListener;

    if-eqz v3, :cond_11

    new-instance v3, Lz2;

    invoke-direct {v3, v4, v2}, Lz2;-><init>(Lb3;Le3;)V

    invoke-virtual {v1, v3}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    goto :goto_5

    :cond_11
    iget-object v3, v4, Lb3;->I:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    if-eqz v3, :cond_12

    new-instance v3, La3;

    invoke-direct {v3, v4, v1, v2}, La3;-><init>(Lb3;Landroidx/appcompat/app/AlertController$RecycleListView;Le3;)V

    invoke-virtual {v1, v3}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :cond_12
    :goto_5
    iget-object v3, v4, Lb3;->M:Landroid/widget/AdapterView$OnItemSelectedListener;

    if-eqz v3, :cond_13

    invoke-virtual {v1, v3}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    :cond_13
    iget-boolean v3, v4, Lb3;->G:Z

    if-eqz v3, :cond_14

    invoke-virtual {v1, v12}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    goto :goto_6

    :cond_14
    iget-boolean v3, v4, Lb3;->F:Z

    if-eqz v3, :cond_15

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    :cond_15
    :goto_6
    iput-object v1, v2, Le3;->g:Landroidx/appcompat/app/AlertController$RecycleListView;

    :cond_16
    iget-object v1, v4, Lb3;->y:Landroid/view/View;

    if-eqz v1, :cond_18

    iget-boolean v3, v4, Lb3;->D:Z

    if-eqz v3, :cond_17

    iget v3, v4, Lb3;->z:I

    iget v5, v4, Lb3;->A:I

    iget v6, v4, Lb3;->B:I

    iget v4, v4, Lb3;->C:I

    iput-object v1, v2, Le3;->h:Landroid/view/View;

    iput v11, v2, Le3;->i:I

    iput-boolean v12, v2, Le3;->n:Z

    iput v3, v2, Le3;->j:I

    iput v5, v2, Le3;->k:I

    iput v6, v2, Le3;->l:I

    iput v4, v2, Le3;->m:I

    goto :goto_7

    :cond_17
    iput-object v1, v2, Le3;->h:Landroid/view/View;

    iput v11, v2, Le3;->i:I

    iput-boolean v11, v2, Le3;->n:Z

    goto :goto_7

    :cond_18
    iget v1, v4, Lb3;->x:I

    if-eqz v1, :cond_19

    iput-object v13, v2, Le3;->h:Landroid/view/View;

    iput v1, v2, Le3;->i:I

    iput-boolean v11, v2, Le3;->n:Z

    :cond_19
    :goto_7
    iget-object v1, p0, Lf3;->P:Lb3;

    iget-boolean v1, v1, Lb3;->q:Z

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v1, p0, Lf3;->P:Lb3;

    iget-boolean v1, v1, Lb3;->q:Z

    if-eqz v1, :cond_1a

    invoke-virtual {v0, v12}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    :cond_1a
    iget-object v1, p0, Lf3;->P:Lb3;

    iget-object v1, v1, Lb3;->r:Landroid/content/DialogInterface$OnCancelListener;

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    iget-object v1, p0, Lf3;->P:Lb3;

    iget-object v1, v1, Lb3;->s:Landroid/content/DialogInterface$OnDismissListener;

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object p0, p0, Lf3;->P:Lb3;

    iget-object p0, p0, Lb3;->t:Landroid/content/DialogInterface$OnKeyListener;

    if-eqz p0, :cond_1b

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    :cond_1b
    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lf3;->P:Lb3;

    iget-object p0, p0, Lb3;->a:Landroid/view/ContextThemeWrapper;

    return-object p0
.end method

.method public setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->v:Landroid/widget/ListAdapter;

    iput-object p2, v0, Lb3;->w:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setCancelable(Z)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-boolean p1, v0, Lb3;->q:Z

    return-object p0
.end method

.method public setCursor(Landroid/database/Cursor;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->J:Landroid/database/Cursor;

    iput-object p3, v0, Lb3;->K:Ljava/lang/String;

    iput-object p2, v0, Lb3;->w:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setCustomTitle(Landroid/view/View;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->f:Landroid/view/View;

    return-object p0
.end method

.method public setIcon(I)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput p1, v0, Lb3;->c:I

    return-object p0
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->d:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public setIconAttribute(I)Lf3;
    .locals 3

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iget-object v1, p0, Lf3;->P:Lb3;

    iget-object v1, v1, Lb3;->a:Landroid/view/ContextThemeWrapper;

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget-object p1, p0, Lf3;->P:Lb3;

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    iput v0, p1, Lb3;->c:I

    return-object p0
.end method

.method public setInverseBackgroundForced(Z)Lf3;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object p1, p0, Lf3;->P:Lb3;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public setItems(ILandroid/content/DialogInterface$OnClickListener;)Lf3;
    .locals 2

    iget-object v0, p0, Lf3;->P:Lb3;

    iget-object v1, v0, Lb3;->a:Landroid/view/ContextThemeWrapper;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lb3;->u:[Ljava/lang/CharSequence;

    iget-object p1, p0, Lf3;->P:Lb3;

    iput-object p2, p1, Lb3;->w:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->u:[Ljava/lang/CharSequence;

    iput-object p2, v0, Lb3;->w:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setMessage(I)Lf3;
    .locals 2

    iget-object v0, p0, Lf3;->P:Lb3;

    iget-object v1, v0, Lb3;->a:Landroid/view/ContextThemeWrapper;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lb3;->g:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setMessage(Ljava/lang/CharSequence;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->g:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setMultiChoiceItems(I[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Lf3;
    .locals 2

    iget-object v0, p0, Lf3;->P:Lb3;

    iget-object v1, v0, Lb3;->a:Landroid/view/ContextThemeWrapper;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lb3;->u:[Ljava/lang/CharSequence;

    iget-object p1, p0, Lf3;->P:Lb3;

    iput-object p3, p1, Lb3;->I:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    iput-object p2, p1, Lb3;->E:[Z

    const/4 p2, 0x1

    iput-boolean p2, p1, Lb3;->F:Z

    return-object p0
.end method

.method public setMultiChoiceItems(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnMultiChoiceClickListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->J:Landroid/database/Cursor;

    iput-object p4, v0, Lb3;->I:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    iput-object p2, v0, Lb3;->L:Ljava/lang/String;

    iput-object p3, v0, Lb3;->K:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, v0, Lb3;->F:Z

    return-object p0
.end method

.method public setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->u:[Ljava/lang/CharSequence;

    iput-object p3, v0, Lb3;->I:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    iput-object p2, v0, Lb3;->E:[Z

    const/4 p1, 0x1

    iput-boolean p1, v0, Lb3;->F:Z

    return-object p0
.end method

.method public setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lf3;
    .locals 2

    iget-object v0, p0, Lf3;->P:Lb3;

    iget-object v1, v0, Lb3;->a:Landroid/view/ContextThemeWrapper;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lb3;->k:Ljava/lang/CharSequence;

    iget-object p1, p0, Lf3;->P:Lb3;

    iput-object p2, p1, Lb3;->m:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->k:Ljava/lang/CharSequence;

    iput-object p2, v0, Lb3;->m:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setNegativeButtonIcon(Landroid/graphics/drawable/Drawable;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->l:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Lf3;
    .locals 2

    iget-object v0, p0, Lf3;->P:Lb3;

    iget-object v1, v0, Lb3;->a:Landroid/view/ContextThemeWrapper;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lb3;->n:Ljava/lang/CharSequence;

    iget-object p1, p0, Lf3;->P:Lb3;

    iput-object p2, p1, Lb3;->p:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->n:Ljava/lang/CharSequence;

    iput-object p2, v0, Lb3;->p:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setNeutralButtonIcon(Landroid/graphics/drawable/Drawable;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->o:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->r:Landroid/content/DialogInterface$OnCancelListener;

    return-object p0
.end method

.method public setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->s:Landroid/content/DialogInterface$OnDismissListener;

    return-object p0
.end method

.method public setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->M:Landroid/widget/AdapterView$OnItemSelectedListener;

    return-object p0
.end method

.method public setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->t:Landroid/content/DialogInterface$OnKeyListener;

    return-object p0
.end method

.method public setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lf3;
    .locals 2

    iget-object v0, p0, Lf3;->P:Lb3;

    iget-object v1, v0, Lb3;->a:Landroid/view/ContextThemeWrapper;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lb3;->h:Ljava/lang/CharSequence;

    iget-object p1, p0, Lf3;->P:Lb3;

    iput-object p2, p1, Lb3;->j:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->h:Ljava/lang/CharSequence;

    iput-object p2, v0, Lb3;->j:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setPositiveButtonIcon(Landroid/graphics/drawable/Drawable;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->i:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public setRecycleOnMeasureEnabled(Z)Lf3;
    .locals 0

    iget-object p1, p0, Lf3;->P:Lb3;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public setSingleChoiceItems(IILandroid/content/DialogInterface$OnClickListener;)Lf3;
    .locals 2

    iget-object v0, p0, Lf3;->P:Lb3;

    iget-object v1, v0, Lb3;->a:Landroid/view/ContextThemeWrapper;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lb3;->u:[Ljava/lang/CharSequence;

    iget-object p1, p0, Lf3;->P:Lb3;

    iput-object p3, p1, Lb3;->w:Landroid/content/DialogInterface$OnClickListener;

    iput p2, p1, Lb3;->H:I

    const/4 p2, 0x1

    iput-boolean p2, p1, Lb3;->G:Z

    return-object p0
.end method

.method public setSingleChoiceItems(Landroid/database/Cursor;ILjava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->J:Landroid/database/Cursor;

    iput-object p4, v0, Lb3;->w:Landroid/content/DialogInterface$OnClickListener;

    iput p2, v0, Lb3;->H:I

    iput-object p3, v0, Lb3;->K:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, v0, Lb3;->G:Z

    return-object p0
.end method

.method public setSingleChoiceItems(Landroid/widget/ListAdapter;ILandroid/content/DialogInterface$OnClickListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->v:Landroid/widget/ListAdapter;

    iput-object p3, v0, Lb3;->w:Landroid/content/DialogInterface$OnClickListener;

    iput p2, v0, Lb3;->H:I

    const/4 p1, 0x1

    iput-boolean p1, v0, Lb3;->G:Z

    return-object p0
.end method

.method public setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->u:[Ljava/lang/CharSequence;

    iput-object p3, v0, Lb3;->w:Landroid/content/DialogInterface$OnClickListener;

    iput p2, v0, Lb3;->H:I

    const/4 p1, 0x1

    iput-boolean p1, v0, Lb3;->G:Z

    return-object p0
.end method

.method public setTitle(I)Lf3;
    .locals 2

    iget-object v0, p0, Lf3;->P:Lb3;

    iget-object v1, v0, Lb3;->a:Landroid/view/ContextThemeWrapper;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lb3;->e:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setTitle(Ljava/lang/CharSequence;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->e:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setView(I)Lf3;
    .locals 2

    iget-object v0, p0, Lf3;->P:Lb3;

    const/4 v1, 0x0

    iput-object v1, v0, Lb3;->y:Landroid/view/View;

    iput p1, v0, Lb3;->x:I

    const/4 p1, 0x0

    iput-boolean p1, v0, Lb3;->D:Z

    return-object p0
.end method

.method public setView(Landroid/view/View;)Lf3;
    .locals 1

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->y:Landroid/view/View;

    const/4 p1, 0x0

    iput p1, v0, Lb3;->x:I

    iput-boolean p1, v0, Lb3;->D:Z

    return-object p0
.end method

.method public setView(Landroid/view/View;IIII)Lf3;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lf3;->P:Lb3;

    iput-object p1, v0, Lb3;->y:Landroid/view/View;

    const/4 p1, 0x0

    iput p1, v0, Lb3;->x:I

    const/4 p1, 0x1

    iput-boolean p1, v0, Lb3;->D:Z

    iput p2, v0, Lb3;->z:I

    iput p3, v0, Lb3;->A:I

    iput p4, v0, Lb3;->B:I

    iput p5, v0, Lb3;->C:I

    return-object p0
.end method

.method public show()Lg3;
    .locals 0

    invoke-virtual {p0}, Lf3;->create()Lg3;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-object p0
.end method
