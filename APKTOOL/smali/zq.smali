.class public final Lzq;
.super Ljava/lang/RuntimeException;
.source "MyBoy"


# instance fields
.field public final c:Lar;

.field public final d:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Lar;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    iput-object p1, p0, Lzq;->c:Lar;

    iput-object p2, p0, Lzq;->d:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final getCause()Ljava/lang/Throwable;
    .locals 0

    iget-object p0, p0, Lzq;->d:Ljava/lang/Throwable;

    return-object p0
.end method
