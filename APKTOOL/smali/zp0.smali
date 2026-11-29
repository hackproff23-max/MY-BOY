.class public final Lzp0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final b:Lzp0;


# instance fields
.field public final a:Lvp0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    sget-object v0, Lsp0;->w:Lzp0;

    sput-object v0, Lzp0;->b:Lzp0;

    return-void

    :cond_0
    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    sget-object v0, Lqp0;->v:Lzp0;

    sput-object v0, Lzp0;->b:Lzp0;

    return-void

    :cond_1
    sget-object v0, Lvp0;->b:Lzp0;

    sput-object v0, Lzp0;->b:Lzp0;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lvp0;

    invoke-direct {v0, p0}, Lvp0;-><init>(Lzp0;)V

    iput-object v0, p0, Lzp0;->a:Lvp0;

    return-void
.end method

.method public constructor <init>(Landroid/view/WindowInsets;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_0

    new-instance v0, Lup0;

    invoke-direct {v0, p0, p1}, Lup0;-><init>(Lzp0;Landroid/view/WindowInsets;)V

    iput-object v0, p0, Lzp0;->a:Lvp0;

    return-void

    :cond_0
    const/16 v1, 0x22

    if-lt v0, v1, :cond_1

    new-instance v0, Lsp0;

    invoke-direct {v0, p0, p1}, Lsp0;-><init>(Lzp0;Landroid/view/WindowInsets;)V

    iput-object v0, p0, Lzp0;->a:Lvp0;

    return-void

    :cond_1
    const/16 v1, 0x1f

    if-lt v0, v1, :cond_2

    new-instance v0, Lrp0;

    invoke-direct {v0, p0, p1}, Lrp0;-><init>(Lzp0;Landroid/view/WindowInsets;)V

    iput-object v0, p0, Lzp0;->a:Lvp0;

    return-void

    :cond_2
    const/16 v1, 0x1e

    if-lt v0, v1, :cond_3

    new-instance v0, Lqp0;

    invoke-direct {v0, p0, p1}, Lqp0;-><init>(Lzp0;Landroid/view/WindowInsets;)V

    iput-object v0, p0, Lzp0;->a:Lvp0;

    return-void

    :cond_3
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_4

    new-instance v0, Lop0;

    invoke-direct {v0, p0, p1}, Lop0;-><init>(Lzp0;Landroid/view/WindowInsets;)V

    iput-object v0, p0, Lzp0;->a:Lvp0;

    return-void

    :cond_4
    const/16 v1, 0x1c

    if-lt v0, v1, :cond_5

    new-instance v0, Lnp0;

    invoke-direct {v0, p0, p1}, Lnp0;-><init>(Lzp0;Landroid/view/WindowInsets;)V

    iput-object v0, p0, Lzp0;->a:Lvp0;

    return-void

    :cond_5
    new-instance v0, Lmp0;

    invoke-direct {v0, p0, p1}, Lmp0;-><init>(Lzp0;Landroid/view/WindowInsets;)V

    iput-object v0, p0, Lzp0;->a:Lvp0;

    return-void
.end method

.method public static e(Ldu;IIII)Ldu;
    .locals 5

    iget v0, p0, Ldu;->a:I

    sub-int/2addr v0, p1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, Ldu;->b:I

    sub-int/2addr v2, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, p0, Ldu;->c:I

    sub-int/2addr v3, p3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, p0, Ldu;->d:I

    sub-int/2addr v4, p4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-ne v0, p1, :cond_0

    if-ne v2, p2, :cond_0

    if-ne v3, p3, :cond_0

    if-ne v1, p4, :cond_0

    return-object p0

    :cond_0
    invoke-static {v0, v2, v3, v1}, Ldu;->c(IIII)Ldu;

    move-result-object p0

    return-object p0
.end method

.method public static g(Landroid/view/View;Landroid/view/WindowInsets;)Lzp0;
    .locals 2

    new-instance v0, Lzp0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, p1}, Lzp0;-><init>(Landroid/view/WindowInsets;)V

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-static {p0}, Lhm0;->a(Landroid/view/View;)Lzp0;

    move-result-object p1

    iget-object v1, v0, Lzp0;->a:Lvp0;

    invoke-virtual {v1, p1}, Lvp0;->v(Lzp0;)V

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {v1, p1}, Lvp0;->d(Landroid/view/View;)V

    invoke-virtual {v1, p1}, Lvp0;->o(Landroid/view/View;)V

    invoke-virtual {v1}, Lvp0;->p()V

    invoke-virtual {p0}, Landroid/view/View;->getWindowSystemUiVisibility()I

    move-result p0

    invoke-virtual {v1, p0}, Lvp0;->x(I)V

    :cond_0
    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget-object p0, p0, Lzp0;->a:Lvp0;

    invoke-virtual {p0}, Lvp0;->m()Ldu;

    move-result-object p0

    iget p0, p0, Ldu;->d:I

    return p0
.end method

.method public final b()I
    .locals 0

    iget-object p0, p0, Lzp0;->a:Lvp0;

    invoke-virtual {p0}, Lvp0;->m()Ldu;

    move-result-object p0

    iget p0, p0, Ldu;->a:I

    return p0
.end method

.method public final c()I
    .locals 0

    iget-object p0, p0, Lzp0;->a:Lvp0;

    invoke-virtual {p0}, Lvp0;->m()Ldu;

    move-result-object p0

    iget p0, p0, Ldu;->c:I

    return p0
.end method

.method public final d()I
    .locals 0

    iget-object p0, p0, Lzp0;->a:Lvp0;

    invoke-virtual {p0}, Lvp0;->m()Ldu;

    move-result-object p0

    iget p0, p0, Ldu;->b:I

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    instance-of v0, p1, Lzp0;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    check-cast p1, Lzp0;

    iget-object p0, p0, Lzp0;->a:Lvp0;

    iget-object p1, p1, Lzp0;->a:Lvp0;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final f()Landroid/view/WindowInsets;
    .locals 1

    iget-object p0, p0, Lzp0;->a:Lvp0;

    instance-of v0, p0, Llp0;

    if-eqz v0, :cond_0

    check-cast p0, Llp0;

    iget-object p0, p0, Llp0;->c:Landroid/view/WindowInsets;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final hashCode()I
    .locals 0

    iget-object p0, p0, Lzp0;->a:Lvp0;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Lvp0;->hashCode()I

    move-result p0

    return p0
.end method
