.class public Lcom/fastemulator/gba/sync/AuthenticatorService;
.super Landroid/app/Service;
.source "MyBoy"


# instance fields
.field public c:Lwf0;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method


# virtual methods
.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Lcom/fastemulator/gba/sync/AuthenticatorService;->c:Lwf0;

    invoke-virtual {p0}, Landroid/accounts/AbstractAccountAuthenticator;->getIBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public final onCreate()V
    .locals 1

    new-instance v0, Lwf0;

    invoke-direct {v0, p0}, Landroid/accounts/AbstractAccountAuthenticator;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/fastemulator/gba/sync/AuthenticatorService;->c:Lwf0;

    return-void
.end method
