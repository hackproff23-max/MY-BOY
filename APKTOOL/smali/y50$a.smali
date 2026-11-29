.class public final Ly50$a;
.super Lnl;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ly50;->onActivityPreCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lz50;


# direct methods
.method public constructor <init>(Lz50;)V
    .locals 0

    iput-object p1, p0, Ly50$a;->this$0:Lz50;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityPostResumed(Landroid/app/Activity;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Ly50$a;->this$0:Lz50;

    invoke-virtual {p0}, Lz50;->a()V

    return-void
.end method

.method public onActivityPostStarted(Landroid/app/Activity;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Ly50$a;->this$0:Lz50;

    iget p1, p0, Lz50;->c:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lz50;->c:I

    if-ne p1, v0, :cond_0

    iget-boolean p1, p0, Lz50;->g:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lz50;->j:Lxv;

    sget-object v0, Lnv;->ON_START:Lnv;

    invoke-virtual {p1, v0}, Lxv;->e(Lnv;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lz50;->g:Z

    :cond_0
    return-void
.end method
