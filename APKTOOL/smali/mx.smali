.class public Lmx;
.super Lan0;
.source "MyBoy"


# static fields
.field public static final d:Lk3;


# instance fields
.field public final b:Lie0;

.field public c:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lk3;

    const/16 v1, 0x1c

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    sput-object v0, Lmx;->d:Lk3;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lan0;-><init>()V

    new-instance v0, Lie0;

    invoke-direct {v0}, Lie0;-><init>()V

    iput-object v0, p0, Lmx;->b:Lie0;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lmx;->c:Z

    return-void
.end method


# virtual methods
.method public final b()V
    .locals 8

    iget-object p0, p0, Lmx;->b:Lie0;

    iget v0, p0, Lie0;->f:I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    invoke-virtual {p0, v2}, Lie0;->d(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkx;

    iget-object v4, v3, Lkx;->l:Lhx;

    invoke-virtual {v4}, Lhx;->cancelLoad()Z

    invoke-virtual {v4}, Lhx;->abandon()V

    iget-object v5, v3, Lkx;->n:Llx;

    if-eqz v5, :cond_0

    invoke-virtual {v3, v5}, Lkx;->g(Ll20;)V

    iget-boolean v6, v5, Llx;->f:Z

    if-eqz v6, :cond_0

    iget-object v6, v5, Llx;->d:Lix;

    iget-object v7, v5, Llx;->c:Lhx;

    invoke-interface {v6, v7}, Lix;->onLoaderReset(Lhx;)V

    :cond_0
    invoke-virtual {v4, v3}, Lhx;->unregisterListener(Lgx;)V

    if-eqz v5, :cond_1

    iget-boolean v3, v5, Llx;->f:Z

    :cond_1
    invoke-virtual {v4}, Lhx;->reset()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    iget v0, p0, Lie0;->f:I

    iget-object v2, p0, Lie0;->d:[Ljava/lang/Object;

    move v3, v1

    :goto_1
    if-ge v3, v0, :cond_3

    const/4 v4, 0x0

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    iput v1, p0, Lie0;->f:I

    return-void
.end method
