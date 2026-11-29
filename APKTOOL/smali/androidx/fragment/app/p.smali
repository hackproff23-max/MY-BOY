.class public final synthetic Landroidx/fragment/app/p;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lgb0;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/t;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/t;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/p;->a:Landroidx/fragment/app/t;

    return-void
.end method


# virtual methods
.method public final a()Landroid/os/Bundle;
    .locals 1

    iget-object p0, p0, Landroidx/fragment/app/p;->a:Landroidx/fragment/app/t;

    invoke-virtual {p0}, Landroidx/fragment/app/t;->markFragmentsCreated()V

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragmentLifecycleRegistry:Lxv;

    sget-object v0, Lnv;->ON_STOP:Lnv;

    invoke-virtual {p0, v0}, Lxv;->e(Lnv;)V

    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    return-object p0
.end method
