.class public final Lcr;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lhg0;


# instance fields
.field public final c:Landroid/content/Context;

.field public final d:Ljava/lang/String;

.field public final f:Lxl;

.field public final g:Lvg0;

.field public i:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lxl;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcr;->c:Landroid/content/Context;

    iput-object p2, p0, Lcr;->d:Ljava/lang/String;

    iput-object p3, p0, Lcr;->f:Lxl;

    new-instance p1, Lad;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Lad;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lvg0;

    invoke-direct {p2, p1}, Lvg0;-><init>(Lgr;)V

    iput-object p2, p0, Lcr;->g:Lvg0;

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 2

    iget-object v0, p0, Lcr;->g:Lvg0;

    iget-object v0, v0, Lvg0;->d:Ljava/lang/Object;

    sget-object v1, Lk3;->I:Lk3;

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcr;->d()Lbr;

    move-result-object p0

    invoke-virtual {p0}, Lbr;->close()V

    :cond_0
    return-void
.end method

.method public final d()Lbr;
    .locals 0

    iget-object p0, p0, Lcr;->g:Lvg0;

    invoke-virtual {p0}, Lvg0;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lbr;

    return-object p0
.end method

.method public final getDatabaseName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcr;->d:Ljava/lang/String;

    return-object p0
.end method

.method public final r()Lxq;
    .locals 1

    invoke-virtual {p0}, Lcr;->d()Lbr;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lbr;->d(Z)Lxq;

    move-result-object p0

    return-object p0
.end method

.method public final setWriteAheadLoggingEnabled(Z)V
    .locals 2

    iget-object v0, p0, Lcr;->g:Lvg0;

    iget-object v0, v0, Lvg0;->d:Ljava/lang/Object;

    sget-object v1, Lk3;->I:Lk3;

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcr;->d()Lbr;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/database/sqlite/SQLiteOpenHelper;->setWriteAheadLoggingEnabled(Z)V

    :cond_0
    iput-boolean p1, p0, Lcr;->i:Z

    return-void
.end method
