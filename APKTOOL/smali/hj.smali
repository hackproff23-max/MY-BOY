.class public final Lhj;
.super Lrf;
.source "MyBoy"


# instance fields
.field public synthetic g:Ljava/lang/Object;

.field public final synthetic i:Lij;

.field public j:I


# direct methods
.method public constructor <init>(Lij;Lqf;)V
    .locals 0

    iput-object p1, p0, Lhj;->i:Lij;

    invoke-direct {p0, p2}, Lrf;-><init>(Lqf;)V

    return-void
.end method


# virtual methods
.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lhj;->g:Ljava/lang/Object;

    iget p1, p0, Lhj;->j:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lhj;->j:I

    iget-object p1, p0, Lhj;->i:Lij;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lij;->k(Ljava/lang/Object;Lqf;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
