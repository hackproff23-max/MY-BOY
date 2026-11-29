.class public abstract Lnm0;
.super Ljava/lang/Object;
.source "MyBoy"


# direct methods
.method public static a(Landroid/view/View;)[Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Landroid/view/View;->getReceiveContentMimeTypes()[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/view/View;Lcf;)Lcf;
    .locals 1

    iget-object v0, p1, Lcf;->a:Lbf;

    invoke-interface {v0}, Lbf;->i()Landroid/view/ContentInfo;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, v0}, Landroid/view/View;->performReceiveContent(Landroid/view/ContentInfo;)Landroid/view/ContentInfo;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-ne p0, v0, :cond_1

    return-object p1

    :cond_1
    new-instance p1, Lcf;

    new-instance v0, Lx1;

    invoke-direct {v0, p0}, Lx1;-><init>(Landroid/view/ContentInfo;)V

    invoke-direct {p1, v0}, Lcf;-><init>(Lbf;)V

    return-object p1
.end method
