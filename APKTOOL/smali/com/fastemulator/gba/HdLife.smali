.class public Lcom/fastemulator/gba/HdLife;
.super Ljava/lang/Object;
.implements Landroid/app/Application$ActivityLifecycleCallbacks;

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 1

    invoke-static {p1}, Lcom/fastemulator/gba/HdPad;->imersivo(Landroid/app/Activity;)V

    instance-of v0, p1, Lcom/fastemulator/gba/RomListActivity;

    if-eqz v0, :end

    check-cast p1, Lcom/fastemulator/gba/RomListActivity;

    invoke-static {p1}, Lcom/fastemulator/gba/HdPad;->autoScan(Lcom/fastemulator/gba/RomListActivity;)V

    :end
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
