.class public final Ljb;
.super Lqu;
.source "MyBoy"

# interfaces
.implements Lib;


# instance fields
.field public final i:Luu;


# direct methods
.method public constructor <init>(Luu;)V
    .locals 0

    invoke-direct {p0}, Lux;-><init>()V

    iput-object p1, p0, Ljb;->i:Luu;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Throwable;)Z
    .locals 0

    invoke-virtual {p0}, Lqu;->k()Luu;

    move-result-object p0

    invoke-virtual {p0, p1}, Luu;->q(Ljava/lang/Throwable;)Z

    move-result p0

    return p0
.end method

.method public final l()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final m(Ljava/lang/Throwable;)V
    .locals 0

    iget-object p1, p0, Ljb;->i:Luu;

    invoke-virtual {p0}, Lqu;->k()Luu;

    move-result-object p0

    invoke-virtual {p1, p0}, Luu;->m(Ljava/lang/Object;)Z

    return-void
.end method
