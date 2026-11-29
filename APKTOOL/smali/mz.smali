.class public final Lmz;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lpv;

.field public b:Lsv;


# direct methods
.method public constructor <init>(Lpv;Lsv;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmz;->a:Lpv;

    iput-object p2, p0, Lmz;->b:Lsv;

    invoke-virtual {p1, p2}, Lpv;->a(Ltv;)V

    return-void
.end method
