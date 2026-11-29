.class public abstract Lc5;
.super Ljava/lang/Object;
.source "MyBoy"


# direct methods
.method public static a(Landroid/content/res/Configuration;Landroid/content/res/Configuration;Landroid/content/res/Configuration;)V
    .locals 1

    invoke-static {p0}, Ln;->c(Landroid/content/res/Configuration;)Landroid/os/LocaleList;

    move-result-object p0

    invoke-static {p1}, Ln;->c(Landroid/content/res/Configuration;)Landroid/os/LocaleList;

    move-result-object v0

    invoke-static {v0, p0}, Ln;->A(Ljava/lang/Object;Landroid/os/LocaleList;)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-static {p2, v0}, Ln;->t(Landroid/content/res/Configuration;Landroid/os/LocaleList;)V

    iget-object p0, p1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    iput-object p0, p2, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    :cond_0
    return-void
.end method

.method public static b(Landroid/content/res/Configuration;)Lox;
    .locals 0

    invoke-static {p0}, Ln;->c(Landroid/content/res/Configuration;)Landroid/os/LocaleList;

    move-result-object p0

    invoke-static {p0}, Ln;->h(Landroid/os/LocaleList;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lox;->b(Ljava/lang/String;)Lox;

    move-result-object p0

    return-object p0
.end method

.method public static c(Lox;)V
    .locals 0

    iget-object p0, p0, Lox;->a:Lqx;

    invoke-interface {p0}, Lqx;->a()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ln;->d(Ljava/lang/String;)Landroid/os/LocaleList;

    move-result-object p0

    invoke-static {p0}, Ln;->u(Landroid/os/LocaleList;)V

    return-void
.end method

.method public static d(Landroid/content/res/Configuration;Lox;)V
    .locals 0

    iget-object p1, p1, Lox;->a:Lqx;

    invoke-interface {p1}, Lqx;->a()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ln;->d(Ljava/lang/String;)Landroid/os/LocaleList;

    move-result-object p1

    invoke-static {p0, p1}, Ln;->t(Landroid/content/res/Configuration;Landroid/os/LocaleList;)V

    return-void
.end method
