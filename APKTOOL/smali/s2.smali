.class public final Ls2;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lpv;

.field public final b:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lpv;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls2;->a:Lpv;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ls2;->b:Ljava/util/ArrayList;

    return-void
.end method
