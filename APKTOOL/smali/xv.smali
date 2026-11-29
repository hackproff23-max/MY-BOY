.class public final Lxv;
.super Lpv;
.source "MyBoy"


# instance fields
.field public a:Ll90;

.field public final b:Lgg0;

.field public c:I

.field public d:Z

.field public e:Z

.field public final f:Ljava/util/ArrayList;

.field public g:Lov;

.field public final h:Lxe0;


# direct methods
.method public constructor <init>(Luv;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-instance v1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    new-instance v0, Ll90;

    invoke-direct {v0}, Ll90;-><init>()V

    iput-object v0, p0, Lxv;->a:Ll90;

    new-instance v0, Lgg0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, v0, Lgg0;->c:Ljava/lang/Object;

    iput-object v0, p0, Lxv;->b:Lgg0;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lxv;->f:Ljava/util/ArrayList;

    sget-object p1, Lov;->d:Lov;

    iput-object p1, p0, Lxv;->g:Lov;

    new-instance v0, Lxe0;

    invoke-direct {v0, p1}, Lxe0;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lxv;->h:Lxe0;

    return-void
.end method


# virtual methods
.method public final a(Ltv;)V
    .locals 42

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "addObserver"

    invoke-virtual {v0, v2}, Lxv;->d(Ljava/lang/String;)V

    iget-object v2, v0, Lxv;->g:Lov;

    sget-object v3, Lov;->c:Lov;

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    sget-object v3, Lov;->d:Lov;

    :goto_0
    new-instance v2, Lwv;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v3, v2, Lwv;->a:Lov;

    sget-object v3, Lyv;->a:Ljava/util/HashMap;

    instance-of v3, v1, Lsv;

    instance-of v4, v1, Lwk;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v3, :cond_1

    if-eqz v4, :cond_1

    new-instance v3, Lrh;

    move-object v4, v1

    check-cast v4, Lwk;

    move-object v9, v1

    check-cast v9, Lsv;

    invoke-direct {v3, v7, v4, v9}, Lrh;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    if-eqz v4, :cond_2

    new-instance v3, Lrh;

    move-object v4, v1

    check-cast v4, Lwk;

    invoke-direct {v3, v7, v4, v6}, Lrh;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    if-eqz v3, :cond_3

    move-object v3, v1

    check-cast v3, Lsv;

    goto :goto_1

    :cond_3
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3}, Lyv;->b(Ljava/lang/Class;)I

    move-result v4

    if-ne v4, v5, :cond_6

    sget-object v4, Lyv;->b:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-eq v4, v8, :cond_5

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    new-array v9, v4, [Lns;

    if-gtz v4, :cond_4

    new-instance v3, Lx60;

    invoke-direct {v3, v9, v5}, Lx60;-><init>(Ljava/lang/Object;I)V

    goto :goto_1

    :cond_4
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Constructor;

    invoke-static {v0, v1}, Lyv;->a(Ljava/lang/reflect/Constructor;Ljava/lang/Object;)V

    throw v6

    :cond_5
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Constructor;

    invoke-static {v0, v1}, Lyv;->a(Ljava/lang/reflect/Constructor;Ljava/lang/Object;)V

    throw v6

    :cond_6
    new-instance v3, Lrh;

    invoke-direct {v3, v1}, Lrh;-><init>(Ljava/lang/Object;)V

    :goto_1
    iput-object v3, v2, Lwv;->b:Lsv;

    iget-object v3, v0, Lxv;->a:Ll90;

    iget-object v4, v3, Ll90;->a:Ljava/lang/Object;

    check-cast v4, Lh10;

    invoke-virtual {v4, v1}, Lh10;->c(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lin;

    const/4 v10, 0x3

    if-eqz v9, :cond_7

    iget-object v3, v9, Lin;->d:Lwv;

    move-object/from16 v17, v6

    move/from16 v20, v7

    move/from16 v18, v8

    move/from16 v25, v10

    goto/16 :goto_16

    :cond_7
    new-instance v9, Lin;

    invoke-direct {v9, v1, v2}, Lin;-><init>(Ljava/lang/Object;Lwv;)V

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v11

    const v12, -0x3361d2af    # -8.293031E7f

    mul-int/2addr v11, v12

    shl-int/lit8 v13, v11, 0x10

    xor-int/2addr v11, v13

    ushr-int/lit8 v13, v11, 0x7

    and-int/lit8 v11, v11, 0x7f

    iget v14, v4, Lh10;->d:I

    and-int v15, v13, v14

    move-object/from16 v17, v6

    move/from16 v16, v7

    :goto_2
    iget-object v6, v4, Lh10;->a:[J

    shr-int/lit8 v18, v15, 0x3

    and-int/lit8 v19, v15, 0x7

    move/from16 v20, v7

    shl-int/lit8 v7, v19, 0x3

    aget-wide v21, v6, v18

    ushr-long v21, v21, v7

    add-int/lit8 v18, v18, 0x1

    aget-wide v18, v6, v18

    rsub-int/lit8 v6, v7, 0x40

    shl-long v18, v18, v6

    int-to-long v6, v7

    neg-long v6, v6

    const/16 v23, 0x3f

    shr-long v6, v6, v23

    and-long v6, v18, v6

    or-long v6, v21, v6

    move/from16 v18, v8

    move-object/from16 v19, v9

    int-to-long v8, v11

    const-wide v21, 0x101010101010101L

    mul-long v23, v8, v21

    move/from16 v25, v10

    move/from16 v26, v11

    xor-long v10, v6, v23

    sub-long v21, v10, v21

    not-long v10, v10

    and-long v10, v21, v10

    const-wide v21, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v10, v10, v21

    :goto_3
    const-wide/16 v23, 0x0

    cmp-long v27, v10, v23

    if-eqz v27, :cond_9

    invoke-static {v10, v11}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v23

    shr-int/lit8 v23, v23, 0x3

    add-int v23, v15, v23

    and-int v23, v23, v14

    move/from16 v27, v12

    iget-object v12, v4, Lh10;->b:[Ljava/lang/Object;

    aget-object v12, v12, v23

    invoke-static {v12, v1}, Lhu;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_8

    move/from16 v5, v23

    goto/16 :goto_14

    :cond_8
    const-wide/16 v23, 0x1

    sub-long v23, v10, v23

    and-long v10, v10, v23

    move/from16 v12, v27

    goto :goto_3

    :cond_9
    move/from16 v27, v12

    not-long v10, v6

    const/4 v12, 0x6

    shl-long/2addr v10, v12

    and-long/2addr v6, v10

    and-long v6, v6, v21

    cmp-long v6, v6, v23

    const/16 v7, 0x8

    if-eqz v6, :cond_27

    invoke-virtual {v4, v13}, Lh10;->b(I)I

    move-result v6

    iget v10, v4, Lh10;->f:I

    const-wide/16 v23, 0xff

    if-nez v10, :cond_a

    iget-object v10, v4, Lh10;->a:[J

    shr-int/lit8 v16, v6, 0x3

    aget-wide v28, v10, v16

    and-int/lit8 v10, v6, 0x7

    shl-int/lit8 v10, v10, 0x3

    shr-long v28, v28, v10

    and-long v28, v28, v23

    const-wide/16 v30, 0xfe

    cmp-long v10, v28, v30

    if-nez v10, :cond_b

    :cond_a
    move-wide/from16 v28, v8

    const-wide/16 v36, 0x80

    goto/16 :goto_12

    :cond_b
    iget v6, v4, Lh10;->d:I

    if-le v6, v7, :cond_15

    iget v10, v4, Lh10;->e:I

    move-wide/from16 v28, v8

    move v9, v7

    int-to-long v7, v10

    const-wide/16 v32, 0x20

    mul-long v7, v7, v32

    move/from16 v32, v9

    int-to-long v9, v6

    const-wide/16 v33, 0x19

    mul-long v9, v9, v33

    const-wide/high16 v33, -0x8000000000000000L

    xor-long v7, v7, v33

    xor-long v9, v9, v33

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Long;->compare(JJ)I

    move-result v6

    if-gtz v6, :cond_14

    iget-object v6, v4, Lh10;->a:[J

    iget v7, v4, Lh10;->d:I

    iget-object v8, v4, Lh10;->b:[Ljava/lang/Object;

    iget-object v9, v4, Lh10;->c:[Ljava/lang/Object;

    add-int/lit8 v10, v7, 0x7

    shr-int/lit8 v10, v10, 0x3

    move/from16 v12, v20

    :goto_4
    if-ge v12, v10, :cond_c

    aget-wide v34, v6, v12

    const-wide/16 v36, 0x80

    and-long v14, v34, v21

    move/from16 v26, v12

    const/16 v16, 0x7

    not-long v11, v14

    ushr-long v14, v14, v16

    add-long/2addr v11, v14

    const-wide v14, -0x101010101010102L

    and-long/2addr v11, v14

    aput-wide v11, v6, v26

    add-int/lit8 v12, v26, 0x1

    goto :goto_4

    :cond_c
    const/16 v16, 0x7

    const-wide/16 v36, 0x80

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v10, v6

    add-int/lit8 v11, v10, -0x1

    sub-int/2addr v10, v5

    aget-wide v14, v6, v10

    const-wide v21, 0xffffffffffffffL

    and-long v14, v14, v21

    const-wide/high16 v21, -0x100000000000000L

    or-long v14, v14, v21

    aput-wide v14, v6, v10

    aget-wide v14, v6, v20

    aput-wide v14, v6, v11

    move/from16 v10, v20

    :goto_5
    if-eq v10, v7, :cond_12

    shr-int/lit8 v11, v10, 0x3

    aget-wide v14, v6, v11

    and-int/lit8 v12, v10, 0x7

    shl-int/lit8 v12, v12, 0x3

    shr-long/2addr v14, v12

    and-long v14, v14, v23

    cmp-long v21, v14, v36

    if-nez v21, :cond_d

    :goto_6
    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    :cond_d
    cmp-long v14, v14, v30

    if-eqz v14, :cond_e

    goto :goto_6

    :cond_e
    aget-object v14, v8, v10

    if-eqz v14, :cond_f

    invoke-virtual {v14}, Ljava/lang/Object;->hashCode()I

    move-result v14

    goto :goto_7

    :cond_f
    move/from16 v14, v20

    :goto_7
    mul-int v14, v14, v27

    shl-int/lit8 v15, v14, 0x10

    xor-int/2addr v14, v15

    ushr-int/lit8 v15, v14, 0x7

    invoke-virtual {v4, v15}, Lh10;->b(I)I

    move-result v21

    and-int/2addr v15, v7

    sub-int v22, v21, v15

    and-int v22, v22, v7

    div-int/lit8 v5, v22, 0x8

    sub-int v15, v10, v15

    and-int/2addr v15, v7

    div-int/lit8 v15, v15, 0x8

    if-ne v5, v15, :cond_10

    and-int/lit8 v5, v14, 0x7f

    int-to-long v14, v5

    aget-wide v21, v6, v11

    move v5, v7

    move-object/from16 v26, v8

    shl-long v7, v23, v12

    not-long v7, v7

    and-long v7, v21, v7

    shl-long/2addr v14, v12

    or-long/2addr v7, v14

    aput-wide v7, v6, v11

    array-length v7, v6

    add-int/lit8 v7, v7, -0x1

    aget-wide v11, v6, v20

    aput-wide v11, v6, v7

    :goto_8
    add-int/lit8 v10, v10, 0x1

    move v7, v5

    move-object/from16 v8, v26

    const/4 v5, 0x2

    goto :goto_5

    :cond_10
    move v5, v7

    move-object/from16 v26, v8

    shr-int/lit8 v7, v21, 0x3

    aget-wide v38, v6, v7

    and-int/lit8 v8, v21, 0x7

    shl-int/lit8 v8, v8, 0x3

    shr-long v40, v38, v8

    and-long v40, v40, v23

    cmp-long v15, v40, v36

    if-nez v15, :cond_11

    and-int/lit8 v14, v14, 0x7f

    int-to-long v14, v14

    move/from16 v22, v7

    move/from16 v35, v8

    shl-long v7, v23, v35

    not-long v7, v7

    and-long v7, v38, v7

    shl-long v14, v14, v35

    or-long/2addr v7, v14

    aput-wide v7, v6, v22

    aget-wide v7, v6, v11

    shl-long v14, v23, v12

    not-long v14, v14

    and-long/2addr v7, v14

    shl-long v14, v36, v12

    or-long/2addr v7, v14

    aput-wide v7, v6, v11

    aget-object v7, v26, v10

    aput-object v7, v26, v21

    aput-object v17, v26, v10

    aget-object v7, v9, v10

    aput-object v7, v9, v21

    aput-object v17, v9, v10

    goto :goto_9

    :cond_11
    move/from16 v22, v7

    move/from16 v35, v8

    and-int/lit8 v7, v14, 0x7f

    int-to-long v7, v7

    shl-long v11, v23, v35

    not-long v11, v11

    and-long v11, v38, v11

    shl-long v7, v7, v35

    or-long/2addr v7, v11

    aput-wide v7, v6, v22

    aget-object v7, v26, v21

    aget-object v8, v26, v10

    aput-object v8, v26, v21

    aput-object v7, v26, v10

    aget-object v7, v9, v21

    aget-object v8, v9, v10

    aput-object v8, v9, v21

    aput-object v7, v9, v10

    add-int/lit8 v10, v10, -0x1

    :goto_9
    array-length v7, v6

    add-int/lit8 v7, v7, -0x1

    aget-wide v11, v6, v20

    aput-wide v11, v6, v7

    goto :goto_8

    :cond_12
    iget v5, v4, Lh10;->d:I

    sget-object v6, Lob0;->a:[J

    move/from16 v6, v16

    if-ne v5, v6, :cond_13

    const/4 v12, 0x6

    goto :goto_a

    :cond_13
    div-int/lit8 v6, v5, 0x8

    sub-int v12, v5, v6

    :goto_a
    iget v5, v4, Lh10;->e:I

    sub-int/2addr v12, v5

    iput v12, v4, Lh10;->f:I

    goto/16 :goto_11

    :cond_14
    :goto_b
    const-wide/16 v36, 0x80

    goto :goto_c

    :cond_15
    move-wide/from16 v28, v8

    goto :goto_b

    :goto_c
    iget v5, v4, Lh10;->d:I

    sget-object v6, Lob0;->a:[J

    if-nez v5, :cond_16

    const/4 v12, 0x6

    goto :goto_d

    :cond_16
    mul-int/lit8 v6, v5, 0x2

    add-int/lit8 v12, v6, 0x1

    :goto_d
    iget-object v6, v4, Lh10;->a:[J

    iget-object v7, v4, Lh10;->b:[Ljava/lang/Object;

    iget-object v8, v4, Lh10;->c:[Ljava/lang/Object;

    invoke-virtual {v4, v12}, Lh10;->d(I)V

    iget-object v9, v4, Lh10;->a:[J

    iget-object v10, v4, Lh10;->b:[Ljava/lang/Object;

    iget-object v11, v4, Lh10;->c:[Ljava/lang/Object;

    iget v12, v4, Lh10;->d:I

    move/from16 v14, v20

    :goto_e
    if-ge v14, v5, :cond_19

    shr-int/lit8 v15, v14, 0x3

    aget-wide v21, v6, v15

    and-int/lit8 v15, v14, 0x7

    shl-int/lit8 v15, v15, 0x3

    shr-long v21, v21, v15

    and-long v21, v21, v23

    cmp-long v15, v21, v36

    if-gez v15, :cond_18

    aget-object v15, v7, v14

    if-eqz v15, :cond_17

    invoke-virtual {v15}, Ljava/lang/Object;->hashCode()I

    move-result v21

    goto :goto_f

    :cond_17
    move/from16 v21, v20

    :goto_f
    mul-int v21, v21, v27

    shl-int/lit8 v22, v21, 0x10

    xor-int v21, v21, v22

    move/from16 v22, v5

    ushr-int/lit8 v5, v21, 0x7

    invoke-virtual {v4, v5}, Lh10;->b(I)I

    move-result v5

    move/from16 v26, v5

    and-int/lit8 v5, v21, 0x7f

    move-object/from16 v21, v6

    int-to-long v5, v5

    shr-int/lit8 v30, v26, 0x3

    and-int/lit8 v31, v26, 0x7

    shl-int/lit8 v31, v31, 0x3

    aget-wide v32, v9, v30

    move-wide/from16 v38, v5

    shl-long v5, v23, v31

    not-long v5, v5

    and-long v5, v32, v5

    shl-long v31, v38, v31

    or-long v5, v5, v31

    aput-wide v5, v9, v30

    add-int/lit8 v30, v26, -0x7

    and-int v30, v30, v12

    const/16 v16, 0x7

    and-int/lit8 v31, v12, 0x7

    add-int v30, v30, v31

    shr-int/lit8 v30, v30, 0x3

    aput-wide v5, v9, v30

    aput-object v15, v10, v26

    aget-object v5, v8, v14

    aput-object v5, v11, v26

    goto :goto_10

    :cond_18
    move/from16 v22, v5

    move-object/from16 v21, v6

    :goto_10
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v6, v21

    move/from16 v5, v22

    goto :goto_e

    :cond_19
    :goto_11
    invoke-virtual {v4, v13}, Lh10;->b(I)I

    move-result v6

    :goto_12
    iget v5, v4, Lh10;->e:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lh10;->e:I

    iget v5, v4, Lh10;->f:I

    iget-object v7, v4, Lh10;->a:[J

    shr-int/lit8 v8, v6, 0x3

    aget-wide v9, v7, v8

    and-int/lit8 v11, v6, 0x7

    shl-int/lit8 v11, v11, 0x3

    shr-long v12, v9, v11

    and-long v12, v12, v23

    cmp-long v12, v12, v36

    if-nez v12, :cond_1a

    move/from16 v12, v18

    goto :goto_13

    :cond_1a
    move/from16 v12, v20

    :goto_13
    sub-int/2addr v5, v12

    iput v5, v4, Lh10;->f:I

    iget v5, v4, Lh10;->d:I

    shl-long v12, v23, v11

    not-long v12, v12

    and-long/2addr v9, v12

    shl-long v11, v28, v11

    or-long/2addr v9, v11

    aput-wide v9, v7, v8

    add-int/lit8 v8, v6, -0x7

    and-int/2addr v8, v5

    const/16 v16, 0x7

    and-int/lit8 v5, v5, 0x7

    add-int/2addr v8, v5

    shr-int/lit8 v5, v8, 0x3

    aput-wide v9, v7, v5

    not-int v5, v6

    :goto_14
    if-gez v5, :cond_1b

    not-int v5, v5

    :cond_1b
    iget-object v6, v4, Lh10;->b:[Ljava/lang/Object;

    aput-object v1, v6, v5

    iget-object v4, v4, Lh10;->c:[Ljava/lang/Object;

    aput-object v19, v4, v5

    iget-object v4, v3, Ll90;->c:Ljava/lang/Object;

    check-cast v4, Lin;

    if-nez v4, :cond_1c

    move-object/from16 v5, v19

    iput-object v5, v3, Ll90;->b:Ljava/lang/Object;

    iput-object v5, v3, Ll90;->c:Ljava/lang/Object;

    goto :goto_15

    :cond_1c
    move-object/from16 v5, v19

    iput-object v5, v4, Lin;->f:Lin;

    iput-object v4, v5, Lin;->g:Lin;

    iput-object v5, v3, Ll90;->c:Ljava/lang/Object;

    :goto_15
    move-object/from16 v3, v17

    :goto_16
    if-eqz v3, :cond_1d

    goto :goto_17

    :cond_1d
    iget-object v3, v0, Lxv;->b:Lgg0;

    iget-object v3, v3, Lgg0;->c:Ljava/lang/Object;

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Luv;

    if-nez v3, :cond_1e

    :goto_17
    return-void

    :cond_1e
    iget v4, v0, Lxv;->c:I

    if-nez v4, :cond_20

    iget-boolean v4, v0, Lxv;->d:Z

    if-eqz v4, :cond_1f

    goto :goto_18

    :cond_1f
    move/from16 v7, v20

    goto :goto_19

    :cond_20
    :goto_18
    move/from16 v7, v18

    :goto_19
    invoke-virtual/range {p0 .. p1}, Lxv;->c(Ltv;)Lov;

    move-result-object v4

    iget v5, v0, Lxv;->c:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lxv;->c:I

    :goto_1a
    iget-object v5, v2, Lwv;->a:Lov;

    invoke-virtual {v5, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v4

    if-gez v4, :cond_25

    iget-object v4, v0, Lxv;->a:Ll90;

    iget-object v4, v4, Ll90;->a:Ljava/lang/Object;

    check-cast v4, Lh10;

    invoke-virtual {v4, v1}, Lh10;->a(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_25

    iget-object v4, v2, Lwv;->a:Lov;

    iget-object v5, v0, Lxv;->f:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v4, Lnv;->Companion:Llv;

    iget-object v6, v2, Lwv;->a:Lov;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    move/from16 v6, v18

    if-eq v4, v6, :cond_23

    const/4 v8, 0x2

    if-eq v4, v8, :cond_22

    move/from16 v9, v25

    if-eq v4, v9, :cond_21

    move-object/from16 v4, v17

    goto :goto_1b

    :cond_21
    sget-object v4, Lnv;->ON_RESUME:Lnv;

    goto :goto_1b

    :cond_22
    move/from16 v9, v25

    sget-object v4, Lnv;->ON_START:Lnv;

    goto :goto_1b

    :cond_23
    move/from16 v9, v25

    const/4 v8, 0x2

    sget-object v4, Lnv;->ON_CREATE:Lnv;

    :goto_1b
    if-eqz v4, :cond_24

    invoke-virtual {v2, v3, v4}, Lwv;->a(Luv;Lnv;)V

    invoke-static {v5}, Llc;->d0(Ljava/util/ArrayList;)V

    invoke-virtual/range {p0 .. p1}, Lxv;->c(Ltv;)Lov;

    move-result-object v4

    move/from16 v18, v6

    move/from16 v25, v9

    goto :goto_1a

    :cond_24
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v1, v2, Lwv;->a:Lov;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "no event up from "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_25
    if-nez v7, :cond_26

    invoke-virtual {v0}, Lxv;->g()V

    :cond_26
    iget v1, v0, Lxv;->c:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lxv;->c:I

    return-void

    :cond_27
    move v8, v5

    move/from16 v32, v7

    move/from16 v6, v18

    move-object/from16 v5, v19

    move/from16 v9, v25

    add-int/lit8 v16, v16, 0x8

    add-int v15, v15, v16

    and-int/2addr v15, v14

    move v10, v9

    move/from16 v7, v20

    move/from16 v11, v26

    move/from16 v12, v27

    move-object v9, v5

    move v5, v8

    move v8, v6

    goto/16 :goto_2
.end method

.method public final b(Ltv;)V
    .locals 18

    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "removeObserver"

    invoke-virtual {v0, v1}, Lxv;->d(Ljava/lang/String;)V

    iget-object v0, v0, Lxv;->a:Ll90;

    iget-object v1, v0, Ll90;->a:Ljava/lang/Object;

    check-cast v1, Lh10;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const v3, -0x3361d2af    # -8.293031E7f

    mul-int/2addr v2, v3

    shl-int/lit8 v3, v2, 0x10

    xor-int/2addr v2, v3

    and-int/lit8 v3, v2, 0x7f

    iget v4, v1, Lh10;->d:I

    ushr-int/lit8 v2, v2, 0x7

    and-int/2addr v2, v4

    const/4 v5, 0x0

    :goto_0
    iget-object v6, v1, Lh10;->a:[J

    shr-int/lit8 v7, v2, 0x3

    and-int/lit8 v8, v2, 0x7

    shl-int/lit8 v8, v8, 0x3

    aget-wide v9, v6, v7

    ushr-long/2addr v9, v8

    const/4 v11, 0x1

    add-int/2addr v7, v11

    aget-wide v12, v6, v7

    rsub-int/lit8 v6, v8, 0x40

    shl-long v6, v12, v6

    int-to-long v12, v8

    neg-long v12, v12

    const/16 v8, 0x3f

    shr-long/2addr v12, v8

    and-long/2addr v6, v12

    or-long/2addr v6, v9

    int-to-long v8, v3

    const-wide v12, 0x101010101010101L

    mul-long/2addr v8, v12

    xor-long/2addr v8, v6

    sub-long v12, v8, v12

    not-long v8, v8

    and-long/2addr v8, v12

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v8, v12

    :goto_1
    const-wide/16 v14, 0x0

    cmp-long v10, v8, v14

    if-eqz v10, :cond_1

    invoke-static {v8, v9}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v10

    shr-int/lit8 v10, v10, 0x3

    add-int/2addr v10, v2

    and-int/2addr v10, v4

    iget-object v14, v1, Lh10;->b:[Ljava/lang/Object;

    aget-object v14, v14, v10

    move-object/from16 v15, p1

    invoke-static {v14, v15}, Lhu;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_0

    goto :goto_2

    :cond_0
    const-wide/16 v16, 0x1

    sub-long v16, v8, v16

    and-long v8, v8, v16

    goto :goto_1

    :cond_1
    not-long v8, v6

    const/4 v10, 0x6

    shl-long/2addr v8, v10

    and-long/2addr v6, v8

    and-long/2addr v6, v12

    cmp-long v6, v6, v14

    if-eqz v6, :cond_6

    const/4 v10, -0x1

    :goto_2
    const/4 v2, 0x0

    if-ltz v10, :cond_2

    iget v3, v1, Lh10;->e:I

    sub-int/2addr v3, v11

    iput v3, v1, Lh10;->e:I

    iget-object v3, v1, Lh10;->a:[J

    iget v4, v1, Lh10;->d:I

    shr-int/lit8 v5, v10, 0x3

    and-int/lit8 v6, v10, 0x7

    shl-int/lit8 v6, v6, 0x3

    aget-wide v7, v3, v5

    const-wide/16 v12, 0xff

    shl-long/2addr v12, v6

    not-long v12, v12

    and-long/2addr v7, v12

    const-wide/16 v12, 0xfe

    shl-long/2addr v12, v6

    or-long/2addr v7, v12

    aput-wide v7, v3, v5

    add-int/lit8 v5, v10, -0x7

    and-int/2addr v5, v4

    and-int/lit8 v4, v4, 0x7

    add-int/2addr v5, v4

    shr-int/lit8 v4, v5, 0x3

    aput-wide v7, v3, v4

    iget-object v3, v1, Lh10;->b:[Ljava/lang/Object;

    aput-object v2, v3, v10

    iget-object v1, v1, Lh10;->c:[Ljava/lang/Object;

    aget-object v3, v1, v10

    aput-object v2, v1, v10

    move-object v2, v3

    :cond_2
    check-cast v2, Lin;

    if-nez v2, :cond_3

    return-void

    :cond_3
    iget-object v1, v2, Lin;->g:Lin;

    iget-object v3, v2, Lin;->f:Lin;

    if-nez v1, :cond_4

    iput-object v3, v0, Ll90;->b:Ljava/lang/Object;

    goto :goto_3

    :cond_4
    iput-object v3, v1, Lin;->f:Lin;

    :goto_3
    iget-object v3, v2, Lin;->f:Lin;

    if-nez v3, :cond_5

    iput-object v1, v0, Ll90;->c:Ljava/lang/Object;

    goto :goto_4

    :cond_5
    iput-object v1, v3, Lin;->g:Lin;

    :goto_4
    iput-boolean v11, v2, Lin;->i:Z

    return-void

    :cond_6
    add-int/lit8 v5, v5, 0x8

    add-int/2addr v2, v5

    and-int/2addr v2, v4

    goto/16 :goto_0
.end method

.method public final c(Ltv;)Lov;
    .locals 3

    iget-object v0, p0, Lxv;->a:Ll90;

    iget-object v0, v0, Ll90;->a:Ljava/lang/Object;

    check-cast v0, Lh10;

    invoke-virtual {v0, p1}, Lh10;->c(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lin;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p1, Lin;->g:Lin;

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_1

    iget-object p1, p1, Lin;->d:Lwv;

    iget-object p1, p1, Lwv;->a:Lov;

    goto :goto_1

    :cond_1
    move-object p1, v0

    :goto_1
    iget-object v1, p0, Lxv;->f:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lov;

    :cond_2
    iget-object p0, p0, Lxv;->g:Lov;

    if-eqz p1, :cond_3

    invoke-virtual {p1, p0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    if-gez v1, :cond_3

    goto :goto_2

    :cond_3
    move-object p1, p0

    :goto_2
    if-eqz v0, :cond_4

    invoke-virtual {v0, p1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result p0

    if-gez p0, :cond_4

    return-object v0

    :cond_4
    return-object p1
.end method

.method public final d(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lp7;->U()Lp7;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    if-ne p0, v0, :cond_0

    return-void

    :cond_0
    const-string p0, "Method "

    const-string v0, " must be called on the main thread"

    invoke-static {p0, p1, v0}, Lae0;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final e(Lnv;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "handleLifecycleEvent"

    invoke-virtual {p0, v0}, Lxv;->d(Ljava/lang/String;)V

    invoke-virtual {p1}, Lnv;->a()Lov;

    move-result-object p1

    invoke-virtual {p0, p1}, Lxv;->f(Lov;)V

    return-void
.end method

.method public final f(Lov;)V
    .locals 4

    iget-object v0, p0, Lxv;->g:Lov;

    if-ne v0, p1, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v0, p0, Lxv;->b:Lgg0;

    iget-object v0, v0, Lgg0;->c:Ljava/lang/Object;

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Luv;

    iget-object v1, p0, Lxv;->g:Lov;

    sget-object v2, Lov;->d:Lov;

    sget-object v3, Lov;->c:Lov;

    if-ne v1, v2, :cond_2

    if-eq p1, v3, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "State must be at least \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lov;->f:Lov;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\' to be moved to \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "\' in component "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    if-ne v1, v3, :cond_4

    if-ne v1, p1, :cond_3

    goto :goto_1

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "State is \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\' and cannot be moved to `"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "` in component "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_1
    iput-object p1, p0, Lxv;->g:Lov;

    iget-boolean p1, p0, Lxv;->d:Z

    const/4 v0, 0x1

    if-nez p1, :cond_7

    iget p1, p0, Lxv;->c:I

    if-eqz p1, :cond_5

    goto :goto_3

    :cond_5
    iput-boolean v0, p0, Lxv;->d:Z

    invoke-virtual {p0}, Lxv;->g()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lxv;->d:Z

    iget-object p1, p0, Lxv;->g:Lov;

    if-ne p1, v3, :cond_6

    new-instance p1, Ll90;

    invoke-direct {p1}, Ll90;-><init>()V

    iput-object p1, p0, Lxv;->a:Ll90;

    :cond_6
    :goto_2
    return-void

    :cond_7
    :goto_3
    iput-boolean v0, p0, Lxv;->e:Z

    return-void
.end method

.method public final g()V
    .locals 7

    iget-object v0, p0, Lxv;->b:Lgg0;

    iget-object v0, v0, Lgg0;->c:Ljava/lang/Object;

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_9

    check-cast v0, Luv;

    :cond_0
    iget-object v1, p0, Lxv;->a:Ll90;

    iget-object v2, v1, Ll90;->a:Ljava/lang/Object;

    check-cast v2, Lh10;

    iget v2, v2, Lh10;->e:I

    const/4 v3, 0x0

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v2, v1, Ll90;->b:Ljava/lang/Object;

    check-cast v2, Lin;

    const-string v4, "Collection is empty."

    if-eqz v2, :cond_8

    iget-object v5, v2, Lin;->d:Lwv;

    iget-object v5, v5, Lwv;->a:Lov;

    iget-object v1, v1, Ll90;->c:Ljava/lang/Object;

    check-cast v1, Lin;

    if-eqz v1, :cond_7

    iget-object v1, v1, Lin;->d:Lwv;

    iget-object v1, v1, Lwv;->a:Lov;

    if-ne v5, v1, :cond_2

    iget-object v6, p0, Lxv;->g:Lov;

    if-ne v6, v1, :cond_2

    :goto_0
    iput-boolean v3, p0, Lxv;->e:Z

    iget-object v0, p0, Lxv;->g:Lov;

    const/4 v1, 0x0

    iget-object p0, p0, Lxv;->h:Lxe0;

    invoke-virtual {p0, v1, v0}, Lxe0;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    return-void

    :cond_2
    iput-boolean v3, p0, Lxv;->e:Z

    iget-object v1, p0, Lxv;->g:Lov;

    if-eqz v2, :cond_6

    invoke-virtual {v1, v5}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    if-gez v1, :cond_4

    iget-object v1, p0, Lxv;->a:Ll90;

    new-instance v2, Lvv;

    invoke-direct {v2, v3, p0, v0}, Lvv;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v1, Ll90;->c:Ljava/lang/Object;

    check-cast v1, Lin;

    :goto_1
    if-eqz v1, :cond_4

    iget-boolean v3, v1, Lin;->i:Z

    if-nez v3, :cond_3

    invoke-virtual {v2, v1}, Lvv;->h(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iget-object v1, v1, Lin;->g:Lin;

    goto :goto_1

    :cond_4
    iget-object v1, p0, Lxv;->a:Ll90;

    iget-object v1, v1, Ll90;->c:Ljava/lang/Object;

    check-cast v1, Lin;

    iget-boolean v2, p0, Lxv;->e:Z

    if-nez v2, :cond_0

    if-eqz v1, :cond_0

    iget-object v2, p0, Lxv;->g:Lov;

    iget-object v1, v1, Lin;->d:Lwv;

    iget-object v1, v1, Lwv;->a:Lov;

    invoke-virtual {v2, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    if-lez v1, :cond_0

    iget-object v1, p0, Lxv;->a:Ll90;

    new-instance v2, Lvv;

    const/4 v3, 0x1

    invoke-direct {v2, v3, p0, v0}, Lvv;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v1, Ll90;->b:Ljava/lang/Object;

    check-cast v1, Lin;

    :goto_2
    if-eqz v1, :cond_0

    iget-boolean v3, v1, Lin;->i:Z

    if-nez v3, :cond_5

    invoke-virtual {v2, v1}, Lvv;->h(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    iget-object v1, v1, Lin;->f:Lin;

    goto :goto_2

    :cond_6
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0, v4}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0, v4}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0, v4}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    const-string p0, "LifecycleOwner of this LifecycleRegistry is already garbage collected. It is too late to change lifecycle state."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void
.end method
