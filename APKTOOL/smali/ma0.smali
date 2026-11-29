.class public final synthetic Lma0;
.super Lfs;
.source "MyBoy"

# interfaces
.implements Lxr;


# static fields
.field public static final q:Lma0;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lma0;

    const-string v4, "emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;"

    const/4 v5, 0x0

    const/4 v1, 0x3

    const-class v2, Leo;

    const-string v3, "emit"

    invoke-direct/range {v0 .. v5}, Lfs;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lma0;->q:Lma0;

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Leo;

    check-cast p3, Lqf;

    invoke-interface {p1, p2, p3}, Leo;->k(Ljava/lang/Object;Lqf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
