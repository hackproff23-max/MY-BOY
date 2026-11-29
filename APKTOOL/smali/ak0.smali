.class public final Lak0;
.super Lrf;
.source "MyBoy"


# instance fields
.field public g:Ljava/lang/Object;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lhk0;

.field public o:I


# direct methods
.method public constructor <init>(Lhk0;Lrf;)V
    .locals 0

    iput-object p1, p0, Lak0;->j:Lhk0;

    invoke-direct {p0, p2}, Lrf;-><init>(Lqf;)V

    return-void
.end method


# virtual methods
.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lak0;->i:Ljava/lang/Object;

    iget p1, p0, Lak0;->o:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lak0;->o:I

    iget-object p1, p0, Lak0;->j:Lhk0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lhk0;->a(Ln40;Lrf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
