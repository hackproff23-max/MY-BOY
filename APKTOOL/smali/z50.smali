.class public final Lz50;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Luv;


# static fields
.field public static final q:Lz50;


# instance fields
.field public c:I

.field public d:I

.field public f:Z

.field public g:Z

.field public i:Landroid/os/Handler;

.field public final j:Lxv;

.field public final o:Lh2;

.field public final p:Lx1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lz50;

    invoke-direct {v0}, Lz50;-><init>()V

    sput-object v0, Lz50;->q:Lz50;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lz50;->f:Z

    iput-boolean v0, p0, Lz50;->g:Z

    new-instance v0, Lxv;

    invoke-direct {v0, p0}, Lxv;-><init>(Luv;)V

    iput-object v0, p0, Lz50;->j:Lxv;

    new-instance v0, Lh2;

    const/16 v1, 0x14

    invoke-direct {v0, p0, v1}, Lh2;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lz50;->o:Lh2;

    new-instance v0, Lx1;

    const/16 v1, 0x17

    invoke-direct {v0, p0, v1}, Lx1;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lz50;->p:Lx1;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget v0, p0, Lz50;->d:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lz50;->d:I

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lz50;->f:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lz50;->j:Lxv;

    sget-object v1, Lnv;->ON_RESUME:Lnv;

    invoke-virtual {v0, v1}, Lxv;->e(Lnv;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lz50;->f:Z

    return-void

    :cond_0
    iget-object v0, p0, Lz50;->i:Landroid/os/Handler;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lz50;->o:Lh2;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public final getLifecycle()Lpv;
    .locals 0

    iget-object p0, p0, Lz50;->j:Lxv;

    return-object p0
.end method
