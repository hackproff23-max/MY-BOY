.class public final Lo50;
.super Landroidx/recyclerview/widget/f;
.source "MyBoy"


# instance fields
.field public final a:Landroidx/preference/PreferenceGroup;

.field public b:Ljava/util/ArrayList;

.field public c:Ljava/util/ArrayList;

.field public final d:Ljava/util/ArrayList;

.field public final e:Landroid/os/Handler;

.field public final f:Li8;


# direct methods
.method public constructor <init>(Landroidx/preference/PreferenceGroup;)V
    .locals 2

    invoke-direct {p0}, Landroidx/recyclerview/widget/f;-><init>()V

    new-instance v0, Li8;

    const/16 v1, 0xb

    invoke-direct {v0, p0, v1}, Li8;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lo50;->f:Li8;

    iput-object p1, p0, Lo50;->a:Landroidx/preference/PreferenceGroup;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lo50;->e:Landroid/os/Handler;

    iput-object p0, p1, Landroidx/preference/Preference;->g0:Lo50;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lo50;->b:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lo50;->c:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lo50;->d:Ljava/util/ArrayList;

    instance-of v0, p1, Landroidx/preference/PreferenceScreen;

    if-eqz v0, :cond_0

    check-cast p1, Landroidx/preference/PreferenceScreen;

    iget-boolean p1, p1, Landroidx/preference/PreferenceScreen;->t0:Z

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/f;->setHasStableIds(Z)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/f;->setHasStableIds(Z)V

    :goto_0
    invoke-virtual {p0}, Lo50;->d()V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/preference/PreferenceGroup;)Ljava/util/ArrayList;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v1, Landroidx/preference/PreferenceGroup;->o0:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    :goto_0
    const/4 v8, 0x0

    const v9, 0x7fffffff

    if-ge v6, v4, :cond_a

    invoke-virtual {v1, v6}, Landroidx/preference/PreferenceGroup;->F(I)Landroidx/preference/Preference;

    move-result-object v10

    iget-boolean v11, v10, Landroidx/preference/Preference;->W:Z

    if-nez v11, :cond_0

    goto :goto_7

    :cond_0
    iget v11, v1, Landroidx/preference/PreferenceGroup;->s0:I

    if-eq v11, v9, :cond_2

    if-ge v7, v11, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    :goto_1
    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    instance-of v11, v10, Landroidx/preference/PreferenceGroup;

    if-nez v11, :cond_3

    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_3
    check-cast v10, Landroidx/preference/PreferenceGroup;

    instance-of v11, v10, Landroidx/preference/PreferenceScreen;

    if-eqz v11, :cond_4

    goto :goto_7

    :cond_4
    iget v11, v1, Landroidx/preference/PreferenceGroup;->s0:I

    if-eq v11, v9, :cond_6

    iget v11, v10, Landroidx/preference/PreferenceGroup;->s0:I

    if-ne v11, v9, :cond_5

    goto :goto_3

    :cond_5
    const-string v0, "Nesting an expandable group inside of another expandable group is not supported!"

    invoke-static {v0}, Lbv;->s(Ljava/lang/String;)V

    return-object v8

    :cond_6
    :goto_3
    invoke-virtual {v0, v10}, Lo50;->a(Landroidx/preference/PreferenceGroup;)Ljava/util/ArrayList;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v10

    move v11, v5

    :goto_4
    if-ge v11, v10, :cond_9

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v11, v11, 0x1

    check-cast v12, Landroidx/preference/Preference;

    iget v13, v1, Landroidx/preference/PreferenceGroup;->s0:I

    if-eq v13, v9, :cond_8

    if-ge v7, v13, :cond_7

    goto :goto_5

    :cond_7
    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_8
    :goto_5
    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_9
    :goto_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_a
    iget v4, v1, Landroidx/preference/PreferenceGroup;->s0:I

    if-eq v4, v9, :cond_12

    if-le v7, v4, :cond_12

    new-instance v4, Lum;

    iget-object v6, v1, Landroidx/preference/Preference;->c:Landroid/content/Context;

    iget-wide v9, v1, Landroidx/preference/Preference;->f:J

    invoke-direct {v4, v6, v8}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const v6, 0x7f0c0033

    iput v6, v4, Landroidx/preference/Preference;->e0:I

    iget-object v6, v4, Landroidx/preference/Preference;->c:Landroid/content/Context;

    const v7, 0x7f08009e

    invoke-static {v6, v7}, Llq0;->r(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    iget-object v12, v4, Landroidx/preference/Preference;->J:Landroid/graphics/drawable/Drawable;

    if-eq v12, v11, :cond_b

    iput-object v11, v4, Landroidx/preference/Preference;->J:Landroid/graphics/drawable/Drawable;

    iput v5, v4, Landroidx/preference/Preference;->I:I

    invoke-virtual {v4}, Landroidx/preference/Preference;->j()V

    :cond_b
    iput v7, v4, Landroidx/preference/Preference;->I:I

    const v7, 0x7f100099

    invoke-virtual {v4, v7}, Landroidx/preference/Preference;->A(I)V

    iget v7, v4, Landroidx/preference/Preference;->o:I

    const/16 v11, 0x3e7

    if-eq v11, v7, :cond_c

    iput v11, v4, Landroidx/preference/Preference;->o:I

    iget-object v7, v4, Landroidx/preference/Preference;->g0:Lo50;

    if-eqz v7, :cond_c

    iget-object v11, v7, Lo50;->e:Landroid/os/Handler;

    iget-object v7, v7, Lo50;->f:Li8;

    invoke-virtual {v11, v7}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {v11, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_c
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v11

    move v12, v5

    :goto_8
    if-ge v12, v11, :cond_11

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    check-cast v13, Landroidx/preference/Preference;

    iget-object v14, v13, Landroidx/preference/Preference;->p:Ljava/lang/CharSequence;

    instance-of v15, v13, Landroidx/preference/PreferenceGroup;

    if-eqz v15, :cond_d

    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_d

    move/from16 v16, v5

    move-object v5, v13

    check-cast v5, Landroidx/preference/PreferenceGroup;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_d
    move/from16 v16, v5

    :goto_9
    iget-object v5, v13, Landroidx/preference/Preference;->i0:Landroidx/preference/PreferenceGroup;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    if-eqz v15, :cond_e

    check-cast v13, Landroidx/preference/PreferenceGroup;

    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_e
    :goto_a
    move/from16 v5, v16

    goto :goto_8

    :cond_f
    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_e

    if-nez v8, :cond_10

    move-object v8, v14

    goto :goto_a

    :cond_10
    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v8, v5, v16

    const/4 v8, 0x1

    aput-object v14, v5, v8

    const v8, 0x7f1001c5

    invoke-virtual {v6, v8, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    move-object v8, v5

    goto :goto_a

    :cond_11
    invoke-virtual {v4, v8}, Landroidx/preference/Preference;->z(Ljava/lang/CharSequence;)V

    const-wide/32 v5, 0xf4240

    add-long/2addr v9, v5

    iput-wide v9, v4, Lum;->n0:J

    new-instance v3, Lm90;

    const/16 v5, 0x14

    invoke-direct {v3, v5, v0, v1}, Lm90;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v3, v4, Landroidx/preference/Preference;->j:Lf50;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_12
    return-object v2
.end method

.method public final b(Ljava/util/ArrayList;Landroidx/preference/PreferenceGroup;)V
    .locals 5

    monitor-enter p2

    :try_start_0
    iget-object v0, p2, Landroidx/preference/PreferenceGroup;->o0:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p2, Landroidx/preference/PreferenceGroup;->o0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p2, v1}, Landroidx/preference/PreferenceGroup;->F(I)Landroidx/preference/Preference;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Ln50;

    invoke-direct {v3, v2}, Ln50;-><init>(Landroidx/preference/Preference;)V

    iget-object v4, p0, Lo50;->d:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, p0, Lo50;->d:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    instance-of v3, v2, Landroidx/preference/PreferenceGroup;

    if-eqz v3, :cond_1

    move-object v3, v2

    check-cast v3, Landroidx/preference/PreferenceGroup;

    instance-of v4, v3, Landroidx/preference/PreferenceScreen;

    if-nez v4, :cond_1

    invoke-virtual {p0, p1, v3}, Lo50;->b(Ljava/util/ArrayList;Landroidx/preference/PreferenceGroup;)V

    :cond_1
    iput-object p0, v2, Landroidx/preference/Preference;->g0:Lo50;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public final c(I)Landroidx/preference/Preference;
    .locals 1

    if-ltz p1, :cond_1

    iget-object v0, p0, Lo50;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lo50;->c:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/preference/Preference;

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final d()V
    .locals 6

    iget-object v0, p0, Lo50;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/preference/Preference;

    const/4 v5, 0x0

    iput-object v5, v4, Landroidx/preference/Preference;->g0:Lo50;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lo50;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lo50;->b:Ljava/util/ArrayList;

    iget-object v0, p0, Lo50;->a:Landroidx/preference/PreferenceGroup;

    invoke-virtual {p0, v1, v0}, Lo50;->b(Ljava/util/ArrayList;Landroidx/preference/PreferenceGroup;)V

    invoke-virtual {p0, v0}, Lo50;->a(Landroidx/preference/PreferenceGroup;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lo50;->c:Ljava/util/ArrayList;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/f;->notifyDataSetChanged()V

    iget-object p0, p0, Lo50;->b:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_1
    if-ge v2, v0, :cond_1

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    check-cast v1, Landroidx/preference/Preference;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_1

    :cond_1
    return-void
.end method

.method public final getItemCount()I
    .locals 0

    iget-object p0, p0, Lo50;->c:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public final getItemId(I)J
    .locals 1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/f;->hasStableIds()Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 p0, -0x1

    return-wide p0

    :cond_0
    invoke-virtual {p0, p1}, Lo50;->c(I)Landroidx/preference/Preference;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/preference/Preference;->e()J

    move-result-wide p0

    return-wide p0
.end method

.method public final getItemViewType(I)I
    .locals 2

    invoke-virtual {p0, p1}, Lo50;->c(I)Landroidx/preference/Preference;

    move-result-object p1

    new-instance v0, Ln50;

    invoke-direct {v0, p1}, Ln50;-><init>(Landroidx/preference/Preference;)V

    iget-object p0, p0, Lo50;->d:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v1, -0x1

    if-eq p1, v1, :cond_0

    return p1

    :cond_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return p1
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/n;I)V
    .locals 3

    check-cast p1, Lw50;

    invoke-virtual {p0, p2}, Lo50;->c(I)Landroidx/preference/Preference;

    move-result-object p0

    iget-object p2, p1, Lw50;->b:Landroid/content/res/ColorStateList;

    iget-object v0, p1, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p1, Lw50;->a:Landroid/graphics/drawable/Drawable;

    if-eq v0, v1, :cond_0

    iget-object v0, p1, Landroidx/recyclerview/widget/n;->itemView:Landroid/view/View;

    sget-object v2, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    const v0, 0x1020016

    invoke-virtual {p1, v0}, Lw50;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    if-eqz p2, :cond_1

    invoke-virtual {v0}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    :cond_1
    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->n(Lw50;)V

    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/n;
    .locals 4

    iget-object p0, p0, Lo50;->d:Ljava/util/ArrayList;

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ln50;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    sget-object v2, Lr60;->a:[I

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x1080062

    invoke-static {v2, v3}, Llq0;->r(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    :cond_0
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    iget v0, p0, Ln50;->a:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_1

    sget-object v0, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    const v0, 0x1020018

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    iget p0, p0, Ln50;->b:I

    if-eqz p0, :cond_2

    invoke-virtual {p2, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_0

    :cond_2
    const/16 p0, 0x8

    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    :goto_0
    new-instance p0, Lw50;

    invoke-direct {p0, p1}, Lw50;-><init>(Landroid/view/View;)V

    return-object p0
.end method
