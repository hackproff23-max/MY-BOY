.class public final Luh0;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Ldg;

.field public final b:[Ljava/lang/Object;

.field public final c:[Lqh0;

.field public d:I


# direct methods
.method public constructor <init>(ILdg;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Luh0;->a:Ldg;

    new-array p2, p1, [Ljava/lang/Object;

    iput-object p2, p0, Luh0;->b:[Ljava/lang/Object;

    new-array p1, p1, [Lqh0;

    iput-object p1, p0, Luh0;->c:[Lqh0;

    return-void
.end method
