.class public final Lhd0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/content/ComponentCallbacks;


# instance fields
.field public final synthetic c:Landroidx/window/layout/a;

.field public final synthetic d:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroidx/window/layout/a;Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhd0;->c:Landroidx/window/layout/a;

    iput-object p2, p0, Lhd0;->d:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lhd0;->c:Landroidx/window/layout/a;

    iget-object v0, p1, Landroidx/window/layout/a;->e:Ll90;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lhd0;->d:Landroid/app/Activity;

    invoke-virtual {p1, p0}, Landroidx/window/layout/a;->a(Landroid/app/Activity;)Lgq0;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ll90;->y(Landroid/app/Activity;Lgq0;)V

    return-void
.end method

.method public final onLowMemory()V
    .locals 0

    return-void
.end method
