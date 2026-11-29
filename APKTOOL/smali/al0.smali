.class public final Lal0;
.super Lgg;
.source "MyBoy"


# static fields
.field public static final f:Lal0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lal0;

    invoke-direct {v0}, Lgg;-><init>()V

    sput-object v0, Lal0;->f:Lal0;

    return-void
.end method


# virtual methods
.method public final t(Ldg;Ljava/lang/Runnable;)V
    .locals 0

    sget-object p0, Lsh;->g:Lsh;

    const/4 p1, 0x1

    iget-object p0, p0, Lsh;->f:Llg;

    invoke-virtual {p0, p2, p1}, Llg;->f(Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    const-string p0, "Dispatchers.IO"

    return-object p0
.end method

.method public final v(I)Lgg;
    .locals 1

    invoke-static {p1}, Lch;->g(I)V

    sget v0, Lgh0;->d:I

    if-lt p1, v0, :cond_0

    return-object p0

    :cond_0
    invoke-super {p0, p1}, Lgg;->v(I)Lgg;

    move-result-object p0

    return-object p0
.end method
