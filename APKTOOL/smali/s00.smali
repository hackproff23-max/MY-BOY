.class public final synthetic Ls00;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lcom/google/common/graph/SuccessorsFunction;


# virtual methods
.method public final successors(Ljava/lang/Object;)Ljava/lang/Iterable;
    .locals 0

    check-cast p1, Ljava/nio/file/Path;

    invoke-static {p1}, Lcom/google/common/io/MoreFiles;->a(Ljava/nio/file/Path;)Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method
