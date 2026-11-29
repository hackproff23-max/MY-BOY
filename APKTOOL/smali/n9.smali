.class public final Ln9;
.super Lsf;
.source "MyBoy"


# instance fields
.field public final e:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ln9;->e:I

    return-void
.end method


# virtual methods
.method public final b(FF)I
    .locals 0

    iget p0, p0, Ln9;->e:I

    return p0
.end method
