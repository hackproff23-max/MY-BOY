.class public final Ldb0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lgb0;


# instance fields
.field public final a:Lhb0;

.field public b:Z

.field public c:Landroid/os/Bundle;

.field public final d:Lvg0;


# direct methods
.method public constructor <init>(Lhb0;Lfn0;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldb0;->a:Lhb0;

    new-instance p1, Lad;

    const/4 v0, 0x5

    invoke-direct {p1, p2, v0}, Lad;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lvg0;

    invoke-direct {p2, p1}, Lvg0;-><init>(Lgr;)V

    iput-object p2, p0, Ldb0;->d:Lvg0;

    return-void
.end method


# virtual methods
.method public final a()Landroid/os/Bundle;
    .locals 6

    const/4 v0, 0x0

    new-array v1, v0, [Lq30;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lq30;

    invoke-static {v1}, Lhu;->e([Lq30;)Landroid/os/Bundle;

    move-result-object v1

    iget-object v2, p0, Ldb0;->c:Landroid/os/Bundle;

    if-eqz v2, :cond_0

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_0
    iget-object v2, p0, Ldb0;->d:Lvg0;

    invoke-virtual {v2}, Lvg0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Leb0;

    iget-object v2, v2, Leb0;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lab0;

    iget-object v3, v3, Lab0;->a:Lcb0;

    iget-object v3, v3, Lcb0;->e:Lbd;

    invoke-virtual {v3}, Lbd;->a()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_0

    :cond_2
    iput-boolean v0, p0, Ldb0;->b:Z

    return-object v1
.end method

.method public final b()V
    .locals 3

    iget-boolean v0, p0, Ldb0;->b:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Ldb0;->a:Lhb0;

    const-string v1, "androidx.lifecycle.internal.SavedStateHandlesProvider"

    invoke-virtual {v0, v1}, Lhb0;->a(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Lq30;

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lq30;

    invoke-static {v1}, Lhu;->e([Lq30;)Landroid/os/Bundle;

    move-result-object v1

    iget-object v2, p0, Ldb0;->c:Landroid/os/Bundle;

    if-eqz v2, :cond_0

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_1
    iput-object v1, p0, Ldb0;->c:Landroid/os/Bundle;

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldb0;->b:Z

    iget-object p0, p0, Ldb0;->d:Lvg0;

    invoke-virtual {p0}, Lvg0;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Leb0;

    :cond_2
    return-void
.end method
