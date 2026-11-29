.class public final synthetic Landroidx/fragment/app/r;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements La30;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/t;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/t;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/r;->a:Landroidx/fragment/app/t;

    return-void
.end method


# virtual methods
.method public final a(Lld;)V
    .locals 1

    iget-object p0, p0, Landroidx/fragment/app/r;->a:Landroidx/fragment/app/t;

    iget-object p0, p0, Landroidx/fragment/app/t;->mFragments:Lnp;

    iget-object p0, p0, Lnp;->a:Landroidx/fragment/app/s;

    iget-object p1, p0, Lop;->g:Lxp;

    const/4 v0, 0x0

    invoke-virtual {p1, p0, p0, v0}, Landroidx/fragment/app/y;->b(Lop;Lmp;Landroidx/fragment/app/o;)V

    return-void
.end method
