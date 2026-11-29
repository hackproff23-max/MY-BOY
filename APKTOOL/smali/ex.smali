.class public abstract Lex;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final k:Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Lta0;

.field public c:I

.field public d:Z

.field public volatile e:Ljava/lang/Object;

.field public volatile f:Ljava/lang/Object;

.field public g:I

.field public h:Z

.field public i:Z

.field public final j:Li8;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lex;->k:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lex;->a:Ljava/lang/Object;

    new-instance v0, Lta0;

    invoke-direct {v0}, Lta0;-><init>()V

    iput-object v0, p0, Lex;->b:Lta0;

    const/4 v0, 0x0

    iput v0, p0, Lex;->c:I

    sget-object v0, Lex;->k:Ljava/lang/Object;

    iput-object v0, p0, Lex;->f:Ljava/lang/Object;

    new-instance v1, Li8;

    const/16 v2, 0x9

    invoke-direct {v1, p0, v2}, Li8;-><init>(Ljava/lang/Object;I)V

    iput-object v1, p0, Lex;->j:Li8;

    iput-object v0, p0, Lex;->e:Ljava/lang/Object;

    const/4 v0, -0x1

    iput v0, p0, Lex;->g:I

    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lp7;->U()Lp7;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    const-string v0, "Cannot invoke "

    const-string v1, " on a background thread"

    invoke-static {v0, p0, v1}, Lae0;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final b(Ldx;)V
    .locals 2

    iget-boolean v0, p1, Ldx;->d:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ldx;->e()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Ldx;->a(Z)V

    return-void

    :cond_1
    iget v0, p1, Ldx;->f:I

    iget v1, p0, Lex;->g:I

    if-lt v0, v1, :cond_2

    :goto_0
    return-void

    :cond_2
    iput v1, p1, Ldx;->f:I

    iget-object p1, p1, Ldx;->c:Ll20;

    iget-object p0, p0, Lex;->e:Ljava/lang/Object;

    invoke-interface {p1, p0}, Ll20;->p(Ljava/lang/Object;)V

    return-void
.end method

.method public final c(Ldx;)V
    .locals 4

    iget-boolean v0, p0, Lex;->h:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iput-boolean v1, p0, Lex;->i:Z

    return-void

    :cond_0
    iput-boolean v1, p0, Lex;->h:Z

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lex;->i:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0, p1}, Lex;->b(Ldx;)V

    const/4 p1, 0x0

    goto :goto_0

    :cond_2
    new-instance v1, Lra0;

    iget-object v2, p0, Lex;->b:Lta0;

    invoke-direct {v1, v2}, Lra0;-><init>(Lta0;)V

    iget-object v2, v2, Lta0;->f:Ljava/util/WeakHashMap;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1, v3}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    invoke-virtual {v1}, Lra0;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Lra0;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldx;

    invoke-virtual {p0, v2}, Lex;->b(Ldx;)V

    iget-boolean v2, p0, Lex;->i:Z

    if-eqz v2, :cond_3

    :cond_4
    :goto_0
    iget-boolean v1, p0, Lex;->i:Z

    if-nez v1, :cond_1

    iput-boolean v0, p0, Lex;->h:Z

    return-void
.end method

.method public final d(Luv;Ll20;)V
    .locals 2

    const-string v0, "observe"

    invoke-static {v0}, Lex;->a(Ljava/lang/String;)V

    invoke-interface {p1}, Luv;->getLifecycle()Lpv;

    move-result-object v0

    check-cast v0, Lxv;

    iget-object v0, v0, Lxv;->g:Lov;

    sget-object v1, Lov;->c:Lov;

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Lcx;

    invoke-direct {v0, p0, p1, p2}, Lcx;-><init>(Lex;Luv;Ll20;)V

    iget-object p0, p0, Lex;->b:Lta0;

    invoke-virtual {p0, p2, v0}, Lta0;->a(Ljava/lang/Object;Ldx;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldx;

    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Ldx;->c(Luv;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const-string p0, "Cannot add the same observer with different lifecycles"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-void

    :cond_2
    :goto_0
    if-eqz p0, :cond_3

    :goto_1
    return-void

    :cond_3
    invoke-interface {p1}, Luv;->getLifecycle()Lpv;

    move-result-object p0

    invoke-virtual {p0, v0}, Lpv;->a(Ltv;)V

    return-void
.end method

.method public e()V
    .locals 0

    return-void
.end method

.method public f()V
    .locals 0

    return-void
.end method

.method public g(Ll20;)V
    .locals 3

    const-string v0, "removeObserver"

    invoke-static {v0}, Lex;->a(Ljava/lang/String;)V

    iget-object p0, p0, Lex;->b:Lta0;

    iget-object v0, p0, Lta0;->f:Ljava/util/WeakHashMap;

    iget-object v1, p0, Lta0;->c:Lqa0;

    :goto_0
    if-eqz v1, :cond_1

    iget-object v2, v1, Lqa0;->c:Ljava/lang/Object;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, v1, Lqa0;->f:Lqa0;

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p1, 0x0

    if-nez v1, :cond_2

    goto :goto_5

    :cond_2
    iget v2, p0, Lta0;->g:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lta0;->g:I

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lsa0;

    invoke-virtual {v2, v1}, Lsa0;->a(Lqa0;)V

    goto :goto_2

    :cond_3
    iget-object v0, v1, Lqa0;->g:Lqa0;

    iget-object v2, v1, Lqa0;->f:Lqa0;

    if-eqz v0, :cond_4

    iput-object v2, v0, Lqa0;->f:Lqa0;

    goto :goto_3

    :cond_4
    iput-object v2, p0, Lta0;->c:Lqa0;

    :goto_3
    iget-object v2, v1, Lqa0;->f:Lqa0;

    if-eqz v2, :cond_5

    iput-object v0, v2, Lqa0;->g:Lqa0;

    goto :goto_4

    :cond_5
    iput-object v0, p0, Lta0;->d:Lqa0;

    :goto_4
    iput-object p1, v1, Lqa0;->f:Lqa0;

    iput-object p1, v1, Lqa0;->g:Lqa0;

    iget-object p1, v1, Lqa0;->d:Ldx;

    :goto_5
    if-nez p1, :cond_6

    return-void

    :cond_6
    invoke-virtual {p1}, Ldx;->b()V

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Ldx;->a(Z)V

    return-void
.end method

.method public abstract h(Ljava/lang/Object;)V
.end method
