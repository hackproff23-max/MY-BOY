.class public final synthetic Lli;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lmi;

.field public final synthetic d:I

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lmi;ILjava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lli;->c:Lmi;

    iput p2, p0, Lli;->d:I

    iput-object p3, p0, Lli;->f:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lli;->f:Ljava/lang/Object;

    iget-object v1, p0, Lli;->c:Lmi;

    iget-object v1, v1, Lmi;->b:Lc60;

    iget p0, p0, Lli;->d:I

    invoke-interface {v1, p0, v0}, Lc60;->j(ILjava/lang/Object;)V

    return-void
.end method
