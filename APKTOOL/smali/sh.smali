.class public final Lsh;
.super Lsm;
.source "MyBoy"


# static fields
.field public static final g:Lsh;


# instance fields
.field public f:Llg;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lsh;

    sget v2, Lgh0;->c:I

    sget v3, Lgh0;->d:I

    sget-wide v4, Lgh0;->e:J

    sget-object v6, Lgh0;->a:Ljava/lang/String;

    invoke-direct {v0}, Lgg;-><init>()V

    new-instance v1, Llg;

    invoke-direct/range {v1 .. v6}, Llg;-><init>(IIJLjava/lang/String;)V

    iput-object v1, v0, Lsh;->f:Llg;

    sput-object v0, Lsh;->g:Lsh;

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 1

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Dispatchers.Default cannot be closed"

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final t(Ldg;Ljava/lang/Runnable;)V
    .locals 0

    iget-object p0, p0, Lsh;->f:Llg;

    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1}, Llg;->f(Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    const-string p0, "Dispatchers.Default"

    return-object p0
.end method
