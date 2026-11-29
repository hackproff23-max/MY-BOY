.class public abstract Ljk;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final m:Lgk;

.field public static final n:Lgk;

.field public static final o:Lgk;

.field public static final p:Lgk;

.field public static final q:Lgk;

.field public static final r:Lgk;

.field public static final s:Lgk;

.field public static final t:Lgk;


# instance fields
.field public a:F

.field public b:F

.field public c:Z

.field public final d:Ljava/lang/Object;

.field public final e:Lxn;

.field public f:Z

.field public g:F

.field public h:F

.field public i:J

.field public j:F

.field public final k:Ljava/util/ArrayList;

.field public final l:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lgk;

    const-string v1, "translationX"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lgk;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljk;->m:Lgk;

    new-instance v0, Lgk;

    const-string v1, "translationY"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lgk;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljk;->n:Lgk;

    new-instance v0, Lgk;

    const-string v1, "scaleX"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lgk;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljk;->o:Lgk;

    new-instance v0, Lgk;

    const-string v1, "scaleY"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lgk;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljk;->p:Lgk;

    new-instance v0, Lgk;

    const-string v1, "rotation"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lgk;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljk;->q:Lgk;

    new-instance v0, Lgk;

    const-string v1, "rotationX"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lgk;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljk;->r:Lgk;

    new-instance v0, Lgk;

    const-string v1, "rotationY"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lgk;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljk;->s:Lgk;

    new-instance v0, Lgk;

    const-string v1, "alpha"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lgk;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljk;->t:Lgk;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Lxn;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ljk;->a:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    iput v0, p0, Ljk;->b:F

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljk;->c:Z

    iput-boolean v1, p0, Ljk;->f:Z

    iput v0, p0, Ljk;->g:F

    const v0, -0x800001

    iput v0, p0, Ljk;->h:F

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljk;->i:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljk;->k:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljk;->l:Ljava/util/ArrayList;

    iput-object p1, p0, Ljk;->d:Ljava/lang/Object;

    iput-object p2, p0, Ljk;->e:Lxn;

    sget-object p1, Ljk;->q:Lgk;

    if-eq p2, p1, :cond_4

    sget-object p1, Ljk;->r:Lgk;

    if-eq p2, p1, :cond_4

    sget-object p1, Ljk;->s:Lgk;

    if-ne p2, p1, :cond_0

    goto :goto_1

    :cond_0
    sget-object p1, Ljk;->t:Lgk;

    if-ne p2, p1, :cond_1

    const/high16 p1, 0x3b800000    # 0.00390625f

    iput p1, p0, Ljk;->j:F

    return-void

    :cond_1
    sget-object p1, Ljk;->o:Lgk;

    if-eq p2, p1, :cond_3

    sget-object p1, Ljk;->p:Lgk;

    if-ne p2, p1, :cond_2

    goto :goto_0

    :cond_2
    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Ljk;->j:F

    return-void

    :cond_3
    :goto_0
    const p1, 0x3b03126f    # 0.002f

    iput p1, p0, Ljk;->j:F

    return-void

    :cond_4
    :goto_1
    const p1, 0x3dcccccd    # 0.1f

    iput p1, p0, Ljk;->j:F

    return-void
.end method

.method public constructor <init>(Lzn;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ljk;->a:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    iput v0, p0, Ljk;->b:F

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljk;->c:Z

    iput-boolean v1, p0, Ljk;->f:Z

    iput v0, p0, Ljk;->g:F

    const v0, -0x800001

    iput v0, p0, Ljk;->h:F

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljk;->i:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljk;->k:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljk;->l:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-object v0, p0, Ljk;->d:Ljava/lang/Object;

    new-instance v0, Lhk;

    invoke-direct {v0, p1}, Lhk;-><init>(Lzn;)V

    iput-object v0, p0, Ljk;->e:Lxn;

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Ljk;->j:F

    return-void
.end method

.method public static c()Lb4;
    .locals 4

    sget-object v0, Lb4;->i:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Lb4;

    new-instance v2, Lm90;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Lm90;-><init>(I)V

    invoke-direct {v1, v2}, Lb4;-><init>(Lm90;)V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lb4;

    return-object v0
.end method


# virtual methods
.method public abstract a()V
.end method

.method public final b(Z)V
    .locals 6

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljk;->f:Z

    invoke-static {}, Ljk;->c()Lb4;

    move-result-object v1

    iget-object v2, v1, Lb4;->a:Lkd0;

    invoke-virtual {v2, p0}, Lkd0;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, v1, Lb4;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    const/4 v4, 0x1

    if-ltz v3, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iput-boolean v4, v1, Lb4;->f:Z

    :cond_0
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Ljk;->i:J

    iput-boolean v0, p0, Ljk;->c:Z

    :goto_0
    iget-object v1, p0, Ljk;->k:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lik;

    iget v2, p0, Ljk;->b:F

    iget v3, p0, Ljk;->a:F

    invoke-interface {v1, p0, p1, v2, v3}, Lik;->onAnimationEnd(Ljk;ZFF)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    sub-int/2addr p0, v4

    :goto_1
    if-ltz p0, :cond_4

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_3

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_3
    add-int/lit8 p0, p0, -0x1

    goto :goto_1

    :cond_4
    return-void
.end method

.method public final d(F)V
    .locals 1

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_0

    iput p1, p0, Ljk;->j:F

    return-void

    :cond_0
    const-string p0, "Minimum visible change must be positive."

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-void
.end method

.method public final e(F)V
    .locals 7

    iget-object v0, p0, Ljk;->e:Lxn;

    iget-object v1, p0, Ljk;->d:Ljava/lang/Object;

    invoke-virtual {v0, v1, p1}, Lxn;->setValue(Ljava/lang/Object;F)V

    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Ljk;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljj0;

    iget v1, p0, Ljk;->b:F

    iget-object v2, v0, Ljj0;->g:Lmj0;

    invoke-virtual {v2}, Lmj0;->getTotalDurationMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    float-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    const-wide/16 v5, -0x1

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iget-wide v5, v0, Ljj0;->a:J

    invoke-virtual {v2, v3, v4, v5, v6}, Lmj0;->setCurrentPlayTimeMillis(JJ)V

    iput-wide v3, v0, Ljj0;->a:J

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    :goto_1
    if-ltz p0, :cond_3

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_2
    add-int/lit8 p0, p0, -0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public abstract f()V
.end method
