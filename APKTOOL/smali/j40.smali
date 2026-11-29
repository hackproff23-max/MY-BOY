.class public final Lj40;
.super Lrf;
.source "MyBoy"


# instance fields
.field public synthetic g:Ljava/lang/Object;

.field public final synthetic i:Lm40;

.field public j:I


# direct methods
.method public constructor <init>(Lm40;Lrf;)V
    .locals 0

    iput-object p1, p0, Lj40;->i:Lm40;

    invoke-direct {p0, p2}, Lrf;-><init>(Lqf;)V

    return-void
.end method


# virtual methods
.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lj40;->g:Ljava/lang/Object;

    iget p1, p0, Lj40;->j:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lj40;->j:I

    iget-object p1, p0, Lj40;->i:Lm40;

    invoke-virtual {p1, p0}, Lm40;->a(Lrf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
