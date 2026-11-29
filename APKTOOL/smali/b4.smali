.class public final Lb4;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final i:Ljava/lang/ThreadLocal;


# instance fields
.field public final a:Lkd0;

.field public final b:Ljava/util/ArrayList;

.field public final c:Lx1;

.field public final d:Lh2;

.field public final e:Lm90;

.field public f:Z

.field public g:F

.field public h:Lm90;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lb4;->i:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>(Lm90;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lkd0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkd0;-><init>(I)V

    iput-object v0, p0, Lb4;->a:Lkd0;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lb4;->b:Ljava/util/ArrayList;

    new-instance v0, Lx1;

    const/4 v2, 0x1

    invoke-direct {v0, p0, v2}, Lx1;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lb4;->c:Lx1;

    new-instance v0, Lh2;

    invoke-direct {v0, p0, v2}, Lh2;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lb4;->d:Lh2;

    iput-boolean v1, p0, Lb4;->f:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lb4;->g:F

    iput-object p1, p0, Lb4;->e:Lm90;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object p0, p0, Lb4;->e:Lm90;

    iget-object p0, p0, Lm90;->f:Ljava/lang/Object;

    check-cast p0, Landroid/os/Looper;

    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
