.class public abstract Ljx;
.super Ljava/lang/Object;
.source "MyBoy"


# direct methods
.method public static a(Luv;)Lnx;
    .locals 2

    new-instance v0, Lnx;

    move-object v1, p0

    check-cast v1, Lfn0;

    invoke-interface {v1}, Lfn0;->getViewModelStore()Len0;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lnx;-><init>(Luv;Len0;)V

    return-object v0
.end method
