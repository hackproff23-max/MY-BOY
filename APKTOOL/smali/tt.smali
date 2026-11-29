.class public final Ltt;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lut;


# instance fields
.field public final c:Lz10;


# direct methods
.method public constructor <init>(Lz10;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltt;->c:Lz10;

    return-void
.end method


# virtual methods
.method public final c()Lz10;
    .locals 0

    iget-object p0, p0, Ltt;->c:Lz10;

    return-object p0
.end method

.method public final isActive()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
