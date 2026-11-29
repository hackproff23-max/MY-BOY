.class public final Lkb0;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Llb0;

.field public final b:Lad;

.field public final c:Lb60;

.field public final d:Ljava/util/LinkedHashMap;

.field public e:Z

.field public f:Landroid/os/Bundle;

.field public g:Z

.field public h:Z


# direct methods
.method public constructor <init>(Llb0;Lad;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkb0;->a:Llb0;

    iput-object p2, p0, Lkb0;->b:Lad;

    new-instance p1, Lb60;

    const/16 p2, 0xb

    invoke-direct {p1, p2}, Lb60;-><init>(I)V

    iput-object p1, p0, Lkb0;->c:Lb60;

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lkb0;->d:Ljava/util/LinkedHashMap;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lkb0;->h:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object v0, p0, Lkb0;->a:Llb0;

    invoke-interface {v0}, Luv;->getLifecycle()Lpv;

    move-result-object v1

    check-cast v1, Lxv;

    iget-object v1, v1, Lxv;->g:Lov;

    sget-object v2, Lov;->d:Lov;

    if-ne v1, v2, :cond_1

    iget-boolean v1, p0, Lkb0;->e:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lkb0;->b:Lad;

    invoke-virtual {v1}, Lad;->a()Ljava/lang/Object;

    invoke-interface {v0}, Luv;->getLifecycle()Lpv;

    move-result-object v0

    new-instance v1, Ljb0;

    invoke-direct {v1, p0}, Ljb0;-><init>(Lkb0;)V

    invoke-virtual {v0, v1}, Lpv;->a(Ltv;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lkb0;->e:Z

    return-void

    :cond_0
    const-string p0, "SavedStateRegistry was already attached."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void

    :cond_1
    const-string p0, "Restarter must be created only during owner\'s initialization stage"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void
.end method
