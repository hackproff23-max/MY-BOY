.class public final Landroidx/fragment/app/m;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lsv;


# instance fields
.field public final synthetic c:Landroidx/fragment/app/o;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/o;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/m;->c:Landroidx/fragment/app/o;

    return-void
.end method


# virtual methods
.method public final d(Luv;Lnv;)V
    .locals 0

    sget-object p1, Lnv;->ON_STOP:Lnv;

    if-ne p2, p1, :cond_0

    iget-object p0, p0, Landroidx/fragment/app/m;->c:Landroidx/fragment/app/o;

    iget-object p0, p0, Landroidx/fragment/app/o;->mView:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->cancelPendingInputEvents()V

    :cond_0
    return-void
.end method
