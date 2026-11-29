.class public final Lwe0;
.super Lrf;
.source "MyBoy"


# instance fields
.field public final synthetic I:Lxe0;

.field public J:I

.field public g:Lxe0;

.field public i:Leo;

.field public j:Lye0;

.field public o:Luu;

.field public p:Ljava/lang/Object;

.field public synthetic q:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lxe0;Lrf;)V
    .locals 0

    iput-object p1, p0, Lwe0;->I:Lxe0;

    invoke-direct {p0, p2}, Lrf;-><init>(Lqf;)V

    return-void
.end method


# virtual methods
.method public final o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lwe0;->q:Ljava/lang/Object;

    iget p1, p0, Lwe0;->J:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lwe0;->J:I

    iget-object p1, p0, Lwe0;->I:Lxe0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lxe0;->a(Leo;Lqf;)Ljava/lang/Object;

    sget-object p0, Lng;->c:Lng;

    return-object p0
.end method
