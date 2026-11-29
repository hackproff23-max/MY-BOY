.class public final Lu7;
.super Ljava/util/AbstractSet;
.source "MyBoy"


# instance fields
.field public final synthetic c:Lz7;


# direct methods
.method public constructor <init>(Lz7;)V
    .locals 0

    iput-object p1, p0, Lu7;->c:Lz7;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 1

    new-instance v0, Lx7;

    iget-object p0, p0, Lu7;->c:Lz7;

    invoke-direct {v0, p0}, Lx7;-><init>(Lz7;)V

    return-object v0
.end method

.method public final size()I
    .locals 0

    iget-object p0, p0, Lu7;->c:Lz7;

    iget p0, p0, Lkd0;->f:I

    return p0
.end method
