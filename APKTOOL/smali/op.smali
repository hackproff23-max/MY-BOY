.class public abstract Lop;
.super Lmp;
.source "MyBoy"


# instance fields
.field public final c:Landroid/app/Activity;

.field public final d:Landroid/content/Context;

.field public final f:Landroid/os/Handler;

.field public final g:Lxp;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/t;)V
    .locals 1

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lop;->c:Landroid/app/Activity;

    iput-object p1, p0, Lop;->d:Landroid/content/Context;

    iput-object v0, p0, Lop;->f:Landroid/os/Handler;

    new-instance p1, Lxp;

    invoke-direct {p1}, Landroidx/fragment/app/y;-><init>()V

    iput-object p1, p0, Lop;->g:Lxp;

    return-void
.end method
