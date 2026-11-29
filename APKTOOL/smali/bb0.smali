.class public final Lbb0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lsv;
.implements Ljava/lang/AutoCloseable;


# instance fields
.field public final c:Ljava/lang/String;

.field public final d:Lab0;

.field public f:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lab0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbb0;->c:Ljava/lang/String;

    iput-object p2, p0, Lbb0;->d:Lab0;

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 0

    return-void
.end method

.method public final d(Luv;Lnv;)V
    .locals 1

    sget-object v0, Lnv;->ON_DESTROY:Lnv;

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    iput-boolean p2, p0, Lbb0;->f:Z

    invoke-interface {p1}, Luv;->getLifecycle()Lpv;

    move-result-object p1

    invoke-virtual {p1, p0}, Lpv;->b(Ltv;)V

    :cond_0
    return-void
.end method

.method public final f(Lhb0;Lpv;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v0, p0, Lbb0;->f:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lbb0;->f:Z

    invoke-virtual {p2, p0}, Lpv;->a(Ltv;)V

    iget-object p2, p0, Lbb0;->d:Lab0;

    iget-object p2, p2, Lab0;->a:Lcb0;

    iget-object p2, p2, Lcb0;->e:Lbd;

    iget-object p0, p0, Lbb0;->c:Ljava/lang/String;

    invoke-virtual {p1, p0, p2}, Lhb0;->c(Ljava/lang/String;Lgb0;)V

    return-void

    :cond_0
    const-string p0, "Already attached to lifecycleOwner"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void
.end method
