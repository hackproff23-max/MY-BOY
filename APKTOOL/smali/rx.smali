.class public final Lrx;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lqx;


# instance fields
.field public final a:Landroid/os/LocaleList;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lmt;->f(Ljava/lang/Object;)Landroid/os/LocaleList;

    move-result-object p1

    iput-object p1, p0, Lrx;->a:Landroid/os/LocaleList;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lrx;->a:Landroid/os/LocaleList;

    invoke-static {p0}, Ln;->h(Landroid/os/LocaleList;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final b()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lrx;->a:Landroid/os/LocaleList;

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    iget-object p0, p0, Lrx;->a:Landroid/os/LocaleList;

    check-cast p1, Lqx;

    invoke-interface {p1}, Lqx;->b()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, p0}, Ln;->A(Ljava/lang/Object;Landroid/os/LocaleList;)Z

    move-result p0

    return p0
.end method

.method public final get(I)Ljava/util/Locale;
    .locals 0

    iget-object p0, p0, Lrx;->a:Landroid/os/LocaleList;

    invoke-static {p0, p1}, Lmt;->k(Landroid/os/LocaleList;I)Ljava/util/Locale;

    move-result-object p0

    return-object p0
.end method

.method public final hashCode()I
    .locals 0

    iget-object p0, p0, Lrx;->a:Landroid/os/LocaleList;

    invoke-static {p0}, Lmt;->B(Landroid/os/LocaleList;)I

    move-result p0

    return p0
.end method

.method public final isEmpty()Z
    .locals 0

    iget-object p0, p0, Lrx;->a:Landroid/os/LocaleList;

    invoke-static {p0}, Lmt;->y(Landroid/os/LocaleList;)Z

    move-result p0

    return p0
.end method

.method public final size()I
    .locals 0

    iget-object p0, p0, Lrx;->a:Landroid/os/LocaleList;

    invoke-static {p0}, Lmt;->a(Landroid/os/LocaleList;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lrx;->a:Landroid/os/LocaleList;

    invoke-static {p0}, Lmt;->j(Landroid/os/LocaleList;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
