.class public final Lk40;
.super Lrf;
.source "MyBoy"


# instance fields
.field public g:J

.field public i:Lgr;

.field public j:Lz70;

.field public synthetic o:Ljava/lang/Object;

.field public final synthetic p:Lm40;

.field public q:I


# direct methods
.method public constructor <init>(Lm40;Lrf;)V
    .locals 0

    iput-object p1, p0, Lk40;->p:Lm40;

    invoke-direct {p0, p2}, Lrf;-><init>(Lqf;)V

    return-void
.end method


# virtual methods
.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iput-object p1, p0, Lk40;->o:Ljava/lang/Object;

    iget p1, p0, Lk40;->q:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lk40;->q:I

    const-wide/16 v0, 0x0

    const/4 p1, 0x0

    iget-object v2, p0, Lk40;->p:Lm40;

    invoke-virtual {v2, v0, v1, p1, p0}, Lm40;->b(JLvd;Lrf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
