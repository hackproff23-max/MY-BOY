.class public abstract Lcu;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public c:I

.field public d:Lxl;


# virtual methods
.method public a()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcu;->d:Lxl;

    return-void
.end method

.method public b(Landroid/content/SharedPreferences;)V
    .locals 0

    return-void
.end method

.method public c(I)V
    .locals 1

    iget v0, p0, Lcu;->c:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcu;->c:I

    iget-object p0, p0, Lcu;->d:Lxl;

    invoke-virtual {p0}, Lxl;->b()V

    :cond_0
    return-void
.end method

.method public d()V
    .locals 0

    return-void
.end method

.method public e()V
    .locals 0

    return-void
.end method
