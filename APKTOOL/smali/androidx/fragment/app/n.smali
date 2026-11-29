.class public final Landroidx/fragment/app/n;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lds;


# instance fields
.field public final synthetic c:Landroidx/fragment/app/o;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/o;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/n;->c:Landroidx/fragment/app/o;

    return-void
.end method


# virtual methods
.method public final apply()Lt2;
    .locals 2

    iget-object p0, p0, Landroidx/fragment/app/n;->c:Landroidx/fragment/app/o;

    iget-object v0, p0, Landroidx/fragment/app/o;->mHost:Lop;

    instance-of v1, v0, Lu2;

    if-eqz v1, :cond_0

    check-cast v0, Lu2;

    invoke-interface {v0}, Lu2;->getActivityResultRegistry()Lt2;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireActivity()Landroidx/fragment/app/t;

    move-result-object p0

    invoke-virtual {p0}, Lld;->getActivityResultRegistry()Lt2;

    move-result-object p0

    return-object p0
.end method
