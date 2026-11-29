.class public final Lum;
.super Landroidx/preference/Preference;
.source "MyBoy"


# instance fields
.field public n0:J


# virtual methods
.method public final e()J
    .locals 2

    iget-wide v0, p0, Lum;->n0:J

    return-wide v0
.end method

.method public final n(Lw50;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/preference/Preference;->n(Lw50;)V

    const/4 p0, 0x0

    iput-boolean p0, p1, Lw50;->d:Z

    return-void
.end method
