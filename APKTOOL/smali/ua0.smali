.class public final Lua0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lhv;
.implements Ljava/io/Serializable;


# static fields
.field public static final synthetic f:J


# instance fields
.field public volatile c:Lgr;

.field public volatile d:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, Ld8;->a:Lsun/misc/Unsafe;

    const-class v1, Lua0;

    const-string v2, "d"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v0

    sput-wide v0, Lua0;->f:J

    return-void
.end method


# virtual methods
.method public final getValue()Ljava/lang/Object;
    .locals 7

    iget-object v0, p0, Lua0;->d:Ljava/lang/Object;

    sget-object v5, Lk3;->I:Lk3;

    if-eq v0, v5, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Lua0;->c:Lgr;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lgr;->a()Ljava/lang/Object;

    move-result-object v6

    :goto_0
    sget-object v1, Ld8;->a:Lsun/misc/Unsafe;

    sget-wide v3, Lua0;->f:J

    move-object v2, p0

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    iput-object p0, v2, Lua0;->c:Lgr;

    return-object v6

    :cond_1
    invoke-virtual {v1, v2, v3, v4}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, v5, :cond_2

    goto :goto_1

    :cond_2
    move-object p0, v2

    goto :goto_0

    :cond_3
    move-object v2, p0

    :goto_1
    iget-object p0, v2, Lua0;->d:Ljava/lang/Object;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lua0;->d:Ljava/lang/Object;

    sget-object v1, Lk3;->I:Lk3;

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lua0;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "Lazy value not initialized yet."

    return-object p0
.end method
