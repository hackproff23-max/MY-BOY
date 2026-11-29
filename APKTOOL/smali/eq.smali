.class public abstract Leq;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lsp;

.field public final b:Ljava/lang/ClassLoader;

.field public final c:Ljava/util/ArrayList;

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field public i:Z

.field public j:Z

.field public k:Ljava/lang/String;

.field public l:I

.field public m:Ljava/lang/CharSequence;

.field public n:I

.field public o:Ljava/lang/CharSequence;

.field public p:Ljava/util/ArrayList;

.field public q:Ljava/util/ArrayList;

.field public r:Z

.field public s:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lsp;Ljava/lang/ClassLoader;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Leq;->c:Ljava/util/ArrayList;

    const/4 v0, 0x1

    iput-boolean v0, p0, Leq;->j:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Leq;->r:Z

    iput-object p1, p0, Leq;->a:Lsp;

    iput-object p2, p0, Leq;->b:Ljava/lang/ClassLoader;

    return-void
.end method


# virtual methods
.method public final b(Ldq;)V
    .locals 1

    iget-object v0, p0, Leq;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v0, p0, Leq;->d:I

    iput v0, p1, Ldq;->d:I

    iget v0, p0, Leq;->e:I

    iput v0, p1, Ldq;->e:I

    iget v0, p0, Leq;->f:I

    iput v0, p1, Ldq;->f:I

    iget p0, p0, Leq;->g:I

    iput p0, p1, Ldq;->g:I

    return-void
.end method

.method public abstract c(ILandroidx/fragment/app/o;Ljava/lang/String;I)V
.end method

.method public final d(ILandroidx/fragment/app/o;Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    invoke-virtual {p0, p1, p2, p3, v0}, Leq;->c(ILandroidx/fragment/app/o;Ljava/lang/String;I)V

    return-void

    :cond_0
    const-string p0, "Must use non-zero containerViewId"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-void
.end method
