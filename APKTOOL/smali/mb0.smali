.class public final Lmb0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ldn0;


# instance fields
.field public final c:Landroid/app/Application;

.field public final d:Lcn0;

.field public final f:Landroid/os/Bundle;

.field public final g:Lpv;

.field public final i:Lhb0;


# direct methods
.method public constructor <init>(Landroid/app/Application;Llb0;Landroid/os/Bundle;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p2}, Llb0;->getSavedStateRegistry()Lhb0;

    move-result-object v0

    iput-object v0, p0, Lmb0;->i:Lhb0;

    invoke-interface {p2}, Luv;->getLifecycle()Lpv;

    move-result-object p2

    iput-object p2, p0, Lmb0;->g:Lpv;

    iput-object p3, p0, Lmb0;->f:Landroid/os/Bundle;

    iput-object p1, p0, Lmb0;->c:Landroid/app/Application;

    if-eqz p1, :cond_0

    sget-object p2, Lcn0;->i:Lcn0;

    if-nez p2, :cond_1

    new-instance p2, Lcn0;

    invoke-direct {p2, p1}, Lcn0;-><init>(Landroid/app/Application;)V

    sput-object p2, Lcn0;->i:Lcn0;

    goto :goto_0

    :cond_0
    new-instance p2, Lcn0;

    const/4 p1, 0x0

    invoke-direct {p2, p1}, Lcn0;-><init>(Landroid/app/Application;)V

    :cond_1
    :goto_0
    iput-object p2, p0, Lmb0;->d:Lcn0;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Class;)Lan0;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0, p1}, Lmb0;->b(Ljava/lang/String;Ljava/lang/Class;)Lan0;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "Local and anonymous classes can not be ViewModels"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final b(Ljava/lang/String;Ljava/lang/Class;)Lan0;
    .locals 9

    iget-object v0, p0, Lmb0;->g:Lpv;

    if-eqz v0, :cond_b

    const-class v1, Ll3;

    invoke-virtual {v1, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v2, p0, Lmb0;->c:Landroid/app/Application;

    if-eqz v2, :cond_0

    sget-object v2, Lnb0;->a:Ljava/util/List;

    invoke-static {p2, v2}, Lnb0;->a(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    goto :goto_0

    :cond_0
    sget-object v2, Lnb0;->b:Ljava/util/List;

    invoke-static {p2, v2}, Lnb0;->a(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    :goto_0
    if-nez v2, :cond_3

    iget-object p1, p0, Lmb0;->c:Landroid/app/Application;

    if-eqz p1, :cond_1

    iget-object p0, p0, Lmb0;->d:Lcn0;

    invoke-virtual {p0, p2}, Lcn0;->a(Ljava/lang/Class;)Lan0;

    move-result-object p0

    return-object p0

    :cond_1
    sget-object p0, Lb60;->f:Lb60;

    if-nez p0, :cond_2

    new-instance p0, Lb60;

    const/16 p1, 0x11

    invoke-direct {p0, p1}, Lb60;-><init>(I)V

    sput-object p0, Lb60;->f:Lb60;

    :cond_2
    invoke-virtual {p0, p2}, Lb60;->a(Ljava/lang/Class;)Lan0;

    move-result-object p0

    return-object p0

    :cond_3
    iget-object v3, p0, Lmb0;->i:Lhb0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, p0, Lmb0;->f:Landroid/os/Bundle;

    invoke-virtual {v3, p1}, Lhb0;->a(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v5

    if-nez v5, :cond_4

    goto :goto_1

    :cond_4
    move-object v4, v5

    :goto_1
    if-nez v4, :cond_5

    new-instance v4, Lab0;

    invoke-direct {v4}, Lab0;-><init>()V

    goto :goto_3

    :cond_5
    const-class v5, Lab0;

    invoke-virtual {v5}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    invoke-virtual {v4}, Landroid/os/BaseBundle;->size()I

    move-result v5

    new-instance v6, Liy;

    invoke-direct {v6, v5}, Liy;-><init>(I)V

    invoke-virtual {v4}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4, v7}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Liy;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_6
    invoke-virtual {v6}, Liy;->b()Liy;

    move-result-object v4

    new-instance v5, Lab0;

    invoke-direct {v5, v4}, Lab0;-><init>(Liy;)V

    move-object v4, v5

    :goto_3
    new-instance v5, Lbb0;

    invoke-direct {v5, p1, v4}, Lbb0;-><init>(Ljava/lang/String;Lab0;)V

    invoke-virtual {v5, v3, v0}, Lbb0;->f(Lhb0;Lpv;)V

    move-object p1, v0

    check-cast p1, Lxv;

    iget-object p1, p1, Lxv;->g:Lov;

    sget-object v6, Lov;->d:Lov;

    const/4 v7, 0x1

    if-eq p1, v6, :cond_8

    sget-object v6, Lov;->g:Lov;

    invoke-virtual {p1, v6}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result p1

    if-ltz p1, :cond_7

    goto :goto_4

    :cond_7
    new-instance p1, Lrh;

    invoke-direct {p1, v7, v0, v3}, Lrh;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lpv;->a(Ltv;)V

    goto :goto_5

    :cond_8
    :goto_4
    invoke-virtual {v3}, Lhb0;->d()V

    :goto_5
    const/4 p1, 0x0

    if-eqz v1, :cond_9

    iget-object p0, p0, Lmb0;->c:Landroid/app/Application;

    if-eqz p0, :cond_9

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, p1

    aput-object v4, v0, v7

    invoke-static {p2, v2, v0}, Lnb0;->b(Ljava/lang/Class;Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Lan0;

    move-result-object p0

    goto :goto_6

    :cond_9
    new-array p0, v7, [Ljava/lang/Object;

    aput-object v4, p0, p1

    invoke-static {p2, v2, p0}, Lnb0;->b(Ljava/lang/Class;Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Lan0;

    move-result-object p0

    :goto_6
    const-string p1, "androidx.lifecycle.savedstate.vm.tag"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, p0, Lan0;->a:Lbn0;

    iget-boolean v0, p2, Lbn0;->d:Z

    if-eqz v0, :cond_a

    invoke-static {v5}, Lbn0;->a(Ljava/lang/AutoCloseable;)V

    return-object p0

    :cond_a
    iget-object v0, p2, Lbn0;->a:Lb60;

    monitor-enter v0

    :try_start_0
    iget-object p2, p2, Lbn0;->b:Ljava/util/LinkedHashMap;

    invoke-interface {p2, p1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/AutoCloseable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    invoke-static {p1}, Lbn0;->a(Ljava/lang/AutoCloseable;)V

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_b
    const-string p0, "SavedStateViewModelFactory constructed with empty constructor supports only calls to create(modelClass: Class<T>, extras: CreationExtras)."

    invoke-static {p0}, Lq;->o(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final d(Ljava/lang/Class;Ld10;)Lan0;
    .locals 4

    sget-object v0, Lmk0;->m:Lb60;

    iget-object v1, p2, Lsg;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    sget-object v3, Llq0;->k:Lb60;

    invoke-virtual {v1, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3

    sget-object v3, Llq0;->l:Lb60;

    invoke-virtual {v1, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3

    sget-object v0, Lcn0;->j:Lb60;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Application;

    const-class v1, Ll3;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    sget-object v2, Lnb0;->a:Ljava/util/List;

    invoke-static {p1, v2}, Lnb0;->a(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    goto :goto_0

    :cond_0
    sget-object v2, Lnb0;->b:Ljava/util/List;

    invoke-static {p1, v2}, Lnb0;->a(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    :goto_0
    if-nez v2, :cond_1

    iget-object p0, p0, Lmb0;->d:Lcn0;

    invoke-virtual {p0, p1, p2}, Lcn0;->d(Ljava/lang/Class;Ld10;)Lan0;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    invoke-static {p2}, Llq0;->l(Ld10;)Lab0;

    move-result-object p2

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v3

    aput-object p2, v1, p0

    invoke-static {p1, v2, v1}, Lnb0;->b(Ljava/lang/Class;Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Lan0;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-static {p2}, Llq0;->l(Ld10;)Lab0;

    move-result-object p2

    new-array p0, p0, [Ljava/lang/Object;

    aput-object p2, p0, v3

    invoke-static {p1, v2, p0}, Lnb0;->b(Ljava/lang/Class;Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Lan0;

    move-result-object p0

    return-object p0

    :cond_3
    iget-object p2, p0, Lmb0;->g:Lpv;

    if-eqz p2, :cond_4

    invoke-virtual {p0, v0, p1}, Lmb0;->b(Ljava/lang/String;Ljava/lang/Class;)Lan0;

    move-result-object p0

    return-object p0

    :cond_4
    const-string p0, "SAVED_STATE_REGISTRY_OWNER_KEY andVIEW_MODEL_STORE_OWNER_KEY must be provided in the creation extras tosuccessfully create a ViewModel."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-object v2

    :cond_5
    const-string p0, "VIEW_MODEL_KEY must always be provided by ViewModelProvider"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-object v2
.end method

.method public final f(Lpb;Ld10;)Lan0;
    .locals 0

    iget-object p1, p1, Lpb;->a:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, p1, p2}, Lmb0;->d(Ljava/lang/Class;Ld10;)Lan0;

    move-result-object p0

    return-object p0
.end method
