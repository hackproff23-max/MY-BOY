.class public final Lfg;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lcg;


# instance fields
.field public final c:Lir;

.field public final d:Lcg;


# direct methods
.method public constructor <init>(Lcg;Lir;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lfg;->c:Lir;

    instance-of p2, p1, Lfg;

    if-eqz p2, :cond_0

    check-cast p1, Lfg;

    iget-object p1, p1, Lfg;->d:Lcg;

    :cond_0
    iput-object p1, p0, Lfg;->d:Lcg;

    return-void
.end method


# virtual methods
.method public final a(Lgg;)Lbg;
    .locals 0

    iget-object p0, p0, Lfg;->c:Lir;

    invoke-interface {p0, p1}, Lir;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lbg;

    return-object p0
.end method
