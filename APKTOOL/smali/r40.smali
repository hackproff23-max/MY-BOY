.class public final Lr40;
.super Lrf;
.source "MyBoy"


# instance fields
.field public g:Z

.field public i:Lbe;

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic o:Lu40;

.field public p:I


# direct methods
.method public constructor <init>(Lu40;Lrf;)V
    .locals 0

    iput-object p1, p0, Lr40;->o:Lu40;

    invoke-direct {p0, p2}, Lrf;-><init>(Lqf;)V

    return-void
.end method


# virtual methods
.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lr40;->j:Ljava/lang/Object;

    iget p1, p0, Lr40;->p:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lr40;->p:I

    iget-object p1, p0, Lr40;->o:Lu40;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lu40;->f(ZLrf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
