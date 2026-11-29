.class public final Lqz;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/view/ActionProvider$VisibilityListener;


# instance fields
.field public a:Lx1;

.field public final b:Landroid/view/ActionProvider;


# direct methods
.method public constructor <init>(Ltz;Landroid/view/ActionProvider;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lqz;->b:Landroid/view/ActionProvider;

    return-void
.end method


# virtual methods
.method public final onActionProviderVisibilityChanged(Z)V
    .locals 0

    iget-object p0, p0, Lqz;->a:Lx1;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lx1;->d:Ljava/lang/Object;

    check-cast p0, Lpz;

    iget-object p1, p0, Lpz;->n:Lfz;

    invoke-virtual {p1, p0}, Lfz;->onItemVisibleChanged(Lpz;)V

    :cond_0
    return-void
.end method
