.class public final Lp2;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lsv;


# instance fields
.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ll2;

.field public final synthetic f:Lm2;

.field public final synthetic g:Lt2;


# direct methods
.method public constructor <init>(Lt2;Ljava/lang/String;Ll2;Lm2;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp2;->g:Lt2;

    iput-object p2, p0, Lp2;->c:Ljava/lang/String;

    iput-object p3, p0, Lp2;->d:Ll2;

    iput-object p4, p0, Lp2;->f:Lm2;

    return-void
.end method


# virtual methods
.method public final d(Luv;Lnv;)V
    .locals 4

    sget-object p1, Lnv;->ON_START:Lnv;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    iget-object v0, p0, Lp2;->c:Ljava/lang/String;

    iget-object v1, p0, Lp2;->g:Lt2;

    if-eqz p1, :cond_1

    iget-object p1, v1, Lt2;->e:Ljava/util/HashMap;

    iget-object p2, v1, Lt2;->g:Landroid/os/Bundle;

    iget-object v1, v1, Lt2;->f:Ljava/util/HashMap;

    new-instance v2, Lr2;

    iget-object v3, p0, Lp2;->f:Lm2;

    iget-object p0, p0, Lp2;->d:Ll2;

    invoke-direct {v2, v3, p0}, Lr2;-><init>(Lm2;Ll2;)V

    invoke-virtual {p1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {p0, p1}, Ll2;->b(Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lk2;

    if-eqz p1, :cond_3

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    iget p2, p1, Lk2;->c:I

    iget-object p1, p1, Lk2;->d:Landroid/content/Intent;

    invoke-virtual {v3, p2, p1}, Lm2;->c(ILandroid/content/Intent;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p0, p1}, Ll2;->b(Ljava/lang/Object;)V

    return-void

    :cond_1
    sget-object p0, Lnv;->ON_STOP:Lnv;

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    iget-object p0, v1, Lt2;->e:Ljava/util/HashMap;

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_2
    sget-object p0, Lnv;->ON_DESTROY:Lnv;

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {v1, v0}, Lt2;->f(Ljava/lang/String;)V

    :cond_3
    return-void
.end method
