.class public final Li2;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# instance fields
.field public c:Ljava/lang/Object;

.field public d:Landroid/app/Activity;

.field public final f:I

.field public g:Z

.field public i:Z

.field public j:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Li2;->g:Z

    iput-boolean v0, p0, Li2;->i:Z

    iput-boolean v0, p0, Li2;->j:Z

    iput-object p1, p0, Li2;->d:Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    iput p1, p0, Li2;->f:I

    return-void
.end method


# virtual methods
.method public final onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    iget-object v0, p0, Li2;->d:Landroid/app/Activity;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Li2;->d:Landroid/app/Activity;

    const/4 p1, 0x1

    iput-boolean p1, p0, Li2;->i:Z

    :cond_0
    return-void
.end method

.method public final onActivityPaused(Landroid/app/Activity;)V
    .locals 5

    iget-boolean v0, p0, Li2;->i:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Li2;->j:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Li2;->g:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Li2;->c:Ljava/lang/Object;

    :try_start_0
    sget-object v1, Lj2;->c:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget v2, p0, Li2;->f:I

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    :try_start_1
    sget-object v0, Lj2;->b:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lj2;->g:Landroid/os/Handler;

    new-instance v2, Lv1;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-direct {v2, p1, v3, v1, v4}, Lv1;-><init>(Ljava/lang/Object;ILjava/lang/Object;Z)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Li2;->j:Z

    const/4 p1, 0x0

    iput-object p1, p0, Li2;->c:Ljava/lang/Object;

    return-void

    :catchall_0
    move-exception p0

    const-string p1, "ActivityRecreator"

    const-string v0, "Exception while fetching field values"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public final onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public final onActivityStarted(Landroid/app/Activity;)V
    .locals 1

    iget-object v0, p0, Li2;->d:Landroid/app/Activity;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Li2;->g:Z

    :cond_0
    return-void
.end method

.method public final onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
