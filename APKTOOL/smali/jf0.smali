.class public final synthetic Ljf0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/util/stream/DoubleStream;


# direct methods
.method public synthetic constructor <init>(Ljava/util/stream/DoubleStream;I)V
    .locals 0

    iput p2, p0, Ljf0;->c:I

    iput-object p1, p0, Ljf0;->d:Ljava/util/stream/DoubleStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Ljf0;->c:I

    iget-object p0, p0, Ljf0;->d:Ljava/util/stream/DoubleStream;

    invoke-static {p0}, Lze0;->x(Ljava/util/stream/BaseStream;)V

    return-void
.end method
