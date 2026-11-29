.class public final Lsb0;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lrb0;


# direct methods
.method public constructor <init>(Landroidx/core/widget/NestedScrollView;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_0

    new-instance v0, Lqb0;

    invoke-direct {v0, p1}, Lqb0;-><init>(Landroidx/core/widget/NestedScrollView;)V

    iput-object v0, p0, Lsb0;->a:Lrb0;

    return-void

    :cond_0
    new-instance p1, Lb60;

    const/16 v0, 0xa

    invoke-direct {p1, v0}, Lb60;-><init>(I)V

    iput-object p1, p0, Lsb0;->a:Lrb0;

    return-void
.end method
