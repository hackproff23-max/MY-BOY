.class public final Llo;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lgg0;

.field public final b:Ljava/util/concurrent/Executor;

.field public c:Lue0;

.field public d:Lx1;


# direct methods
.method public constructor <init>(Lgg0;Ljava/util/concurrent/Executor;)V
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llo;->a:Lgg0;

    iput-object p2, p0, Llo;->b:Ljava/util/concurrent/Executor;

    return-void
.end method
