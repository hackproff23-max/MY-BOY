.class public final Lih;
.super Lsm;
.source "MyBoy"

# interfaces
.implements Ljava/util/concurrent/Executor;


# static fields
.field public static final f:Lih;

.field public static final g:Lgg;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lih;

    invoke-direct {v0}, Lgg;-><init>()V

    sput-object v0, Lih;->f:Lih;

    sget-object v0, Lal0;->f:Lal0;

    sget v1, Lzg0;->a:I

    const/16 v2, 0x40

    if-ge v2, v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    const/16 v2, 0xc

    const-string v3, "kotlinx.coroutines.io.parallelism"

    invoke-static {v1, v2, v3}, Lhu;->S(IILjava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lal0;->v(I)Lgg;

    move-result-object v0

    sput-object v0, Lih;->g:Lgg;

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 1

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot be invoked on Dispatchers.IO"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final execute(Ljava/lang/Runnable;)V
    .locals 1

    sget-object v0, Lol;->c:Lol;

    invoke-virtual {p0, v0, p1}, Lih;->t(Ldg;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final t(Ldg;Ljava/lang/Runnable;)V
    .locals 0

    sget-object p0, Lih;->g:Lgg;

    invoke-virtual {p0, p1, p2}, Lgg;->t(Ldg;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    const-string p0, "Dispatchers.IO"

    return-object p0
.end method
