.class public final Lwd;
.super Lrf;
.source "MyBoy"


# instance fields
.field public I:Lk3;

.field public synthetic J:Ljava/lang/Object;

.field public final synthetic K:Lyd;

.field public L:I

.field public g:Z

.field public i:Ljava/lang/Object;

.field public j:Ljava/lang/Object;

.field public o:Lz70;

.field public p:Ldg;

.field public q:Lz70;


# direct methods
.method public constructor <init>(Lyd;Lrf;)V
    .locals 0

    iput-object p1, p0, Lwd;->K:Lyd;

    invoke-direct {p0, p2}, Lrf;-><init>(Lqf;)V

    return-void
.end method


# virtual methods
.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Lwd;->J:Ljava/lang/Object;

    iget p1, p0, Lwd;->L:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lwd;->L:I

    const/4 p1, 0x0

    const/4 v0, 0x0

    iget-object v1, p0, Lwd;->K:Lyd;

    invoke-virtual {v1, p1, v0, p0}, Lyd;->i(ZLwr;Lrf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
