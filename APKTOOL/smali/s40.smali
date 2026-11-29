.class public final Ls40;
.super Lrf;
.source "MyBoy"


# instance fields
.field public g:Ljava/lang/Object;

.field public i:Ljava/lang/Throwable;

.field public j:I

.field public synthetic o:Ljava/lang/Object;

.field public final synthetic p:Lu40;

.field public q:I


# direct methods
.method public constructor <init>(Lu40;Lrf;)V
    .locals 0

    iput-object p1, p0, Ls40;->p:Lu40;

    invoke-direct {p0, p2}, Lrf;-><init>(Lqf;)V

    return-void
.end method


# virtual methods
.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ls40;->o:Ljava/lang/Object;

    iget p1, p0, Ls40;->q:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ls40;->q:I

    iget-object p1, p0, Ls40;->p:Lu40;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, Lu40;->g(Laj0;Lwr;Lrf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
