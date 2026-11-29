.class public final synthetic Lkz;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lsv;


# instance fields
.field public final synthetic c:Lnz;

.field public final synthetic d:Lov;

.field public final synthetic f:Ld00;


# direct methods
.method public synthetic constructor <init>(Lnz;Lov;Ld00;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkz;->c:Lnz;

    iput-object p2, p0, Lkz;->d:Lov;

    iput-object p3, p0, Lkz;->f:Ld00;

    return-void
.end method


# virtual methods
.method public final d(Luv;Lnv;)V
    .locals 8

    iget-object p1, p0, Lkz;->c:Lnz;

    iget-object v0, p1, Lnz;->a:Ljava/lang/Runnable;

    iget-object v1, p1, Lnz;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object v2, Lnv;->Companion:Llv;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lkz;->d:Lov;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    if-eq v3, v7, :cond_2

    if-eq v3, v6, :cond_1

    if-eq v3, v5, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_0
    sget-object v3, Lnv;->ON_RESUME:Lnv;

    goto :goto_0

    :cond_1
    sget-object v3, Lnv;->ON_START:Lnv;

    goto :goto_0

    :cond_2
    sget-object v3, Lnv;->ON_CREATE:Lnv;

    :goto_0
    iget-object p0, p0, Lkz;->f:Ld00;

    if-ne p2, v3, :cond_3

    invoke-virtual {v1, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_3
    sget-object v3, Lnv;->ON_DESTROY:Lnv;

    if-ne p2, v3, :cond_4

    invoke-virtual {p1, p0}, Lnz;->c(Ld00;)V

    return-void

    :cond_4
    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eq p1, v7, :cond_7

    if-eq p1, v6, :cond_6

    if-eq p1, v5, :cond_5

    goto :goto_1

    :cond_5
    sget-object v4, Lnv;->ON_PAUSE:Lnv;

    goto :goto_1

    :cond_6
    sget-object v4, Lnv;->ON_STOP:Lnv;

    goto :goto_1

    :cond_7
    move-object v4, v3

    :goto_1
    if-ne p2, v4, :cond_8

    invoke-virtual {v1, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_8
    return-void
.end method
