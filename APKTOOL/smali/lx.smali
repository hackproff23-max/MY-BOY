.class public final Llx;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ll20;


# instance fields
.field public final c:Lhx;

.field public final d:Lix;

.field public f:Z


# direct methods
.method public constructor <init>(Lhx;Lix;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Llx;->f:Z

    iput-object p1, p0, Llx;->c:Lhx;

    iput-object p2, p0, Llx;->d:Lix;

    return-void
.end method


# virtual methods
.method public final p(Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Llx;->f:Z

    iget-object v0, p0, Llx;->d:Lix;

    iget-object p0, p0, Llx;->c:Lhx;

    invoke-interface {v0, p0, p1}, Lix;->onLoadFinished(Lhx;Ljava/lang/Object;)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Llx;->d:Lix;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
