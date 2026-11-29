.class public final Lhp;
.super Ljp;
.source "MyBoy"


# instance fields
.field public final synthetic a:Lds;

.field public final synthetic b:Ljava/util/concurrent/atomic/AtomicReference;

.field public final synthetic c:Lm2;

.field public final synthetic d:Ll2;

.field public final synthetic e:Landroidx/fragment/app/o;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/o;Lds;Ljava/util/concurrent/atomic/AtomicReference;Lm2;Ll2;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhp;->e:Landroidx/fragment/app/o;

    iput-object p2, p0, Lhp;->a:Lds;

    iput-object p3, p0, Lhp;->b:Ljava/util/concurrent/atomic/AtomicReference;

    iput-object p4, p0, Lhp;->c:Lm2;

    iput-object p5, p0, Lhp;->d:Ll2;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget-object v0, p0, Lhp;->e:Landroidx/fragment/app/o;

    invoke-virtual {v0}, Landroidx/fragment/app/o;->generateActivityResultKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lhp;->a:Lds;

    invoke-interface {v2}, Lds;->apply()Lt2;

    move-result-object v2

    iget-object v3, p0, Lhp;->c:Lm2;

    iget-object v4, p0, Lhp;->d:Ll2;

    invoke-virtual {v2, v1, v0, v3, v4}, Lt2;->d(Ljava/lang/String;Luv;Lm2;Ll2;)Lq2;

    move-result-object v0

    iget-object p0, p0, Lhp;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method
