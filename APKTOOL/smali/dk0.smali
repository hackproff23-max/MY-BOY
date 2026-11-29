.class public final Ldk0;
.super Lrf;
.source "MyBoy"


# instance fields
.field public synthetic I:Ljava/lang/Object;

.field public final synthetic J:Lhk0;

.field public K:I

.field public g:Ln40;

.field public i:Ljava/lang/String;

.field public j:[Ljava/lang/String;

.field public o:I

.field public p:I

.field public q:I


# direct methods
.method public constructor <init>(Lhk0;Lrf;)V
    .locals 0

    iput-object p1, p0, Ldk0;->J:Lhk0;

    invoke-direct {p0, p2}, Lrf;-><init>(Lqf;)V

    return-void
.end method


# virtual methods
.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Ldk0;->I:Ljava/lang/Object;

    iget p1, p0, Ldk0;->K:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ldk0;->K:I

    const/4 p1, 0x0

    const/4 v0, 0x0

    iget-object v1, p0, Ldk0;->J:Lhk0;

    invoke-virtual {v1, p1, v0, p0}, Lhk0;->c(Lbj0;ILrf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
