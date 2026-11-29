.class public final Lu30;
.super Lrf;
.source "MyBoy"


# instance fields
.field public g:Ljava/lang/String;

.field public i:Lir;

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic o:Lx30;

.field public p:I


# direct methods
.method public constructor <init>(Lx30;Lrf;)V
    .locals 0

    iput-object p1, p0, Lu30;->o:Lx30;

    invoke-direct {p0, p2}, Lrf;-><init>(Lqf;)V

    return-void
.end method


# virtual methods
.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lu30;->j:Ljava/lang/Object;

    iget p1, p0, Lu30;->p:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lu30;->p:I

    iget-object p1, p0, Lu30;->o:Lx30;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, Lx30;->b(Ljava/lang/String;Lir;Lrf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
