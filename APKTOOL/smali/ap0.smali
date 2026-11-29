.class public final Lap0;
.super Lbp0;
.source "MyBoy"


# instance fields
.field public final e:Landroid/view/WindowInsetsAnimation;


# direct methods
.method public constructor <init>(Landroid/view/WindowInsetsAnimation;)V
    .locals 4

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    invoke-direct {p0, v3, v0, v1, v2}, Lbp0;-><init>(ILandroid/view/animation/Interpolator;J)V

    iput-object p1, p0, Lap0;->e:Landroid/view/WindowInsetsAnimation;

    return-void
.end method


# virtual methods
.method public final a()F
    .locals 0

    iget-object p0, p0, Lap0;->e:Landroid/view/WindowInsetsAnimation;

    invoke-static {p0}, Ll0;->a(Landroid/view/WindowInsetsAnimation;)F

    move-result p0

    return p0
.end method

.method public final b()J
    .locals 2

    iget-object p0, p0, Lap0;->e:Landroid/view/WindowInsetsAnimation;

    invoke-static {p0}, Ll0;->d(Landroid/view/WindowInsetsAnimation;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final c()F
    .locals 0

    iget-object p0, p0, Lap0;->e:Landroid/view/WindowInsetsAnimation;

    invoke-static {p0}, Ll0;->v(Landroid/view/WindowInsetsAnimation;)F

    move-result p0

    return p0
.end method

.method public final d()I
    .locals 0

    iget-object p0, p0, Lap0;->e:Landroid/view/WindowInsetsAnimation;

    invoke-static {p0}, Ll0;->c(Landroid/view/WindowInsetsAnimation;)I

    move-result p0

    return p0
.end method

.method public final e(F)V
    .locals 0

    iget-object p0, p0, Lap0;->e:Landroid/view/WindowInsetsAnimation;

    invoke-static {p0, p1}, Ll0;->s(Landroid/view/WindowInsetsAnimation;F)V

    return-void
.end method
