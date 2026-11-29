.class public final Lo0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final e:Lo0;

.field public static final f:Lo0;

.field public static final g:Lo0;

.field public static final h:Lo0;

.field public static final i:Lo0;

.field public static final j:Lo0;

.field public static final k:Lo0;

.field public static final l:Lo0;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:I

.field public final c:Ljava/lang/Class;

.field public final d:Lh1;


# direct methods
.method static constructor <clinit>()V
    .locals 21

    new-instance v0, Lo0;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    new-instance v0, Lo0;

    const/4 v1, 0x2

    invoke-direct {v0, v1, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    new-instance v0, Lo0;

    const/4 v1, 0x4

    invoke-direct {v0, v1, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    new-instance v0, Lo0;

    const/16 v1, 0x8

    invoke-direct {v0, v1, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    new-instance v0, Lo0;

    const/16 v1, 0x10

    invoke-direct {v0, v1, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    sput-object v0, Lo0;->e:Lo0;

    new-instance v0, Lo0;

    const/16 v1, 0x20

    invoke-direct {v0, v1, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    new-instance v0, Lo0;

    const/16 v3, 0x40

    invoke-direct {v0, v3, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    new-instance v0, Lo0;

    const/16 v3, 0x80

    invoke-direct {v0, v3, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    new-instance v0, Lo0;

    const-class v3, La1;

    const/16 v4, 0x100

    invoke-direct {v0, v3, v4}, Lo0;-><init>(Ljava/lang/Class;I)V

    new-instance v0, Lo0;

    const/16 v4, 0x200

    invoke-direct {v0, v3, v4}, Lo0;-><init>(Ljava/lang/Class;I)V

    new-instance v0, Lo0;

    const-class v3, Lb1;

    const/16 v4, 0x400

    invoke-direct {v0, v3, v4}, Lo0;-><init>(Ljava/lang/Class;I)V

    new-instance v0, Lo0;

    const/16 v4, 0x800

    invoke-direct {v0, v3, v4}, Lo0;-><init>(Ljava/lang/Class;I)V

    new-instance v0, Lo0;

    const/16 v3, 0x1000

    invoke-direct {v0, v3, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    sput-object v0, Lo0;->f:Lo0;

    new-instance v0, Lo0;

    const/16 v3, 0x2000

    invoke-direct {v0, v3, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    sput-object v0, Lo0;->g:Lo0;

    new-instance v0, Lo0;

    const/16 v3, 0x4000

    invoke-direct {v0, v3, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    new-instance v0, Lo0;

    const v3, 0x8000

    invoke-direct {v0, v3, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    new-instance v0, Lo0;

    const/high16 v3, 0x10000

    invoke-direct {v0, v3, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    new-instance v0, Lo0;

    const/high16 v3, 0x20000

    const-class v4, Lf1;

    invoke-direct {v0, v4, v3}, Lo0;-><init>(Ljava/lang/Class;I)V

    new-instance v0, Lo0;

    const/high16 v3, 0x40000

    invoke-direct {v0, v3, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    sput-object v0, Lo0;->h:Lo0;

    new-instance v0, Lo0;

    const/high16 v3, 0x80000

    invoke-direct {v0, v3, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    new-instance v0, Lo0;

    const/high16 v3, 0x100000

    invoke-direct {v0, v3, v2}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    sput-object v0, Lo0;->i:Lo0;

    new-instance v0, Lo0;

    const/high16 v3, 0x200000

    const-class v4, Lg1;

    invoke-direct {v0, v4, v3}, Lo0;-><init>(Ljava/lang/Class;I)V

    new-instance v5, Lo0;

    sget-object v6, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SHOW_ON_SCREEN:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const v7, 0x1020036

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v10}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v11, Lo0;

    sget-object v12, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_TO_POSITION:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    const/4 v15, 0x0

    const-class v16, Ld1;

    const v13, 0x1020037

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v16}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v3, Lo0;

    sget-object v4, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_UP:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    const/4 v7, 0x0

    const v5, 0x1020038

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    sput-object v3, Lo0;->j:Lo0;

    new-instance v4, Lo0;

    sget-object v5, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_LEFT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    const v6, 0x1020039

    invoke-direct/range {v4 .. v9}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v10, Lo0;

    sget-object v11, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_DOWN:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    const v12, 0x102003a

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v15}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    sput-object v10, Lo0;->k:Lo0;

    new-instance v3, Lo0;

    sget-object v4, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_RIGHT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    const v5, 0x102003b

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v9, Lo0;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v0, v3, :cond_0

    invoke-static {}, Lk0;->k()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v4

    move-object v10, v4

    goto :goto_0

    :cond_0
    move-object v10, v2

    :goto_0
    const/4 v13, 0x0

    const/4 v14, 0x0

    const v11, 0x1020046

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v14}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v15, Lo0;

    if-lt v0, v3, :cond_1

    invoke-static {}, Lk0;->t()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v4

    move-object/from16 v16, v4

    goto :goto_1

    :cond_1
    move-object/from16 v16, v2

    :goto_1
    const/16 v19, 0x0

    const/16 v20, 0x0

    const v17, 0x1020047

    const/16 v18, 0x0

    invoke-direct/range {v15 .. v20}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v4, Lo0;

    if-lt v0, v3, :cond_2

    invoke-static {}, Lk0;->w()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v5

    goto :goto_2

    :cond_2
    move-object v5, v2

    :goto_2
    const/4 v8, 0x0

    const/4 v9, 0x0

    const v6, 0x1020048

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v9}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v10, Lo0;

    if-lt v0, v3, :cond_3

    invoke-static {}, Lk0;->y()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v3

    move-object v11, v3

    goto :goto_3

    :cond_3
    move-object v11, v2

    :goto_3
    const/4 v14, 0x0

    const/4 v15, 0x0

    const v12, 0x1020049

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v15}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v3, Lo0;

    sget-object v4, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_CONTEXT_CLICK:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const v5, 0x102003c

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v9, Lo0;

    const/16 v3, 0x18

    if-lt v0, v3, :cond_4

    invoke-static {}, Ln;->e()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v3

    move-object v10, v3

    goto :goto_4

    :cond_4
    move-object v10, v2

    :goto_4
    const/4 v13, 0x0

    const-class v14, Le1;

    const v11, 0x102003d

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v14}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    sput-object v9, Lo0;->l:Lo0;

    new-instance v3, Lo0;

    const/16 v4, 0x1a

    if-lt v0, v4, :cond_5

    invoke-static {}, Lj0;->b()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v4

    goto :goto_5

    :cond_5
    move-object v4, v2

    :goto_5
    const/4 v7, 0x0

    const-class v8, Lc1;

    const v5, 0x1020042

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v9, Lo0;

    const/16 v3, 0x1c

    if-lt v0, v3, :cond_6

    invoke-static {}, Li0;->k()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v4

    move-object v10, v4

    goto :goto_6

    :cond_6
    move-object v10, v2

    :goto_6
    const/4 v13, 0x0

    const/4 v14, 0x0

    const v11, 0x1020044

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v14}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v15, Lo0;

    if-lt v0, v3, :cond_7

    invoke-static {}, Li0;->x()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v3

    move-object/from16 v16, v3

    goto :goto_7

    :cond_7
    move-object/from16 v16, v2

    :goto_7
    const/16 v19, 0x0

    const/16 v20, 0x0

    const v17, 0x1020045

    const/16 v18, 0x0

    invoke-direct/range {v15 .. v20}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v3, Lo0;

    const/16 v9, 0x1e

    if-lt v0, v9, :cond_8

    invoke-static {}, Ll0;->m()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v4

    goto :goto_8

    :cond_8
    move-object v4, v2

    :goto_8
    const/4 v7, 0x0

    const/4 v8, 0x0

    const v5, 0x102004a

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v10, Lo0;

    if-lt v0, v9, :cond_9

    invoke-static {}, Ll0;->x()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v3

    move-object v11, v3

    goto :goto_9

    :cond_9
    move-object v11, v2

    :goto_9
    const/4 v14, 0x0

    const/4 v15, 0x0

    const v12, 0x1020054

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v15}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v3, Lo0;

    if-lt v0, v1, :cond_a

    invoke-static {}, Lm0;->a()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v4

    goto :goto_a

    :cond_a
    move-object v4, v2

    :goto_a
    const/4 v7, 0x0

    const/4 v8, 0x0

    const v5, 0x1020055

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v9, Lo0;

    if-lt v0, v1, :cond_b

    invoke-static {}, Lm0;->b()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v3

    move-object v10, v3

    goto :goto_b

    :cond_b
    move-object v10, v2

    :goto_b
    const/4 v13, 0x0

    const/4 v14, 0x0

    const v11, 0x1020056

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v14}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v3, Lo0;

    if-lt v0, v1, :cond_c

    invoke-static {}, Lm0;->c()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v1

    move-object v4, v1

    goto :goto_c

    :cond_c
    move-object v4, v2

    :goto_c
    const/4 v7, 0x0

    const/4 v8, 0x0

    const v5, 0x1020057

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v9, Lo0;

    const/16 v1, 0x21

    if-lt v0, v1, :cond_d

    invoke-static {}, Ln0;->b()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v1

    move-object v10, v1

    goto :goto_d

    :cond_d
    move-object v10, v2

    :goto_d
    const/4 v13, 0x0

    const/4 v14, 0x0

    const v11, 0x1020058

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v14}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v3, Lo0;

    const/16 v1, 0x22

    if-lt v0, v1, :cond_e

    invoke-static {}, Lr0;->a()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v1

    move-object v4, v1

    goto :goto_e

    :cond_e
    move-object v4, v2

    :goto_e
    const/4 v7, 0x0

    const/4 v8, 0x0

    const v5, 0x102005e

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    new-instance v9, Lo0;

    sget v1, Lm9;->a:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_10

    if-ge v0, v1, :cond_f

    const v1, 0x186a0

    mul-int/2addr v0, v1

    goto :goto_f

    :cond_f
    invoke-static {}, Ll9;->a()I

    move-result v0

    :goto_f
    const v1, 0x36ee81

    if-lt v0, v1, :cond_10

    invoke-static {}, Lt0;->a()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v2

    :cond_10
    move-object v10, v2

    const/4 v13, 0x0

    const/4 v14, 0x0

    const v11, 0x102005f

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v14}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/CharSequence;)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    move-object v0, p0

    move v2, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;I)V
    .locals 6

    const/4 v1, 0x0

    const/4 v4, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v5, p1

    move v2, p2

    invoke-direct/range {v0 .. v5}, Lo0;-><init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;ILjava/lang/CharSequence;Lh1;Ljava/lang/Class;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lo0;->b:I

    iput-object p4, p0, Lo0;->d:Lh1;

    if-nez p1, :cond_0

    new-instance p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-direct {p1, p2, p3}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    iput-object p1, p0, Lo0;->a:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iput-object p1, p0, Lo0;->a:Ljava/lang/Object;

    :goto_0
    iput-object p5, p0, Lo0;->c:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget-object p0, p0, Lo0;->a:Ljava/lang/Object;

    check-cast p0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->getId()I

    move-result p0

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lo0;

    if-nez v1, :cond_1

    return v0

    :cond_1
    check-cast p1, Lo0;

    iget-object p1, p1, Lo0;->a:Ljava/lang/Object;

    iget-object p0, p0, Lo0;->a:Ljava/lang/Object;

    if-nez p0, :cond_2

    if-eqz p1, :cond_3

    return v0

    :cond_2
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v0

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method public final hashCode()I
    .locals 0

    iget-object p0, p0, Lo0;->a:Ljava/lang/Object;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AccessibilityActionCompat: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lo0;->b:I

    invoke-static {v1}, Lv0;->d(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ACTION_UNKNOWN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object p0, p0, Lo0;->a:Ljava/lang/Object;

    move-object v2, p0

    check-cast v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->getLabel()Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_0

    check-cast p0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->getLabel()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
