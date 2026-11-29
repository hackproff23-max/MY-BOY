.class public final Ldq;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public a:I

.field public b:Landroidx/fragment/app/o;

.field public c:Z

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:Lov;

.field public i:Lov;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/o;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Ldq;->a:I

    iput-object p1, p0, Ldq;->b:Landroidx/fragment/app/o;

    const/4 p1, 0x0

    iput-boolean p1, p0, Ldq;->c:Z

    sget-object p1, Lov;->i:Lov;

    iput-object p1, p0, Ldq;->h:Lov;

    iput-object p1, p0, Ldq;->i:Lov;

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/o;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Ldq;->a:I

    iput-object p1, p0, Ldq;->b:Landroidx/fragment/app/o;

    const/4 p1, 0x1

    iput-boolean p1, p0, Ldq;->c:Z

    sget-object p1, Lov;->i:Lov;

    iput-object p1, p0, Ldq;->h:Lov;

    iput-object p1, p0, Ldq;->i:Lov;

    return-void
.end method
