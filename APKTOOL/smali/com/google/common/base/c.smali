.class public final synthetic Lcom/google/common/base/c;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lcom/google/common/base/Supplier;


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 0

    invoke-static {}, Lcom/google/common/base/Suppliers$NonSerializableMemoizingSupplier;->a()Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method
