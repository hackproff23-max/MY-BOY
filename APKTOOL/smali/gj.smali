.class public final Lgj;
.super Lqu;
.source "MyBoy"


# instance fields
.field public final i:Lej;


# direct methods
.method public constructor <init>(Lej;)V
    .locals 0

    invoke-direct {p0}, Lux;-><init>()V

    iput-object p1, p0, Lgj;->i:Lej;

    return-void
.end method


# virtual methods
.method public final l()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final m(Ljava/lang/Throwable;)V
    .locals 0

    iget-object p0, p0, Lgj;->i:Lej;

    invoke-interface {p0}, Lej;->a()V

    return-void
.end method
