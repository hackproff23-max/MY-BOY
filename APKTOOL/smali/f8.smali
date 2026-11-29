.class public abstract Lf8;
.super Lhx;
.source "MyBoy"


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "AsyncTaskLoader"


# instance fields
.field private volatile mCancellingTask:Le8;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le8;"
        }
    .end annotation
.end field

.field private mExecutor:Ljava/util/concurrent/Executor;

.field private mHandler:Landroid/os/Handler;

.field private mLastLoadCompleteTime:J

.field private volatile mTask:Le8;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le8;"
        }
    .end annotation
.end field

.field private mUpdateThrottle:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Lhx;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, -0x2710

    iput-wide v0, p0, Lf8;->mLastLoadCompleteTime:J

    return-void
.end method


# virtual methods
.method public cancelLoadInBackground()V
    .locals 0

    return-void
.end method

.method public dispatchOnCancelled(Le8;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le8;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    invoke-virtual {p0, p2}, Lf8;->onCanceled(Ljava/lang/Object;)V

    iget-object p2, p0, Lf8;->mCancellingTask:Le8;

    if-ne p2, p1, :cond_0

    invoke-virtual {p0}, Lhx;->rollbackContentChanged()V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lf8;->mLastLoadCompleteTime:J

    const/4 p1, 0x0

    iput-object p1, p0, Lf8;->mCancellingTask:Le8;

    invoke-virtual {p0}, Lhx;->deliverCancellation()V

    invoke-virtual {p0}, Lf8;->executePendingTask()V

    :cond_0
    return-void
.end method

.method public dispatchOnLoadComplete(Le8;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le8;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lf8;->mTask:Le8;

    if-eq v0, p1, :cond_0

    invoke-virtual {p0, p1, p2}, Lf8;->dispatchOnCancelled(Le8;Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-virtual {p0}, Lhx;->isAbandoned()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0, p2}, Lf8;->onCanceled(Ljava/lang/Object;)V

    return-void

    :cond_1
    invoke-virtual {p0}, Lhx;->commitContentChanged()V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lf8;->mLastLoadCompleteTime:J

    const/4 p1, 0x0

    iput-object p1, p0, Lf8;->mTask:Le8;

    invoke-virtual {p0, p2}, Lhx;->deliverResult(Ljava/lang/Object;)V

    return-void
.end method

.method public dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-super {p0, p1, p2, p3, p4}, Lhx;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    iget-object p2, p0, Lf8;->mTask:Le8;

    const-string p4, " waiting="

    if-eqz p2, :cond_0

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "mTask="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Lf8;->mTask:Le8;

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Lf8;->mTask:Le8;

    iget-boolean p2, p2, Le8;->i:Z

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Z)V

    :cond_0
    iget-object p2, p0, Lf8;->mCancellingTask:Le8;

    if-eqz p2, :cond_1

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "mCancellingTask="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Lf8;->mCancellingTask:Le8;

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Lf8;->mCancellingTask:Le8;

    iget-boolean p2, p2, Le8;->i:Z

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Z)V

    :cond_1
    iget-wide v0, p0, Lf8;->mUpdateThrottle:J

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-eqz p2, :cond_3

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p1, "mUpdateThrottle="

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-wide p1, p0, Lf8;->mUpdateThrottle:J

    const-wide/16 v0, 0x3e8

    div-long/2addr p1, v0

    invoke-static {p1, p2}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p1, " mLastLoadCompleteTime="

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-wide p1, p0, Lf8;->mLastLoadCompleteTime:J

    const-wide/16 v2, -0x2710

    cmp-long p1, p1, v2

    if-nez p1, :cond_2

    const-string p0, "--"

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "-"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lf8;->mLastLoadCompleteTime:J

    sub-long/2addr v2, v4

    div-long/2addr v2, v0

    invoke-static {v2, v3}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {p3, p0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/io/PrintWriter;->println()V

    :cond_3
    return-void
.end method

.method public executePendingTask()V
    .locals 8

    iget-object v0, p0, Lf8;->mCancellingTask:Le8;

    if-nez v0, :cond_6

    iget-object v0, p0, Lf8;->mTask:Le8;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lf8;->mTask:Le8;

    iget-boolean v0, v0, Le8;->i:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lf8;->mTask:Le8;

    const/4 v1, 0x0

    iput-boolean v1, v0, Le8;->i:Z

    iget-object v0, p0, Lf8;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lf8;->mTask:Le8;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    iget-wide v0, p0, Lf8;->mUpdateThrottle:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    if-lez v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lf8;->mLastLoadCompleteTime:J

    iget-wide v6, p0, Lf8;->mUpdateThrottle:J

    add-long/2addr v4, v6

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    iget-object v0, p0, Lf8;->mTask:Le8;

    iput-boolean v1, v0, Le8;->i:Z

    iget-object v0, p0, Lf8;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lf8;->mTask:Le8;

    iget-wide v2, p0, Lf8;->mLastLoadCompleteTime:J

    iget-wide v4, p0, Lf8;->mUpdateThrottle:J

    add-long/2addr v2, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    iget-object v0, p0, Lf8;->mExecutor:Ljava/util/concurrent/Executor;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lf8;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    iput-object v0, p0, Lf8;->mExecutor:Ljava/util/concurrent/Executor;

    :cond_2
    iget-object v0, p0, Lf8;->mTask:Le8;

    iget-object p0, p0, Lf8;->mExecutor:Ljava/util/concurrent/Executor;

    iget v2, v0, Le8;->d:I

    const/4 v3, 0x2

    if-eq v2, v1, :cond_5

    iget p0, v0, Le8;->d:I

    invoke-static {p0}, Lae0;->q(I)I

    move-result p0

    if-eq p0, v1, :cond_4

    if-eq p0, v3, :cond_3

    const-string p0, "We should never reach this state"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void

    :cond_3
    const-string p0, "Cannot execute task: the task has already been executed (a task can be executed only once)"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void

    :cond_4
    const-string p0, "Cannot execute task: the task is already running."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void

    :cond_5
    iput v3, v0, Le8;->d:I

    iget-object v0, v0, Le8;->c:Lo00;

    invoke-interface {p0, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_6
    return-void
.end method

.method public getExecutor()Ljava/util/concurrent/Executor;
    .locals 0

    sget-object p0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public isLoadInBackgroundCanceled()Z
    .locals 0

    iget-object p0, p0, Lf8;->mCancellingTask:Le8;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract loadInBackground()Ljava/lang/Object;
.end method

.method public onCancelLoad()Z
    .locals 5

    iget-object v0, p0, Lf8;->mTask:Le8;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lhx;->isStarted()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lhx;->onContentChanged()V

    :cond_0
    iget-object v0, p0, Lf8;->mCancellingTask:Le8;

    iget-object v2, p0, Lf8;->mTask:Le8;

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    iget-boolean v0, v2, Le8;->i:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lf8;->mTask:Le8;

    iput-boolean v1, v0, Le8;->i:Z

    iget-object v0, p0, Lf8;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lf8;->mTask:Le8;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    iput-object v3, p0, Lf8;->mTask:Le8;

    return v1

    :cond_2
    iget-boolean v0, v2, Le8;->i:Z

    iget-object v2, p0, Lf8;->mTask:Le8;

    if-eqz v0, :cond_3

    iput-boolean v1, v2, Le8;->i:Z

    iget-object v0, p0, Lf8;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lf8;->mTask:Le8;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v3, p0, Lf8;->mTask:Le8;

    return v1

    :cond_3
    iget-object v0, v2, Le8;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, v2, Le8;->c:Lo00;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v1, p0, Lf8;->mTask:Le8;

    iput-object v1, p0, Lf8;->mCancellingTask:Le8;

    invoke-virtual {p0}, Lf8;->cancelLoadInBackground()V

    :cond_4
    iput-object v3, p0, Lf8;->mTask:Le8;

    return v0

    :cond_5
    return v1
.end method

.method public onCanceled(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    return-void
.end method

.method public onForceLoad()V
    .locals 1

    invoke-virtual {p0}, Lhx;->cancelLoad()Z

    new-instance v0, Le8;

    invoke-direct {v0, p0}, Le8;-><init>(Lf8;)V

    iput-object v0, p0, Lf8;->mTask:Le8;

    invoke-virtual {p0}, Lf8;->executePendingTask()V

    return-void
.end method

.method public onLoadInBackground()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0}, Lf8;->loadInBackground()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public setUpdateThrottle(J)V
    .locals 2

    iput-wide p1, p0, Lf8;->mUpdateThrottle:J

    const-wide/16 v0, 0x0

    cmp-long p1, p1, v0

    if-eqz p1, :cond_0

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lf8;->mHandler:Landroid/os/Handler;

    :cond_0
    return-void
.end method
