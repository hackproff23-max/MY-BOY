.class public Lvp0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final b:Lzp0;


# instance fields
.field public final a:Lzp0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_0

    new-instance v0, Ljp0;

    invoke-direct {v0}, Ljp0;-><init>()V

    goto :goto_0

    :cond_0
    const/16 v1, 0x23

    if-lt v0, v1, :cond_1

    new-instance v0, Lip0;

    invoke-direct {v0}, Lip0;-><init>()V

    goto :goto_0

    :cond_1
    const/16 v1, 0x22

    if-lt v0, v1, :cond_2

    new-instance v0, Lhp0;

    invoke-direct {v0}, Lhp0;-><init>()V

    goto :goto_0

    :cond_2
    const/16 v1, 0x1f

    if-lt v0, v1, :cond_3

    new-instance v0, Lgp0;

    invoke-direct {v0}, Lgp0;-><init>()V

    goto :goto_0

    :cond_3
    const/16 v1, 0x1e

    if-lt v0, v1, :cond_4

    new-instance v0, Lfp0;

    invoke-direct {v0}, Lfp0;-><init>()V

    goto :goto_0

    :cond_4
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_5

    new-instance v0, Lep0;

    invoke-direct {v0}, Lep0;-><init>()V

    goto :goto_0

    :cond_5
    new-instance v0, Ldp0;

    invoke-direct {v0}, Ldp0;-><init>()V

    :goto_0
    invoke-virtual {v0}, Lkp0;->b()Lzp0;

    move-result-object v0

    iget-object v0, v0, Lzp0;->a:Lvp0;

    invoke-virtual {v0}, Lvp0;->a()Lzp0;

    move-result-object v0

    iget-object v0, v0, Lzp0;->a:Lvp0;

    invoke-virtual {v0}, Lvp0;->b()Lzp0;

    move-result-object v0

    iget-object v0, v0, Lzp0;->a:Lvp0;

    invoke-virtual {v0}, Lvp0;->c()Lzp0;

    move-result-object v0

    sput-object v0, Lvp0;->b:Lzp0;

    return-void
.end method

.method public constructor <init>(Lzp0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvp0;->a:Lzp0;

    return-void
.end method


# virtual methods
.method public a()Lzp0;
    .locals 0

    iget-object p0, p0, Lvp0;->a:Lzp0;

    return-object p0
.end method

.method public b()Lzp0;
    .locals 0

    iget-object p0, p0, Lvp0;->a:Lzp0;

    return-object p0
.end method

.method public c()Lzp0;
    .locals 0

    iget-object p0, p0, Lvp0;->a:Lzp0;

    return-object p0
.end method

.method public d(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public e(I)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lvp0;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lvp0;

    invoke-virtual {p0}, Lvp0;->s()Z

    move-result v1

    invoke-virtual {p1}, Lvp0;->s()Z

    move-result v3

    if-ne v1, v3, :cond_2

    invoke-virtual {p0}, Lvp0;->r()Z

    move-result v1

    invoke-virtual {p1}, Lvp0;->r()Z

    move-result v3

    if-ne v1, v3, :cond_2

    invoke-virtual {p0}, Lvp0;->m()Ldu;

    move-result-object v1

    invoke-virtual {p1}, Lvp0;->m()Ldu;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lvp0;->k()Ldu;

    move-result-object v1

    invoke-virtual {p1}, Lvp0;->k()Ldu;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lvp0;->g()Laj;

    move-result-object p0

    invoke-virtual {p1}, Lvp0;->g()Laj;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public f(I)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method public g()Laj;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public h(I)Ldu;
    .locals 0

    sget-object p0, Ldu;->e:Ldu;

    return-object p0
.end method

.method public hashCode()I
    .locals 6

    invoke-virtual {p0}, Lvp0;->s()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0}, Lvp0;->r()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0}, Lvp0;->m()Ldu;

    move-result-object v2

    invoke-virtual {p0}, Lvp0;->k()Ldu;

    move-result-object v3

    invoke-virtual {p0}, Lvp0;->g()Laj;

    move-result-object p0

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v3, v4, v0

    const/4 v0, 0x4

    aput-object p0, v4, v0

    invoke-static {v4}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public i(I)Ldu;
    .locals 0

    and-int/lit8 p0, p1, 0x8

    if-nez p0, :cond_0

    sget-object p0, Ldu;->e:Ldu;

    return-object p0

    :cond_0
    const-string p0, "Unable to query the maximum insets for IME"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public j()Ldu;
    .locals 0

    invoke-virtual {p0}, Lvp0;->m()Ldu;

    move-result-object p0

    return-object p0
.end method

.method public k()Ldu;
    .locals 0

    sget-object p0, Ldu;->e:Ldu;

    return-object p0
.end method

.method public l()Ldu;
    .locals 0

    invoke-virtual {p0}, Lvp0;->m()Ldu;

    move-result-object p0

    return-object p0
.end method

.method public m()Ldu;
    .locals 0

    sget-object p0, Ldu;->e:Ldu;

    return-object p0
.end method

.method public n()Ldu;
    .locals 0

    invoke-virtual {p0}, Lvp0;->m()Ldu;

    move-result-object p0

    return-object p0
.end method

.method public o(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public p()V
    .locals 0

    return-void
.end method

.method public q(IIII)Lzp0;
    .locals 0

    sget-object p0, Lvp0;->b:Lzp0;

    return-object p0
.end method

.method public r()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public s()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public t(Lcj;)V
    .locals 0

    return-void
.end method

.method public u([Ldu;)V
    .locals 0

    return-void
.end method

.method public v(Lzp0;)V
    .locals 0

    return-void
.end method

.method public w(Ldu;)V
    .locals 0

    return-void
.end method

.method public x(I)V
    .locals 0

    return-void
.end method

.method public y([[Landroid/graphics/Rect;)V
    .locals 0

    return-void
.end method

.method public z([[Landroid/graphics/Rect;)V
    .locals 0

    return-void
.end method
