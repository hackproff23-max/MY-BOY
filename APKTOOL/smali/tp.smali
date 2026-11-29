.class public final Ltp;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lzp;


# instance fields
.field public final synthetic c:Landroidx/fragment/app/o;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/o;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltp;->c:Landroidx/fragment/app/o;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/fragment/app/o;)V
    .locals 0

    iget-object p0, p0, Ltp;->c:Landroidx/fragment/app/o;

    invoke-virtual {p0, p1}, Landroidx/fragment/app/o;->onAttachFragment(Landroidx/fragment/app/o;)V

    return-void
.end method
