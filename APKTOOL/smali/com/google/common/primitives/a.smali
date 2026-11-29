.class public final synthetic Lcom/google/common/primitives/a;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/security/PrivilegedExceptionAction;


# virtual methods
.method public final run()Ljava/lang/Object;
    .locals 0

    invoke-static {}, Lcom/google/common/primitives/UnsignedBytes$LexicographicalComparatorHolder$UnsafeComparator;->a()Lsun/misc/Unsafe;

    move-result-object p0

    return-object p0
.end method
