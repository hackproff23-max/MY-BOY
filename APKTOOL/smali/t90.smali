.class public abstract Lt90;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public a:Lnf;

.field public b:Ljava/util/concurrent/Executor;

.field public c:Lv4;

.field public d:Lii;

.field public e:Lju;

.field public final f:Lm90;

.field public g:Z

.field public final h:Ljava/lang/ThreadLocal;

.field public final i:Ljava/util/LinkedHashMap;

.field public j:Z


# direct methods
.method public constructor <init>()V
    .locals 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lm90;

    new-instance v1, Lw20;

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v2, 0x0

    const-class v4, Lt90;

    const-string v5, "onClosed"

    const-string v6, "onClosed()V"

    move-object v3, p0

    invoke-direct/range {v1 .. v8}, Lw20;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-direct {v0, v1}, Lm90;-><init>(Lw20;)V

    iput-object v0, v3, Lt90;->f:Lm90;

    new-instance p0, Ljava/lang/ThreadLocal;

    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object p0, v3, Lt90;->h:Ljava/lang/ThreadLocal;

    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p0, v3, Lt90;->i:Ljava/util/LinkedHashMap;

    const/4 p0, 0x1

    iput-boolean p0, v3, Lt90;->j:Z

    return-void
.end method


# virtual methods
.method public abstract a()Lju;
.end method

.method public b()Lsk;
    .locals 0

    new-instance p0, Lc20;

    invoke-direct {p0}, Lc20;-><init>()V

    throw p0
.end method

.method public c(Ljava/util/LinkedHashMap;)Ljava/util/List;
    .locals 0

    sget-object p0, Lql;->c:Lql;

    return-object p0
.end method

.method public final d()Lju;
    .locals 0

    iget-object p0, p0, Lt90;->e:Lju;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "internalTracker"

    invoke-static {p0}, Lhu;->U(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public e()Ljava/util/Set;
    .locals 0

    sget-object p0, Lsl;->c:Lsl;

    return-object p0
.end method

.method public f()Ljava/util/Map;
    .locals 0

    sget-object p0, Lrl;->c:Lrl;

    return-object p0
.end method

.method public final g()Z
    .locals 0

    iget-object p0, p0, Lt90;->d:Lii;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lii;->g:Ljava/lang/Object;

    check-cast p0, Lhg0;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const-string p0, "connectionManager"

    invoke-static {p0}, Lhu;->U(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final h()Z
    .locals 2

    invoke-virtual {p0}, Lt90;->i()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lt90;->d:Lii;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lii;->g:Ljava/lang/Object;

    check-cast p0, Lhg0;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lhg0;->r()Lxq;

    move-result-object p0

    invoke-virtual {p0}, Lxq;->j()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_0
    const-string p0, "Cannot return a SupportSQLiteOpenHelper since no SupportSQLiteOpenHelper.Factory was configured with Room."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return v1

    :cond_1
    const-string p0, "connectionManager"

    invoke-static {p0}, Lhu;->U(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_2
    return v1
.end method

.method public final i()Z
    .locals 0

    iget-object p0, p0, Lt90;->d:Lii;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lii;->h:Ljava/lang/Object;

    check-cast p0, Lxq;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lxq;->isOpen()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const-string p0, "connectionManager"

    invoke-static {p0}, Lhu;->U(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final j(ZLwr;Lrf;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lt90;->d:Lii;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lii;->f:Ljava/lang/Object;

    check-cast p0, Ltd;

    invoke-interface {p0, p1, p2, p3}, Ltd;->i(ZLwr;Lrf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "connectionManager"

    invoke-static {p0}, Lhu;->U(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
