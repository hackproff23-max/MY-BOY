.class public final Li;
.super Lrf;
.source "MyBoy"


# instance fields
.field public g:Lla0;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lx1;

.field public o:I


# direct methods
.method public constructor <init>(Lx1;Lrf;)V
    .locals 0

    iput-object p1, p0, Li;->j:Lx1;

    invoke-direct {p0, p2}, Lrf;-><init>(Lqf;)V

    return-void
.end method


# virtual methods
.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Li;->i:Ljava/lang/Object;

    iget p1, p0, Li;->o:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Li;->o:I

    iget-object p1, p0, Li;->j:Lx1;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lx1;->a(Leo;Lqf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
