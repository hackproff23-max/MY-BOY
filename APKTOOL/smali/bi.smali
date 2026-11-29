.class public final Lbi;
.super Lav;
.source "MyBoy"

# interfaces
.implements Lgr;


# instance fields
.field public final synthetic d:Landroidx/fragment/app/g;

.field public final synthetic f:Landroid/view/ViewGroup;

.field public final synthetic g:Ljava/lang/Object;

.field public final synthetic i:Lz70;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/g;Landroid/view/ViewGroup;Ljava/lang/Object;Lz70;)V
    .locals 0

    iput-object p1, p0, Lbi;->d:Landroidx/fragment/app/g;

    iput-object p2, p0, Lbi;->f:Landroid/view/ViewGroup;

    iput-object p3, p0, Lbi;->g:Ljava/lang/Object;

    iput-object p4, p0, Lbi;->i:Lz70;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lav;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 6

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/y;->L(I)Z

    move-result v1

    const-string v2, "FragmentManager"

    if-eqz v1, :cond_0

    const-string v1, "Attempting to create TransitionSeekController"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v1, p0, Lbi;->d:Landroidx/fragment/app/g;

    iget-object v3, v1, Landroidx/fragment/app/g;->f:Lmq;

    iget-object v4, p0, Lbi;->f:Landroid/view/ViewGroup;

    iget-object v5, p0, Lbi;->g:Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Lmq;->i(Landroid/view/ViewGroup;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Landroidx/fragment/app/g;->q:Ljava/lang/Object;

    if-nez v3, :cond_2

    invoke-static {v0}, Landroidx/fragment/app/y;->L(I)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "TransitionSeekController was not created."

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/4 p0, 0x1

    iput-boolean p0, v1, Landroidx/fragment/app/g;->r:Z

    goto :goto_0

    :cond_2
    new-instance v3, Lai;

    invoke-direct {v3, v1, v5, v4}, Lai;-><init>(Landroidx/fragment/app/g;Ljava/lang/Object;Landroid/view/ViewGroup;)V

    iget-object p0, p0, Lbi;->i:Lz70;

    iput-object v3, p0, Lz70;->c:Ljava/lang/Object;

    invoke-static {v0}, Landroidx/fragment/app/y;->L(I)Z

    move-result p0

    if-eqz p0, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Started executing operations from "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v1, Landroidx/fragment/app/g;->d:Landroidx/fragment/app/f0;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " to "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Landroidx/fragment/app/g;->e:Landroidx/fragment/app/f0;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    sget-object p0, Lzk0;->a:Lzk0;

    return-object p0
.end method
