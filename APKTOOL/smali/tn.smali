.class public final synthetic Ltn;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lcom/google/common/graph/SuccessorsFunction;


# virtual methods
.method public final successors(Ljava/lang/Object;)Ljava/lang/Iterable;
    .locals 0

    check-cast p1, Ljava/io/File;

    invoke-static {p1}, Lcom/google/common/io/Files;->a(Ljava/io/File;)Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method
