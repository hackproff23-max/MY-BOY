.class public final Lj8;
.super Luj0;
.source "MyBoy"


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Luj0;-><init>()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Luj0;->k(I)V

    new-instance v1, Lcn;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lcn;-><init>(I)V

    invoke-virtual {p0, v1}, Luj0;->f(Lmj0;)V

    new-instance v1, Lab;

    invoke-direct {v1}, Lmj0;-><init>()V

    invoke-virtual {p0, v1}, Luj0;->f(Lmj0;)V

    new-instance v1, Lcn;

    invoke-direct {v1, v0}, Lcn;-><init>(I)V

    invoke-virtual {p0, v1}, Luj0;->f(Lmj0;)V

    return-void
.end method
