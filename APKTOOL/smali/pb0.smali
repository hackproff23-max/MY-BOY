.class public Lpb0;
.super Lf;
.source "MyBoy"

# interfaces
.implements Log;


# instance fields
.field public final g:Lqf;


# direct methods
.method public constructor <init>(Lqf;Ldg;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p2, v0}, Lf;-><init>(Ldg;Z)V

    iput-object p1, p0, Lpb0;->g:Lqf;

    return-void
.end method


# virtual methods
.method public final F()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public b(Ljava/lang/Object;)V
    .locals 0

    iget-object p0, p0, Lpb0;->g:Lqf;

    invoke-static {p0}, Lv90;->A(Lqf;)Lqf;

    move-result-object p0

    invoke-static {p1}, Llq0;->H(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lch;->N(Lqf;Ljava/lang/Object;)V

    return-void
.end method

.method public final c()Log;
    .locals 1

    iget-object p0, p0, Lpb0;->g:Lqf;

    instance-of v0, p0, Log;

    if-eqz v0, :cond_0

    check-cast p0, Log;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public g(Ljava/lang/Object;)V
    .locals 0

    iget-object p0, p0, Lpb0;->g:Lqf;

    invoke-static {p1}, Llq0;->H(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p0, p1}, Lqf;->e(Ljava/lang/Object;)V

    return-void
.end method
