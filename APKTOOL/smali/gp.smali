.class public final Lgp;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Landroidx/fragment/app/o;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/o;I)V
    .locals 0

    iput p2, p0, Lgp;->c:I

    iput-object p1, p0, Lgp;->d:Landroidx/fragment/app/o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lgp;->c:I

    iget-object p0, p0, Lgp;->d:Landroidx/fragment/app/o;

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/fragment/app/o;->callStartTransitionListener(Z)V

    return-void

    :pswitch_0
    invoke-virtual {p0}, Landroidx/fragment/app/o;->startPostponedEnterTransition()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
